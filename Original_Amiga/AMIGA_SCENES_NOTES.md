# Amiga version: working notes (for the Spectrum Next port)

Full analysis: `Original_Amiga/README.md`. Tools in `Original_Amiga/tools/`.

## Status (1 Dec 2026)
- The ST's `PICS/LCSHAD5.NQO` (lost on every ST dump) is rebuilt from the Amiga's `love3.scene` and patched into `Original_Atari/Disk_Images/Defender_of_the_Crown.st`. The file is now 4904 bytes (the lost one was 4963). `convert.py`'s `read_disk` reads it, and `damaged()` no longer flags it. `Original_Atari/extracted/PICS/LCSHAD5.NQO` and `analysis/png/LCSHAD5.png` are updated. The image before the patch is in `Original_Atari/Disk_Images/_to_delete/Defender_of_the_Crown_before_LCSHAD5.st`.
- Remake: `python3 tools/rebuild_lcshad5.py Disk_Images/Defender_of_the_Crown_A.adf ../Original_Atari/Disk_Images/Defender_of_the_Crown.st analysis/lcshad5 [--patch OUT.st]` (deterministic, ~6 s).

## What LCSHAD3-5 are (for the Next port)
- Not pictures: each bitplane is one 1-bit frame of the love scene's candle light. DOC.TOS $13F88 loads ROOMWALL (pic 39), LCSHAD3 (40), LCSHAD4 (41) and LCSHAD5 (34). It shows ROOMWALL's slot, then for each of LCSHAD3, 4, 5 and each plane 0-3 calls $144 (src slot, dst slot, 0,0, 319,199, 0,0, src plane, dst plane 3) and waits 7 blanks (jump table $C). Then it calls $132 (probably releasing the slot) for 40, 41 and 34.
- Copying a plane into ROOMWALL's plane 3 moves its colours 1-7 under the shape to 9-15 (lit). The mortar holes keep colour 0 black.
- ST frames = Amiga love3 frames: LCSHADn planes 1/3 = Amiga frames 2n-2 / 2n-1 (one row lower, about 10 columns right); planes 0/2 are in-betweens.

## Scene format (short)
- 10-byte header (word 0 bit 0 = no background), then a 40000-byte 5-plane background unless that bit is set, a 32-colour palette, 14-byte cycle records, animation sequences (x, y, frame), and sprites (width in words, height, plane mask, byte, then the planes). Not compressed; loader at $62B4 in `analysis/disasm/Defender.s`.
