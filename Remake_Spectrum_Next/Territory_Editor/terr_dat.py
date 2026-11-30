#!/usr/bin/env python3
"""TERR.DAT, the territories' file both Next versions read when they start and
TERREDIT.BAS edits: each territory's gold a month and vassals.

A +3DOS header (a CODE file for 49152, as NextBASIC's SAVE ... CODE writes it),
then 16-byte records: "DOTC TERRITORIES", then territories 1-18, each its name
(12 letters, padded with spaces), 1 for a castle (else 0), its gold, its
vassals, 0. 304 bytes after the header.

A port's converter calls territories_file() with the game's own values and
writes the result as TERR.DAT and TERRDEF.DAT (the editor's reset) beside its
.NEX."""

COUNT = 18
SIZE = 16 * (COUNT + 1)


def territories_file(terrs):
    """terrs: 18 (name bytes, castle, gold, vassals), territories 1-18"""
    assert len(terrs) == COUNT
    recs = bytearray(b"DOTC TERRITORIES")
    for name, castle, gold, vassals in terrs:
        assert 0 <= gold < 128 and 0 <= vassals < 128
        recs += bytes(name[:12]).ljust(12, b" ") + bytes([1 if castle else 0, gold, vassals, 0])
    assert len(recs) == SIZE
    h = bytearray(128)
    h[0:8] = b"PLUS3DOS"
    h[8], h[9], h[10] = 0x1A, 1, 0
    h[11:15] = (len(recs) + 128).to_bytes(4, "little")
    h[15] = 3                                          # code
    h[16:18] = len(recs).to_bytes(2, "little")
    h[18:20] = (49152).to_bytes(2, "little")
    h[127] = sum(h[:127]) & 0xFF
    return bytes(h) + bytes(recs)
