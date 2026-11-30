#!/usr/bin/env python3
"""
Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
Nov 2026 using Claude Opus 5.5
"Guided" by Brett Hallen

st68k.py: DOC.TOS's own routines on a 68000 emulator (pip install machine68k:
Musashi), with a small model of the ST's operating system: the reference that
test/pagemodel.py (and so the Next's parchment pages) is checked against.

The program is loaded at BASE and relocated; its start-up's layout made (text,
BSS, data: A4 the data, A5 the jump table); its tables initialised by its own
routine at $7960; the pictures preloaded where its pic_slot ($3CAE) looks for
them (-$1402); its waits made instant (the timing comes from the code and
Hatari's recording, not from here). XBIOS's Physbase, Setscreen, Setpalette,
Setcolor and Vsync are modelled: each Vsync records the screen shown.

Usage: python3 st68k.py [IMAGE.ST]: each page of the opening, drawn by DOC.TOS's
text_page ($132E6), against pagemodel.py's.
"""
import struct
import sys
from pathlib import Path

import machine68k as m
BASE = 0x10000
class ST:
    def __init__(self, tos, nqo_files, pic_names):
        d = tos
        T, D, B = struct.unpack('>III', d[2:14])
        self.T, self.B = T, B
        text, data = d[28:28 + T], d[28 + T:28 + T + D]
        rel = d[28 + T + D + struct.unpack('>I', d[14:18])[0]:]
        img = bytearray(text) + bytearray(B) + bytearray(data)
        off = struct.unpack('>I', rel[:4])[0]
        fix = [off] if off else []
        i = 4
        while off and rel[i]:
            c = rel[i]; i += 1
            if c == 1: off += 254; continue
            off += c; fix.append(off)
        for f in fix:                                   # (all point into the text)
            v = struct.unpack_from('>I', img, f)[0]
            assert v < T
            struct.pack_into('>I', img, f, v + BASE)
        self.A4 = BASE + T + B
        self.mc = m.Machine(m.CPUType.M68000, 4096)
        self.mem, self.cpu = self.mc.mem, self.mc.cpu
        self.mem.w_block(BASE, bytes(img))
        self.frames = []
        self.phys = 0x300000
        self.pal = [0] * 16
        self.stop_trap = self.mc.traps.alloc(lambda op, pc: self.mc.abort_execute())
        self.mem.w16(0x400, 0xA000 | self.stop_trap)
        for vec, fn in ((0x84, self.gemdos), (0xB4, self.bios), (0xB8, self.xbios)):
            t = self.mc.traps.alloc(lambda op, pc, fn=fn: fn())
            stub = 0x500 + vec * 4
            self.mem.w16(stub, 0xA000 | t)
            self.mem.w16(stub + 2, 0x4E73)              # rte
            self.mem.w32(vec, stub)
        self.cpu.w_sr(0x2700)
        self.call(0x7960)                               # its tables
        heap = 0x100000
        for n in (0x1352, 0x1356):                      # the text buffer, the file buffer
            self.wl(-n, heap); heap += 0x10000
        for s in range(6):                              # the 6 picture slots: 32768 bytes each
            self.wl(-0x1328 + 6 * s, heap); self.ww(-0x1324 + 6 * s, -1); heap += 0x8100
        for i, name in enumerate(pic_names):            # each picture's file, preloaded (-$1402)
            dat = nqo_files[name]
            self.mem.w_block(heap, dat); self.wl(-0x1402 + 4 * i, heap); heap += (len(dat) + 16) & ~15
        self.ww(-0x1334, len(pic_names))
        for f in (0x4d92, 0x4dce, 0x4d6a, 0x6158, 0x4dee, 0x6170):   # the waits, the mouse's reading: at once
            self.mem.w16(BASE + f, 0x4E75)
    # ---- memory
    def ww(self, off, v): self.mem.w16(self.A4 + off, v & 0xFFFF)
    def wl(self, off, v): self.mem.w32(self.A4 + off, v & 0xFFFFFFFF)
    def rw(self, off): return self.mem.r16s(self.A4 + off)
    def rl(self, off): return self.mem.r32(self.A4 + off)
    # ---- calls
    def call(self, addr, *args):
        sp = 0xF0000
        for a in reversed(args):
            sp -= 2; self.mem.w16(sp, a & 0xFFFF)
        sp -= 4; self.mem.w32(sp, 0x400)
        self.cpu.w_reg(m.Register.A7, sp)
        self.cpu.w_reg(m.Register.A4, self.A4)
        self.cpu.w_reg(m.Register.A5, BASE)
        self.cpu.w_pc(BASE + addr)
        r = self.mc.execute(200_000_000)
        assert r.result.desc == 'abort', (r, hex(self.cpu.r_pc()))
        return self.cpu.r_reg(m.Register.D0)
    def args(self):
        sp = self.cpu.r_reg(m.Register.A7) + 6          # (above the trap's frame: supervisor mode)
        return sp
    def ret(self, v): self.cpu.w_reg(m.Register.D0, v & 0xFFFFFFFF)
    # ---- the operating system
    def gemdos(self):
        sp = self.args(); fn = self.mem.r16(sp)
        if fn == 0x3B: return self.ret(0)                # Dsetpath
        raise AssertionError('GEMDOS %x' % fn)
    def bios(self):
        sp = self.args(); fn = self.mem.r16(sp)
        raise AssertionError('BIOS %x' % fn)
    def xbios(self):
        sp = self.args(); fn = self.mem.r16(sp)
        if fn in (2, 3): return self.ret(self.phys)      # Physbase, Logbase
        if fn == 5:                                      # Setscreen(log, phys, res)
            phys = self.mem.r32(sp + 6)
            if phys != 0xFFFFFFFF: self.phys = phys
            return self.ret(0)
        if fn == 6:                                      # Setpalette: at the next blank, the screen shown then
            p = self.mem.r32(sp + 2)
            self.pal = [self.mem.r16(p + 2 * k) & 0x777 for k in range(16)]
            return self.ret(0)
        if fn == 7:                                      # Setcolor(n, c)
            n, c = self.mem.r16(sp + 2), self.mem.r16s(sp + 4)
            old = self.pal[n & 15]
            if c >= 0: self.pal[n & 15] = c & 0x777
            return self.ret(old)
        if fn == 37:                                     # Vsync: a frame
            self.frames.append((self.phys, bytes(self.mem.r_block(self.phys, 32000)), list(self.pal)))
            return self.ret(0)
        raise AssertionError('XBIOS %d' % fn)
    def screen(self, addr=None):
        a = self.phys if addr is None else addr
        return bytes(self.mem.r_block(a, 32000)), list(self.pal)


def main():
    here = Path(__file__).resolve().parent
    sys.path.insert(0, str(here.parent / "tools"))
    sys.path.insert(0, str(here))
    import convert
    import pagemodel
    image = sys.argv[1] if len(sys.argv) > 1 else str(here.parent.parent.parent / "Original_Atari" / "Disk_Images" / "Defender_of_the_Crown.st")
    files = convert.game_files(image)
    names = convert.PICTURES
    st = ST(files["DOC.TOS"], {n: files[f"PICS/{n}.NQO"] for n in names}, names)
    G = pagemodel.Game(files)
    pages = [(8, [0x1ECE, 0x1EFE, 0x1F2E], 0), (14, [0x1F50, 0x1F86], 0), (14, [0x1FB4, 0x1FE2], 0),
             (14, [0x2038, 0x20A6], 0), (14, [0x20D6, 0x2106, 0x2140], 0), (14, [0x2152, 0x2188], 0),
             (14, [0x21C2, 0x21F8], 0), (14, [0x2220, 0x225A, 0x2296, 0x22CE, 0x2308], 0),
             (14, [0x233C, 0x2374, 0x23B0], 0), (13, [0x23D2, 0x2432, 0x24AE], 0),
             (13, [0x2534, 0x2598, 0x2600, 0x2634], 0)]
    pages += [(42, ["Welcome, Sir %s!" % n], 1) for n in
              ("Wilfred of Ivanhoe", "Geoffrey Longsword", "Cedric of Rotherwood", "Wolfric the Wild")]
    for k, (pic, parts, ptype) in enumerate(pages):
        txt = b"".join(G.cstr(p) if isinstance(p, int) else p.encode() for p in parts)
        slot = st.call(0x3CAE, pic)
        st.call(0x420E, slot)
        buf = st.rl(-0x1352)
        for i, ch in enumerate(txt + b"\0"):
            st.mem.w8(buf + i, ch)
        st.frames.clear()
        st.call(0x132E6, ptype)
        shown = next((sc, pl) for ph, sc, pl in st.frames if ph != st.rl(-0x1328 + 6 * slot))
        px, pal, n = G.page(pic, txt, ptype)
        ref = convert.st_pixels(shown[0])
        bad = sum(1 for i in range(64000) if px[i] != ref[i])
        ok = bad == 0 and shown[1] == [c & 0x777 for c in pal]
        print(f"page {k + 1:2} (picture {pic:2}, type {ptype}, {n:3} letters): "
              + ("the same" if ok else f"{bad} pixels differ"))
        assert ok
    print("pagemodel.py draws every page as DOC.TOS does")


if __name__ == "__main__":
    main()
