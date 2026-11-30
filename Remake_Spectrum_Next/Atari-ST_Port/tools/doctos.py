#!/usr/bin/env python3
"""
Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
Nov 2026 using Claude Opus 5.5
"Guided" by Brett Hallen

doctos.py: DOC.TOS (the ST's program, Megamax C) for the converter: its text,
its data segment, and its BSS as its own start-up routine ($7960-$A93C) leaves
it, by interpreting that routine's few kinds of instruction (constant stores
and addresses), so no 68000 is needed at build time. At run time the program
moves its data segment up past the BSS, and A4 points at the data: an
offset from A4 is negative in the BSS, positive in the data. Pointers the
routine stores are kept as offsets from A4 (into the data); a code address
(lea d16(a5)) as 4000xxxxh.
"""
import struct

INIT_FROM, INIT_TO = 0x7960, 0xA93C


def split(tos):
    """(text, data, BSS length)"""
    T, D, B = struct.unpack('>III', tos[2:14])
    return tos[28:28 + T], tos[28 + T:28 + T + D], B


def bss_image(tos):
    """the BSS (A4 - B up to A4) after the start-up routine"""
    text, data, B = split(tos)
    bss = bytearray(B)
    pc, a = INIT_FROM, {}

    def w16(o):
        return struct.unpack_from('>h', text, o)[0]

    def put(off, v, n):
        if off < 0:
            bss[B + off:B + off + n] = (v & (1 << 8 * n) - 1).to_bytes(n, 'big')

    def get_long(off):
        v = bytes(bss[B + off:B + off + 4]) if off < 0 else data[off:off + 4]
        return struct.unpack('>I', v)[0]
    while pc < INIT_TO:
        op = struct.unpack_from('>H', text, pc)[0]
        if op == 0x32FC:                                  # move.w #imm, (a1)+
            put(a[1], w16(pc + 2), 2); a[1] += 2; pc += 4
        elif op == 0x22FC:                                # move.l #imm, (a1)+
            put(a[1], struct.unpack_from('>I', text, pc + 2)[0], 4); a[1] += 4; pc += 6
        elif op == 0x397C:                                # move.w #imm, d16(a4)
            put(w16(pc + 4), w16(pc + 2), 2); pc += 6
        elif op == 0x297C:                                # move.l #imm, d16(a4)
            put(w16(pc + 6), struct.unpack_from('>I', text, pc + 2)[0], 4); pc += 8
        elif op in (0x43EC, 0x41EC):                      # lea d16(a4), a1 / a0
            a[1 if op == 0x43EC else 0] = w16(pc + 2); pc += 4
        elif op == 0x41ED:                                # lea d16(a5), a0: a code address
            a[0] = 0x40000000 | (w16(pc + 2) & 0xFFFF); pc += 4
        elif op == 0x22C8:                                # move.l a0, (a1)+
            put(a[1], a[0] & 0xFFFFFFFF, 4); a[1] += 4; pc += 2
        elif op == 0x22EC:                                # move.l d16(a4), (a1)+
            put(a[1], get_long(w16(pc + 2)), 4); a[1] += 4; pc += 4
        elif op == 0x296C:                                # move.l d16(a4), d16(a4)
            put(w16(pc + 4), get_long(w16(pc + 2)), 4); pc += 6
        elif op == 0xD2FC:                                # adda.w #imm, a1
            a[1] += w16(pc + 2); pc += 4
        else:
            raise ValueError('DOC.TOS start-up: instruction %04X at %X not expected' % (op, pc))
    return bytes(bss)
