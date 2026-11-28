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

## Folders

- [`ASM_Original_FR/`](ASM_Original_FR): Brice Rive's 1988–89 Z80 source as he posted it in the first forum thread [1], with `DIVERS.ASM` and the complete `SQUELET.ASM` from his later posts. `SQUELET.AS1` is his first, corrupted upload. `EVENT.ASM`, `JOUTE.ASM` and `RAID.ASM` were never posted. [CPC_Improved_CHANGES.md](CPC_Improved_CHANGES.md) lists the posts.
- [`CPC_Improved_FR/`](CPC_Improved_FR): Megachur's 2012 version of the source, the one to build on (see below), with the pictures (`DEF/`), sprites (`SPR/`), music (`MUS/`) and disk images (`DSK/`, `DOTC_CPC_FACE0`–`FACE03` for sides 0–3). The disk images are the ones Megachur attached to the forum thread [2] as `DOTC_optim_DSK.7z`.
- [`CPC_Improved_EN/`](CPC_Improved_EN): the English version of `CPC_Improved_FR`. All the game's text (`ASM/TEXTE_*.ASM` and a few strings in the code) and all the source comments are translated; the code is otherwise unchanged. Its `DSK/` is empty until the English version is built.
- [`Megachurch_tools/`](Megachurch_tools): Megachur's `.def` picture and `.spr` sprite decompressors, with the file load and save routines they use, posted in the first forum thread [1] in February 2017.
- [`CPCRULEZ.FR_Forum_Posts/`](CPCRULEZ.FR_Forum_Posts): the three pages of the forum thread [2], saved as PDFs, with an [English translation](CPCRULEZ.FR_Forum_Posts/Améliorations_Defender_Of_The_Crown_EN.md).

## Megachur's version (CPC_Improved_FR)

Megachur's reworked version of Brice Rive's source, from the [amstradz80code](https://code.google.com/archive/p/amstradz80code/) project on Google Code [3], released under the GNU GPL v3. It runs on any 64 KB CPC, like the 1989 game; despite the name of the forum thread [1], it isn't a version for the CPC Plus machines. It:

- fixes the princess bug, so ladies are kidnapped (and can be rescued) as often as intended
- loads ordinary AMSDOS files from drive A or B instead of using the copy-protected disk format
- optimises and tidies the code (see [`ASM/changelog.txt`](CPC_Improved_FR/ASM/changelog.txt))
- moves all the game's text into `TEXTE_*.ASM` files
- builds with WinAPE's assembler

The game's own credits now include "Optimisation : Megachur". Everything that changed, and what to watch for, is in [CPC_Improved_CHANGES.md](CPC_Improved_CHANGES.md).

## Goals

- English translation of the CPC version, in `CPC_Improved_EN` (the text is in its `ASM/TEXTE_*.ASM` files)
- Re-use the CPC source as the basis for the ZX Spectrum Next remake (both machines are Z80-based)

## Sources

[1] [Defender of the Crown CPC+](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4796)

[2] [Defender Of The Crown Improvements](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4830)

[3] [amstradz80code — Google Code Archive](https://code.google.com/archive/p/amstradz80code/): Megachur's improvements in `trunk/DefenderOfTheCrown/`, GNU GPL v3 ([source-archive.zip](https://storage.googleapis.com/google-code-archive-source/v2/code.google.com/amstradz80code/source-archive.zip))
