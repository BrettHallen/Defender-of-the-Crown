#!/usr/bin/env python3
"""
amiga_disasm.py - load an AmigaDOS executable (hunk file) and disassemble it

Written for the Amiga Defender of the Crown program ("Defender" on disk 1),
which was built with Manx Aztec C:

  - three hunks: 0 code ($11618 bytes, 345 relocations), 1 data ($1C04 bytes,
    344 relocations), 2 BSS
  - the start-up code ($FE4A) points A4 at the data hunk + $7FFE, and all
    globals, strings and library calls go through A4: jsr -$7F16(a4) jumps
    into a table of "jmp $xxxxxxxx.l" at the start of the data hunk (here to
    GetScene, $611E), pea -$75E2(a4) pushes the string "Defender1:love.scene"
  - A5 is the C frame pointer (link/unlk a5)

The hunks are relocated to fixed addresses (code at 0, data at $20000, BSS at
$30000) so the listing's addresses are code offsets, and each line that uses
A4 gets a comment: the jump-table entry's target, or the string or the data
address it means.

Usage:
  python3 amiga_disasm.py Defender Defender.s [image.bin]
    writes the annotated listing (and, if asked, the relocated memory image)

Needs Python 3 and the capstone disassembler (pip install capstone).
"""
import re
import struct
import sys

HUNK_CODE, HUNK_DATA, HUNK_BSS, HUNK_RELOC32, HUNK_SYMBOL, HUNK_DEBUG, HUNK_END, HUNK_HEADER = \
    0x3E9, 0x3EA, 0x3EB, 0x3EC, 0x3F0, 0x3F1, 0x3F2, 0x3F3
BASES = [0x00000, 0x20000, 0x30000, 0x38000]


def load_hunks(d):
    """[(type, bytes, [(target hunk, [offsets])])]"""
    p = 0

    def L():
        nonlocal p
        v = struct.unpack_from(">I", d, p)[0]
        p += 4
        return v

    if L() != HUNK_HEADER:
        raise SystemExit("not an AmigaDOS executable")
    while L():                                   # resident library names
        pass
    L()
    first, last = L(), L()
    sizes = [L() & 0x3FFFFFFF for _ in range(last - first + 1)]
    hunks = []
    while p < len(d):
        t = L() & 0x3FFFFFFF
        if t in (HUNK_CODE, HUNK_DATA):
            n = L()
            hunks.append([t, bytearray(d[p:p + n * 4]), []])
            p += n * 4
        elif t == HUNK_BSS:
            n = L()
            hunks.append([t, bytearray(max(n, sizes[len(hunks)]) * 4), []])
        elif t == HUNK_RELOC32:
            while True:
                n = L()
                if not n:
                    break
                h = L()
                hunks[-1][2].append((h, [L() for _ in range(n)]))
        elif t == HUNK_SYMBOL:
            while True:
                n = L()
                if not n:
                    break
                p += n * 4 + 4
        elif t == HUNK_DEBUG:
            p += L() * 4
        elif t == HUNK_END:
            pass
        else:
            raise SystemExit(f"unknown hunk type {t:X} at {p - 4}")
    # a code/data hunk can be shorter in the file than its memory size
    for i, h in enumerate(hunks):
        if len(h[1]) < sizes[i] * 4:
            h[1] += bytes(sizes[i] * 4 - len(h[1]))
    return hunks


def relocate(hunks):
    mem = bytearray(BASES[-1] + 0x8000)
    for i, (t, data, _) in enumerate(hunks):
        mem[BASES[i]:BASES[i] + len(data)] = data
    for i, (t, data, rel) in enumerate(hunks):
        for h, offs in rel:
            for o in offs:
                a = BASES[i] + o
                struct.pack_into(">I", mem, a, struct.unpack_from(">I", mem, a)[0] + BASES[h])
    return mem


def c_string(mem, a):
    if not (0x20000 <= a < 0x30000):
        return None
    e = mem.find(b"\0", a, a + 200)
    s = mem[a:e]
    if e < 0 or len(s) < 3 or any(c < 32 and c not in (9, 10) or c > 126 for c in s):
        return None
    return s.decode("latin1").replace("\n", "\\n")


def main():
    if len(sys.argv) not in (3, 4):
        raise SystemExit(__doc__)
    import capstone
    hunks = load_hunks(open(sys.argv[1], "rb").read())
    mem = relocate(hunks)
    if len(sys.argv) == 4:
        open(sys.argv[3], "wb").write(mem)
    a4 = BASES[1] + 0x7FFE
    md = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    md.skipdata = True
    code = hunks[0][1]
    with open(sys.argv[2], "w") as out:
        out.write(f"; {sys.argv[1]}: code hunk at $0 ({len(code)} bytes), data hunk at $20000 "
                  f"({len(hunks[1][1])} bytes), BSS at $30000; A4 = ${a4:X}\n")
        for ins in md.disasm(bytes(code), 0):
            line = f"{ins.address:05x}: {ins.bytes.hex():24s} {ins.mnemonic} {ins.op_str}".rstrip()
            note = ""
            m = re.search(r"(-?)\$([0-9a-f]+)\(a4\)", ins.op_str)
            if m:
                a = a4 + (-1 if m.group(1) else 1) * int(m.group(2), 16)
                if ins.mnemonic in ("jsr", "jmp") and mem[a:a + 2] == b"\x4e\xf9":
                    note = f"-> ${struct.unpack_from('>I', mem, a + 2)[0]:x}"
                else:
                    s = c_string(mem, a)
                    note = f'"{s}"' if s and ins.mnemonic.startswith(("pea", "lea")) else f"${a:x}"
            m = re.search(r"pea\.l \$([0-9a-f]+)\(pc\)", line)
            if m:                                   # a string kept in the code hunk
                a = int(m.group(1), 16)
                t = mem[a:mem.find(b"\0", a)]
                if 3 <= len(t) < 80 and all(32 <= c < 127 for c in t):
                    note = f'"{t.decode()}"'
            out.write(line + (f"   ; {note}" if note else "") + "\n")


if __name__ == "__main__":
    main()
