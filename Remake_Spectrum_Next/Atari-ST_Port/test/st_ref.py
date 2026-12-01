#!/usr/bin/env python3
"""
Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
Nov 2026 using Claude Opus 5.5
"Guided" by Brett Hallen

st_ref.py: the reference for the game: a headless Atari ST running DOC.TOS
itself, from its first instruction, on a 68000 emulator (pip install
machine68k: Musashi), with as much of TOS and the ST's hardware as the game
uses:
  - GEMDOS: the files from the disk image, Malloc, Fsfirst; Pexec (the
    protection's program "P": its key at $43A, as P leaves it)
  - XBIOS: the screen (Physbase, Setscreen), the palette (Setpalette at the
    next blank, Setcolor), Random (TOS's: seed * 3141592621 + 1, its bits
    8-31; the seed given), Vsync, Supexec, Kbdvbase; AES's few answers;
    line-A's pointer (draw and undraw sprite)
  - the hardware: the palette registers, the sound chip, the sync mode (50 Hz)
  - the vertical blank, 50 a second (160,000 cycles at 8 MHz): the program's
    own routines in TOS's queue ($4CE), as the ST runs them
The mouse is set as the program's own packet handler leaves it (set_mouse,
click). Each screen shown is recorded (frames); snapshot_at keeps the
program's memory when it reaches an address.
"""
import struct

import machine68k as m

RAM_KB = 4096
SLICE = 160000                      # 68000 cycles a 50 Hz frame (8 MHz)
TEXT = 0x10100                      # where the program's text goes (its basepage 256 bytes below)
HEAP = 0x200000                     # Malloc's memory
SCREEN0 = 0x3F8000                  # the screen at start (as TOS: near the top of memory)
ST_KEY = 0x46DE4E55                 # what the protection's "P" leaves at $43A


class HeadlessST:
    def __init__(self, files, seed=0x12345678):
        self.files = {k.upper(): v for k, v in files.items()}
        self.mc = m.Machine(m.CPUType.M68000, RAM_KB)
        self.mem, self.cpu = self.mc.mem, self.mc.cpu
        self.seed = seed
        self.hw_pal = [0] * 16
        self.phys = SCREEN0
        self.pending_pal = None
        self.ym, self.ym_sel = [0] * 16, 0
        self.frames = []            # (frame number, screen bytes, palette) when the screen or palette changes
        self.frame = 0
        self.handles, self.next_handle = {}, 6
        self.cwd = ''
        self.heap = HEAP
        self.vsync_wait = False
        self.stopped = None
        self.mouse = [160, 100, 0]
        self.mouse_shown = False
        self.sprite_saved = None
        # line-A first: its opcodes A000-A00F are machine68k's first traps
        self.linea = {}
        for k in range(16):
            t = self.mc.traps.alloc(lambda op, pc, k=k: self.safe(lambda: self.line_a(k)))
            assert t == k
        stop = self.mc.traps.alloc(lambda op, pc: self.mc.abort_execute())
        self.mem.w16(0x600, 0xA000 | stop)                 # a return address that stops
        self.vbl_trap = self.mc.traps.alloc(lambda op, pc: self.safe(self.vbl_next))
        # the VBL interrupt's code: our trap gives each queued routine in D0 (0: done)
        stub = 0x640
        code = struct.pack('>H', 0x48E7) + struct.pack('>H', 0xFFFE)     # movem.l d0-d7/a0-a6,-(sp)
        loop = stub + len(code)
        code += struct.pack('>H', 0xA000 | self.vbl_trap)                # (D0: the next routine)
        code += bytes.fromhex('4A80')                                    # tst.l d0
        code += bytes.fromhex('6706')                                    # beq.s done
        code += bytes.fromhex('2040')                                    # movea.l d0,a0
        code += bytes.fromhex('4E90')                                    # jsr (a0)
        code += bytes.fromhex('60F4')                                    # bra.s loop
        code += bytes.fromhex('4CDF7FFF')                                # done: movem.l (sp)+,d0-d7/a0-a6
        code += bytes.fromhex('4E73')                                    # rte
        self.mem.w_block(stub, code)
        self.vbl_code = stub
        self.mem.w_block(0x680, bytes.fromhex('2F3806F4' '2F3806F0' '4E75'))  # move.l $6F4,-(sp); move.l $6F0,-(sp); rts
        self.error = None
        for vec, fn in ((0x84, self.gemdos), (0x88, self.aes), (0xB4, self.bios), (0xB8, self.xbios)):
            t = self.mc.traps.alloc(lambda op, pc, fn=fn: self.safe(fn))
            s = 0x700 + vec * 4
            self.mem.w16(s, 0xA000 | t)
            self.mem.w16(s + 2, 0x4E73)
            self.mem.w32(vec, s)
        self._keep = [self.io_write, self.io_read]      # (machine68k keeps no reference to its memory callbacks)
        for wd in (0, 1, 2):
            self.mem.set_special_range_write_func(0xFF0000, wd, self._keep[0])
            self.mem.set_special_range_read_func(0xFF0000, wd, self._keep[1])
        self.invalid = []
        # (no invalid-access handler: machine68k's breaks the special ranges' reads)
        # system variables
        self.mem.w16(0x454, 8)                                           # nvbls
        self.mem.w32(0x456, 0x4CE)                                       # _vblqueue
        self.mem.w32(0x44E, SCREEN0)                                     # _v_bas_ad
        self.kbdvecs = 0xC00
        self.mem.w32(self.kbdvecs + 0x10, 0x600)                         # (mousevec: never called)
        self.linea_vars = 0xD00
        self.load()

    # ---- the program
    def load(self):
        d = self.files['DOC.TOS']
        T, D, B = struct.unpack('>III', d[2:14])
        S = struct.unpack('>I', d[14:18])[0]
        text, data = d[28:28 + T], d[28 + T:28 + T + D]
        img = bytearray(text + data)
        rel = d[28 + T + D + S:]
        off = struct.unpack('>I', rel[:4])[0]
        if off:
            fix = [off]; i = 4
            while rel[i]:
                c = rel[i]; i += 1
                if c == 1: off += 254; continue
                off += c; fix.append(off)
            for f in fix:
                struct.pack_into('>I', img, f, struct.unpack_from('>I', img, f)[0] + TEXT)
        self.mem.w_block(TEXT, bytes(img))
        bp = TEXT - 256
        for o, v in ((0x08, TEXT), (0x0C, T), (0x10, TEXT + T), (0x14, D), (0x18, TEXT + T + D), (0x1C, B)):
            self.mem.w32(bp + o, v)
        self.mem.w32(bp + 0x00, bp)
        self.mem.w32(bp + 0x04, 0x1F0000)
        self.T, self.B = T, B
        self.A4 = TEXT + T + B
        sp = 0x1EFFF0
        self.mem.w32(sp + 4, bp)
        self.mem.w32(sp, 0x600)
        self.cpu.w_reg(m.Register.A7, sp)
        self.cpu.w_sr(0x2300)
        self.cpu.w_pc(TEXT)

    def safe(self, fn):
        """a trap's Python: an error stops the run (raised from run_frames), not the emulator"""
        try:
            fn()
        except Exception as e:
            self.error = e
            self.stopped = 'error'
            self.mc.abort_execute()

    # ---- memory helpers
    def rw(self, off): return self.mem.r16s(self.A4 + off)
    def ww(self, off, v): self.mem.w16(self.A4 + off, v & 0xFFFF)
    def args(self): return self.cpu.r_reg(m.Register.A7) + 6
    def ret(self, v): self.cpu.w_reg(m.Register.D0, v & 0xFFFFFFFF)
    def cstr(self, a):
        s = bytearray()
        while self.mem.r8(a): s.append(self.mem.r8(a)); a += 1
        return s.decode('latin1')

    # ---- running
    def run_frames(self, n):
        """n frames of 1/50 s: the program runs, then the vertical blank"""
        for _ in range(n):
            if self.stopped: return
            left = SLICE
            while left > 0 and not self.stopped:
                r = self.mc.execute(left)
                left -= r.cycles
                if self.vsync_wait:
                    self.vsync_wait = False
                    break
                if r.result is not None and r.result.desc == 'abort' and self.cpu.r_pc() == 0x602:
                    self.stopped = 'ended'
            if self.error:
                raise self.error
            self.vbl()

    def vbl(self):
        self.frame += 1
        self.mem.w32(0x466, self.mem.r32(0x466) + 1)                    # _frclock
        self.mem.w32(0x4BA, self.mem.r32(0x4BA) + 4)                    # _hz_200
        if self.pending_pal is not None:
            self.hw_pal = self.pending_pal; self.pending_pal = None
        # the digitised samples (MFP Timer A) aren't played: each is over by the next blank, the
        # music driver's "playing" byte (+135h, the driver at -1D20h(A4)) cleared, as $10598 waits for it
        drv = self.mem.r32(self.A4 - 0x1D20) if getattr(self, 'A4', 0) else 0
        if 0 < drv < RAM_KB * 1024 - 0x200:
            self.mem.w8(drv + 0x135, 0)
        if self.mem.r16(0x452) and (self.cpu.r_sr() >> 8) & 7 < 4 and not self.in_vbl():
            self.vbl_list = [self.mem.r32(0x4CE + 4 * k) for k in range(self.mem.r16(0x454))]
            self.vbl_list = [a for a in self.vbl_list if a]
            # the interrupt: its frame on the supervisor stack, then our code
            sp = self.cpu.r_reg(m.Register.A7) - 6
            self.mem.w32(sp + 2, self.cpu.r_pc())
            self.mem.w16(sp, self.cpu.r_sr())
            self.cpu.w_reg(m.Register.A7, sp)
            self.cpu.w_sr((self.cpu.r_sr() & 0xF8FF) | 0x2400)
            self.cpu.w_pc(self.vbl_code)                                # (run in the next frame's time)
            self._vbl_busy = True
        self.record()

    def in_vbl(self):
        return getattr(self, '_vbl_busy', False)

    def vbl_next(self):
        if self.vbl_list:
            self.ret(self.vbl_list.pop(0))
        else:
            self.ret(0); self._vbl_busy = False

    def record(self):
        scr = bytes(self.mem.r_block(self.phys, 32000))
        key = (scr, tuple(self.hw_pal))
        if not self.frames or self.frames[-1][1:] != key:
            self.frames.append((self.frame, scr, tuple(self.hw_pal)))

    # ---- hardware
    def io_write(self, addr, val):
        a = addr & 0xFFFFFF
        if a == 0xFF8800: self.ym_sel = val & 15
        elif a == 0xFF8802: self.ym[self.ym_sel] = val & 255
        elif 0xFF8240 <= a < 0xFF8260:
            if a & 1 == 0: self.hw_pal[(a - 0xFF8240) // 2] = val & 0x777
    def io_read(self, addr):
        a = addr & 0xFFFFFF
        if a == 0xFFFC00: return 1 if getattr(self, 'ikbd', None) else 0     # the keyboard ACIA: a byte waiting
        if a == 0xFFFC02: return self.ikbd.pop(0) if getattr(self, 'ikbd', None) else 0
        if a == 0xFF8800: return self.ym[self.ym_sel]
        if a == 0xFF820A: return 0x02                                   # 50 Hz
        if 0xFF8240 <= a < 0xFF8260: return self.hw_pal[(a - 0xFF8240) // 2]
        return 0

    # ---- TOS
    def gemdos(self):
        sp = self.args(); fn = self.mem.r16(sp)
        if getattr(self, 'log', False):
            print('GEMDOS %02X at frame %d:' % (fn, self.frame), [hex(self.mem.r16(sp + 2 * k)) for k in range(1, 6)])
        if fn == 0x4A: return self.ret(0)                               # Mshrink
        if fn in (0x02, 0x09): return self.ret(0)                       # Cconout, Cconws
        if fn == 0x19: return self.ret(0)                               # Dgetdrv
        if fn == 0x0E: return self.ret(3)                               # Dsetdrv
        if fn == 0x3B:                                                  # Dsetpath
            p = self.cstr(self.mem.r32(sp + 2)).upper().replace('\\', '/').strip('/')
            self.cwd = '' if p in ('', '.') else p + '/'
            return self.ret(0)
        if fn == 0x3D:                                                  # Fopen
            name = self.cstr(self.mem.r32(sp + 2)).upper().replace('\\', '/')
            name = name.split(':')[-1].lstrip('/')
            for cand in (self.cwd + name, name):
                if cand in self.files:
                    h = self.next_handle; self.next_handle += 1
                    self.handles[h] = [self.files[cand], 0]
                    return self.ret(h)
            return self.ret(-33)
        if fn == 0x3F:                                                  # Fread(h, n, buf)
            h, n, buf = self.mem.r16(sp + 2), self.mem.r32(sp + 4), self.mem.r32(sp + 8)
            d, p = self.handles[h]
            chunk = d[p:p + n]
            self.mem.w_block(buf, chunk); self.handles[h][1] += len(chunk)
            return self.ret(len(chunk))
        if fn == 0x3E: self.handles.pop(self.mem.r16(sp + 2), None); return self.ret(0)
        if fn == 0x42:                                                  # Fseek(off, h, mode)
            off, h, mode = self.mem.r32s(sp + 2), self.mem.r16(sp + 6), self.mem.r16(sp + 8)
            d, p = self.handles[h]
            p = off if mode == 0 else p + off if mode == 1 else len(d) + off
            self.handles[h][1] = p
            return self.ret(p)
        if fn == 0x48:                                                  # Malloc
            n = self.mem.r32s(sp + 2)
            if n == -1: return self.ret(0x3F0000 - 0x8000 - self.heap)
            a = self.heap; self.heap += (n + 15) & ~15
            assert self.heap < SCREEN0 - 0x10000, 'out of memory'
            return self.ret(a)
        if fn == 0x49: return self.ret(0)                               # Mfree
        if fn == 0x4B:                                                  # Pexec: the protection's "A:P"
            self.mem.w32(0x43A, ST_KEY)
            return self.ret(0)
        if fn == 0x2F: return self.ret(0x800)                           # Fgetdta
        if fn == 0x4E:                                                  # Fsfirst: the file's size into the DTA
            name = self.cstr(self.mem.r32(sp + 2)).upper().replace('\\', '/').split(':')[-1].lstrip('/')
            for cand in (self.cwd + name, name):
                if cand in self.files:
                    self.mem.w8(0x800 + 21, 0)
                    self.mem.w32(0x800 + 26, len(self.files[cand]))
                    self.mem.w_block(0x800 + 30, cand.split('/')[-1].encode() + b'\0')
                    return self.ret(0)
            return self.ret(-33)
        if fn == 0x4C or fn == 0x00:                                    # Pterm
            self.stopped = 'Pterm'; self.mc.abort_execute(); return
        raise AssertionError('GEMDOS %02X at %X' % (fn, self.cpu.r_pc()))

    def bios(self):
        sp = self.args(); fn = self.mem.r16(sp)
        raise AssertionError('BIOS %d' % fn)

    def xbios(self):
        sp = self.args(); fn = self.mem.r16(sp)
        if fn == 0: return self.ret(0)                                  # Initmous (the program's own handler instead)
        if fn in (2, 3): return self.ret(self.phys)                     # Physbase, Logbase
        if fn == 4: return self.ret(0)                                  # Getrez: low
        if fn == 5:                                                     # Setscreen
            phys = self.mem.r32(sp + 6)
            if phys != 0xFFFFFFFF: self.phys = phys
            return self.ret(0)
        if fn == 6:
            p = self.mem.r32(sp + 2)
            self.pending_pal = [self.mem.r16(p + 2 * k) & 0x777 for k in range(16)]
            return self.ret(0)
        if fn == 7:
            n, c = self.mem.r16(sp + 2) & 15, self.mem.r16s(sp + 4)
            old = self.hw_pal[n]
            if c >= 0: self.hw_pal[n] = c & 0x777
            return self.ret(old)
        if fn == 17:                                                    # Random: TOS's
            self.randoms = getattr(self, 'randoms', 0) + 1
            self.seed = (self.seed * 3141592621 + 1) & 0xFFFFFFFF
            return self.ret((self.seed >> 8) & 0xFFFFFF)
        if fn == 37:                                                    # Vsync
            self.vsync_wait = True; self.mc.abort_execute(); return self.ret(0)
        if fn == 34: return self.ret(self.kbdvecs)                      # Kbdvbase
        if fn == 25: return self.ret(0)                                 # Ikbdws
        if fn == 38:                                                    # Supexec: the trap returns into the routine
            self.mem.w32(0x6F0, self.mem.r32(sp + 2))                   # (the trampoline at 680h: its return
            self.mem.w32(0x6F4, self.mem.r32(sp - 4))                   #  the trap's own return address)
            self.mem.w32(sp - 4, 0x680)
            return self.ret(0)
        raise AssertionError('XBIOS %d at %X' % (fn, self.cpu.r_pc()))

    def aes(self):
        d0 = self.cpu.r_reg(m.Register.D0) & 0xFFFF
        pb = self.cpu.r_reg(m.Register.D1)
        if d0 == 0xC8:                                                  # AES: control, global, intin, intout, ...
            control = self.mem.r32(pb); intout = self.mem.r32(pb + 12)
            op = self.mem.r16(control)
            self.mem.w16(intout, 1 if op != 10 else 0)
            if op == 77:                                                # graf_handle: handle, char sizes
                for k, v in enumerate((1, 8, 8, 16, 16)): self.mem.w16(intout + 2 * k, v)
        return

    def line_a(self, k):
        if k == 0:                                                      # init: the variables
            self.cpu.w_reg(m.Register.D0, self.linea_vars); self.cpu.w_reg(m.Register.A0, self.linea_vars)
        elif k in (9, 10):                                              # show / hide the mouse (GEM's)
            pass
        elif k == 12 and self.sprite_saved:                             # undraw sprite
            for a, v in self.sprite_saved: self.mem.w16(a, v)
            self.sprite_saved = None
        elif k == 13:                                                   # draw sprite: D0, D1 at, A0 its definition
            x = self.cpu.r_reg(m.Register.D0) & 0xFFFF; y = self.cpu.r_reg(m.Register.D1) & 0xFFFF
            if x & 0x8000: x -= 0x10000
            if y & 0x8000: y -= 0x10000
            a0 = self.cpu.r_reg(m.Register.A0)
            xh, yh, fmt, bg, fg = (self.mem.r16s(a0 + 2 * i) for i in range(5))
            saved = {}
            for r in range(16):
                mask, data = self.mem.r16(a0 + 10 + 4 * r), self.mem.r16(a0 + 12 + 4 * r)
                yy = y - yh + r
                if not 0 <= yy < 200: continue
                for c in range(16):
                    bit = 0x8000 >> c
                    if not (mask | data) & bit: continue
                    xx = x - xh + c
                    if not 0 <= xx < 320: continue
                    col = fg if data & bit else bg
                    base = self.phys + yy * 160 + (xx >> 4) * 8
                    b = 0x8000 >> (xx & 15)
                    for p in range(4):
                        a = base + 2 * p
                        if a not in saved: saved[a] = self.mem.r16(a)
                        w = self.mem.r16(a)
                        self.mem.w16(a, (w | b) if col >> p & 1 else (w & ~b & 0xFFFF))
            self.sprite_saved = list(saved.items())
        return

    def snapshot_at(self, text_addr):
        """the program's memory (BSS and data) when it first reaches text_addr: self.snap"""
        self.snap = None
        target = TEXT + text_addr

        def hook(pc):
            if pc == target and self.snap is None:
                self.snap = (bytes(self.mem.r_block(self.A4 - self.B, self.B)), self.frame, getattr(self, 'randoms', 0))
        self._keep.append(hook)
        self.cpu.set_pc_changed_callback(self._keep[-1])

    # ---- the mouse: as the program's own packet handler leaves it
    def key(self, *codes):
        """bytes from the keyboard (IKBD), read by the game's own polling ($3B2C, $61CE: 74h the
        mouse's left button as a key, 75h its right)"""
        self.ikbd = getattr(self, 'ikbd', []) + list(codes)

    def set_mouse(self, x=None, y=None, buttons=None):
        if x is not None: self.ww(-0x128A, x)
        if y is not None: self.ww(-0x128C, y)
        if buttons is not None: self.mem.w8(self.A4 - 0x1288, buttons)


def boot_to_choice(files, seed=0x12345678):
    """a headless ST at the choice of character (the opening run through)"""
    st = HeadlessST(files, seed)
    while st.frame < 6000:
        st.run_frames(50)
        if st.rw(-0x1cf6) == 0 and st.frames and st.frames[-1][0] > 4500 and st.frame - st.frames[-1][0] > 50:
            break
    return st


def click(st, x, y, frames=5):
    """the mouse at x, y, its left button down for some frames, then up"""
    st.set_mouse(x, y, 0)
    st.run_frames(3)
    st.set_mouse(buttons=1)
    st.run_frames(frames)
    st.set_mouse(buttons=0)
