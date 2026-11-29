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
- [`CPC_Improved_EN/`](CPC_Improved_EN): the English version of `CPC_Improved_FR`. All the game's text (`ASM/TEXTE_*.ASM` and a few strings in the code) and all the source comments are translated; the code is otherwise Megachur's, apart from a few changes made in both `CPC_Improved_EN` and `CPC_Improved_FR`: the optional ZX0 pictures and three-side layout (see Building), and a short delay when moving troops between a garrison and an army, so that a quick press moves one step instead of several (`TRADELAY` in `ASM/SQUELET.ASM`). Pictures with French words drawn into them are being changed to English one by one (see Pictures below). Its `DSK/` is empty until the English version is built.
- [`Megachurch_tools/`](Megachurch_tools): Megachur's `.def` picture and `.spr` sprite decompressors, with the file load and save routines they use, posted in the first forum thread [1] in February 2017.
- [`CPCRULEZ.FR_Forum_Posts/`](CPCRULEZ.FR_Forum_Posts): the three pages of the forum thread [2], saved as PDFs, with an [English translation](CPCRULEZ.FR_Forum_Posts/Améliorations_Defender_Of_The_Crown_EN.md). It also has an [English translation of thread [1]](CPCRULEZ.FR_Forum_Posts/Defender_Of_The_Crown_CPC_Plus_EN.md), all 181 posts, as of Sun 29/Nov/2026.
- [`tools/`](tools): scripts to build the game into disk images (see Building).

## Megachur's version (CPC_Improved_FR)

Megachur's reworked version of Brice Rive's source, from the [amstradz80code](https://code.google.com/archive/p/amstradz80code/) project on Google Code [3], released under the GNU GPL v3. It runs on any 64 KB CPC, like the 1989 game; despite the name of the forum thread [1], it isn't a version for the CPC Plus machines. It:

- fixes the princess bug, so ladies are kidnapped (and can be rescued) as often as intended
- loads ordinary AMSDOS files from drive A or B instead of using the copy-protected disk format
- optimises and tidies the code (see [`ASM/changelog.txt`](CPC_Improved_FR/ASM/changelog.txt))
- moves all the game's text into `TEXTE_*.ASM` files
- builds with WinAPE's assembler

The game's own credits now include "Optimisation : Megachur". Everything that changed, and what to watch for, is in [CPC_Improved_CHANGES.md](CPC_Improved_CHANGES.md).

## Building

The source is written for WinAPE's built-in assembler. The scripts in [`tools/`](tools) build it with [rasm](https://github.com/EdouardBERGE/rasm) instead, so it can be built on a Mac (or Linux) and changed by anyone.

1. Install rasm. With the Xcode command-line tools installed (`xcode-select --install`):
   ```
   git clone https://github.com/EdouardBERGE/rasm.git
   cd rasm
   make -f makefile.MacOS
   sudo cp rasm /usr/local/bin/
   ```
   If that doesn't work, see rasm's own README. You can also point the build at it with `RASM=/path/to/rasm`.
2. From this folder, run `tools/build.sh` to build the English version, or `tools/build.sh CPC_Improved_FR` for the French one.
3. The four disk images are written to the game folder's `DSK/`: `CPC_Improved_EN/DSK/DOTC_EN_SIDE0.dsk` to `SIDE3.dsk` for the English version (`DOTC_FR_FACE0.dsk` to `FACE3.dsk` for the French one). Work files go in its `build/` folder, which git ignores.

### Smaller pictures with ZX0 (experimental)

`tools/build.sh CPC_Improved_EN zx0` builds a second version whose pictures are compressed with [ZX0](https://github.com/einar-saukas/ZX0) instead of the game's own run-length coding. Smaller files load faster; the build prints the size of each picture before and after. The disk images are called `DOTC_EN_ZX0_SIDE0.dsk` and so on, and the normal ones are left alone. It works for `CPC_Improved_FR` too.

The pictures in `DEF/` aren't changed: the build compresses copies of them into `build/pics/` (rasm has ZX0 built in), and assembles the game with `PICTURES_ZX0` defined. That switches `DECOMP` in `ASM/SCR.ASM` to Einar Saukas's ZX0 decoder (BSD 3-Clause licence, notice kept in the source). Without the switch, as in WinAPE, the game is the same as before. The smaller pictures let the whole game fit on three sides instead of four, so this build also uses a three-side layout (`THREE_SIDES` in `ASM/constant.asm`, `LAYOUT3` in `tools/make_dsk.py`): `DOTC_EN_ZX0_SIDE0.dsk` to `SIDE2.dsk`. See Playing for what is on each side.

What the scripts do:

- [`winape2rasm.py`](tools/winape2rasm.py) copies the source and converts the WinAPE-only parts for rasm: `READ` becomes `INCLUDE`, macro parameters are written in braces, and each `WRITE DIRECT` line becomes a small `build_*.asm` file that saves that program. The source in `ASM/` is not changed, so it still builds in WinAPE.
- rasm assembles the main program, the eight overlays, the sound effects and the loader. It runs with `-m`, because WinAPE works out expressions left to right (the code relies on this).
- [`make_dsk.py`](tools/make_dsk.py) checks that each program fits its memory area, then puts the programs and the pictures, sprites and music from `DEF/`, `SPR/` and `MUS/` onto the four sides, laid out like Megachur's disks.

## Playing

To play, start a CPC emulator as a CPC 6128 (on a Mac, [Retro Virtual Machine](https://www.retrovirtualmachine.org); on Windows or Linux, [ACE-DL](http://www.roudoudou.com/ACE-DL/) or Retro Virtual Machine), insert side 0 in drive A and type `RUN"-DEFEND`. When the game needs a file that isn't in either drive, it shows "Insert disk side N"; insert that side in either drive and press a key or fire.

### Two drives

Megachur's loader doesn't mind which drive a side is in. For every file it tries the drive it last used, then the other drive, and only asks for a disk when neither has the file. The side number in the message is just where that file is kept; any side that has the file will do (a few files, such as `NORMLONG.DEF`, `SAXLONG.DEF` and the sound effects, are on more than one side).

What is on each side:

| Side | Used for |
|---|---|
| 0 | Starting the game: loader, main program, title, intro, character selection; also the victory and defeat endings |
| 1 | Raids and the princess scenes |
| 2 | The map, which you return to after everything else, plus events, Robin Hood and sieges |
| 3 | Jousting |

With two drives, the fewest swaps come from leaving side 2 in drive B for the whole game and changing only drive A:

1. Insert side 0 in drive A and side 2 in drive B, then type `RUN"-DEFEND`.
2. When the game asks for side 1 (raids, princesses) or side 3 (jousts), put it in drive A. The map keeps loading from drive B without asking.
3. Put side 0 back in drive A when the game asks for it at the end.

### The ZX0 version (three sides)

The ZX0 build puts everything that happens around the map on side 0, together with the start of the game and the endings:

| Side | Used for |
|---|---|
| 0 | Starting the game, the map, events, battles, Robin Hood, sieges, and the victory and defeat endings |
| 1 | Raids and the princess scenes |
| 2 | Jousting |

So you only swap for raids and jousts. With two drives, keep side 0 in drive A for the whole game and put side 1 or side 2 in drive B when the game asks; you never need to touch drive A.

## Pictures

Some of the pictures in `DEF/` have French words drawn into them, for example the labels on the character selection screen (`NAMES.DEF`) and the map screen (`TACTMAP.DEF`). These have to be changed in the picture itself, not in the text files.

- [`translate_pictures.py`](tools/translate_pictures.py) makes the English pictures: it reads each one from `CPC_Improved_FR/DEF`, wipes the French words and draws the English ones in the artist's own small font, and writes it to `CPC_Improved_EN/DEF`. To change a word or add another picture, edit the script and run `python3 tools/translate_pictures.py` from this folder (add `--preview somefolder` to also get PNGs to look at), then `tools/build.sh`.
- [`defpic.py`](tools/defpic.py) converts a picture to a PNG and back, for edits by hand in a paint program: `python3 tools/defpic.py topng X.DEF X.png` and `python3 tools/defpic.py todef X.png X.DEF --like X.DEF`. It needs Pillow (`pip3 install pillow`).

Done so far:

| Picture | French | English |
|---|---|---|
| `NAMES.DEF` | Prestige, Joute, Epée; Faible, Moyen, Bon, Fort; Choisissez un personnage | Leadership, Jousting, Swordplay; Weak, Fair, Good, Strong; Choose a character (and the artist's "Ivanohe" is now "Ivanhoe") |
| `TACTMAP.DEF` | est (à), Prestige, Joute, Epée, Revenus, Trésor, Armée | is (in), Leadership, Jousting, Swordplay, Income, Treasury, Army |

## Goals

- English translation of the CPC version, in `CPC_Improved_EN` (the text is in its `ASM/TEXTE_*.ASM` files)
- Re-use the CPC source as the basis for the ZX Spectrum Next remake (both machines are Z80-based)

## Sources

[1] [Defender of the Crown CPC+](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4796) ([English translation](CPCRULEZ.FR_Forum_Posts/Defender_Of_The_Crown_CPC_Plus_EN.md))

[2] [Defender Of The Crown Improvements](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4830)

[3] [amstradz80code — Google Code Archive](https://code.google.com/archive/p/amstradz80code/): Megachur's improvements in `trunk/DefenderOfTheCrown/`, GNU GPL v3 ([source-archive.zip](https://storage.googleapis.com/google-code-archive-source/v2/code.google.com/amstradz80code/source-archive.zip))
