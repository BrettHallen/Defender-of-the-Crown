#!/usr/bin/env python3
"""
Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
Nov 2026 using Claude Opus 5.5
"Guided" by Brett Hallen

ym_ref.py: the reference for the music: the Atari ST's own driver (MUSIC.DAT
decrypted, tools/convert.py: build/music_driver.bin) run on a 68000 emulator
(pip install machine68k: Musashi), its sound chip's ports ($FF8800, $FF8802)
and the video's sync mode ($FF820A: 50 Hz) modelled. start(n) calls its
$0AC6 with D0 = n, frame() its vertical-blank routine ($0BB6); regs() is its
own copy of the YM's registers 0-10 ($0FD0), as ym.asm keeps them. The ST is
at 50 Hz (the sync mode's bit 1 set), as a European ST: the driver runs every
frame.
"""
import machine68k as m

BASE = 0x10000                       # where the driver sits (its code is position-independent)
RET = 0x400                          # a trap that ends each call


class Driver:
    def __init__(self, blob):
        self.mc = m.Machine(m.CPUType.M68000, 1024)
        self.mem, self.cpu = self.mc.mem, self.mc.cpu
        self.mem.w_block(BASE, blob[:0xCD00].ljust(0xCD00, b"\0"))
        self.ym, self.sel = [0] * 16, 0

        def w(addr, val):
            a = addr & 0xFFFFFF
            if a == 0xFF8800:
                self.sel = val & 15
            elif a == 0xFF8802:
                self.ym[self.sel] = val & 255

        def r(addr):
            a = addr & 0xFFFFFF
            if a == 0xFF8800:
                return self.ym[self.sel]
            return 0x02 if a == 0xFF820A else 0     # ($FF820A: 50 Hz)
        for wd in (0, 1, 2):
            self.mem.set_special_range_write_func(0xFF0000, wd, w)
            self.mem.set_special_range_read_func(0xFF0000, wd, r)
        trap = self.mc.traps.alloc(lambda op, pc: self.mc.abort_execute())
        self.mem.w16(RET, 0xA000 | trap)

    def _call(self, off, d0=0):
        self.cpu.w_reg(m.Register.D0, d0)
        self.cpu.w_sp(0xF000 - 4)
        self.mem.w32(0xF000 - 4, RET)
        self.cpu.w_pc(BASE + off)
        r = self.mc.execute(2_000_000)
        assert r.result.desc == "abort", r

    def start(self, n):
        self._call(0x0AC6, n)

    def frame(self):
        self._call(0x0BB6)

    def stop(self):
        self._call(0x0CC0)

    def playing(self):
        return self.mem.r8(BASE + 0x117A) != 0

    def regs(self):
        return bytes(self.mem.r8(BASE + 0x0FD0 + i) for i in range(11))
