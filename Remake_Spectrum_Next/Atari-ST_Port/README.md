# Defender of the Crown - Spectrum Next remake, from the Atari ST version

A version of Defender of the Crown for the ZX Spectrum Next, in Z80 assembly, built from the **Atari ST** version (1987): its program `DOC.TOS`, its pictures and its music. The ST's hardware is close to the Next's:
- **Colours:** the ST shows 16 colours from 512 (3 bits a gun), which are exactly the Next's RGB333, so every colour comes out as on the ST.
- **Screen:** its 320×200 screen fits Layer 2's 320×256 pixel for pixel.
- **Sound:** its sound chip, a YM2149, is the twin of the AY-3-8910 in the Next's Turbosound.

The Atari ST version's analysis (its disk, file formats, protection and sound) is in [../../Original_Atari](../../Original_Atari).

## TL;DR Summary
Run `./build.sh`, then copy the `DOTC-ATARI` folder in `build/sd/` (it holds `DOTC-ATARI.NEX` and the `DOTC_GFX` folder) to your SD card and run the NEX file.

## Status: the first step, the pictures and the music
`DOTC-ATARI.NEX` doesn't play the game yet. It shows the ST's 43 pictures in their own colours, and plays its eight tunes with the ST's own music driver:
- **Left / Right:** the previous / next picture (the title first).
- **Up / Down:** the next / previous tune (tune 0, the opening's, first).
- **Enter:** play the tune again.
- **Space:** stop the music.
- **V:** switch between pixel-exact (the default) and the picture stretched to 4:3.
- **Joysticks:** Kempston/MD joysticks in either port work as the cursor keys and Enter.

Tunes 0, 6 and 7 end by themselves (after 59, 17 and 109 seconds). Tunes 1 to 5 loop, as in the game.

The keys are the IBM PC port's, and the game will keep them.

## How it works
- **`tools/convert.py`** reads everything from your own Atari ST disk image (a raw `.ST` file) at build time:
  - **The disk's files:** read from its GEMDOS (FAT12) file system.
  - **The pictures** (`PICS/*.NQO`): unpacked as `DOC.TOS` does it (its routine at text+$4108), into `DOTC_GFX/<NAME>.PIC`. Each file is four 8K pages of 160 column pairs at 4 bits a pixel, then the picture's 16 colours as the Next's palette wants them. `build/preview/` holds a PNG of each as the Next shows it.
  - **The music** (`MUSIC.DAT`): decrypted with the key that the copy protection's program `P` leaves in the ST's memory. The driver's music data (3,108 bytes: the notes' periods, the eight tunes, the arpeggios, the volume envelopes and the patterns) goes to `build/music.bin`, which the program includes as it is.
- **The pictures** (`src/gfx.asm`, from the IBM PC port):
  - A picture is read from the card into pages 60-63, unpacked onto Layer 2's back page, and copied to the screen by the DMA.
  - Its colours go into Layer 2's palette.
  - The rows above and below the picture are colour 0, as the ST's border was.
- **The music** (`src/ym.asm`) is the ST's own driver, ported from its 68000 code routine by routine:
  - **The commands:** notes, rests and holds, the speed, the note lengths, arpeggios, volume envelopes, vibrato, portamento, slides, transposing, the tone and noise mixing, drums, and the patterns' lists.
  - **The registers:** it keeps the YM's registers 0-10 exactly as the ST's driver does. `ym_output` writes them to AY 0 (in mono, as the ST's one chip). Only the tone and noise periods are scaled for the AY's clock, which is a 16th of the Next's own (1.75 MHz at 28 MHz) against the ST's 2 MHz. The scale follows the video timing, as the CTC's does.
- **The timer** (`src/sys.asm`): CTC channel 0 interrupts about 1,709 times a second. Each period adds its share of a 50 Hz frame, and each whole frame is one of the ST's vertical blanks, when the driver runs and the keys are latched. A European ST's colour monitor ran at 50 Hz, and the driver kept the same speed at 60 Hz by skipping every sixth frame, so the tunes play at the ST's speed whatever the Next's video mode. CTC channel 1 counts channel 0's periods, so interrupts lost while a file is read still count (as in the IBM PC port).
- **`tools/make_nex.py`**, **`tools/syms.py`** and **`tools/make_bas.py`** are the IBM PC port's.

### Memory
| Pages | Holds |
|---|---|
| 0, 5 | the program and the music data, A000h-DFFFh (stack at DE00h) |
| 12-14 | the data segment, at 4000h |
| 40-49 | Layer 2: the screen |
| 50-59 | Layer 2: the back page |
| 60-63 | the picture read from the card |

## The checks
**`test/run_nex.py`** runs `DOTC-ATARI.NEX` without a Next, on a Z80 emulator with the IBM PC port's model of the Next around it. It checks:

1. **The music driver:** the eight tunes, one after the other, as the driver keeps its voices' state from one tune to the next. The Z80 port runs side by side with the **ST's own 68000 driver**, run on a 68000 emulator (`test/ym_ref.py`, Musashi through `machine68k`), a frame at a time. After every frame, the YM's registers 0-10 must be the same, the tune must be playing (or ended) in both, and the AY must hold the registers with the periods scaled. That's 39,235 frames, through each tune's end or loop.
2. **The pictures:** the program shows all 43, from Right pressed 42 times. Each must be, pixel for pixel and colour for colour, the ST's own (`convert.py`'s unpacking, as `DOC.TOS` does it).

The driver takes about 8,600 T-states a frame on average (15,100 at most), under 3% of the CPU at 28 MHz.

## Building on macOS
```
pip3 install zxbasic                 # Boriel's zxbasm assembler
./build.sh [path/to/image.st]        # default: ../../Original_Atari/Defender_of_the_Crown.st
pip3 install z80 machine68k          # for the checks
python3 test/run_nex.py
```
This writes `build/sd/DOTC-ATARI/`, the game's folder: `DOTC-ATARI.NEX`, with the pictures in `DOTC_GFX/`. The other files in `build/` are what the build makes on the way (`music.bin`, `music_driver.bin`, `pic_names.bin`, `main.bin`, `main.map`, `preview/`).

## Running
- **On the Next:** copy the `DOTC-ATARI` folder (from `build/sd/`) to the SD card, open it in the NextZXOS Browser and run `DOTC-ATARI.NEX`. It reads the pictures from `DOTC_GFX/`, beside it. It needs core 3.1.5 or later. If a picture can't be read, the border turns red.
- **The disk image:** one picture, `LCSHAD5.NQO` (a frame of the love scene's silhouettes), is damaged on the disk image used so far. Its first 4.5 KB are zeros, so it shows almost blank, as it would on an ST from that disk. Another dump of the game would mend it.

## Next steps
- The game itself: the ST's logic from `DOC.TOS` (compiled Megamax C, so it reads well), ported to Z80 as the IBM PC port did the Tandy program's. First the opening (the title, the credits and the choice of character), then the month.
- The sprites: cut from the ST's sprite sheets (`MENUSPR`, `FACES`, `SIDESPR` and others) by `DOC.TOS`'s tables, into the IBM PC port's runs format and blitter.
- The digitised sound effects: twelve samples (7.7-19.8 kHz), played through the Next's DAC.
- How the game will be checked: the screens of an ST emulator (Hatari) as the reference, as the Mac remake was for the IBM PC port.
