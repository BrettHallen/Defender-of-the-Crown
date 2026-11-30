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

Usage: python3 convert.py IMAGE.ST BUILD-FOLDER
"""
import struct
import sys
from pathlib import Path

PIC_FOLDER = "DOTC_GFX"
MUSIC_KEY = 0x46DE4E55
MUSIC_FROM, MUSIC_TO = 0x0FD0, 0x1BF4    # the driver's data: YM shadow, periods, songs, tables, patterns
W, H = 320, 200


# ------------------------------------------------------------------ the disk

def read_disk(path):
    """the .ST image's files: {'PICS/TITLE.NQO': bytes, ...}"""
    img = Path(path).read_bytes()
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
    """the Next's picture file: 4 pages of column pairs, the palette at 1F40h, the flag at 1F60h"""
    out = bytearray(4 * 8192)
    for p in range(160):
        o = (p // 40) * 8192 + (p % 40) * 200
        for y in range(H):
            out[o + y] = px[y * W + 2 * p] << 4 | px[y * W + 2 * p + 1]
    pal_bytes = b"".join(next_palette_bytes(st_to_333(c)) for c in pal)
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


# ------------------------------------------------------------------ all of it

PICTURES = ["TITLE", "ALPHA", "PARCH", "COMMAP", "TACTSPR", "TACTMAP", "MENUSPR", "FACES", "STATUS",
            "BACKGRND", "BATBACK", "BATSPR", "NCASTLE", "SCASTLE", "NORMLONG", "SAXLONG", "CATPULT1",
            "CATPULT2", "SPRITES", "TRUMP", "JOUSTOP", "JTOPSPR", "SIDE", "SIDESPR", "GALLERY", "GKNIGHT",
            "TENTS", "CHARGE1", "COURT", "INTERIOR", "FSHADOW", "FIGHTERS", "PLOTTERS", "CROWNING",
            "LCSHAD5", "BDRMSPR", "BEDROOM", "GIRL1", "GIRL2", "ROOMWALL", "LCSHAD3", "LCSHAD4", "NAMES"]


def main():
    if len(sys.argv) != 3:
        raise SystemExit("usage: convert.py IMAGE.ST BUILD-FOLDER")
    files = read_disk(sys.argv[1])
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
    names = b"".join(n.encode().ljust(8, b"\0") for n in PICTURES)
    (build / "pic_names.bin").write_bytes(names)
    print(f"{len(PICTURES)} pictures to {gfx}, music data {MUSIC_TO - MUSIC_FROM} bytes")


if __name__ == "__main__":
    main()
