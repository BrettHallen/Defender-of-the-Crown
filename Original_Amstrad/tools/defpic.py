#!/usr/bin/env python3
"""Convert Defender of the Crown CPC pictures (.DEF) to PNG and back.

    python3 defpic.py topng PICTURE.DEF PICTURE.png [--scale N]
    python3 defpic.py todef PICTURE.png PICTURE.DEF --like ORIGINAL.DEF
    python3 defpic.py split PICTURE.DEF PALETTE.bin SCREEN.bin

A .DEF file is a mode 0 screen (160x200, 16 inks) as the game's DECOMP
routine in SCR.ASM reads it:

- 16 bytes: firmware colour numbers for inks 0-15. The game only uses the
  first 11; inks 11-15 are always set from PALFIX in SCR.ASM.
- then the 16K of screen memory (&C000-&FFFF), run-length encoded:
  a byte 01 is followed by a count (0 means 256) and the value to repeat;
  any other byte is copied as it is.

topng writes an indexed PNG whose colour indexes are the CPC inks, so edit
it in a paint program that keeps the palette (Aseprite, GraphicsGale, GIMP
in indexed mode, ...). Use only the 16 colours already in the palette.
--scale writes a bigger copy for viewing only (pixels doubled sideways to
look like the CPC's wide mode 0 pixels); always edit the unscaled PNG.

split writes the 16-byte palette and the uncompressed 16K screen to two
files (tools/build.sh uses this to recompress the pictures with ZX0).

todef needs the original .DEF (--like) for the few bytes of screen memory
that are not displayed. The palette is taken from the PNG, matched to the
nearest of the CPC's 27 colours.
"""
import sys

PALFIX = [0x14, 0x03, 0x10, 0x0F, 0x0D]     # inks 11-15, from SCR.ASM
W, H = 160, 200

def fw_rgb(n):
    """Firmware colour number 0-26 -> RGB."""
    lv = (0, 128, 255)
    return (lv[(n // 3) % 3], lv[n // 9], lv[n % 3])

def read(path):
    """Read a .DEF file, dropping the 128-byte AMSDOS header if it has one
    (GALLERY.DEF does)."""
    raw = open(path, 'rb').read()
    if len(raw) >= 128 and any(raw[:67]) and \
            (sum(raw[:67]) & 0xFFFF) == raw[67] | raw[68] << 8:
        raw = raw[128:]
    return raw

def decomp(data):
    pal = list(data[:16])
    mem = bytearray()
    i = 16
    while len(mem) < 0x4000:
        if i >= len(data):
            # GALLERY.DEF stops 59 bytes short; the game fills the rest
            # from whatever is in memory after it. Use zeros here.
            mem += bytes(0x4000 - len(mem))
            break
        a = data[i]; i += 1
        n = 1
        if a == 1:
            n = data[i] or 256
            a = data[i + 1]
            i += 2
        mem += bytes([a]) * n
    if len(mem) != 0x4000:
        raise ValueError('picture data overruns the screen (%d bytes)' % len(mem))
    return pal, mem, i

def comp(pal, mem):
    out = bytearray(pal)
    i = 0
    while i < len(mem):
        a = mem[i]
        n = 1
        while i + n < len(mem) and mem[i + n] == a and n < 256:
            n += 1
        if n >= 4 or a == 1:
            out += bytes([1, n & 0xFF, a])
            i += n
        else:
            out += bytes([a]) * n
            i += n
    return bytes(out)

def addr(y):
    return (y // 8) * 80 + (y % 8) * 2048

# mode 0: two pixels per byte, ink bits 0-3 of the left pixel in bits 7,3,5,1
LBITS = (7, 3, 5, 1)
RBITS = (6, 2, 4, 0)

def get_pixels(mem):
    px = []
    for y in range(H):
        a = addr(y)
        for x in range(80):
            b = mem[a + x]
            for bits in (LBITS, RBITS):
                px.append(sum(((b >> bit) & 1) << k for k, bit in enumerate(bits)))
    return px

def put_pixels(mem, px):
    for y in range(H):
        a = addr(y)
        for x in range(80):
            b = 0
            for p, bits in zip(px[y * W + x * 2: y * W + x * 2 + 2], (LBITS, RBITS)):
                for k, bit in enumerate(bits):
                    b |= ((p >> k) & 1) << bit
            mem[a + x] = b

def topng(src, dst, scale=1):
    from PIL import Image          # pip3 install pillow
    pal, mem, _ = decomp(read(src))
    inks = pal[:11] + PALFIX
    img = Image.new('P', (W, H))
    img.putpalette(sum((list(fw_rgb(c)) for c in inks), []))
    img.putdata(get_pixels(mem))
    if scale > 1:
        img = img.resize((W * 2 * scale, H * scale), Image.NEAREST)
    img.save(dst)

def nearest_fw(rgb):
    return min(range(27), key=lambda n: sum((a - b) ** 2 for a, b in zip(fw_rgb(n), rgb)))

def todef(src, dst, like):
    from PIL import Image
    img = Image.open(src)
    if img.mode != 'P' or img.size != (W, H):
        sys.exit('%s must be a %dx%d indexed (palette) PNG made by topng' % (src, W, H))
    px = list(img.getdata())
    if max(px) > 15:
        sys.exit('%s uses colour index %d; only 0-15 are allowed' % (src, max(px)))
    p = img.getpalette()[:48]
    pal = [nearest_fw(p[i * 3:i * 3 + 3]) for i in range(16)]
    opal, mem, olen = decomp(read(like))
    pal[11:] = opal[11:]                       # not used by the game
    mem = bytearray(mem)
    put_pixels(mem, px)
    data = comp(pal, mem)
    assert decomp(data)[1] == mem
    open(dst, 'wb').write(data)
    print('%s: %d bytes (was %d)' % (dst, len(data), olen))

if __name__ == '__main__':
    a = sys.argv[1:]
    if len(a) >= 3 and a[0] == 'topng':
        scale = int(a[a.index('--scale') + 1]) if '--scale' in a else 1
        topng(a[1], a[2], scale)
    elif len(a) == 4 and a[0] == 'split':
        pal, mem, _ = decomp(read(a[1]))
        open(a[2], 'wb').write(bytes(pal))
        open(a[3], 'wb').write(bytes(mem))
    elif len(a) == 5 and a[0] == 'todef' and a[3] == '--like':
        todef(a[1], a[2], a[4])
    else:
        sys.exit(__doc__)
