# Defender of the Crown
Analysis of Cinemaware's Defender of the Crown across its various platforms, and modern remakes of it (as was done for [The Ancient Art of War](https://github.com/BrettHallen/Ancient-Art-of-War)).<br>

## How the project has grown
It started as a plan to analyse and remake the IBM PC version (the one I played, in CGA) for my Mac. That remake is complete, and the project has since expanded to:
1. **A remake for macOS**, from the IBM PC version.
2. **Two versions for the ZX Spectrum Next**, in Z80 assembly. One is ported from the IBM PC version's Tandy 1000 program. The other is ported from the Atari ST version, whose colours, screen and sound chip are much closer to the Next's. The Amiga version is analysed as a reference for the ST-based one.
3. **An English translation of the Amstrad CPC version**, Ubi Soft's 1989 port that was only ever released in French.

| Project | Runs on | Based on | Status | Folder |
|---|---|---|---|---|
| Mac remake | macOS (C and SDL3) | IBM PC booter, EGA program | Complete | [Remake](/Remake) |
| DOTC-IBM | ZX Spectrum Next | IBM PC booter, Tandy 1000 program | Complete | [IBM-PC_Port](/Remake_Spectrum_Next/IBM-PC_Port) |
| DOTC-ATARI | ZX Spectrum Next | Atari ST version (`DOC.TOS`), with the Amiga's as reference | Under way | [Atari-ST_Port](/Remake_Spectrum_Next/Atari-ST_Port) |
| CPC English | Amstrad CPC (64 KB) | Megachur's improved version of Brice Rive's source | Playable; pictures being translated | [CPC_Improved_EN](/Original_Amstrad/CPC_Improved_EN) |

## [Mac remake](/Remake)
The remake for macOS (C and SDL3), a port of the booter's EGA program, showing the game as the 1987 DOS version's CGA, the booter's CGA, EGA or Tandy 1000 did (Tab switches, `--video=cga1|cga2|ega|tandy`), with a game log (`--log`).<br>

The remake is completed:
- the opening,
- the choice of character,
- Sherwood,
- the month with its events,
- the computer lords' turns,
- Buy Home Army,
- Seek Conquest with battles and sieges,
- Read Map,
- Go Raiding with the sword fight,
- the rescue of a kidnapped lady with the romance, and
- the tournaments with the joust

Build and run as in its [README](/Remake/README.md), or the [Quick Reference](/Remake/DOTC_Remake_Quick_Reference.pdf).

## [Spectrum Next remake](/Remake_Spectrum_Next)
Versions for the ZX Spectrum Next, in Z80 assembly. Each builds to its own folder for the SD card (`DOTC-IBM` and `DOTC-ATARI`), holding the `.NEX` and its `DOTC_GFX` pictures.
- [IBM-PC_Port](/Remake_Spectrum_Next/IBM-PC_Port) (`DOTC-IBM`): the whole game, from the booter's Tandy 1000 program. Its pictures are shown on Layer 2 (320×256) and its music plays on the AY chips, both converted at build time from GAME.DAT. It was checked screen by screen against the Mac remake. With a [Player's Guide](/Remake_Spectrum_Next/Defender_of_the_Crown_for_Spectrum_Next_Player_Guide.pdf), and videos of it on a real Next in `test_videos/`.
- [Atari-ST_Port](/Remake_Spectrum_Next/Atari-ST_Port) (`DOTC-ATARI`): a version from the Atari ST's, under way. The ST's 512-colour palette is the Next's RGB333, its 320×200 screen fits Layer 2 pixel for pixel, and its YM2149 is the twin of the Next's AY, so the pictures and music come out as on the ST. So far: the ST's opening, a new game's setup, the month's screen with **End Turn** and **Buy Army**, the computer lords' turns (mustering, building castles, raids, attacks and sieges), the battle screen when they attack you, and both endings, each checked against the ST's own program. It supports a PS/2 mouse. The rest of the orders are to come; see its [README](/Remake_Spectrum_Next/Atari-ST_Port/README.md).
- [Territory_Editor](/Remake_Spectrum_Next/Territory_Editor): `TERREDIT.BAS`, a NextBASIC program that changes each territory's gold and vassals. Both versions share it: each version's build puts it beside its game, with that game's own `TERR.DAT`.

## [Amstrad CPC English translation](/Original_Amstrad)
Brice Rive's Z80 source for Ubi Soft's 1989 Amstrad CPC port, Megachur's improved version of it (which fixes the princess bug and loads ordinary disk files), and an English translation built on Megachur's version:
- all of the game's text and the source comments are translated, and the pictures with French words drawn into them are being changed to English (`tools/translate_pictures.py`);
- the game builds on a Mac (or Linux) with [rasm](https://github.com/EdouardBERGE/rasm) instead of WinAPE (`tools/build.sh`), into disk images for any CPC emulator;
- an optional ZX0 build compresses the pictures so the game fits on three disk sides instead of four, with fewer disk swaps;
- the two CPCrulez forum threads about the source are translated into English.

Building, playing, credits and sources are in its [README](/Original_Amstrad/README.md), and the changes Megachur made are in [CPC_Improved_CHANGES.md](/Original_Amstrad/CPC_Improved_CHANGES.md).

## The versions analysed
### [IBM PC](/Original_IBM)
The basis for the Mac remake and DOTC-IBM. Two different PC versions:
- `cga/`: the 1987 DOS release (DOC.EXE + .LIB graphics), CGA only.
- `ega/`: a later self-booting release (GameSYS 4.0 by Interactive Designs) with CGA, EGA and Tandy 1000 16-colour graphics, kept as one disk image file (GAME.DAT) and started from DOS with DEFENDER.COM.

Beside them:
- [Analysis](/Original_IBM/Analysis): what every file holds ([file reference](/Original_IBM/Analysis/DOTC_file_reference.md)), the [findings](/Original_IBM/Analysis/README.md) and what was checked against the originals, the game's rules as read from the code ([game logic](/Original_IBM/Analysis/GAME_LOGIC.md)), the two PC versions compared ([DOC.EXE against the booter](/Original_IBM/Analysis/DOC_vs_AB.md)), the printed manual checked against the code ([manual vs code](/Original_IBM/Analysis/MANUAL_vs_CODE.md)), and the disassemblies of DOC.EXE, the booter's loader and its three game programs (CGA, EGA and Tandy 1000).
- [Sound](/Original_IBM/Sound): `tandymusic.py` plays the Tandy 1000 version's three-voice music and `speakermusic.py` the PC-speaker music (shared by the DOS version and the booter's CGA and EGA builds) into WAV files; both are ports of the original players.
- [Graphics](/Original_IBM/Graphics): the pictures and sprites of both PC versions, decoded by `extract_graphics.py`: [DOS CGA](/Original_IBM/Graphics/CGA_DOS), [booter CGA](/Original_IBM/Graphics/Booter_CGA) and [booter EGA/Tandy](/Original_IBM/Graphics/Booter_EGA), with the EGA build's [sprites](/Original_IBM/Graphics/Booter_EGA/sprites).

### [Atari ST](/Original_Atari)
The 1987 Atari ST version, the basis for DOTC-ATARI, from a single-disk .ST image: its 43 pictures (320×200, 16 colours from 512) decoded to [PNGs](/Original_Atari/analysis/png), its encrypted MUSIC.DAT unlocked (a three-voice YM2149 music player with eight tunes, and twelve digitised samples exported as [WAVs](/Original_Atari/analysis/samples)), and disassemblies of DOC.TOS and the sound driver. The `tools/` scripts extract the disk, convert the .NQO pictures and decrypt the music. The formats, the protection and the findings are in its [README](/Original_Atari/README.md).

### [Amiga](/Original_Amiga)
The Amiga version, from its two .ADF disk images, as a reference for DOTC-ATARI: its 39 scene files decoded (backgrounds, palettes, colour cycles, animations and sprites) to [PNGs](/Original_Amiga/analysis/png), and its program disassembled and annotated. Its love scene was used to rebuild the ST's `LCSHAD5.NQO`, which is lost on every known ST disk. The `tools/` scripts extract the disks, decode the scenes and do the rebuild; see its [README](/Original_Amiga/README.md).

### [Amstrad CPC](/Original_Amstrad)
Ubi Soft's 1989 port: see [above](#amstrad-cpc-english-translation).

## [Documentation](/Documentation)
Scans of the printed manual and the Commodore 64 and Apple IIGS reference cards (no scan of the IBM PC's card has been found). And a [strategy guide](/Documentation/DOTC_PC_Strategy_Guide.pdf) for the PC version, written from its code.
