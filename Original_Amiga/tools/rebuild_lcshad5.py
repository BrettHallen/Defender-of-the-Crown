#!/usr/bin/env python3
"""
rebuild_lcshad5.py - rebuild the Atari ST's lost LCSHAD5.NQO from the Amiga
version's love3.scene, and optionally patch it into an ST disk image

Background
----------
On the ST, the love scene's candle-light animation is ROOMWALL (the bedroom's
stone wall) with twelve light shapes laid over it, one after another, seven
blanks apart (DOC.TOS $13F88): for each of LCSHAD3, LCSHAD4 and LCSHAD5, and
each of their four bitplanes, it copies that plane into ROOMWALL's plane 3
($144), moving the wall's colours 1-7 under the shape to the brighter 9-15.
So each LCSHAD picture is not a picture at all but four 1-bit frames, one in
each plane. LCSHAD5 holds the last four. Every known ST dump has lost it (the
directory says 4963 bytes, but its five clusters hold zeros and a stray piece
of directory).

The Amiga's love3.scene has the same animation as ten 1-plane sprites
(frames 0-9), drawn into its fifth bitplane. Comparing them with the planes
that survive on the ST shows exactly how the ST frames were made:

  - LCSHADn's planes 1 and 3 are Amiga frames 2n-2 and 2n-1 (0-based): pixel
    for pixel the same shape, placed one row lower than on the Amiga and some
    columns to the right, minus the wall's mortar lines (the "holes")
  - planes 0 and 2 are in-between frames: within a few hundred pixels, the
    shape halfway between the frames either side (the mean of their signed
    distance fields)
  - the holes are a fixed set of wall pixels (all of ROOMWALL colour 0, but
    not every colour-0 pixel is one): wherever any two frames overlap, they
    agree on them

So LCSHAD5 = [between(7, 8), frame 8, between(8, 9), frame 9]. This script:

  1. reads love3.scene (from the Amiga disk 1 image, or a file) and LCSHAD3,
     LCSHAD4 and ROOMWALL from the ST image
  2. finds where the ST put Amiga frames 4-7 (an exact fit: each ST plane must
     be the frame minus some colour-0 wall pixels); frames 8 and 9 go where
     the Amiga's own sequence puts them, moved by the same amount as frame 7
     (the ST's offsets for frames 4-7 are not quite constant, so this is the
     one guess in it)
  3. takes the holes the ST frames show; for wall pixels no ST frame covers,
     decides from their 9x9 neighbourhood of colour-0 pixels which known
     pixels they look like (nearest neighbours)
  4. makes the four planes, packs them exactly as the ST's own files are
     packed (mode 1, column by column; this packer reproduces LCSHAD3,
     LCSHAD4, BDRMSPR and ROOMWALL byte for byte), with LCSHAD4's palette
     (the game never shows these pictures' palettes)
  5. checks itself: the in-between frames it would make for LCSHAD3/4 against
     the ST's own

Usage:
  python3 rebuild_lcshad5.py AMIGA_DISK1.adf|love3.scene ST_IMAGE.st OUTDIR [--patch PATCHED.st]

  OUTDIR gets LCSHAD5.NQO, lcshad5_frames.png (the four new frames as 1-bit
  pictures), love_shadow_sequence.png (all twelve frames on ROOMWALL, as the
  game shows them) and love_shadow.gif.
  --patch writes a copy of ST_IMAGE with PICS/LCSHAD5.NQO replaced (in its
  own clusters, its directory entry's size updated); ST_IMAGE is not changed.

Needs Python 3, numpy and Pillow.
"""
import os
import struct
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import scene          # noqa: E402
from adf_extract import ADF   # noqa: E402

W, H = 320, 200


# ------------------------------------------------------------------ ST disk (FAT12)

class STDisk:
    def __init__(self, path):
        self.img = bytearray(open(path, "rb").read())
        g = self.img
        self.bps = struct.unpack_from("<H", g, 11)[0]
        self.spc, self.res, self.nfat = g[13], struct.unpack_from("<H", g, 14)[0], g[16]
        self.nroot, self.spf = struct.unpack_from("<H", g, 17)[0], struct.unpack_from("<H", g, 22)[0]
        self.root = (self.res + self.nfat * self.spf) * self.bps
        self.data = self.root + self.nroot * 32
        self.csize = self.spc * self.bps

    def nxt(self, c):
        o = self.res * self.bps + c * 3 // 2
        v = self.img[o] | self.img[o + 1] << 8
        return v >> 4 if c & 1 else v & 0xFFF

    def chain(self, c):
        out = []
        while 2 <= c < 0xFF0 and c not in out:
            out.append(c)
            c = self.nxt(c)
        return out

    def cluster(self, c):
        return self.data + (c - 2) * self.csize

    def entries(self, offs=None, path=""):
        """yield (path, offset of the directory entry, first cluster, size)"""
        if offs is None:
            offs = [(self.root, self.nroot * 32)]
        for off, n in offs:
            for i in range(n // 32):
                e = self.img[off + i * 32:off + i * 32 + 32]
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
                    yield from self.entries([(self.cluster(k), self.csize) for k in self.chain(c)], path + fn + "/")
                else:
                    yield path + fn, off + i * 32, c, size

    def find(self, name):
        for p, e, c, size in self.entries():
            if p == name:
                return e, c, size
        raise SystemExit(f"{name} not on the disk")

    def read(self, name):
        e, c, size = self.find(name)
        return b"".join(self.img[self.cluster(k):self.cluster(k) + self.csize] for k in self.chain(c))[:size]

    def replace(self, name, data):
        """write data over the file's own clusters and set its size"""
        e, c, size = self.find(name)
        ch = self.chain(c)
        if len(data) > len(ch) * self.csize:
            raise SystemExit(f"{name}: {len(data)} bytes do not fit its {len(ch)} clusters")
        padded = data + bytes(len(ch) * self.csize - len(data))
        for k, cl in enumerate(ch):
            self.img[self.cluster(cl):self.cluster(cl) + self.csize] = padded[k * self.csize:(k + 1) * self.csize]
        struct.pack_into("<I", self.img, e + 28, len(data))


# ------------------------------------------------------------------ .NQO pictures

def unpack_nqo(d):
    """(mode, flag, 16 palette words, 32000-byte ST screen) - DOC.TOS text+$4108"""
    mode, flag = d[0], d[1]
    pal = list(struct.unpack(">16H", d[2:34]))
    src, scr = 34, bytearray(32000)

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


def pack_nqo(scr, pal, flag=0):
    """mode 1 (column by column), as the ST's own files are packed: a run of
    00 or FF bytes (even of one) as the byte and its count, never past the
    end of a column; other bytes as they are"""
    out = bytearray([1, flag]) + struct.pack(">16H", *pal)
    for col in range(160):
        c = scr[col::160]
        r = 0
        while r < 200:
            b = c[r]
            if b in (0, 0xFF):
                n = 1
                while r + n < 200 and c[r + n] == b:
                    n += 1
                out += bytes([b, n])
                r += n
            else:
                out.append(b)
                r += 1
    return bytes(out)


def screen_to_pixels(scr):
    """ST low-res screen -> 200x320 colour indices"""
    words = np.frombuffer(scr, ">u2").reshape(H, 20, 4)
    px = np.zeros((H, W), np.uint8)
    for p in range(4):
        bits = np.unpackbits(words[:, :, p].astype(">u2").view(np.uint8).reshape(H, 20, 2), axis=2)
        px |= bits.reshape(H, W) << p
    return px


def pixels_to_screen(px):
    scr = np.zeros((H, 20, 4), ">u2")
    for p in range(4):
        bits = ((px >> p) & 1).reshape(H, 20, 16)
        scr[:, :, p] = np.packbits(bits, axis=2).view(">u2").reshape(H, 20)
    return scr.tobytes()


def st_rgb(pal):
    return np.array([((c >> 8 & 7) * 36, (c >> 4 & 7) * 36, (c & 7) * 36) for c in pal], np.uint8)


# ------------------------------------------------------------------ shapes

def edt(mask):
    """exact Euclidean distance from each pixel to the nearest False pixel
    (Felzenszwalb & Huttenlocher's two passes)"""
    INF = 1e12

    def one(f):
        n = len(f)
        d, v, z = np.zeros(n), np.zeros(n, int), np.zeros(n + 1)
        k, z[0], z[1] = 0, -INF, INF
        for q in range(1, n):
            while True:
                s = ((f[q] + q * q) - (f[v[k]] + v[k] * v[k])) / (2 * q - 2 * v[k])
                if s <= z[k]:
                    k -= 1
                    if k < 0:
                        break
                else:
                    break
            k += 1
            v[k], z[k], z[k + 1] = q, s, INF
        k = 0
        for q in range(n):
            while z[k + 1] < q:
                k += 1
            d[q] = (q - v[k]) ** 2 + f[v[k]]
        return d
    f = np.where(mask, INF, 0.0)
    f = np.array([one(col) for col in f.T]).T
    f = np.array([one(row) for row in f])
    return np.sqrt(f)


def sdf(m):
    return edt(m) - edt(~m)


def between(a, b):
    """the shape halfway between masks a and b"""
    return (sdf(a) + sdf(b)) / 2 > 0


def place(a, y, x):
    """a frame (h x w of 0/1) put on a 200x320 screen with its top left at x, y"""
    out = np.zeros((H, W), bool)
    y0, x0 = max(y, 0), max(x, 0)
    y1, x1 = min(y + a.shape[0], H), min(x + a.shape[1], W)
    out[y0:y1, x0:x1] = a[y0 - y:y1 - y, x0 - x:x1 - x] == 1
    return out


def fit(frame, plane, wall0, guess):
    """where (y, x) the ST put an Amiga frame: the plane must be the frame
    minus some of the wall's colour-0 pixels"""
    best = None
    for dy in range(-3, 4):
        for dx in range(-24, 25):
            y, x = guess[0] + dy, guess[1] + dx
            m = place(frame, y, x)
            bad = np.count_nonzero(plane & ~m) + np.count_nonzero(m & ~plane & ~wall0)
            if best is None or bad < best[0]:
                best = (bad, y, x)
    return best


def neighbourhoods(wall0, ys, xs, r=4):
    pad = np.pad(wall0, r)
    return np.stack([pad[ys + r + dy, xs + r + dx] for dy in range(-r, r + 1) for dx in range(-r, r + 1)], 1)


def guess_holes(wall0, known_hole, known_area, k=7):
    """for colour-0 wall pixels outside known_area: a hole or not, by the
    majority of the k known pixels whose 9x9 colour-0 pattern is closest"""
    ys, xs = np.nonzero(wall0 & known_area)
    train, label = neighbourhoods(wall0, ys, xs), known_hole[ys, xs]
    uy, ux = np.nonzero(wall0 & ~known_area)
    out = known_hole.copy()
    if len(uy):
        test = neighbourhoods(wall0, uy, ux)
        for i in range(len(uy)):
            dist = np.count_nonzero(train != test[i], axis=1)
            near = np.argsort(dist, kind="stable")[:k]
            out[uy[i], ux[i]] = label[near].sum() * 2 > k
    return out


# ------------------------------------------------------------------ main

def main():
    args = sys.argv[1:]
    patch = None
    if "--patch" in args:
        i = args.index("--patch")
        patch = args[i + 1]
        del args[i:i + 2]
    if len(args) != 3:
        raise SystemExit(__doc__)
    src, st_path, outdir = args
    os.makedirs(outdir, exist_ok=True)

    # the Amiga frames and where its own sequence puts them
    if src.lower().endswith(".adf"):
        adf = ADF(src)
        hdr = next(h for p, h, d in adf.walk() if p == "love3.scene")
        sc = scene.parse(adf.read_file(hdr))
    else:
        sc = scene.parse(open(src, "rb").read())
    frames = [scene.sprite_planes(sc, i)[4] for i in range(len(sc["sprites"]))]
    (_, _, _), steps = sc["sequences"][0]
    amiga_pos = {f >> 8 & 255: (y, x) for x, y, f, fl in steps if (x, y, f, fl) != (0, 0, 0, 0)}

    # the ST pictures that survive
    disk = STDisk(st_path)
    rw_mode, rw_flag, rw_pal, rw_scr = unpack_nqo(disk.read("PICS/ROOMWALL.NQO"))
    wall = screen_to_pixels(rw_scr)
    wall0 = wall == 0
    st = {}
    for n in ("LCSHAD3", "LCSHAD4"):
        st[n] = unpack_nqo(disk.read(f"PICS/{n}.NQO"))
    planes = [((screen_to_pixels(st[n][3]) >> p) & 1) == 1 for n in ("LCSHAD3", "LCSHAD4") for p in range(4)]

    # frames 4-7 are planes 1 and 3 of LCSHAD3 and LCSHAD4
    pos, holes, area = {}, np.zeros((H, W), bool), np.zeros((H, W), bool)
    for frame_no, plane_no in ((4, 1), (5, 3), (6, 5), (7, 7)):
        ay, ax = amiga_pos[frame_no]
        bad, y, x = fit(frames[frame_no], planes[plane_no], wall0, (ay + 1, ax + 10))
        pos[frame_no] = (y, x)
        m = place(frames[frame_no], y, x)
        holes |= m & ~planes[plane_no]
        area |= m
        print(f"Amiga frame {frame_no} (at {ax},{ay}) is ST LCSHAD{3 + plane_no // 4} plane {plane_no % 4}"
              f" at {x},{y} (moved {x - ax:+d},{y - ay:+d}); {bad} pixel(s) off")
    dy, dx = pos[7][0] - amiga_pos[7][0], pos[7][1] - amiga_pos[7][1]
    for f in (8, 9):
        pos[f] = (amiga_pos[f][0] + dy, amiga_pos[f][1] + dx)
        print(f"Amiga frame {f} (at {amiga_pos[f][1]},{amiga_pos[f][0]}) placed at {pos[f][1]},{pos[f][0]} (frame 7's move)")
    shape = {f: place(frames[f], *pos[f]) for f in pos}

    # the wall's mortar holes
    newly = (shape[8] | shape[9]) & wall0 & ~area
    holes = guess_holes(wall0, holes, area)
    print(f"mortar: {np.count_nonzero(holes & area)} hole pixel(s) known from the ST frames; "
          f"{np.count_nonzero(newly)} colour-0 pixel(s) under frames 8/9 that no ST frame covers, "
          f"{np.count_nonzero(holes & newly)} of them judged holes")

    # check the in-between frames against the ST's own
    for plane_no, a, b in ((2, 4, 5), (4, 5, 6), (6, 6, 7)):
        mine = between(shape[a], shape[b]) & ~holes
        diff = np.count_nonzero(mine != planes[plane_no])
        print(f"check: between({a}, {b}) differs from the ST's LCSHAD{3 + plane_no // 4} plane {plane_no % 4} "
              f"in {diff} of {np.count_nonzero(planes[plane_no])} pixels")

    new = [between(shape[7], shape[8]) & ~holes, shape[8] & ~holes,
           between(shape[8], shape[9]) & ~holes, shape[9] & ~holes]
    px = sum(p.astype(np.uint8) << i for i, p in enumerate(new))
    nqo = pack_nqo(pixels_to_screen(px), st["LCSHAD4"][2], 0)
    assert screen_to_pixels(unpack_nqo(nqo)[3]).tolist() == px.tolist()
    open(os.path.join(outdir, "LCSHAD5.NQO"), "wb").write(nqo)
    print(f"LCSHAD5.NQO: {len(nqo)} bytes (the lost file was 4963)")

    # pictures
    from PIL import Image
    sheet = np.full((H, 4 * W + 3 * 2), 128, np.uint8)
    for i, p in enumerate(new):
        sheet[:, i * (W + 2):i * (W + 2) + W] = p * 255
    Image.fromarray(sheet).save(os.path.join(outdir, "lcshad5_frames.png"))
    lut = st_rgb(rw_pal)
    shown = [lut[(wall & 7) | (p.astype(np.uint8) << 3)] for p in planes + new]
    seq = np.full((3 * H + 2 * 2, 4 * W + 3 * 2, 3), 255, np.uint8)
    for k, im in enumerate(shown):
        r, c = divmod(k, 4)
        seq[r * (H + 2):r * (H + 2) + H, c * (W + 2):c * (W + 2) + W] = im
    Image.fromarray(seq).save(os.path.join(outdir, "love_shadow_sequence.png"))
    gif = [Image.fromarray(im) for im in shown]
    gif[0].save(os.path.join(outdir, "love_shadow.gif"), save_all=True, append_images=gif[1:],
                duration=140, loop=0)   # 7 blanks a frame at 50 Hz

    if patch:
        disk.replace("PICS/LCSHAD5.NQO", nqo)
        open(patch, "wb").write(disk.img)
        again = STDisk(patch)
        assert again.read("PICS/LCSHAD5.NQO") == nqo
        for n in ("LCSHAD3", "LCSHAD4", "ROOMWALL"):
            assert again.read(f"PICS/{n}.NQO") == STDisk(st_path).read(f"PICS/{n}.NQO")
        print(f"{patch}: PICS/LCSHAD5.NQO replaced")


if __name__ == "__main__":
    main()
