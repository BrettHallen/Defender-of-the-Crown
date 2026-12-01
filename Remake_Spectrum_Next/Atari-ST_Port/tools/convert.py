#!/usr/bin/env python3
"""
Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
Nov 2026 using Claude Opus 5.5
"Guided" by Brett Hallen

convert.py: everything the Next needs, from your own Atari ST disk image
(a raw .ST file), at build time:

  - the disk's files, read from its GEMDOS (FAT12) file system
  - the 43 pictures (PICS/*.NQO), unpacked as DOC.TOS does (its routine at
    text+$4108), into the Next's picture files: DOTC_GFX/<NAME>.PIC, four 8K
    pages of 160 column pairs (4 bits a pixel, the left pixel in the high
    nibble, 200 rows each, 40 pairs to a page), then at 1F40h in the last page
    the 16 colours as the Next's palette wants them (2 bytes each: RRRGGGBB,
    then the low blue bit) and the picture's flag byte at 1F60h
  - MUSIC.DAT decrypted (each longword EORed with the key the protection
    program "P" leaves at $43A) and its music data, for the Z80 driver
    (src/ym.asm): build/music.bin, the driver's offsets $0FD0-$1BF3
  - DOC.TOS's memory (tools/doctos.py): its BSS, as its start-up routine
    fills it, then its data segment (the game's text and tables), as the
    program has them with A4 between the two: build/st_mem.bin, which the
    Next keeps at 4000h (slots 2-4), so that A4 + offset is the ST's own
  - the font (ALPHA's fourth plane, 8x8 a letter, 32 to a row, by ASCII
    code): build/font.bin, 8 bytes a letter, the left pixel in bit 7
  - the parchment (PARCH's first three planes, as DOC.TOS's text_page paints
    them, $132E6 and $4A84): for each page type, a Layer 2 image (a column
    of 256 bytes, 32 to an 8K page) of which layer is on top at each pixel
    (1-3; 0 none): build/parch0.bin (type 0: pages 1-8 of it),
    build/parch1.bin (type 1: pages 0-9) and build/parch2.bin (type 2: pages 0-7); build/st_defs.asm their places

Usage: python3 convert.py IMAGE.ST BUILD-FOLDER
"""
import struct
import stx
import sys
from pathlib import Path

import doctos

PIC_FOLDER = "DOTC_GFX"
MUSIC_KEY = 0x46DE4E55
MUSIC_FROM, MUSIC_TO = 0x0FD0, 0x1BF4    # the driver's data: YM shadow, periods, songs, tables, patterns
W, H = 320, 200


# ------------------------------------------------------------------ the disk

def read_disk(path):
    """the image's files: {'PICS/TITLE.NQO': bytes, ...} (a .ST, a Pasti .STX,
    or a .zip holding either)"""
    img = stx.read_image(path)
    bps = struct.unpack_from("<H", img, 11)[0]
    spc, res, nfat = img[13], struct.unpack_from("<H", img, 14)[0], img[16]
    nroot, spf = struct.unpack_from("<H", img, 17)[0], struct.unpack_from("<H", img, 22)[0]
    root = (res + nfat * spf) * bps
    data = root + nroot * 32
    fat = img[res * bps:(res + spf) * bps]
    csize = spc * bps

    def nxt(c):
        v = fat[c * 3 // 2] | fat[c * 3 // 2 + 1] << 8
        return v >> 4 if c & 1 else v & 0xFFF

    def chain(c, size=None):
        out, seen = [], set()
        while 2 <= c < 0xFF0 and c not in seen:
            seen.add(c)
            out.append(img[data + (c - 2) * csize:data + (c - 1) * csize])
            c = nxt(c)
        b = b"".join(out)
        return b if size is None else b[:size]

    files = {}

    def walk(raw, path):
        for i in range(len(raw) // 32):
            e = raw[i * 32:i * 32 + 32]
            if e[0] == 0:
                return
            if e[0] == 0xE5 or e[11] & 8:
                continue
            name = e[:8].decode("latin1").rstrip()
            ext = e[8:11].decode("latin1").rstrip()
            fn = name + ("." + ext if ext else "")
            if fn in (".", ".."):
                continue
            c, size = struct.unpack_from("<H", e, 26)[0], struct.unpack_from("<I", e, 28)[0]
            if e[11] & 0x10:
                walk(chain(c), path + fn + "/")
            else:
                files[path + fn] = chain(c, size)

    walk(img[root:data], "")
    return files


# ------------------------------------------------------------------ the pictures

def unpack_nqo(d):
    """DOC.TOS text+$4108: (mode, flag, 16 ST colours, the 32000-byte ST screen).
    Byte 0: 1 = the screen's bytes column by column (160 columns of 200), else
    plane by plane (each plane's words row by row); byte 1 a flag; 16 palette
    words; then runs: 00 n or FF n is n of that byte (0: 256), any other byte itself."""
    mode, flag = d[0], d[1]
    pal = list(struct.unpack(">16H", d[2:34]))
    src = 34
    scr = bytearray(32000)

    def runs():
        nonlocal src
        while src < len(d):
            b = d[src]
            src += 1
            if b in (0, 0xFF):
                n = d[src] if src < len(d) else 1
                src += 1
                yield b, n or 256
            else:
                yield b, 1
    it = runs()
    if mode == 1:
        for col in range(160):
            row = 0
            while row < 200:
                b, n = next(it, (0, 200))
                for _ in range(min(n, 200 - row)):
                    scr[col + row * 160] = b
                    row += 1
    else:
        for plane in range(4):
            pos, step, cnt = plane * 2, 1, 0
            while cnt < 8000:
                b, n = next(it, (0, 8000))
                for _ in range(min(n, 8000 - cnt)):
                    scr[pos] = b
                    pos += step
                    step ^= 6
                    cnt += 1
    return mode, flag, pal, bytes(scr)


def st_pixels(scr):
    """the ST low-res screen (4 interleaved bitplanes, 16 pixels a group) as 64000 colour indices"""
    px = bytearray(W * H)
    for y in range(H):
        for g in range(20):
            o = y * 160 + g * 8
            p0, p1, p2, p3 = struct.unpack_from(">4H", scr, o)
            for x in range(16):
                b = 15 - x
                px[y * W + g * 16 + x] = ((p0 >> b) & 1) | ((p1 >> b) & 1) << 1 | ((p2 >> b) & 1) << 2 | ((p3 >> b) & 1) << 3
    return bytes(px)


def st_to_333(c):
    """an ST colour (0RGB, 3 bits each; the STE's fourth bits, which an ST ignores, left out) as RGB333"""
    return (c >> 8 & 7, c >> 4 & 7, c & 7)


def next_palette_bytes(rgb):
    r, g, b = rgb
    return bytes([r << 5 | g << 2 | b >> 1, b & 1])


def pic_file(px, pal, flag):
    """the Next's picture file: 4 pages of column pairs; at 1F40h in the last page
    the 16 ST colours (words, low byte first: 0RGB, the STE's bits left out, as
    DOC.TOS's fade does: AND 777h), and the picture's flag at 1F60h (the colours
    the ST cycles: the first in the high nibble, the last in the low)"""
    out = bytearray(4 * 8192)
    for p in range(160):
        o = (p // 40) * 8192 + (p % 40) * 200
        for y in range(H):
            out[o + y] = px[y * W + 2 * p] << 4 | px[y * W + 2 * p + 1]
    pal_bytes = b"".join(struct.pack("<H", c & 0x777) for c in pal)
    out[3 * 8192 + 0x1F40:3 * 8192 + 0x1F60] = pal_bytes
    out[3 * 8192 + 0x1F60] = flag
    return bytes(out[:3 * 8192 + 0x1F61])


def write_png(path, px, pal):
    import zlib
    rows = []
    for y in range(H):
        row = bytearray([0])
        for x in range(W):
            r, g, b = st_to_333(pal[px[y * W + x]])
            row += bytes(((r * 255 + 3) // 7, (g * 255 + 3) // 7, (b * 255 + 3) // 7))
        rows.append(bytes(row))

    def chunk(t, d):
        return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xFFFFFFFF)
    png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0))
    png += chunk(b"IDAT", zlib.compress(b"".join(rows), 9)) + chunk(b"IEND", b"")
    Path(path).write_bytes(png)


# ------------------------------------------------------------------ the music

def decrypt_music(d):
    """MUSIC.DAT as DOC.TOS has it after loading it (text+$10494): $CD00 bytes, each longword EORed with the key"""
    d = d.ljust(0xCD00, b"\0")
    return b"".join(struct.pack(">I", struct.unpack_from(">I", d, i)[0] ^ MUSIC_KEY) for i in range(0, 0xCD00, 4))


# ------------------------------------------------------------------ the digitised sounds

SOUNDS_FROM = 0x1BF4                    # the driver's samples (bytes: each the index of a level), from here
SOUND_LEVELS = 0x1C6                    # 8 bytes a level (256 of them, by byte + 80h): the YM's registers
                                        # 8, 9 and 10 and their volumes, as its interrupt writes them
YM_LEVELS = [0, 0.0106, 0.0150, 0.0222, 0.0320, 0.0466, 0.0665, 0.1039, 0.1237, 0.1986, 0.2803,
             0.3548, 0.4702, 0.6030, 0.7714, 1.0]      # the YM2149's 16 volumes, as output (relative)
SOUND_TABLE = 0xA66                     # 8 bytes a sample: its start and end (from SOUNDS_FROM)
SOUND_RATES = 0x137                     # a byte a sample: its rate (the MFP's Timer A, from 12Eh's pairs)
SOUND_LOOPS = 0x143                     # a byte a sample: 1 if it plays again from its start until stopped
SOUNDS = 12
SOUNDS_PAGE = 102                       # the Next's 8K pages from here (src/defs.asm)
RATES = [(7680, 228), (9600, 182), (19819, 88)]     # Hz, and the CTC's time constant (28 MHz / 16 / it)


def sound_dac(music):
    """the DAC's value for each sample byte: the ST's interrupt turns byte b into the volumes of
    the YM's three channels (SOUND_LEVELS' entry (b + 80h) & FFh), and the sound is their sum.
    Those sums (falling as b rises: the bytes are unsigned, quiet at 127-128) are scaled to the
    DAC's 8 bits, byte 128's level its middle (80h)"""
    lv = []
    for b in range(256):
        e = music[SOUND_LEVELS + 8 * ((b + 0x80) & 0xFF):][:6]
        lv.append(sum(YM_LEVELS[v & 15] for v in (e[1], e[3], e[5])))
    mid = lv[128]
    k = 127 / max(max(lv) - mid, mid - min(lv))
    return bytes(max(0, min(255, round(0x80 + (v - mid) * k))) for v in lv)


def sounds(music, build):
    """the samples as the Next's DAC's bytes (sound_dac; sounds.bin, from page SOUNDS_PAGE), and
    sounds_tab.asm: each one's page, address in its page, length, the CTC's time constant, its loop,
    and how many 60 Hz blanks it lasts (and two more)"""
    ends = [struct.unpack_from(">II", music, SOUND_TABLE + 8 * n) for n in range(SOUNDS)]
    top = max(e for s, e in ends)
    dac = sound_dac(music)
    blob = bytes(dac[b] for b in music[SOUNDS_FROM:SOUNDS_FROM + top])
    (build / "sounds.bin").write_bytes(blob)
    lines = ["; the digitised sounds (tools/convert.py): page, address, length, CTC time constant,",
             "; loop, blanks (60 Hz)", "snd_table:"]
    for n, (s, e) in enumerate(ends):
        hz, tc = RATES[music[SOUND_RATES + n]]
        loop = music[SOUND_LOOPS + n]
        blanks = -(-(e - s) * 60 // hz) + 2        # (+2: its start part way through a blank; the player's
                                                    # own end comes first, this only a stop by time)
        lines.append("            db %d\n            dw $%04X, %d\n            db %d, %d\n            dw %d" %
                     (SOUNDS_PAGE + s // 8192, s % 8192, e - s, tc, loop, blanks))
    (build / "sounds_tab.asm").write_text("\n".join(lines) + "\n")
    return len(blob)


# ------------------------------------------------------------------ the parchment and the font

def stencil_count(w, sx):
    """$4A84: the pixels a row of a stencil covers (w + 1, or w when it ends on a 16-pixel word's end)"""
    return w if (w + (sx & 15)) & 15 == 0 else w + 1


def parchment(parch_px, g):
    """page type geometry g (sx, sy, w, h, dx, dy, ...): {(x, y): the top layer 1-3}, as text_page
    paints PARCH's planes 0, 1 and 2 in turn"""
    sx, sy, w, h, dx, dy = g[:6]
    if 319 - dx - w < 0:
        w = 319 - dx
    count = stencil_count(w, sx)
    top = {}
    for layer, plane in ((1, 0), (2, 1), (3, 2)):
        for j in range(h + 1):
            for i in range(count):
                if parch_px[(sy + j) * W + sx + i] >> plane & 1 and dy + j < H and dx + i < W:
                    top[(dx + i, dy + j)] = layer
    return top


def layer2_image(points, pages):
    """a Layer 2 image (column x * 256 + TOP + y) of the points, only these 8K pages"""
    img = bytearray(10 * 8192)
    for (x, y), v in points.items():
        img[x * 256 + 28 + y] = v
    return b"".join(img[p * 8192:(p + 1) * 8192] for p in pages)


def font(alpha_px):
    """ALPHA's fourth plane: 128 letters of 8x8 (letter c at (c % 32) * 8, (c // 32) * 8)"""
    out = bytearray()
    for c in range(128):
        x0, y0 = (c % 32) * 8, (c // 32) * 8
        for r in range(8):
            b = 0
            for i in range(8):
                if alpha_px[(y0 + r) * W + x0 + i] >> 3 & 1:
                    b |= 0x80 >> i
            out.append(b)
    return bytes(out)


# ------------------------------------------------------------------ all of it

PICTURES = ["ALPHA", "PARCH", "COMMAP", "TACTSPR", "TACTMAP", "MENUSPR", "FACES", "STATUS", "BACKGRND",
            "BATBACK", "BATSPR", "NCASTLE", "SCASTLE", "NORMLONG", "SAXLONG", "CATPULT1", "CATPULT2",
            "SPRITES", "TRUMP", "JOUSTOP", "JTOPSPR", "SIDE", "SIDESPR", "GALLERY", "GKNIGHT", "TENTS",
            "CHARGE1", "COURT", "INTERIOR", "FSHADOW", "FIGHTERS", "PLOTTERS", "TITLE", "CROWNING",
            "LCSHAD5", "BDRMSPR", "BEDROOM", "GIRL1", "GIRL2", "ROOMWALL", "LCSHAD3", "LCSHAD4", "NAMES"]
# (the game's own numbering: DOC.TOS's table of pictures, $79C6 on)


def territories(mem, B):
    """TERR.DAT (and TERRDEF.DAT, the same, for the territory editor's reset):
    each territory's gold a month and vassals as DOC.TOS has them, for the
    player to change with ../Territory_Editor/TERREDIT.BAS, in the IBM PC
    port's format: "DOTC TERRITORIES", then territories 1-18 in 16-byte
    records: the name (12 letters), 1 for a castle, the gold, the vassals, 0;
    after a +3DOS header for 49152 (as NextBASIC's SAVE ... CODE writes it).
    The territories' records (46 bytes from A4 - 1CD8h): +2 the castle, +4
    the vassals (the garrison's soldiers at the start), +6 the gold; the
    name's long 4 bytes before (its low word an offset from A4)"""
    word = lambda off: struct.unpack_from(">h", mem, B + off)[0]
    recs = bytearray(b"DOTC TERRITORIES")
    for t in range(1, 19):
        r = -0x1CD8 + 46 * t
        name = mem[B + word(r - 2):mem.index(0, B + word(r - 2))][:12]
        recs += name.ljust(12, b" ") + bytes([1 if word(r + 2) else 0, word(r + 6) & 0xFF, word(r + 4) & 0xFF, 0])
    h = bytearray(128)
    h[0:8] = b"PLUS3DOS"
    h[8], h[9], h[10] = 0x1A, 1, 0
    h[11:15] = (len(recs) + 128).to_bytes(4, "little")
    h[15] = 3                                          # code
    h[16:18] = len(recs).to_bytes(2, "little")
    h[18:20] = (49152).to_bytes(2, "little")
    h[127] = sum(h[:127]) & 0xFF
    return bytes(h) + bytes(recs)


def damaged(d):
    """a file with a cluster's worth (1 KB) of zeros where a cluster begins:
    one lost from the disk (BATSPR.NQO and LCSHAD5.NQO on one image)"""
    return any(d[k:k + 1024] == bytes(1024) for k in range(0, len(d) - 1023, 1024))


def mend(files, image, quiet=False):
    """each damaged picture taken from the other dumps of the disks beside the
    image (.ST, .STX or .zip): the copy most of them agree on, of the same size
    and whole (a dump can have a bad sector of its own: COURT.NQO and
    NORMLONG.NQO in two of the one-disk cracks)"""
    here = Path(image).resolve().parent
    others = [p for p in sorted(here.iterdir()) if p.suffix.lower() in (".st", ".stx", ".zip") and p.resolve() != Path(image).resolve()]
    wanted = [n for n in sorted(files) if n.startswith("PICS/") and damaged(files[n])]
    if not wanted:
        return
    found = {n: {} for n in wanted}
    for p in others:
        try:
            theirs = read_disk(p)
        except Exception:
            continue
        for n in wanted:
            good = theirs.get(n)
            if good and len(good) == len(files[n]) and not damaged(good):
                found[n].setdefault(good, []).append(p.name)
    for n in wanted:
        if found[n]:
            good, where = max(found[n].items(), key=lambda kv: len(kv[1]))
            files[n] = good
            if not quiet:
                print(f"{n}: damaged on {Path(image).name}, taken from {where[0]} (the same on {len(where)} of the dumps)")
        elif not quiet:
            print(f"{n}: damaged on {Path(image).name}, and on every other dump beside it")


def game_files(image):
    """the image's files, mended from the dumps beside it (as the build's)"""
    files = read_disk(image)
    mend(files, image, quiet=True)
    return files


def main():
    if len(sys.argv) != 3:
        raise SystemExit("usage: convert.py IMAGE.ST BUILD-FOLDER")
    files = read_disk(sys.argv[1])
    mend(files, sys.argv[1])
    build = Path(sys.argv[2])
    gfx = build / "sd" / "DOTC-ATARI" / PIC_FOLDER
    gfx.mkdir(parents=True, exist_ok=True)
    preview = build / "preview"
    preview.mkdir(exist_ok=True)
    for name in PICTURES:
        mode, flag, pal, scr = unpack_nqo(files[f"PICS/{name}.NQO"])
        px = st_pixels(scr)
        (gfx / f"{name}.PIC").write_bytes(pic_file(px, pal, flag))
        write_png(preview / f"{name}.png", px, pal)
    music = decrypt_music(files["MUSIC.DAT"])
    (build / "music_driver.bin").write_bytes(music)             # (the whole driver: the test's reference runs it)
    (build / "music.bin").write_bytes(music[MUSIC_FROM:MUSIC_TO])
    sounds(music, build)
    names = b"".join(n.encode().ljust(8, b"\0") for n in PICTURES)
    (build / "pic_names.bin").write_bytes(names)

    # the program's memory, font and parchment
    tos = files["DOC.TOS"]
    text, data, B = doctos.split(tos)
    bss = doctos.bss_image(tos)
    mem = bss + data
    if len(mem) > 0x5E00:
        raise SystemExit(f"DOC.TOS's memory is {len(mem)} bytes: more than slots 2-4 hold")
    (build / "st_mem.bin").write_bytes(mem)
    terr = territories(mem, B)                               # beside DOTC-ATARI.NEX: TERR.DAT, and its defaults
    (gfx.parent / "TERR.DAT").write_bytes(terr)
    (gfx.parent / "TERRDEF.DAT").write_bytes(terr)

    def bss_word(off):
        return struct.unpack_from(">h", bss, B + off)[0]
    pics = {n: st_pixels(unpack_nqo(files[f"PICS/{n}.NQO"])[3]) for n in ("ALPHA", "PARCH")}
    (build / "font.bin").write_bytes(font(pics["ALPHA"]))
    ptr = text[0x3878:0x3882]                     # the mouse's pointer: DOC.TOS's line-A sprite at $3878
    assert struct.unpack(">5H", ptr) == (1, 1, 0, 0, 15), "the pointer's sprite not as expected"
    (build / "pointer.bin").write_bytes(text[0x3882:0x3882 + 64])   # 16 lines: mask, dagger (words)
    defs = ["; DOC.TOS's memory and the parchment (tools/convert.py)",
            f"ST_BSS      EQU {B}               ; the BSS's length: A4 is 4000h + this",
            f"ST_A4       EQU $4000 + {B}"]
    for t, pages in ((0, range(1, 9)), (1, range(0, 10)), (2, range(0, 8))):
        g = [bss_word(-0x10C6 + 2 * (t * 8 + k)) for k in range(8)]
        top = parchment(pics["PARCH"], g)
        xs = [x for x, y in top]; ys = [y for x, y in top]
        assert min(xs) // 32 >= pages[0] and max(xs) // 32 <= pages[-1], "the parchment outside its pages"
        (build / f"parch{t}.bin").write_bytes(layer2_image(top, pages))
        defs += [f"P{t}_X0      EQU {min(xs)}", f"P{t}_X1      EQU {max(xs) + 1}",
                 f"P{t}_Y0      EQU {min(ys)}", f"P{t}_Y1      EQU {max(ys) + 1}",
                 f"P{t}_FIRST   EQU {pages[0]}            ; its first 8K page of Layer 2's ten"]
    (build / "st_defs.asm").write_text("\n".join(defs) + "\n")
    print(f"{len(PICTURES)} pictures to {gfx}, music data {MUSIC_TO - MUSIC_FROM} bytes, "
          f"DOC.TOS's memory {len(mem)} bytes")


if __name__ == "__main__":
    main()
