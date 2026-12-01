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
     by side, a vertical blank (50 a second) at a time: the YM's registers 0-10
     must be the same after every one, and the AY must hold them (the periods
     scaled for its clock)
  2. the pictures: the program shows each of the 43 (right, 42 times), and
     each must be, pixel for pixel and colour for colour, the ST's own
     (tools/convert.py's unpacking of the .NQO file, as DOC.TOS does it)
  3. the opening: every screen, pixel for pixel and colour for colour, the
     ST's (the parchment pages as test/pagemodel.py draws them, which is
     checked against DOC.TOS's own code), each first shown within 0.15 s of
     when the ST shows it at 60 Hz (the time it took to draw it, from Hatari's
     recording of the ST, then its waits at 60 a second, the opening's pages
     at 20 blanks for ten letters), the last page gone as tune 0 ends; then
     Cedric chosen with the pointer, his welcome and Sherwood Forest's two
     pages, and tune 1 stopped after them; and, the button
     pressed during the credits, the choice of character straight after
     (Sherwood left out, as the ST leaves it)
  4. a new game: with each of the four characters (and a seed for TOS's
     random numbers each), the game's tables after its setup ($3228: the
     territories, the lords, the ladies, the armies, the garrisons, the
     lords' hate, the month's turns) must be, byte for byte, those of the
     ST's own program, DOC.TOS, run on the headless ST (test/st_ref.py) with
     the same seed, the same character and the same clicks
  5. the month: Cedric chosen, every screen of his first turn (the map, the
     status panel, the treasure's count, the orders' menu) one of the ST's,
     the menu lit under the pointer (moved there by the PS/2 mouse) and gone
     after End Turn (its button) as the ST's, and the next month begun
  6. Buy Army: a soldier, five (the right button: Space), a knight not
     afforded (nothing bought: the ST shows a page, the Next, as the IBM PC
     version, nothing), the switch to selling, a soldier sold,
     Continue (the turn over): each step's screen, the treasure and the
     home's garrison as the ST's (after Continue, the next month's screen
     waits for the other lords' turns; the headless ST's samples end at once:
     test/st_ref.py)
  7. a castle: 30 crowns and Leicester given to the player (on both), Buy
     Army's Castle, the map's question, his home and another's refused,
     Leicester built: its castle, gold, garrison and the treasure, and the
     screens (but the pages', which their pace shows at other moments), as
     the ST's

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
import pagemodel                                         # noqa: E402
import st_ref                                            # noqa: E402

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
        if "ptr_auto" in labels:         # (the pointer left where it is on a menu, as the ST's)
            self.m.memory[labels["ptr_auto"]] = 0
        self.reg = {0x05: 0, 0x08: 0, 0x09: 0, 0x11: 0, 0x12: 9, 0x14: 0xE3, 0x43: 0, 0x70: 0}
        self.sel = 0
        self.t = 0                       # T-states since the start
        self.next_int = None             # the CTC's next interrupt (once it is set going)
        self.ctc0_start, self.ctc1, self.ctc1_base = None, [], 0
        self.next_int2, self.ctc2_period, self.ctc2_tc = None, None, False  # CTC 2: the sounds' rate
        self.dac = []                    # the DAC's writes (port DFh): (T-state, value)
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
        self.tune_end = None             # when the first tune ended (s)
        self.was_playing = False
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
        self.mouse = [0, 0, 0xFF]        # the PS/2 mouse: its X and Y counts (Y up), its buttons (0: down)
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
        if port in (0xFBDF, 0xFFDF, 0xFADF):         # the mouse (Kempston ports)
            return [self.mouse[0] & 0xFF, self.mouse[1] & 0xFF, self.mouse[2]][(0xFBDF, 0xFFDF, 0xFADF).index(port)]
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
        elif port == 0x1A3B:             # CTC 2: the sounds (timer, its interrupt at its rate)
            if self.ctc2_tc:
                self.ctc2_tc = False
                self.ctc2_period = self.ctc2_pre * (v or 256)
                self.next_int2 = self.t + self.ctc2_period
            elif v & 0x04:
                assert v & 0xC0 == 0x80, "CTC 2: a timer with its interrupt"
                self.ctc2_tc, self.ctc2_pre = True, 256 if v & 0x20 else 16
            elif v & 0x02:
                self.next_int2 = None
        elif port & 0xFF == 0xDF:        # the DAC (Specdrum)
            self.dac.append((self.t, v))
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
    def interrupt(self, vec=0x06):
        m = self.m
        m.sp = (m.sp - 2) & 0xFFFF
        m.memory[m.sp] = m.pc & 0xFF
        m.memory[(m.sp + 1) & 0xFFFF] = m.pc >> 8
        v = (m.i << 8) | vec
        m.pc = m.memory[v] | m.memory[v + 1] << 8
        m.iff1 = m.iff2 = 0
        self.ints += 1
        playing = m.memory[self.L["ym_playing"]] != 0
        if self.was_playing and not playing and self.tune_end is None:
            self.tune_end = self.t / CPU_HZ
        self.was_playing = playing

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
            if self.next_int2 is not None and self.t >= self.next_int2 and m.iff1 and not m.int_disabled:
                p = self.ctc2_period        # CTC 2 (the sounds): its vector, 0Ah
                self.next_int2 += p * ((self.t - self.next_int2) // p + 1)
                self.interrupt(0x0A)
                continue
            assert not (m.iff1 and self.next_int is None), "interrupts on before the CTC is set going"
            budget = max(1, self.next_int - self.t) if m.iff1 and self.next_int is not None else 4096
            if m.iff1 and self.next_int2 is not None:
                budget = max(1, min(budget, self.next_int2 - self.t))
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
                    self.t = self.next_int if self.next_int2 is None else max(self.t, min(self.next_int, self.next_int2))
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
        top = TOP if self.reg.get(0x62, 0) & 0xC0 else (TOP + self.reg.get(0x17, 0)) & 255   # (the scroll, unstretched)
        for x in range(W):
            col = bytes(data[x * 256 + (top + y) % 256] for y in range(H)) if top != TOP else data[x * 256 + TOP:x * 256 + TOP + H]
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
        limit = 6000                          # 2 minutes at 50 Hz: every tune ends or has looped by then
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
        print(f"1. tune {tune}: {frames} blanks identical ({frames / 50:.1f} s), "
              + ("ended" if ended else "still playing (looped)"))
    print(f"   {total} blanks in all, the AY's periods scaled by {k}/32768")


def expected_screen(name, files):
    mode, flag, pal, scr = convert.unpack_nqo(files[f"PICS/{name}.NQO"])
    px = convert.st_pixels(scr)
    cols = [bytes((r * 255 + 3) // 7 for r in convert.st_to_333(c)) for c in pal]
    return b"".join(cols[p] for p in px)


def pictures(build, L, image):
    files = convert.game_files(image)
    nx = Next(build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX", L, build / "sd" / "DOTC-ATARI")
    nx.m.memory[L["start_viewer"]] = 1                     # (straight to the pictures)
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


# Hatari's recording of the ST (EmuTOS, 60 Hz): the seconds the ST took to draw each screen of
# the opening (unpacking a picture, painting a page), which don't depend on the blanks: from the
# screen before, after the code's own waits. The card; the title (after an 80-blank wait); the
# landscape (after the title's 300); the credits and story pages (after the page before went).
DRAW_CARD, DRAW_TITLE, DRAW_SAXLONG = 1.600, 0.400, 0.433
DRAW_PAGES = [0.983, 1.300, 1.317, 1.283, 1.300, 1.250, 1.450, 1.250]
PROGRESS = False                                # (6: each step reported as it passes)
HZ = 60                                         # the game's blanks: an American ST's, as the recording's
OPENING_RATE = 20                               # the opening's pages: blanks per ten letters (the ST's 30)


def opening_times(G):
    """when each screen of the opening comes: the drawing times and the code's waits, at 60 Hz"""
    def blanks(parts):
        txt = b"".join(G.cstr(p) for p in parts)
        return G.page(14, txt, 0)[2] // 10 * OPENING_RATE
    t, out = 0.0, [0.0]
    t += DRAW_CARD; out.append(t)
    t += blanks(CARD) / HZ; out.append(t)
    t += 80 / HZ + DRAW_TITLE; out.append(t)
    t += 300 / HZ + DRAW_SAXLONG; out.append(t)
    for p, d in zip(PAGES, DRAW_PAGES):
        t += d; out.append(t)
        t += blanks(p) / HZ; out.append(t)
    return out


CARD = [0x1ECE, 0x1EFE, 0x1F2E]
PAGES = [[0x1F50, 0x1F86], [0x1FB4, 0x1FE2], [0x2038, 0x20A6], [0x20D6, 0x2106, 0x2140], [0x2152, 0x2188],
         [0x21C2, 0x21F8], [0x2220, 0x225A, 0x2296, 0x22CE, 0x2308], [0x233C, 0x2374, 0x23B0]]
SHERWOOD = [[0x23D2, 0x2432, 0x24AE], [0x2534, 0x2598, 0x2600, 0x2634]]


def rgb(px, pal):
    cols = [bytes((v * 255 + 3) // 7 for v in convert.st_to_333(c)) for c in pal]
    return b"".join(cols[p] for p in px)


def opening_screens(G):
    """the opening's screens (no key pressed), as the ST shows them: (name, RGB)"""
    def plain(n):
        px, pal, flag = G.pic(n)
        return rgb(px, pal)

    def page(n, parts, t=0):
        txt = b"".join(G.cstr(p) if isinstance(p, int) else p for p in parts)
        px, pal, _ = G.page(n, txt, t)
        return rgb(px, pal)
    out = [("BACKGRND", plain(8)), ("the card", page(8, CARD)), ("BACKGRND", plain(8)),
           ("TITLE", plain(32)), ("SAXLONG", plain(14))]
    for k, p in enumerate(PAGES):
        out += [(f"page {k + 1}", page(14, p)), ("SAXLONG", plain(14))]
    return out


def opening(build, L, image):
    files = convert.game_files(image)
    G = pagemodel.Game(files)
    want = opening_screens(G)
    OPENING_TIMES = opening_times(G)
    nex = build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX"
    nx = Next(nex, L, build / "sd" / "DOTC-ATARI")
    nx.run(until=lambda: len(nx.shown()) >= len(want) + 1 or nx.t > 120 * CPU_HZ)
    got = nx.shown()                                # (the Next's own credit page left out)
    t0 = got[0][0]
    worst = 0
    for k, (name, scr) in enumerate(want):
        t, shot = got[k]
        if shot != scr:
            bad = sum(1 for i in range(0, len(scr), 3) if shot[i:i + 3] != scr[i:i + 3])
            raise AssertionError(f"3. the opening: {name} (screen {k + 1}): {bad} pixels differ")
        off = (t - t0) - OPENING_TIMES[k]
        worst = max(worst, abs(off))
        assert abs(off) <= 0.15, f"3. the opening: {name} shown at {t - t0:.2f} s, the ST's at {OPENING_TIMES[k]:.2f} s"
    t_end = got[len(want) - 1][0] - t0              # the last page gone: tune 0 ends with it
    assert nx.tune_end is not None, "3. the opening: tune 0 didn't end"
    nx.tune_end -= t0
    assert abs(t_end - nx.tune_end) <= 1.0, f"3. the opening's last page went at {t_end:.2f} s, its tune ended at {nx.tune_end:.2f} s"
    names = got[len(want)][1]                       # then NAMES, faded in
    assert names == rgb(*G.pic(42)[:2]), "3. the opening: the choice of character's screen"
    print(f"3. the opening: {len(want)} screens, each as the ST's, each within {worst:.2f} s of its times "
          f"(the ST's at 60 Hz, the pages at {OPENING_RATE} blanks for ten letters); the last page gone at "
          f"{t_end:.2f} s, tune 0 ended at {nx.tune_end:.2f} s; then the choice of character")
    # the pointer: moved right for a second, then still for two; drawn again only when it moves,
    # and only while the raster is below the picture and Layer 2 (lines 228-275)
    lines = []

    def at_pointer(pc):
        if pc != L["pointer_off"]:
            return False
        lines.append(int(nx.t / T_LINE) % 312)
        nx.m.step_over_breakpoint()
        return True
    nx.on_break = at_pointer
    nx.m.set_breakpoint(L["pointer_off"])
    nx.run(seconds=nx.t / CPU_HZ + 0.3)
    x0 = nx.m.memory[L["ptr_x"]] | nx.m.memory[L["ptr_x"] + 1] << 8
    nx.keys, nx.release_at = {"CAPS", "8"}, nx.t + int(1.0 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 1.0)
    moved = len(lines)
    nx.run(seconds=nx.t / CPU_HZ + 2.0)
    x1 = nx.m.memory[L["ptr_x"]] | nx.m.memory[L["ptr_x"] + 1] << 8
    y1 = nx.m.memory[L["ptr_y"]]
    assert x1 > x0, "3. the pointer didn't move"
    assert moved >= 40, f"3. the pointer drawn {moved} times moving for a second"
    assert len(lines) - moved <= 1, f"3. the pointer drawn again {len(lines) - moved} times standing still"
    assert all(228 <= ln < 276 for ln in lines), f"3. the pointer drawn while the display shows it: lines {sorted(set(lines))}"
    scr = nx.screen()
    pdef = (build / "pointer.bin").read_bytes()
    for r in range(16):
        mask, dagger = struct.unpack_from(">HH", pdef, 4 * r)
        for c in range(16):
            x, y = x1 - 1 + c, y1 - 1 + r
            if not (0 <= x < 320 and 0 <= y < 200) or not (mask | dagger) & 0x8000 >> c:
                continue
            want_c = 15 if dagger & 0x8000 >> c else 0
            pal = G.pic(42)[1]
            assert scr[3 * (y * 320 + x):3 * (y * 320 + x) + 3] == rgb([want_c], pal), f"3. the pointer at {x}, {y}"
    nx.m.clear_breakpoint(L["pointer_off"])
    nx.on_break = None
    print(f"   the pointer: moved from x {x0} to {x1}, drawn {moved} times, each on raster lines 228-275 "
          f"(lines {min(lines)}-{max(lines)}); standing still, not drawn again; on the screen as the ST's")
    stops = []                                      # music_stop's calls (Sherwood's tune stopped)

    def at_stop(pc):
        if pc != L["music_stop"]:
            return False
        stops.append(nx.t / CPU_HZ)
        nx.m.step_over_breakpoint()
        return True
    nx.on_break = at_stop
    nx.m.set_breakpoint(L["music_stop"])
    # Cedric (top right): the pointer there, the button
    nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = 240, 0, 50
    n = len(nx.frames)
    nx.run(seconds=nx.t / CPU_HZ + 0.5)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(until=lambda: len(nx.frames) >= n + 8 or nx.t > 200 * CPU_HZ)
    assert nx.m.memory[L["character"]] == 3, "3. Cedric wasn't chosen"
    after = [("the welcome", rgb(*G.page(42, b"Welcome, Sir Cedric of Rotherwood!", 1)[:2])),
             ("NAMES", rgb(*G.pic(42)[:2])), ("NORMLONG", rgb(*G.pic(13)[:2])),
             ("Sherwood 1", rgb(*G.page(13, b"".join(G.cstr(p) for p in SHERWOOD[0]), 0)[:2])),
             ("NORMLONG", rgb(*G.pic(13)[:2])),
             ("Sherwood 2", rgb(*G.page(13, b"".join(G.cstr(p) for p in SHERWOOD[1]), 0)[:2])),
             ("NORMLONG", rgb(*G.pic(13)[:2]))]
    shown = [s for t, s in nx.frames[n:]]
    for k, (name, scr) in enumerate(after):
        if shown[k] != scr:
            bad = sum(1 for i in range(0, len(scr), 3) if shown[k][i:i + 3] != scr[i:i + 3])
            raise AssertionError(f"3. after the choice: {name}: {bad} pixels differ")
    times = [t for t, s in nx.frames[n:n + len(after)]]
    for k, (got_s, st_s) in enumerate(((times[1] - times[0], 1.5), (times[4] - times[3], 17.0), (times[6] - times[5], 18.0))):
        assert abs(got_s - st_s) <= 0.05, f"3. after the choice: shown for {got_s:.2f} s, the ST's {st_s:.2f}"
    # its tune stopped as its last page goes (with this seed a lord then calls a tournament at once,
    # with its own tune, so the stop is looked for, not the silence after it)
    nx.m.clear_breakpoint(L["music_stop"])
    nx.on_break = None
    t_last = nx.frames[n + len(after) - 1][0]
    assert any(t_last - 0.1 <= t <= t_last + 0.1 for t in stops), \
        f"3. Sherwood's tune not stopped as its last page went ({t_last:.2f} s; stops at {[round(t, 2) for t in stops]})"
    print(f"   Cedric chosen: his welcome for {times[1] - times[0]:.2f} s (the ST's 1.50), Sherwood's pages "
          f"for {times[4] - times[3]:.2f} and {times[6] - times[5]:.2f} s (the ST's 17.00 and 18.00): "
          f"{len(after)} screens as the ST's; its tune stopped after")
    # the button during the credits: the rest left out, the choice next, no Sherwood
    nx = Next(nex, L, build / "sd" / "DOTC-ATARI")
    nx.run(seconds=22.0)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(until=lambda: nx.frames[-1][1] == names or nx.t > 40 * CPU_HZ)
    assert nx.frames[-1][1] == names, "3. the button during the credits: no choice of character"
    t_cut = nx.frames[-1][0] - nx.frames[0][0]
    assert nx.m.memory[L["ym_playing"]] == 0, "3. the opening's tune still playing after it was cut short"
    nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = 40, 0, 150
    n = len(nx.frames)
    nx.run(seconds=nx.t / CPU_HZ + 0.5)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 6)
    assert nx.m.memory[L["character"]] == 2, "3. Geoffrey wasn't chosen"
    assert all(s != rgb(*G.pic(13)[:2]) for t, s in nx.frames[n:]), "3. Sherwood shown after the opening was cut short"
    print(f"   the button during the credits: the choice at {t_cut:.1f} s, its tune stopped; Geoffrey chosen, no Sherwood")


# DOC.TOS's tables after a new game's setup: (offset from A4, bytes)
NEW_GAME_TABLES = {"territories": (-0x1CD8, 19 * 46), "lords": (-0x1972, 7 * 40), "ladies": (-0x1532, 4 * 34),
                   "armies": (-0x52 + 10, 60), "garrisons": (-0x110 + 10, 180), "hate": (-0x149A + 14, 6 * 14),
                   "turns": (-0x108C, 16), "lords' numbers": (-0x1D06 + 2, 12), "the player's lord": (-0x1CF6, 2),
                   "-178h": (-0x178, 2), "-1CAh": (-0x1CA, 4), "-1CEEh": (-0x1CEE, 4)}
CHOICES = {1: (60, 50), 2: (60, 150), 3: (240, 50), 4: (240, 150)}      # where each character is clicked


def new_game(build, L, image):
    files = convert.game_files(image)
    nex = build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX"
    for character, seed in ((1, 0x1111), (2, 0x1), (3, 0x12345678), (4, 0x3333)):     # (homes 1, 2, 3, 1)
        x, y = CHOICES[character]
        # the ST: the credits cut short (a click), the choice, the setup
        st = st_ref.HeadlessST(files, seed)
        st.run_frames(1100)
        st_ref.click(st, 160, 100)
        while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
            st.run_frames(20)
        st.snapshot_at(0xD76A)
        st_ref.click(st, x, y)
        st.run_frames(1500)
        assert st.snap, "4. the ST didn't reach the month"
        ref = bytearray(st.snap[0])
        B = st.B
        for name in ("territories", "lords", "ladies"):            # its pointers: as offsets from its A4
            off, n = NEW_GAME_TABLES[name]
            for o in range(B + off, B + off + n - 3, 2):
                v = struct.unpack_from(">I", ref, o)[0]
                if st.A4 - B <= v < st.A4 + 0x4000:
                    struct.pack_into(">I", ref, o, (v - st.A4) & 0xFFFFFFFF)
        # the Next: the same seed, the credits cut short, the same choice
        nx = Next(nex, L, build / "sd" / "DOTC-ATARI")
        for k in range(4):
            nx.m.memory[L["rnd_seed"] + k] = seed >> 8 * k & 255
        nx.run(seconds=22.0)
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
        nx.run(seconds=nx.t / CPU_HZ + 8)
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
        nx.run(seconds=nx.t / CPU_HZ + 0.5)
        nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
        nx.stop(L["month_loop"])
        nx.run(until=lambda: nx.t > 200 * CPU_HZ)
        assert nx.m.pc == L["month_loop"], "4. the Next didn't finish the setup"
        mem = b"".join(bytes(nx.page(12 + k)) for k in range(3))[:B]
        for name, (off, n) in NEW_GAME_TABLES.items():
            a, r = mem[B + off:B + off + n], bytes(ref[B + off:B + off + n])
            if a != r:
                d = next(i for i in range(n) if a[i] != r[i])
                raise AssertionError(f"4. character {character}, seed {seed:08X}: {name} differ at +{d}: "
                                     f"{a[d:d + 8].hex()} / the ST's {r[d:d + 8].hex()}")
        home = int.from_bytes(mem[B - 0x1CF6:B - 0x1CF4], "big")
        print(f"4. character {character}, seed {seed:08X}: home lord {home}, after {st.snap[2]} random numbers: "
              f"the {len(NEW_GAME_TABLES)} tables as the ST's")


def month(build, L, image):
    """5. the month: the player's turn's screen, its orders, End Turn"""
    files = convert.game_files(image)
    seed, (x, y) = 0x12345678, CHOICES[3]
    st = st_ref.HeadlessST(files, seed)                       # the ST: the credits cut short, Cedric
    st.run_frames(1100)
    st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    n0 = len(st.frames)
    st_ref.click(st, x, y)
    st.run_frames(1500)
    st_screens = [rgb(convert.st_pixels(scr), pal) for f, scr, pal in st.frames[n0:]]
    st.set_mouse(40, 0xBC, 0)                                 # the pointer on End Turn: lit
    st.run_frames(20)
    st_lit = rgb(convert.st_pixels(st.frames[-1][1]), st.frames[-1][2])
    st_ref.click(st, 40, 0xBC)                                # chosen: the menu gone
    st.run_frames(10)
    st_gone = [rgb(convert.st_pixels(scr), pal) for f, scr, pal in st.frames[-3:]]
    nex = build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX"
    nx = Next(nex, L, build / "sd" / "DOTC-ATARI")             # the Next: the same
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = seed >> 8 * k & 255
    nx.run(seconds=22.0)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 8)
    nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
    nx.run(seconds=nx.t / CPU_HZ + 0.5)
    n = len(nx.frames)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 12)
    shown = [scr for t, scr in nx.frames[n:]]
    for i, scr in enumerate(shown[2:]):                       # (after the welcome and the choice's screen)
        assert scr in st_screens, f"5. the month's screen {i + 1}: not one of the ST's"
    assert nx.screen() == st_screens[-1], "5. the orders' menu: not the ST's"
    px0 = nx.m.memory[L["ptr_x"]] | nx.m.memory[L["ptr_x"] + 1] << 8      # the mouse to End Turn
    py0 = nx.m.memory[L["ptr_y"]]
    dx, dy = 40 - px0, 0xBC - py0
    for k in range(1, 21):                                   # over 20 blanks (a count wraps at 256)
        nx.mouse[0] = (dx * k) // 20
        nx.mouse[1] = -((dy * k) // 20)                      # (its Y count goes up as it goes away)
        nx.run(seconds=nx.t / CPU_HZ + 0.02)
    nx.run(seconds=nx.t / CPU_HZ + 0.3)
    p = (nx.m.memory[L["ptr_x"]] | nx.m.memory[L["ptr_x"] + 1] << 8, nx.m.memory[L["ptr_y"]])
    assert p == (40, 0xBC), f"5. the mouse moved the pointer to {p}, not (40, 188)"
    assert nx.screen() == st_lit, "5. End Turn lit: not as the ST's"
    nx.mouse[2] = 0xFD                                       # its left button
    nx.run(seconds=nx.t / CPU_HZ + 0.1)
    nx.mouse[2] = 0xFF
    nx.run(seconds=nx.t / CPU_HZ + 0.05)
    assert nx.frames[-1][1] in st_gone, "5. the menu gone: not as the ST's"
    nx.run(seconds=nx.t / CPU_HZ + 6)
    mem = b"".join(bytes(nx.page(12 + k)) for k in range(3))
    B = st.B
    m = int.from_bytes(mem[B - 0x107A:B - 0x1078], "big")
    assert m == 1 and nx.m.memory[L["ym_playing"]] == 0, f"5. End Turn: month {m}"
    print(f"5. the month: the map, the status panel, the treasure counted (each of {len(shown) - 2} screens "
          f"one of the ST's), the orders' menu, End Turn lit under the pointer (moved by the mouse): all as "
          f"the ST's; End Turn (the mouse's button): the next month")


# Buy Army's clicks (x, y, button: 1 the left, 2 the right) and how long after each to look (s):
# the order; a soldier; 5 soldiers; a knight (not enough: on the ST a page, the screen looked at
# once it's gone; the Next, as the IBM PC version, buys nothing and shows nothing); the switch
# to selling; a soldier sold; Continue (the orders again)
BUY_STEPS = [(40, 0xAB, 1, 2.4), (30, 0x9A, 1, 2.4), (30, 0x9A, 2, 2.4), (30, 0xA3, 1, 6.0),
             (30, 0x8D, 1, 2.4), (30, 0x9A, 1, 2.4), (30, 0xBE, 1, 2.4)]


def buy_army_st(image):
    """the ST's side of check 6: each step's screen and (treasure, soldiers, knights, catapults)"""
    files = convert.game_files(image)
    seed, (x, y) = 0x12345678, CHOICES[3]
    st = st_ref.HeadlessST(files, seed)
    st.run_frames(1100)
    st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, x, y)
    st.run_frames(1500)
    v = lambda off: st.mem.r16s(st.A4 + off)
    home = v(-0x1972 + 3 * 40 + 6)
    fields = (-0x1972 + 3 * 40 + 0x14, -0x110 + home * 10 + 4, -0x110 + home * 10 + 6, -0x110 + home * 10 + 8)
    want = []
    for bx, by, bt, wait in BUY_STEPS:
        st.set_mouse(bx, by, 0)
        st.run_frames(10)
        st.set_mouse(buttons=bt)
        st.run_frames(6)
        st.set_mouse(buttons=0)
        st.run_frames(int(wait * 50))
        want.append((rgb(convert.st_pixels(st.frames[-1][1]), st.frames[-1][2]), [v(f) for f in fields]))
    return want, fields, st.B


def buy_army(build, L, image, st_side=None, skip_at=22.0):
    """6. Buy Army: each step's screen and the treasure and the home's garrison, as the ST's"""
    want, fields, B = st_side or buy_army_st(image)
    seed, (x, y) = 0x12345678, CHOICES[3]
    nex = build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX"
    nx = Next(nex, L, build / "sd" / "DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = seed >> 8 * k & 255
    nx.run(seconds=skip_at)                                  # (the button during the credits)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 4)
    nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
    nx.run(seconds=nx.t / CPU_HZ + 0.5)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 4)
    for k, (bx, by, bt, wait) in enumerate(BUY_STEPS):
        nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = bx, 0, by
        nx.run(seconds=nx.t / CPU_HZ + 0.2)
        nx.keys, nx.release_at = ({"ENTER"} if bt == 1 else {"SPACE"}), nx.t + int(0.12 * CPU_HZ)
        nx.run(seconds=nx.t / CPU_HZ + min(wait, 1.0))
        mem = b"".join(bytes(nx.page(12 + p)) for p in range(3))
        got = [int.from_bytes(mem[B + f:B + f + 2], "big", signed=True) for f in fields]
        scr, vals = want[k]
        if (bx, by) == (30, 0xBE):                            # Continue: the garrison (the treasure: the next
            got, vals = got[1:], vals[1:]                     # month's income, once the other lords are done)
        assert got == vals, f"6. Buy Army, step {k + 1}: treasure, soldiers, knights, catapults {got}, the ST's {vals}"
        if (bx, by) == (30, 0xBE):                            # Continue: the turn over, the next month's
            break                                             # (its screen: after the other lords' turns, not yet)
        shown = nx.screen()
        if shown != scr:
            bad = sum(1 for i in range(0, len(scr), 3) if shown[i:i + 3] != scr[i:i + 3])
            raise AssertionError(f"6. Buy Army, step {k + 1}: {bad} pixels differ")
        if PROGRESS:
            print(f"   step {k + 1} as the ST's", flush=True)
    print(f"6. Buy Army: {len(BUY_STEPS)} steps (a soldier, five with the right button, a knight not afforded "
          f"(nothing bought, no page), selling, Continue): every screen, the treasure and the garrison as the ST's "
          f"(after Continue, the turn over: the garrison)")


CASTLE_T = 9                                                  # Leicester: given to the player, no castle


def castle_steps(w):
    """check 7's clicks (x, y, button, look after s; button 0: only look again): Buy Army, Castle,
    then on the map his home (a castle already), another lord's, Leicester (built)"""
    at = lambda t: (w(-0x1CD8 + 46 * t + 0x14) + 2, w(-0x1CD8 + 46 * t + 0x16) + 2)
    (hx, hy), (ox, oy), (tx, ty) = at(8), at(12), at(CASTLE_T)
    return [(40, 0xAB, 1, 2.4), (30, 0xB5, 1, 3.0), (hx, hy, 1, 1.0), (hx, hy, 0, 2.0), (ox, oy, 1, 1.0),
            (ox, oy, 0, 2.0), (tx, ty, 1, 8.0)]


CASTLE_FIELDS = [-0x1972 + 3 * 40 + 0x14, -0x1CD8 + 46 * CASTLE_T + 2, -0x1CD8 + 46 * CASTLE_T + 6,
                 -0x110 + CASTLE_T * 10 + 4, -0x115C]
CASTLE_LOOK = (0, 1, 2, 5, 6)                                  # (the others: a page, up or gone, by its pace)


def castle_st(image):
    """the ST's side of check 7"""
    st = st_ref.HeadlessST(convert.game_files(image), 0x12345678)
    st.run_frames(1100)
    st_ref.click(st, 160, 100)
    while st.frame < 3000 and not (st.frames and st.frame - st.frames[-1][0] > 60):
        st.run_frames(20)
    st_ref.click(st, *CHOICES[3])
    st.run_frames(1500)
    v = lambda off: st.mem.r16s(st.A4 + off)
    st.mem.w16(st.A4 - 0x1972 + 3 * 40 + 0x14, 30)            # 30 crowns, and Leicester his
    st.mem.w16(st.A4 - 0x1CD8 + 46 * CASTLE_T, 3)
    steps, out = castle_steps(v), []
    for x, y, bt, wait in steps:
        if bt:
            st.set_mouse(x, y, 0)
            st.run_frames(10)
            st.set_mouse(buttons=bt)
            st.run_frames(6)
            st.set_mouse(buttons=0)
        st.run_frames(int(wait * 50))
        out.append((rgb(convert.st_pixels(st.frames[-1][1]), st.frames[-1][2]), [v(f) for f in CASTLE_FIELDS]))
    return steps, out


def castle(build, L, image, st_side=None, skip_at=22.0):
    """7. a castle: Buy Army's, the territory chosen on the map, as the ST's"""
    steps, out = st_side or castle_st(image)
    nx = Next(build / "sd" / "DOTC-ATARI" / "DOTC-ATARI.NEX", L, build / "sd" / "DOTC-ATARI")
    for k in range(4):
        nx.m.memory[L["rnd_seed"] + k] = 0x12345678 >> 8 * k & 255
    nx.run(seconds=skip_at)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 4)
    x, y = CHOICES[3]
    nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = x, 0, y
    nx.run(seconds=nx.t / CPU_HZ + 0.5)
    nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.1 * CPU_HZ)
    nx.run(seconds=nx.t / CPU_HZ + 4)
    a4 = L["A4"] if "A4" in L else 0x4000 + 9522
    v = lambda off: int.from_bytes(bytes(nx.m.memory[a4 + off:a4 + off + 2]), "big", signed=True)

    def put(off, val):
        nx.m.memory[a4 + off], nx.m.memory[a4 + off + 1] = val >> 8 & 255, val & 255
    put(-0x1972 + 3 * 40 + 0x14, 30)
    put(-0x1CD8 + 46 * CASTLE_T, 3)
    for k, ((bx, by, bt, wait), (scr, vals)) in enumerate(zip(steps, out)):
        if bt:
            nx.m.memory[L["ptr_x"]], nx.m.memory[L["ptr_x"] + 1], nx.m.memory[L["ptr_y"]] = bx & 255, bx >> 8, by
            nx.run(seconds=nx.t / CPU_HZ + 0.2)
            nx.keys, nx.release_at = {"ENTER"}, nx.t + int(0.12 * CPU_HZ)
        nx.run(seconds=nx.t / CPU_HZ + wait + (0.1 if bt else 0))
        got = [v(f) for f in CASTLE_FIELDS]
        assert got == vals, f"7. a castle, step {k + 1}: treasure, castle, gold, garrison, -115Ch {got}, the ST's {vals}"
        if k in CASTLE_LOOK and nx.screen() != scr:
            bad = sum(1 for i in range(0, len(scr), 3) if nx.screen()[i:i + 3] != scr[i:i + 3])
            raise AssertionError(f"7. a castle, step {k + 1}: {bad} pixels differ")
    print(f"7. a castle: Buy Army's Castle, the map's question, his home and another lord's refused (the ST's "
          f"pages), Leicester built: its castle, gold, garrison and the treasure, and the screens, as the ST's")


def main():
    build = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "build"
    image = sys.argv[2] if len(sys.argv) > 2 else str(HERE.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st")
    L = load_map(build / "main.map")
    music(build, L)
    pictures(build, L, image)
    opening(build, L, image)
    new_game(build, L, image)
    month(build, L, image)
    buy_army(build, L, image)
    castle(build, L, image)
    print("all checks passed")


if __name__ == "__main__":
    main()
