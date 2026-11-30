"""Pasti (.STX) disk images: the sectors as their IDs number them, put
together as a plain .ST image (the boot sector's tracks, sides and sectors a
track), so convert.read_disk can read their files. A sector the dump doesn't
hold (a track recorded empty) is left as zeros."""
import io
import struct
import zipfile


def stx_sectors(d):
    """{(track, side, sector): bytes} from a .STX image's bytes"""
    if d[:4] != b"RSY\0":
        raise ValueError("not a Pasti image")
    pos, secs = 16, {}
    for _ in range(d[10]):
        rsize, fuzzy, nsec, flags, _tlen, tnum, _ttype = struct.unpack_from("<IIHHHBB", d, pos)
        body = pos + 16
        if flags & 1:                           # sector descriptors, then the fuzzy bytes, then the data
            data = body + 16 * nsec + fuzzy
            for i in range(nsec):
                off, _bit, _time, t, s, n, size, _crc, fdc, _r = struct.unpack_from("<IHHBBBBHBB", d, body + 16 * i)
                if fdc & 0x10:                  # (no data found for this ID)
                    continue
                secs.setdefault((t, s, n), d[data + off:data + off + (128 << (size & 3))])
        else:                                   # nsec standard sectors, one after the other
            for i in range(nsec):
                secs.setdefault((tnum & 0x7F, tnum >> 7, i + 1), d[body + 512 * i:body + 512 * (i + 1)])
        pos += rsize
    return secs


def stx_to_st(d):
    secs = stx_sectors(d)
    boot = secs.get((0, 0, 1), bytes(512))
    total, spt, sides = (struct.unpack_from("<H", boot, o)[0] for o in (19, 24, 26))
    out = bytearray()
    for k in range(total):
        t, rest = divmod(k, spt * sides)
        s, n = divmod(rest, spt)
        b = secs.get((t, s, n + 1), b"")
        out += b if len(b) == 512 else bytes(512)
    return bytes(out)


def read_image(path):
    """a .ST or .STX image's bytes as .ST, from a .zip holding one if need be"""
    if str(path).lower().endswith(".zip"):
        with zipfile.ZipFile(path) as z:
            names = [n for n in z.namelist() if n.lower().endswith((".st", ".stx"))]
            if not names:
                raise ValueError(f"no disk image in {path}")
            d, name = z.read(names[0]), names[0]
    else:
        d, name = open(path, "rb").read(), str(path)
    return stx_to_st(d) if name.lower().endswith(".stx") else d
