#!/usr/bin/env python3
"""
Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
Nov 2026 using Claude Opus 5.5
"Guided" by Brett Hallen

pagemodel.py: the parchment pages, as DOC.TOS draws them (text_page $132E6,
its layout $13580, its letters $5234 and its stencil copy $4A84), in Python:
what the Next must show for each. Checked against DOC.TOS's own code, run on
a 68000 emulator (test/st68k.py: python3 test/st68k.py checks it), pixel for
pixel, on every page of the opening.
"""
import struct
import convert, doctos


class Game:
    def __init__(self, files):
        tos = files['DOC.TOS']
        text, self.data, self.B = doctos.split(tos)
        self.bss = doctos.bss_image(tos)
        self.files = files

    def w(self, off):                     # a word at A4 + off (BSS below, data above)
        if off < 0:
            return struct.unpack_from('>h', self.bss, self.B + off)[0]
        return struct.unpack_from('>h', self.data, off)[0]

    def cstr(self, off):
        e = self.data.index(b'\0', off)
        return self.data[off:e]

    def pic(self, i):                     # (its pixels, ST palette, flag), by the game's picture number
        name = PIC_ORDER[i]
        mode, flag, pal, scr = convert.unpack_nqo(self.files['PICS/%s.NQO' % name])
        return bytearray(convert.st_pixels(scr)), pal, flag

    def plane_bit(self, scr_px, plane, x, y):      # (for the stencils: from the unpacked indices)
        return (scr_px[y * 320 + x] >> plane) & 1

    def stencil(self, src, sx, sy, w, h, dst, dx, dy, plane, colour):
        """$4A84: plane `plane` of src as a stencil, painted in `colour` on dst"""
        d0 = 319 - dx
        if d0 <= 0:
            return
        if d0 - w < 0:
            w = d0
        count = w if (w + (sx & 15)) & 15 == 0 else w + 1
        for j in range(h + 1):
            for i in range(count):
                if self.plane_bit(src, plane, sx + i, sy + j):
                    x, y = dx + i, dy + j
                    if y < 200 and x < 320:
                        dst[y * 320 + x] = colour

    def width(self, c):                   # $138FC
        if 0x61 <= c <= 0x7A:
            return self.w(-0x11F0 + 2 * c)
        if 0x41 <= c <= 0x5A:
            return self.w(-0x117C + 2 * c)
        return 5

    def layout(self, txt, ptype, dst, colour, dx, dy):
        """$13580: the text centred on the parchment, word-wrapped; -> the characters counted"""
        top, wide = (0x47, 0xEF) if ptype in (0, 2) else (0x19, 0x13F)
        maxw = wide - 0x22
        widths, counts = [0], [0]
        line = n = 0
        p = 0
        while p < len(txt):
            c = txt[p]
            cw = self.width(c)
            if c == 10:
                line += 1; widths.append(0); counts.append(0)
            else:
                widths[line] += cw
                if widths[line] >= maxw:
                    while c != 0x20:
                        widths[line] -= self.width(c)
                        counts[line] -= 1
                        p -= 1; n -= 1
                        c = txt[p]
                    line += 1; widths.append(0); counts.append(0)
            counts[line] += 1
            p += 1; n += 1
        nlines = line + 1
        top -= nlines * 9 // 2
        if top < 6:
            top = 6
        y = dy + top
        alpha = self.pic(0)[0]
        p = 0
        for L in range(nlines):
            x = dx + (wide - widths[L]) // 2         # (divs: towards 0)
            if wide - widths[L] < 0:
                x = dx - ((widths[L] - wide) // 2)
            for k in range(counts[L]):
                c = txt[p]; p += 1
                if c != 10:
                    self.glyph(alpha, c, colour, dst, x, y)
                x += self.width(c)
            y += 9
        return n

    def glyph(self, alpha, c, colour, dst, x, y):   # $5234
        if colour >= 16:
            colour -= 16; c += 10
        self.stencil(alpha, (c % 32) * 8, (c // 32) * 8, 7, 7, dst, x, y, 3, colour)

    def page(self, picnum, txt, ptype):
        """text_page: the picture with the parchment (page type) and the text; -> (pixels, palette, chars)"""
        px, pal, flag = self.pic(picnum)
        g = [self.w(-0x10C6 + 2 * (ptype * 8 + k)) for k in range(8)]
        rec = -0x49A + 16 * picnum
        c1, c2, c3 = self.w(rec + 4) % 16, self.w(rec + 6), self.w(rec + 8)
        parch = self.pic(1)[0]
        for plane, col in ((0, c1), (1, c3), (2, c2)):
            self.stencil(parch, g[0], g[1], g[2], g[3], px, g[4], g[5], plane, col)
        n = self.layout(txt, ptype, px, c1, g[4], g[5])
        return px, pal, n


PIC_ORDER = convert.PICTURES

