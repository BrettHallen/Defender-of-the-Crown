#!/usr/bin/env python3
"""
scene.py - decode Defender of the Crown's Amiga .scene files

Every picture in the Amiga version is a "scene": a background screen plus a
set of sprites ("sheets") and the animations that play them. The files are
NOT IFF/ILBM and NOT compressed; they are raw Amiga bitplanes in Cinemaware's
own container. The layout below is read from the game's loader (the Defender
executable: GetScene $611E -> $62B4, which calls $669E, $FD9E, $6734, $67C8
and $697C in turn; addresses as in analysis/disasm/Defender.s). All numbers
are big-endian.

  offset  size        contents
  0       10          header. Word 0: flags, bit 0 set = no background
                      (the scene only adds sprites to what is on screen).
                      The other 8 bytes are not used by the loader.
  10      40000       background, unless flags bit 0: 5 bitplanes of 320x200
                      (8000 bytes each, plane 0 first, 40 bytes a row); read
                      in 20 chunks of 2000 bytes ($FD9E)
          64          palette: 32 Amiga colour words (0RGB, 4 bits a gun)
          2 + 14n     a word n, then n 14-byte records ($6734). Probably
                      colour-cycling ranges: +2/+3 look like the first and
                      last colour (love.scene 11-15: the candle; splash2 9-31)
          1 + ...     a byte n, then n animation sequences ($67C8), each a
                      6-byte header (word ?, word count, word id) and count
                      8-byte steps: x, y, frame (high byte of the 3rd word),
                      flags; a step of zeros ends a sequence
          2 + ...     a word n, then n sprites ($697C), each a 4-byte header:
                      width in 16-pixel words, height in rows, a plane mask
                      (the planes the sprite carries data for), a 4th byte
                      (unconfirmed; it looks like Amiga's PlaneOnOff), then
                      the data: width*2*height bytes for each plane in the mask
                      (one plane if the mask is 0), plane by plane, rows of
                      width*2 bytes, leftmost pixel in bit 7

A sprite whose mask is 10h carries plane 4 only: the game blits it into the
fifth bitplane, which moves each pixel under it from colour n to colour n+16
(the second half of the palette). love3.scene's ten sprites are drawn this
way: candle light shaped like the couple, cast on the bedroom wall.

All 39 scene files on the two disks parse to exactly their length.

Usage:
  python3 scene.py info FILE.scene ...         what is in each file
  python3 scene.py png  OUTDIR FILE.scene ...  for each file: NAME.png (the
                       background, or a palette strip if it has none) and
                       NAME_sprites.png (every sprite in its colours, side by
                       side on grey, numbered from 0 left to right)
  python3 scene.py contact SHEET.png FILE.scene ...   all the backgrounds in
                       one labelled picture

As a module: parse(data) -> dict; background_pixels(scene) -> 200x320 array of
colour indices; sprite_planes(scene, i) -> {plane: HxW array of 0/1}.

Needs Python 3, numpy and Pillow.
"""
import os
import struct
import sys

import numpy as np

W, H, PLANES = 320, 200, 5
PLANE_BYTES = W // 8 * H           # 8000


def parse(d):
    """the scene's parts: hdr, flags, bg (40000 bytes or None), pal (32 words),
    cycles (14-byte records), sequences [(header, [steps])], sprites
    [{'w','h','mask','b3','data'}], and 'left' (bytes after the last part: 0)"""
    p = 0

    def take(n):
        nonlocal p
        b = d[p:p + n]
        if len(b) != n:
            raise ValueError(f"file ends at {len(d)}, wanted {n} bytes at {p}")
        p += n
        return b

    def word():
        return struct.unpack(">H", take(2))[0]

    s = {"hdr": take(10)}
    s["flags"] = struct.unpack(">H", s["hdr"][:2])[0]
    s["bg"] = None if s["flags"] & 1 else take(PLANES * PLANE_BYTES)
    s["pal"] = list(struct.unpack(">32H", take(64)))
    s["cycles"] = [take(14) for _ in range(word())]
    s["sequences"] = []
    for _ in range(take(1)[0]):
        h = take(6)
        count = struct.unpack(">H", h[2:4])[0]
        steps = [struct.unpack(">4h", take(8)) for _ in range(count)]
        s["sequences"].append((struct.unpack(">3H", h), steps))
    s["sprites"] = []
    for _ in range(word()):
        w, h, mask, b3 = take(4)
        n = max(1, bin(mask & 31).count("1"))
        s["sprites"].append({"w": w * 16, "h": h, "mask": mask, "b3": b3,
                             "data": take(w * 2 * h * n)})
    s["left"] = len(d) - p
    return s


def rgb(pal):
    """Amiga 0RGB words as (r, g, b) bytes"""
    return [((c >> 8 & 15) * 17, (c >> 4 & 15) * 17, (c & 15) * 17) for c in pal]


def background_pixels(s):
    """the background as a 200x320 array of colour indices (0-31)"""
    planes = np.frombuffer(s["bg"], np.uint8).reshape(PLANES, H, W // 8)
    bits = np.unpackbits(planes, axis=2)                 # (5, 200, 320)
    return sum(bits[i].astype(np.uint8) << i for i in range(PLANES))


def sprite_planes(s, i):
    """sprite i as {plane number: HxW array of 0/1}"""
    sp = s["sprites"][i]
    planes = [b for b in range(PLANES) if sp["mask"] >> b & 1] or [0]
    size = sp["w"] // 8 * sp["h"]
    return {pl: np.unpackbits(np.frombuffer(sp["data"][k * size:(k + 1) * size], np.uint8)).reshape(sp["h"], sp["w"])
            for k, pl in enumerate(planes)}


def sprite_rgb(s, i, back=(96, 96, 96)):
    """sprite i as an HxWx3 image: each pixel that has a bit set in any of
    its planes, in the colour those bits give; the rest in `back`"""
    planes = sprite_planes(s, i)
    sp = s["sprites"][i]
    idx = np.zeros((sp["h"], sp["w"]), np.uint8)
    for pl, a in planes.items():
        idx |= a << pl
    lut = np.array(rgb(s["pal"]), np.uint8)
    out = np.empty((sp["h"], sp["w"], 3), np.uint8)
    out[:] = back
    on = idx > 0
    out[on] = lut[idx[on]]
    return out


def info(path):
    s = parse(open(path, "rb").read())
    name = os.path.basename(path)
    print(f"{name}: flags {s['flags']:04X}, {'background' if s['bg'] else 'no background'}, "
          f"{len(s['cycles'])} cycle record(s), {len(s['sequences'])} sequence(s), "
          f"{len(s['sprites'])} sprite(s), {s['left']} byte(s) left over")
    for c in s["cycles"]:
        print(f"    cycle  {c.hex()}")
    for (a, count, ident), steps in s["sequences"]:
        frames = " ".join(f"{x},{y}:{f >> 8 & 255}" for x, y, f, fl in steps if (x, y, f, fl) != (0, 0, 0, 0))
        print(f"    seq    id {ident:5d} ({a:04X}) {count:3d} steps  x,y:frame  {frames}")
    for k, sp in enumerate(s["sprites"]):
        print(f"    sprite {k:2d}: {sp['w']:3d}x{sp['h']:3d}, planes {sp['mask']:05b} (mask {sp['mask']:02X}, byte 3 {sp['b3']:02X})")


def png(outdir, path):
    from PIL import Image
    os.makedirs(outdir, exist_ok=True)
    s = parse(open(path, "rb").read())
    stem = os.path.splitext(os.path.basename(path))[0]
    lut = np.array(rgb(s["pal"]), np.uint8)
    if s["bg"] is not None:
        Image.fromarray(lut[background_pixels(s)]).save(os.path.join(outdir, stem + ".png"))
    else:
        strip = np.repeat(np.repeat(np.arange(32, dtype=np.uint8)[None, :], 20, 0), 10, 1)
        Image.fromarray(lut[strip]).save(os.path.join(outdir, stem + "_palette.png"))
    if s["sprites"]:
        ims = [sprite_rgb(s, k) for k in range(len(s["sprites"]))]
        width = sum(a.shape[1] + 4 for a in ims) - 4
        height = max(a.shape[0] for a in ims)
        sheet = np.full((height, width, 3), 255, np.uint8)
        x = 0
        for a in ims:
            sheet[:a.shape[0], x:x + a.shape[1]] = a
            x += a.shape[1] + 4
        Image.fromarray(sheet).save(os.path.join(outdir, stem + "_sprites.png"))


def contact(out, paths, cols=5):
    """every background in one picture, labelled with its file name"""
    from PIL import Image, ImageDraw
    bgs = []
    for p in paths:
        s = parse(open(p, "rb").read())
        if s["bg"] is not None:
            lut = np.array(rgb(s["pal"]), np.uint8)
            bgs.append((os.path.splitext(os.path.basename(p))[0], Image.fromarray(lut[background_pixels(s)])))
    rows = (len(bgs) + cols - 1) // cols
    sheet = Image.new("RGB", (cols * 330, rows * 222), (32, 32, 32))
    d = ImageDraw.Draw(sheet)
    for i, (name, im) in enumerate(bgs):
        x, y = i % cols * 330 + 5, i // cols * 222 + 16
        sheet.paste(im, (x, y))
        d.text((x, y - 13), name, fill=(255, 255, 255))
    sheet.save(out)


def main():
    if len(sys.argv) >= 4 and sys.argv[1] == "contact":
        contact(sys.argv[2], sys.argv[3:])
    elif len(sys.argv) >= 3 and sys.argv[1] == "info":
        for f in sys.argv[2:]:
            info(f)
    elif len(sys.argv) >= 4 and sys.argv[1] == "png":
        for f in sys.argv[3:]:
            png(sys.argv[2], f)
    else:
        raise SystemExit(__doc__)


if __name__ == "__main__":
    main()
