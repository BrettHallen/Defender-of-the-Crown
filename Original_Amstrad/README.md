# Defender of the Crown — Amstrad CPC

Work on the Amstrad CPC version of *Defender of the Crown*, ported by Ubi Soft in 1989 from Cinemaware's 1986 original.

## About the CPC version

- **Publisher:** Ubi Soft, 1989
- **Programming and copy protection:** Brice Rive
- **Graphics:** Laurent Boucher (converted from the Atari ST version, then reworked by hand for the CPC palette)
- **Sound:** Gregory Clement
- **Language:** French only. No English release was ever made.
- **Hardware:** Runs on a 64 KB CPC 464/664/6128

The game's source code was made available by Brice Rive through the CPCrulez forum. He has also [authorised changes to the original source](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4796&hilit=defender+of+the+crown+cpc&start=150#p19841).

## CPC+ version

[`CPC_Plus/`](CPC_Plus) holds Megachur's reworked version of Brice Rive's source, from the [amstradz80code](https://code.google.com/archive/p/amstradz80code/) project on Google Code [3], released under the GNU GPL v3. It optimises and tidies the original code (see [`ASM/changelog.txt`](CPC_Plus/ASM/changelog.txt)), moves the game's text into separate `TEXTE_*.ASM` files, and comes with the pictures (`DEF/`), sprites (`SPR/`), music (`MUS/`) and disk images (`DSK/`). The game's own credits now include "Optimisation : Megachur".

Megachur also wrote the `.def` picture and `.spr` sprite decompressors in this folder (`DoTC_decompress_def_file.asm`, `DoTC_decompress_spr_file.asm`).

## Goals

- English translation of the CPC version
- Re-use the CPC source as the basis for the ZX Spectrum Next remake (both machines are Z80-based)

## Sources

[1] [Defender of the Crown CPC+](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4796)

[2] [Defender Of The Crown Improvements](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4830)

[3] [amstradz80code — Google Code Archive](https://code.google.com/archive/p/amstradz80code/): Megachur's CPC+ improvements in `trunk/DefenderOfTheCrown/`, GNU GPL v3 ([source-archive.zip](https://storage.googleapis.com/google-code-archive-source/v2/code.google.com/amstradz80code/source-archive.zip))
