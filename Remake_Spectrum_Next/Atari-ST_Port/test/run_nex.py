#!/usr/bin/env python3
"""
Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
Nov 2026 using Claude Opus 5.5
"Guided" by Brett Hallen

run_nex.py: the checks without a Next. Loads DOTC-ATARI.NEX as NextZXOS does
and runs it on a Z80 emulator (pip install z80) at its own speed, with the
IBM PC port's model of the Next around it (the MMU, the NEXTREG instructions,
Layer 2 and its palette, the DMA, the AY, the keyboard, the CTC and IM2, and
esxDOS's file calls on build/sd/DOTC-ATARI). The checks:

  1. the music driver: for each of the eight tunes, one after the other (the
     driver keeps its voices' state from one to the next, as the ST's), the
     Z80 port (src/ym.asm) and the ST's own 68000 driver (test/ym_ref.py) side
     by side, a frame at a time: the YM's registers 0-10 must be the same after
     every frame, and the AY must hold them (the periods scaled for its clock)
  2. the pictures: the program shows each of the 43 (right, 42 times), and
     each must be, pixel for pixel and colour for colour, the ST's own
     (tools/convert.py's unpacking of the .NQO file, as DOC.TOS does it)

Usage: python3 run_nex.py [BUILD-FOLDER]   (needs pip install z80 machine68k)
"""
import struct
import sys
from pathlib import Path

import z80

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "tools"))
sys.path.insert(0, str(HERE))
import convert                                           # noqa: E402
from ym_ref import Driver                                # noqa: E402

ORDER = [5, 2, 0, 1, 3, 4] + list(range(6, 112))
PAGE = 8192
ROM = 0xFF
T_INT = 256 * 64                       # T-states between CTC interrupts (28 MHz / 256 / 64)
CPU_HZ = 28_000_000
T_LINE = CPU_HZ / 50 / 312             # a raster line, 50 Hz
SENTINEL = 0x7FF0                      # a return address for routines called from the test
TOP, W, H = 28, 320, 200
SCREEN_PAGE, BACK_PAGE = 40, 50

# the keyboard: name -> (half-row, bit)
KEYMAP = {"CAPS": (0xFE, 0), "V": (0xFE, 4), "S": (0xFD, 1), "ENTER": (0xBF, 0), "SPACE": (0x7F, 0)}
for i, k in enumerate("12345"):
    KEYMAP[k] = (0xF7, i)
for i, k in enumerate("09876"):
    KEYMAP[k] = (0xEF, i)


def load_map(path):
    labels = {}
    for line in Path(path).read_text().splitlines():
        if ":" in line:
            a, n = line.split(":", 1)
            labels[n.strip().lstrip(".")] = int(a, 16)
    return labels


class Next:
    def __init__(self, nex, labels, sd):
        self.L = labels
        self.sd = Path(sd)
        d = Path(nex).read_bytes()
        assert d[:4] == b"Next" and d[4:8] == b"V1.2", "not a V1.2 .nex"
        sp, pc = struct.unpack_from("<HH", d, 12)
        self.pages = {p: bytearray(PAGE) for p in range(224)}
        o = 512
        for b in ORDER:
            if d[18 + b]:
                self.pages[2 * b][:] = d[o:o + PAGE]
                self.pages[2 * b + 1][:] = d[o + PAGE:o + 2 * PAGE]
                o += 2 * PAGE
        assert o == len(d), "the file's length doesn't match its banks"
        self.m = z80.Z80Machine()
        self.mmu = [ROM, ROM, 10, 11, 4, 5, 0, 1]     # as the .nex loader leaves it
        for s in range(8):
            self._load(s)
        self.m.pc, self.m.sp = pc, sp
        self.reg = {0x05: 0, 0x08: 0, 0x09: 0, 0x11: 0, 0x12: 9, 0x14: 0xE3, 0x43: 0, 0x70: 0}
        self.sel = 0
        self.t = 0                       # T-states since the start
        self.next_int = None             # the CTC's next interrupt (once it is set going)
        self.ctc0_start, self.ctc1, self.ctc1_base = None, [], 0
        self.no_clock = False            # a Next without a real-time clock
        self.ctc = []
        self.ints = 0
        self.l2_on = False
        self.clip, self.clip_i = [0, 255, 0, 191], 0
        self.pal = [0] * 256
        self.pal_i, self.pal_half = 0, None
        self.ay = [0] * 16
        self.ay_sel, self.ay_chip = 0, 0
        self.dma = []
        self.files, self.next_handle, self.calls = {}, 1, 0
        self.port_7ffd = self.port_1ffd = 0
        self.l2_port = 0
        self.border = 0
        self.keys = set()
        self.frames = []                 # (time s, screen RGB bytes)
        self.stop_at = None              # run() returns when the program gets here (stop())
        self.auto_from = None            # from then on (s), Enter after a wait of 1 s for a key (key_wait)
        self.auto_n, self.auto_at = 0, None   # the Enters so far; at = (n, f): f() before the n-th
        self.kw_start = self.kw_last = None
        self.release_at = None
        self.on_break = None
        self.poll_from = None            # from then on (s), Enter after 1 s of reading the keys without one
        self.poll_since = self.poll_last = None
        self.poll_keys = []              # those Enters: these keys first
        self.poll_quick = False
        self.poll_n, self.poll_count = 0, 0   # poll_n: instead, at the poll_n-th poll without one (REF_POLL_N)
        self.marks = []                  # the times of those Enters
        self.joy = 0                     # joystick 1: bit 0 right, 1 left, 2 down, 3 up, 4 fire
        self.pokes = []                  # (s, address, word): written to the data segment then
        self.m.set_input_callback(self.port_in)
        self.m.set_output_callback(self.port_out)
        # breakpoints: every NEXTREG in the program, RST 08h's target, idle, frame_done
        self.nextregs = self._find_nextregs(0xA000, labels["code_end"])
        for a in self.nextregs:
            self.m.set_breakpoint(a)
        for a in (0x0008, labels["idle"], labels["frame_done"], labels["key_none"], SENTINEL):
            self.m.set_breakpoint(a)
        # the Next's own credit card in the opening (ng_credit to ng_credit_end), and the choice of
        # character (ng_choose): their times, to take the card out of the screens compared (shown)
        self.watch = {labels[k]: k for k in ("ng_credit", "ng_credit_end", "ng_choose") if k in labels}
        self.seen = {}
        for a in self.watch:
            self.m.set_breakpoint(a)

    def shown(self):
        """the screens shown, as the reference's: the Next's own credit card left
        out (the remake has none), and the screens after it up to the choice of
        character shown that much sooner (the choice comes when the music ends,
        in both)"""
        if "ng_credit_end" not in self.seen:
            return self.frames
        t1, t2 = self.seen["ng_credit"], self.seen["ng_credit_end"]
        t3 = self.seen.get("ng_choose", float("inf"))
        out = []
        for t, s in self.frames:
            if t1 < t <= t2:
                continue
            out.append((t - (t2 - t1) if t2 < t < t3 else t, s))
        return out

    def key_polled(self):
        """no key (bios_key): Enter after 1 s of polls less than 0.1 s apart, from poll_from on
        (poll_n: polls a frame apart, 30 ms to 0.25 s, at the poll_n-th of such a run since the last given,
        as REF_POLL_N)"""
        t = self.t / CPU_HZ
        while self.pokes and t >= self.pokes[0][0]:
            _, a, w = self.pokes.pop(0)
            self.ds_poke(a, w)
        if self.poll_from is None:
            return
        held = self.release_at is not None   # (a key given still held: these reads count, but give none)
        paced = self.poll_n and self.poll_last is not None and t - self.poll_last >= 0.03
        if not paced and self.poll_quick or self.poll_last is not None and t - self.poll_last > 0.25:
            self.poll_count = 0          # (a run of polls a frame apart, each frame's flush aside: from its first)
        self.poll_quick = not paced
        if self.poll_last is None or t - self.poll_last > 0.1 or paced:
            self.poll_since = t
        self.poll_last = t
        if paced and t >= self.poll_from:
            self.poll_count += 1
        if held:
            return
        if t >= self.poll_from and self.poll_n and self.poll_count >= self.poll_n:
            self.poll_count = 0      # (as the reference: this read gets it)
            key = self.poll_keys.pop(0) if self.poll_keys else "ENTER"
            self.poll_since = t
            self.marks.append(t)
            return SCAN[key]
        if t >= self.poll_from and t - self.poll_since >= 1.0:
            self.poll_count = 0
            key = self.poll_keys.pop(0) if self.poll_keys else "ENTER"
            self.keys, self.release_at = {key}, self.t + int(0.08 * CPU_HZ)
            self.poll_since = t
            self.marks.append(t)

    def ds_poke(self, a, w):
        """a word into the data segment (at 4000h, slots 2-4)"""
        self.m.memory[0x4000 + a] = w & 0xFF
        self.m.memory[0x4001 + a] = w >> 8

    def key_waiting(self):
        """the program waits for a key (wait_key): Enter after 1 s, from auto_from on"""
        t = self.t / CPU_HZ
        if self.kw_last is None or t - self.kw_last > 0.05 or self.release_at is not None:
            self.kw_start = t
        self.kw_last = t
        if self.auto_from is not None and t >= self.auto_from and t - self.kw_start >= 1.0 and self.release_at is None:
            self.auto_n += 1
            if self.auto_at and self.auto_at[0] == self.auto_n:
                self.auto_at[1]()
            self.keys, self.release_at = {"ENTER"}, self.t + int(0.08 * CPU_HZ)
            self.kw_start = None

    def stop(self, addr):
        """run() to return once the program reaches addr"""
        self.stop_at = addr
        self.m.set_breakpoint(addr)

    # ---- memory
    def _load(self, s):
        p = self.mmu[s]
        self.m.memory[s * PAGE:(s + 1) * PAGE] = bytes(PAGE) if p == ROM else bytes(self.pages[p])

    def _save(self, s):
        p = self.mmu[s]
        if p != ROM:
            self.pages[p][:] = bytes(self.m.memory[s * PAGE:(s + 1) * PAGE])

    def remap(self, s, p):
        self._save(s)
        for s2 in range(8):              # (the same page in another slot: as written there, as the Next's one memory)
            if s2 != s and self.mmu[s2] == p:
                self._save(s2)
        self.mmu[s] = p
        self._load(s)

    def page(self, p):
        """page p as it is now (written back from the slot it is in, if any)"""
        for s in range(8):
            if self.mmu[s] == p:
                self._save(s)
        return self.pages[p]

    def _find_nextregs(self, start, end):
        """every ED 91 / ED 92 in the program: a breakpoint on one that is data
        (never run) does no harm, and a real NEXTREG starts with one"""
        mem = bytes(self.m.memory[start:end + 1])
        return {start + i for i in range(len(mem) - 1) if mem[i] == 0xED and mem[i + 1] in (0x91, 0x92)}

    # ---- the Next registers
    def nextreg(self, r, v):
        self.reg[r] = v
        if 0x50 <= r <= 0x57:
            self.remap(r - 0x50, v)
        elif r == 0x1C and v & 1:
            self.clip_i = 0
        elif r == 0x18:
            self.clip[self.clip_i & 3] = v
            self.clip_i += 1
        elif r == 0x40:
            self.pal_i, self.pal_half = v, None
        elif r == 0x44:
            if self.pal_half is None:
                self.pal_half = v
            else:
                if (self.reg[0x43] >> 4) & 7 == 1:   # Layer 2's first palette
                    self.pal[self.pal_i & 255] = (self.pal_half << 1) | (v & 1)
                self.pal_i += 1
                self.pal_half = None
        elif r == 0x69:
            self.l2_on = bool(v & 0x80)

    def port_in(self, port):
        if port == 0x253B:
            if self.sel == 0x1F:
                return int(self.t / T_LINE) % 312 & 0xFF
            if self.sel == 0x1E:
                return (int(self.t / T_LINE) % 312) >> 8
            return self.reg.get(self.sel, 0)
        if port & 0xFF == 0x1F:          # joystick 1 (Mega Drive / Kempston): bits held
            return self.joy
        if port & 0xFF == 0x37:          # joystick 2: none
            return 0
        if port & 0xFF == 0xFE:          # the keyboard: rows by the high byte, 0 = held
            v = 0xFF
            hi = port >> 8
            for k in self.keys:
                row, bit = KEYMAP[k]
                if not hi & (~row & 0xFF):
                    v &= ~(1 << bit)
            return v & 0xFF
        if port == 0x193B:               # CTC 1: 256 less channel 0's periods since it was loaded
            return -((self.t - self.ctc0_start) // T_INT - self.ctc1_base) & 0xFF
        return 0xFF

    def port_out(self, port, v):
        if port == 0x243B:
            self.sel = v
        elif port == 0x253B:
            self.nextreg(self.sel, v)
        elif port == 0x123B:
            if not v & 0x10:
                self.l2_port = v
                self.l2_on = bool(v & 2)
        elif port == 0xFFFD:
            if v & 0x80:
                assert (v & 0x1C) == 0x1C and self.reg[0x08] & 2, "a Turbosound select"
                self.ay_chip = {3: 0, 2: 1, 1: 2}[v & 3]
            else:
                self.ay_sel = v & 0x0F
        elif port == 0xBFFD:
            if self.ay_chip == 0:
                self.ay[self.ay_sel] = v
        elif port == 0x7FFD:
            self.port_7ffd = v
        elif port == 0x1FFD:
            self.port_1ffd = v
        elif port & 0xFF == 0xFE:
            self.border = v & 7
        elif port == 0x193B:             # CTC 1: counting channel 0's periods once its time constant is written
            self.ctc1.append(v)
            if len(self.ctc1) >= 2 and self.ctc1[-2] & 0x04:
                assert self.ctc1[-2:] == [0x45, 0] and self.ctc0_start is not None
                self.ctc1_base = (self.t - self.ctc0_start) // T_INT
        elif port == 0x183B:             # CTC 0: going once its time constant is written
            self.ctc.append(v)
            if len(self.ctc) >= 2 and self.ctc[-2] & 0x04 and self.ctc[-2] & 0x80:
                assert self.ctc[-2:] == [0xA7, 64] and self.reg.get(0xC5) == 1 and self.reg.get(0xC0) == 1
                self.next_int = self.t + T_INT
                self.ctc0_start = self.t
        elif port & 0xFF == 0x6B:        # the zxnDMA: the copy dma_copy programs
            self.dma.append(v)
            if len(self.dma) == 16:      # dma_copy's 16 bytes, the last the enable (87h)
                p = self.dma
                self.dma = []
                assert p[0] == 0x83 and p[1] == 0x7D and p[6:11] == [0x54, 2, 0x50, 2, 0xAD] \
                    and p[13:] == [0x82, 0xCF, 0x87], f"a DMA program not modelled: {p}"
                src, n, dst = p[2] | p[3] << 8, p[4] | p[5] << 8, p[11] | p[12] << 8
                self.m.memory[dst:dst + n] = bytes(self.m.memory[src:src + n])
                self.t += 2 * n

    # ---- esxDOS
    def esxdos(self):
        m = self.m
        ret = m.memory[m.sp] | m.memory[(m.sp + 1) & 0xFFFF] << 8
        m.sp = (m.sp + 2) & 0xFFFF
        code = m.memory[ret]
        m.pc = (ret + 1) & 0xFFFF
        assert self.port_7ffd & 0x10 and self.port_1ffd & 0x04, "esxDOS needs the 48K BASIC ROM paged in"
        assert self.mmu[:5] == [ROM, ROM, 10, 11, 4], f"esxDOS calls with the memory {self.mmu}"
        assert not self.l2_port & 1 and not m.iff1, "Layer 2 writes and interrupts off during file calls"
        self.calls += 1
        fail = True
        if code == 0x9A:                # F_OPEN: A drive, IX name, B mode
            name = bytearray()
            a = m.ix
            while m.memory[a]:
                name.append(m.memory[a])
                a += 1
            path = self.sd / name.decode()
            assert m.a == ord("*") and m.b == 0x01, "open for reading on the current drive"
            if path.is_file():
                self.files[self.next_handle] = [path.read_bytes(), 0]
                m.a = self.next_handle
                self.next_handle += 1
                fail = False
            else:
                m.a = 5
        elif code == 0x9D:              # F_READ: A handle, IX address, BC count
            f = self.files[m.a]
            n = min(m.bc, len(f[0]) - f[1])
            assert m.ix >= 0x4000 and m.ix + n <= 0x10000
            m.memory[m.ix:m.ix + n] = f[0][f[1]:f[1] + n]
            f[1] += n
            m.bc = n
            self.t += n * 20
            fail = False
        elif code == 0x8E:              # M_GETDATE: 1 Jan 2026, 12:00:00 (MS-DOS's way); none with no_clock
            m.bc = ((2026 - 1980) << 9) | (1 << 5) | 1
            m.de = 12 << 11
            fail = self.no_clock
        elif code == 0x9B:              # F_CLOSE
            del self.files[m.a]
            fail = False
        else:
            raise AssertionError(f"esxDOS call {code:02X}h not modelled")
        m.f = (m.f | 1) if fail else (m.f & ~1)

    # ---- running
    def interrupt(self):
        m = self.m
        m.sp = (m.sp - 2) & 0xFFFF
        m.memory[m.sp] = m.pc & 0xFF
        m.memory[(m.sp + 1) & 0xFFFF] = m.pc >> 8
        v = (m.i << 8) | 0x06
        m.pc = m.memory[v] | m.memory[v + 1] << 8
        m.iff1 = m.iff2 = 0
        self.ints += 1

    def ret(self):
        m = self.m
        m.pc = m.memory[m.sp] | m.memory[(m.sp + 1) & 0xFFFF] << 8
        m.sp = (m.sp + 2) & 0xFFFF

    def run(self, seconds=None, until=None):
        """run until the model's clock reaches `seconds`, or until() is true (checked at each stop)"""
        m = self.m
        L = self.L
        end = None if seconds is None else int(seconds * CPU_HZ)
        while True:
            if end is not None and self.t >= end:
                return
            if until and until():
                return
            if self.release_at is not None and self.t >= self.release_at:
                self.keys, self.release_at = set(), None
            if self.next_int is not None and self.t >= self.next_int and m.iff1 and not m.int_disabled:
                # one interrupt, however many periods it waited (interrupts off, the DMA): as the
                # Next's interrupt controller, which holds one; the others are lost (the program
                # counts their periods by CTC channel 1)
                self.next_int += T_INT * ((self.t - self.next_int) // T_INT + 1)
                self.interrupt()
                continue
            assert not (m.iff1 and self.next_int is None), "interrupts on before the CTC is set going"
            budget = max(1, self.next_int - self.t) if m.iff1 and self.next_int is not None else 4096
            m.ticks_to_stop = budget
            ev = m.run()
            self.t += budget - m.ticks_to_stop
            if not ev & 1:                # the budget ran out: an interrupt is due
                continue
            pc = m.pc
            if pc in self.nextregs:
                op = m.memory[pc + 1]
                if op == 0x91:
                    self.nextreg(m.memory[pc + 2], m.memory[pc + 3])
                    m.pc = pc + 4
                    self.t += 20
                else:
                    self.nextreg(m.memory[pc + 2], m.a)
                    m.pc = pc + 3
                    self.t += 17
            elif pc == 0x0008:
                self.esxdos()
            elif pc == L["idle"]:
                self.ret()
                if m.iff1 and self.next_int is not None and self.t < self.next_int:   # nothing to do until the next interrupt
                    self.t = self.next_int
            elif pc == L["frame_done"]:
                self.record()
                self.ret()
            elif pc == L["key_none"]:   # (then as idle: A the key this read gets, 0 none)
                m.a = self.key_polled() or 0
                self.ret()
                if m.iff1 and self.next_int is not None and self.t < self.next_int:
                    self.t = self.next_int
            elif pc == SENTINEL or pc == self.stop_at:
                return
            elif pc in self.watch:
                self.seen.setdefault(self.watch[pc], self.t / CPU_HZ)
                m.step_over_breakpoint()
            elif self.on_break and self.on_break(pc):   # a debugging breakpoint, handled (and stepped over)
                pass
            else:
                raise AssertionError(f"stopped at {pc:04X}")

    def call(self, addr, a=None):
        """a routine, as if called (interrupts off: the music checks)"""
        m = self.m
        if a is not None:
            m.a = a
        m.iff1 = m.iff2 = 0
        m.sp = (m.sp - 2) & 0xFFFF
        m.memory[m.sp] = SENTINEL & 0xFF
        m.memory[(m.sp + 1) & 0xFFFF] = SENTINEL >> 8
        m.pc = addr
        self.run()

    # ---- the screen
    def screen(self):
        """the 320x200 picture Layer 2 shows, as RGB"""
        assert self.l2_on and (self.reg[0x70] >> 4) & 3 == 1 and self.clip == [0, 159, 0, 255], "Layer 2's set-up"
        bank = self.reg[0x12]
        data = b"".join(bytes(self.page(2 * bank + k)) for k in range(10))
        rgb = bytearray(W * H * 3)
        cols = []
        for c in self.pal[:256]:
            r, g, b = c >> 6, (c >> 3) & 7, c & 7
            cols.append(bytes(((r * 255 + 3) // 7, (g * 255 + 3) // 7, (b * 255 + 3) // 7)))
        for x in range(W):
            col = data[x * 256 + TOP:x * 256 + TOP + H]
            for y in range(H):
                o = (y * W + x) * 3
                rgb[o:o + 3] = cols[col[y]]
        return bytes(rgb)

    def data_segment(self):
        """the data segment (pages 12-14) as it is"""
        return b"".join(bytes(self.page(12 + k)) for k in range(3))

    def record(self):
        shot = self.screen()
        if not self.frames or self.frames[-1][1] != shot:
            self.frames.append((self.t / CPU_HZ, shot))




# ------------------------------------------------------------------ the checks

def scaled(p, k):
    return (p * k + 0x4000) >> 15


def music(build, L):
    nx = Next(build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX", L, build / "sd" / "DOTC-ATARI")
    nx.remap(2, 12); nx.remap(3, 13); nx.remap(4, 14)       # (as the program's start leaves them)
    nx.reg[0x08] |= 2                                       # (Turbosound on, as the start sets it)
    ref = Driver((build / "music_driver.bin").read_bytes())
    k = nx.m.memory[L["ym_scale"]] | nx.m.memory[L["ym_scale"] + 1] << 8
    regs_at = L["mus_data"]
    total = 0
    for tune in range(8):
        nx.call(L["ym_start"], a=tune)
        ref.start(tune)
        frames, ended = 0, False
        limit = 6000                          # 2 minutes: every tune ends or has looped by then
        for f in range(limit):
            nx.call(L["ym_frame"])
            ref.frame()
            frames += 1
            mine = bytes(nx.m.memory[regs_at:regs_at + 11])
            theirs = ref.regs()
            assert mine == theirs, f"tune {tune}: the registers differ after frame {f + 1}: {mine.hex()} / {theirs.hex()}"
            playing = nx.m.memory[L["ym_playing"]] != 0
            assert playing == ref.playing(), f"tune {tune}: playing differs after frame {f + 1}"
            if not playing:
                ended = True
                assert nx.ay[0:11] == [0] * 7 + [0x3F, 0, 0, 0] or nx.ay[7] == 0x3F, f"tune {tune}: the AY not silenced"
                break
            for c in range(3):                # the AY: the driver's registers, the periods scaled
                p = theirs[2 * c] | (theirs[2 * c + 1] & 15) << 8
                s = scaled(p, k)
                assert nx.ay[2 * c] == s & 255 and nx.ay[2 * c + 1] == s >> 8, f"tune {tune}: AY period {c}, frame {f + 1}"
            n = min(scaled(theirs[6] & 31, k), 31)
            assert nx.ay[6] == n and nx.ay[7] == theirs[7] & 0x3F, f"tune {tune}: AY noise/mixer, frame {f + 1}"
            assert nx.ay[8:11] == [v & 31 for v in theirs[8:11]], f"tune {tune}: AY volumes, frame {f + 1}"
        total += frames
        print(f"1. tune {tune}: {frames} frames identical ({frames / 50:.1f} s), "
              + ("ended" if ended else "still playing (looped)"))
    print(f"   {total} frames in all, the AY's periods scaled by {k}/32768")


def expected_screen(name, files):
    mode, flag, pal, scr = convert.unpack_nqo(files[f"PICS/{name}.NQO"])
    px = convert.st_pixels(scr)
    cols = [bytes((r * 255 + 3) // 7 for r in convert.st_to_333(c)) for c in pal]
    return b"".join(cols[p] for p in px)


def pictures(build, L, image):
    files = convert.read_disk(image)
    nx = Next(build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX", L, build / "sd" / "DOTC-ATARI")
    nx.run(seconds=1.0)
    for i, name in enumerate(convert.PICTURES):
        assert nx.frames, "nothing shown"
        got = nx.frames[-1][1]
        want = expected_screen(name, files)
        if got != want:
            bad = sum(1 for k in range(0, len(got), 3) if got[k:k + 3] != want[k:k + 3])
            raise AssertionError(f"picture {name}: {bad} pixels differ")
        if i + 1 < len(convert.PICTURES):
            n = len(nx.frames)
            nx.keys, nx.release_at = {"CAPS", "8"}, nx.t + int(0.06 * CPU_HZ)
            nx.run(until=lambda: len(nx.frames) > n or nx.t > (n + 30) * CPU_HZ)
            nx.run(seconds=nx.t / CPU_HZ + 0.1)
    assert nx.border == 0, "a red border: a picture couldn't be read"
    print(f"2. the {len(convert.PICTURES)} pictures: each shown exactly as the ST's (pixels and colours), "
          f"in {nx.t / CPU_HZ:.1f} s; {nx.calls} file calls")


def main():
    build = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "build"
    image = sys.argv[2] if len(sys.argv) > 2 else str(HERE.parent.parent.parent / "Original_Atari" / "Defender_of_the_Crown.st")
    L = load_map(build / "main.map")
    music(build, L)
    pictures(build, L, image)
    print("all checks passed")


if __name__ == "__main__":
    main()
