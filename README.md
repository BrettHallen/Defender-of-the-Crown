# Defender of the Crown
Analysis of Cinemaware's Defender of the Crown for the various platforms, and modern remakes (as was done for [The Ancient Art of War](https://github.com/BrettHallen/Ancient-Art-of-War)).<br>

The original plan was simply to analyse & remake the IBM PC version for my Mac but it has since expanded to also include a remake for the ZX Spectrum Next using both the IBM PC version I'm familiar with and the Atari ST version.<br>

## Versions
The [original files](/Original_IBM) hold two different PC versions:
- `cga/`: the 1987 DOS release (DOC.EXE + .LIB graphics), CGA only.
- `ega/`: a later self-booting release (GameSYS 4.0 by Interactive Designs) with CGA, EGA and Tandy 1000 16-colour graphics, kept as one disk image file (GAME.DAT) and started from DOS with DEFENDER.COM.

## [Remake](/Remake)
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

## [Amstrad CPC](/Original_Amstrad)
Brice Rive's Z80 source for Ubi Soft's 1989 Amstrad CPC port, which was only released in French, and Megachur's improved version of it, which fixes the princess bug and loads ordinary disk files. The goals are an English translation and reduce disk loading/swapping (originally two disks/four sides). Credits and sources are in its [README](/Original_Amstrad/README.md).

## [Atari ST](/Original_Atari)
The 1987 Atari ST version, from a single-disk .ST image, as a basis for the Spectrum Next's Atari ST port: its 43 pictures (320×200, 16 colours from 512) decoded to [PNGs](/Original_Atari/analysis/png), its encrypted MUSIC.DAT unlocked (a three-voice YM2149 music player with eight tunes, and twelve digitised samples exported as [WAVs](/Original_Atari/analysis/samples)), and disassemblies of DOC.TOS and the sound driver. The `tools/` scripts extract the disk, convert the .NQO pictures and decrypt the music. The formats, the protection and the findings are in its [README](/Original_Atari/README.md).

## [Spectrum Next remake](/Remake_Spectrum_Next)
Versions for the ZX Spectrum Next, in Z80 assembly:
- [IBM-PC_Port](/Remake_Spectrum_Next/IBM-PC_Port): the whole game, from the booter's Tandy 1000 program: its pictures on Layer 2 (320×256) and its music on the AY chips, converted at build time from your own GAME.DAT, and checked screen by screen against the Mac remake. With a [Player's Guide](/Remake_Spectrum_Next/Defender_of_the_Crown_for_Spectrum_Next_Player_Guide.pdf).
- [Atari-ST_Port](/Remake_Spectrum_Next/Atari-ST_Port): a version from the Atari ST's, to come ([its analysis](/Original_Atari)).

## [Analysis](/Analysis)
What every file holds ([file reference](/Analysis/DOTC_file_reference.md)), the [findings](/Analysis/README.md) and what was checked against the originals, the game's rules as read from the code ([game logic](/Analysis/GAME_LOGIC.md)), the two PC versions compared ([DOC.EXE against the booter](/Analysis/DOC_vs_AB.md)), the printed manual checked against the code ([manual vs code](/Analysis/MANUAL_vs_CODE.md)), and the disassemblies of DOC.EXE, the booter's loader and its three game programs (CGA, EGA and Tandy 1000).

## [Documentation](/Documentation)
Scans of the printed manual and the Commodore 64 and Apple IIGS reference cards (no scan of the IBM PC's card has been found). And a [strategy guide](/Documentation/DOTC_PC_Strategy_Guide.pdf) for the PC version, written from its code.

## [Sound](/Sound)
`tandymusic.py` plays the Tandy 1000 version's three-voice music and `speakermusic.py` the PC-speaker music (shared by the DOS version and the booter's CGA and EGA builds) into WAV files; both are ports of the original players.

## [Graphics](/Graphics)
The pictures and sprites of both versions, decoded by `extract_graphics.py`: [DOS CGA](/Graphics/CGA_DOS), [booter CGA](/Graphics/Booter_CGA) and [booter EGA/Tandy](/Graphics/Booter_EGA), with the EGA build's [sprites](/Graphics/Booter_EGA/sprites).
