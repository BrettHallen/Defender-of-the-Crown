#!/usr/bin/env python3
"""
adf_extract.py - list or extract the files of an Amiga disk image (.ADF)

Defender of the Crown's Amiga disks are plain AmigaDOS floppies (OFS, the
original file system), so no emulator or AmigaDOS tools are needed:

  - an .ADF is the disk's 1760 blocks of 512 bytes (80 cylinders x 2 heads x
    11 sectors), in order
  - block 880 is the root block; its hash table (72 longs at +24) holds the
    first header block of each file or directory, further ones chained from
    each header's +496 (hash chain)
  - a header's type is the long at +508: 2 = directory (its own hash table at
    +24), -3 = file; the name is a BCPL string at +432; a file's size is at
    +324, its first data block at +16
  - OFS data blocks have a 24-byte header (+12 the bytes used, +16 the next
    data block) then up to 488 bytes; FFS (DOS1) data blocks are raw 512 bytes,
    found through the header's block table (at +308 down to +24) and extension
    blocks (+504) - both are handled

Usage:
  python3 adf_extract.py DISK.adf            list the files
  python3 adf_extract.py DISK.adf OUTDIR     extract them into OUTDIR

Needs only Python 3.
"""
import os
import struct
import sys

BS = 512


def long(b, o):
    return struct.unpack_from(">I", b, o)[0]


def slong(b, o):
    return struct.unpack_from(">i", b, o)[0]


class ADF:
    def __init__(self, path):
        self.img = open(path, "rb").read()
        if self.img[:3] != b"DOS":
            raise SystemExit(f"{path}: not an AmigaDOS disk (no DOS boot block)")
        self.ffs = self.img[3] & 1
        self.root = len(self.img) // BS // 2          # 880 on a DD floppy

    def block(self, n):
        return self.img[n * BS:(n + 1) * BS]

    def name(self, b):
        return b[433:433 + b[432]].decode("latin1")

    def read_file(self, hdr):
        b = self.block(hdr)
        size = long(b, 324)
        data = bytearray()
        if not self.ffs:
            d = long(b, 16)
            while d and len(data) < size:
                db = self.block(d)
                data += db[24:24 + long(db, 12)]
                d = long(db, 16)
        else:
            while b and len(data) < size:
                for i in range(72):                       # block table, last entry first
                    d = long(b, 308 - 4 * i)
                    if not d:
                        break
                    data += self.block(d)
                ext = long(b, 504)
                b = self.block(ext) if ext else None
        return bytes(data[:size])

    def walk(self, blk=None, path=""):
        """yield (path, header block, is_dir)"""
        b = self.block(self.root if blk is None else blk)
        for i in range(72):
            h = long(b, 24 + 4 * i)
            while h:
                hb = self.block(h)
                nm = path + self.name(hb)
                if slong(hb, 508) == 2:
                    yield nm + "/", h, True
                    yield from self.walk(h, nm + "/")
                else:
                    yield nm, h, False
                h = long(hb, 496)

    def volume(self):
        return self.name(self.block(self.root))


def main():
    if len(sys.argv) not in (2, 3):
        raise SystemExit(__doc__)
    adf = ADF(sys.argv[1])
    print(f"volume {adf.volume()!r} ({'FFS' if adf.ffs else 'OFS'})")
    for path, h, is_dir in sorted(adf.walk()):
        if is_dir:
            continue
        data = adf.read_file(h)
        print(f"{len(data):8d}  {path}")
        if len(sys.argv) == 3:
            out = os.path.join(sys.argv[2], path)
            os.makedirs(os.path.dirname(out) or ".", exist_ok=True)
            with open(out, "wb") as f:
                f.write(data)


if __name__ == "__main__":
    main()
