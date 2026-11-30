# Defender of the Crown - Spectrum Next remake, from the Atari ST version

A version of Defender of the Crown for the ZX Spectrum Next, in Z80 assembly, built from the **Atari ST** version (1987): its program `DOC.TOS`, its pictures and its music. The ST's hardware is close to the Next's:
- **Colours:** the ST shows 16 colours from 512 (3 bits a gun), which are exactly the Next's RGB333, so every colour comes out as on the ST.
- **Screen:** its 320×200 screen fits Layer 2's 320×256 pixel for pixel.
- **Sound:** its sound chip, a YM2149, is the twin of the AY-3-8910 in the Next's Turbosound.

The Atari ST version's analysis (its disk, file formats, protection and sound) is in [../../Original_Atari](../../Original_Atari).

## TL;DR Summary
Run `./build.sh`, then copy the `DOTC-ATARI` folder in `build/sd/` (it holds `DOTC-ATARI.NEX` and the `DOTC_GFX` folder) to your SD card and run the NEX file.

## Status: the opening, a new game and the month's screen
`DOTC-ATARI.NEX` plays the ST's opening, as the ST shows it:
- the presenters' card;
- the title, its colours cycling;
- the credits and the story on the parchment over the landscape, to tune 0;
- the choice of character, with the ST's own pointer (a dagger);
- the welcome;
- Sherwood Forest's two pages, to tune 1.

The screens are paced as on an American ST at 60 Hz (the one in Hatari's recording), which the game was timed on, so Sherwood Forest ends as its music does. The opening's own pages stay up a third less than the ST's, so its last page goes as its tune ends; on the ST, the last two story pages are silent.

As on the ST, the button during the credits cuts them short and goes to the choice of character, and Sherwood Forest is then left out.

Then a new game is set up as the ST sets it up: your home castle, the other lords and their characters, the ladies, the armies and the garrisons, the month's turns. It's checked byte for byte against the ST's own program.

Then the months begin. On your turn you see the ST's month screen, pixel for pixel as the ST draws it:
- the map, each territory in its lord's colour, with your position, your home and the castles;
- the status panel: your face (which changes with how you're doing), your name, where you are, your skills, your income and your army, and your lady if you have one;
- the date;
- your treasure, counted up to its new total;
- the orders' menu, each order lit as the pointer passes over it.

So far **End Turn** and **Buy Army** work. End Turn ends your turn, and the month goes on to the next. Buy Army replaces the orders with the ST's buying menu: soldiers (1 crown), knights (8) and catapults (15) for your home castle's garrison, one at a time with the left button (Enter, fire) or five with the right (Space, or the mouse's right button), or sold back with the Buy / Sell switch (no more than you bought); without the gold, the ST's own page says so. Continue ends your turn, as on the ST. A castle (20) asks you to select one of your territories on the map, as the ST does, and builds it there: the territory's gold goes up by 2, and its garrison by 10 soldiers. The other orders bring the menu back for now.

The other lords now take their turns as the ST's lords do: each one's income, then the ST's choice of what to do. They muster men and build castles with their gold, raid a Saxon lord's castle (a Norman lord takes 4/10 of his gold, or carries off his lady), march home, and attack: the ST's search for the best territory within four steps, an open territory taken from its vassals, a battle worked out round by round as the ST works it, and a castle besieged first, its catapults throwing stones, fire and plague until the wall is down, then stormed. Each territory taken flashes on the map as on the ST. With the same random numbers, the tables after each of your turns match the ST's, byte for byte, for the first four turns. A lord besieging your castle brings the ST's pages (your home: the warning; another castle with your army next to it: the ST's question on the map, whether your army goes in), then, once his catapults have done their work, the ST's siege scene: his army marching, then your castle with the siege engines, the wall's damage and, beside a Saxon castle, the catapult moving. A lord attacking your castle or your army brings the ST's battle screen: BATBACK's field with each side's soldiers and knights, the numbers of men left, and the "How shall we fight?" menu (Wild Retreat only when you attack), lit under the pointer; it chooses Stand & Fight itself after about 2.5 seconds, as the ST's does. Each month, an event falls to one lord, as on the ST: men deserting, lands rising or changing sides, gold lost or found, catapults lost, knights joining, men going over to another lord, each with its scene and the ST's page. Each month, the lord an event falls to is chosen as the ST chooses him (each lord's number, his luck, falls month by month; checked against the ST), but the ten events themselves aren't in yet. The game ends as the ST's does, checked after each lord's turn (`f_52F2`): with the three Norman castles yours, the crowning (four pages, then the crowning scene with its crown); with your home lost, or one lord holding all of England, the last battle (your castle in flames, the catapult moving beside it as the ST's blank moves it, and two pages). Then a new game begins with the choice of character, as on the ST. Both endings' screens are the ST's, pixel for pixel (with the ownership poked on both).

The keys:
- **A PS/2 mouse:** moves the pointer, one pixel for each count as the ST's mouse did. Its left button is the ST's mouse button, and its right button is the ST's right button.
- **The cursor keys** (or a joystick): move the pointer, faster as they're held.
- **Enter** (or a fire button): the ST's mouse button. It chooses the character and the orders, and during the opening it cuts the credits short.
- **S**: skips, as the button does in the opening's waits (the credits, the title, the pages), but never chooses.
- **Space**: the ST's right mouse button, for the places the game uses it.
- **V**: switch between pixel-exact (the default) and the picture stretched to 4:3.
- After the opening: **Left / Right** for the pictures, **Up / Down** for the tunes, **Enter** to play the tune again, **Space** to stop it.

## How it works
- **`tools/convert.py`** reads everything from your own Atari ST disk image (a raw `.ST` file) at build time:
  - **The disk's files:** read from its GEMDOS (FAT12) file system.
  - **The pictures** (`PICS/*.NQO`): unpacked as `DOC.TOS` does it (its routine at text+$4108), into `DOTC_GFX/<NAME>.PIC`. Each file is four 8K pages of 160 column pairs at 4 bits a pixel, then the picture's 16 ST colours and the flag byte that says which of them cycle. They're numbered as the game numbers them. `build/preview/` holds a PNG of each.
  - **`DOC.TOS`'s memory** (`tools/doctos.py`): its BSS, as its own start-up routine ($7960-$A93C) fills it, then its data segment (the game's text and tables). The converter interprets that routine's few kinds of instruction itself, so no 68000 is needed. The result (24,032 bytes) is loaded at 4000h (slots 2-4), with the ST's A4 at 6532h, so every variable and string keeps the original's offset from A4.
  - **The font:** ALPHA's fourth bitplane, 8×8 a letter (`build/font.bin`).
  - **The parchment:** PARCH's three bitplanes, as `DOC.TOS` paints them, become a Layer 2-shaped map of which layer is on top at each pixel. There's one for each page type: the big parchment and the strip along the bottom (`build/parch0.bin`, `parch1.bin`).
  - **The pointer:** `DOC.TOS`'s own sprite at $3878, a dagger (`build/pointer.bin`).
  - **The music** (`MUSIC.DAT`): decrypted with the key that the copy protection's program `P` leaves in the ST's memory (`build/music.bin`).
- **The opening** (`src/opening.asm`) follows `DOC.TOS`'s own routines:
  - the opening itself ($13962), the choice of character ($1004C) and Sherwood Forest ($13BF0);
  - **a parchment page** (`text_page`, $132E6): the parchment's three layers painted on the picture, each in one of the picture's own colours (its entry in the game's table of pictures), then the text, centred and word-wrapped as the original does it ($13580), in the first of those colours. The page stays for (letters ÷ 10) × 30 frames, or until the button.
- **Fades:** from the choice of character on, a picture fades out and in as the ST's does it: each gun one step a pass, two frames a pass out, one in ($4356, $440A).
- **Colour cycling:** the title's shimmer is the ST's colour cycling: every 8th frame, the colours that the picture's flag names move up one ($3AC4).
- **A new game** (`src/game.asm`): `DOC.TOS`'s own logic, ported routine by routine:
  - the hate between the lords ($542A), the player's home castle at random and his character there ($1004C), then the setup ($3228): the territories, the lords and their characters (shuffled), the ladies as wards, the armies, the garrisons, the month's turns;
  - it works on `DOC.TOS`'s own tables, kept where the original keeps them (A4 + offset) and as the 68000 keeps them (words high byte first), so they can be compared with the ST's byte for byte;
  - random numbers are TOS's own `Random` (the seed × 3141592621 + 1, its bits 8-31, the seed taken from the clock at first use, as TOS takes it from its 200 Hz counter), divided as the game divides them ($5C44, $5C6C, the shuffle $4542).
- **The mouse** (`src/sys.asm`): at each blank, the Kempston mouse ports' counts (X at FBDFh, Y at FFDFh) are read and their changes added up; `pointer_move` takes them, one pixel a count. Its buttons (FADFh) only count once it has moved, so a Next with no mouse plugged in can't read them as held.
- **The pointer:** moved by the mouse, or by the keys as the ST's own routine moved it ($3B2C), and kept to x 0-304, y 0-199 as the ST's own mouse handler keeps it ($32CE), drawn on the screen with what it covers kept. It's moved once each frame of the display, and drawn again only when it moves, while the Next's raster is below the picture and Layer 2 (lines 228-275), so it never flickers and moves smoothly.
- **The times between screens:** the ST took them to draw each screen (unpacking a picture, painting a page at 8 MHz). The Next takes far less, so each screen waits for the time Hatari's recording of the ST shows (`pace_until`). The recording is of an ST at 60 Hz: its drawing times are kept, and the code's own waits are counted in blanks at 60 a second too (`blanks`).
- **The timer** (`src/sys.asm`): CTC channel 0 interrupts about 1,709 times a second. Each whole 50th of a second is a vertical blank (`ticks`), as on a European ST (and the Next is a 50 Hz machine). The game's waits count a second count, at 60 a second (`blanks`), as on the American ST it was timed on: the ST's tunes keep the same speed at 50 Hz and 60, but its waits don't, so on a 50 Hz ST every page stays up a fifth longer than its music. A page shows for (letters ÷ 10) × 30 blanks (× 20 in the opening, `tp_rate`). Each 50 Hz blank runs the work of `DOC.TOS`'s own vertical-blank routine (its countdowns, the colour cycling) and the music driver, and latches the keys. CTC channel 1 counts channel 0's periods, so interrupts lost while a file is read still count.
- **The music** (`src/ym.asm`): the ST's own driver, ported from its 68000 code routine by routine. It keeps the YM's registers 0-10 exactly as the ST's driver does, and `ym_output` writes them to AY 0, in mono. Only the tone and noise periods are scaled for the AY's clock (a 16th of the Next's own, against the ST's 2 MHz). It runs every blank, as at 50 Hz on the ST. At 60 Hz, the ST's driver left out every sixth frame to keep the same speed, and the port keeps that logic too (`ym_60hz`).
- **The month** (`src/ov_month.asm`): `DOC.TOS`'s months ($3782, $D76A), the player's turn ($D7FE), its screen ($E69C, the map at $F442) and its orders ($A93E, $AAF4), ported routine by routine. The status panel's words and names are `DOC.TOS`'s own, read from its data.
- **The drawing** (`src/ov_gfx.asm`): the ST's own drawing routines, which the game uses for everything on the month screen: the sprite copy ($48D0: colour 0 left out), the stencil copy ($4A84: one plane of a picture, drawn in one colour, which colours the territories and draws the text), the filled and inverted rectangles ($5DA0, $5E7A), the letters ($5234), centred text ($137FC) and numbers ($50FC). The ST's routines work 16 pixels at a time across its four bitplanes; the port does exactly what they do to each pixel, quirks and all (a sprite is usually one column wider than asked, and every routine draws one more row than asked).
- **Picture slots:** as on the ST, the pictures the game draws from are kept in slots (`pic_slot`, $3CAE): six of them, each a picture file as read from the card.
- **Overlays:** the game beyond the opening is in overlays, 8K pages run at 2000h in slot 1, as in the IBM PC port: `ov_gfx` (the drawing) and `ov_month` (the month). The program calls them through stubs (`ovl_go`), and the file calls put the overlay back after paging in the ROM.
- **`tools/make_nex.py`**, **`tools/syms.py`** and **`tools/make_bas.py`** are the IBM PC port's.

### Memory
| Pages | Holds |
|---|---|
| 0, 5 | the program, its tables and the music data, A000h-DFFFh (stack at DE00h) |
| 2, 3 | the overlays: `ov_gfx`, `ov_month` (at 2000h while they run) |
| 12-14 | `DOC.TOS`'s memory, at 4000h: its BSS, then its data (A4 between) |
| 40-49 | Layer 2: the screen |
| 50-59 | Layer 2: the back page |
| 60-63 | the picture read from the card |
| 64-71 | the parchment's layers, the big page |
| 72-81 | the parchment's layers, the strip |
| 82-91 | the picture, unpacked, as the parchment pages are drawn over it (in the month: the screen under the menu) |
| 16-39 | the picture slots: six, 4 pages each |

## The checks
**`test/run_nex.py`** runs `DOTC-ATARI.NEX` without a Next, on a Z80 emulator with the IBM PC port's model of the Next around it. It checks:

1. **The music driver:** the eight tunes, one after the other, as the driver keeps its voices' state from one tune to the next. The Z80 port runs side by side with the **ST's own 68000 driver**, run on a 68000 emulator (`test/ym_ref.py`), a vertical blank at a time, at 50 Hz. After every one, the YM's registers 0-10 must be the same, the tune must be playing (or ended) in both, and the AY must hold the registers with the periods scaled. That's 39,235 blanks, through each tune's end or loop.
2. **The pictures:** each of the 43 must be, pixel for pixel and colour for colour, the ST's own.
3. **The opening:**
   - each of its 21 screens must be the ST's, pixel for pixel and colour for colour, and first shown within 0.15 s of when the ST shows it at 60 Hz: the time the ST took to draw it, from Hatari's recording, then the code's own waits at 60 blanks a second, the opening's pages at 20 blanks for ten letters (all are within 0.05 s); and the last page must go within a second of tune 0's end;
   - the pointer, moved and then still: drawn again only when it moves, each time on raster lines 228-275, and on the screen as the ST's;
   - then Cedric is chosen with the pointer, and his welcome and Sherwood Forest's two pages must be the ST's, for as long as the ST shows them at 60 Hz (1.50, 17.00 and 18.00 s), and tune 1 must be stopped after them;
   - and with the button pressed during the credits, the choice of character must come at once, with no Sherwood Forest after it.

4. **A new game:** with each of the four characters, and a seed for TOS's random numbers each (giving each of the three home castles), the game's tables after the setup must be, byte for byte, those of the ST's own program, run on the headless ST (below) with the same seed, character and clicks: the territories, the lords, the ladies, the armies, the garrisons, the lords' hate, the month's turns and the lords' numbers.
5. **The month:** Cedric chosen, as in check 4. Every screen the Next shows on his first turn must be one the ST shows, pixel for pixel: the map, the status panel, each step of the treasure's count, and the orders' menu. With the pointer on End Turn, the lit menu must be the ST's, and so must the screen once End Turn is chosen. Then the next month must begin.
6. **Buy Army:** a soldier, five with the right button, a knight without the gold (the ST's page), the switch to selling, a soldier sold, then Continue: every screen, the treasure and the home's garrison must be the ST's. (The headless ST doesn't play the digitised samples, so each ends at once there.)
7. **A castle:** with 30 crowns and Leicester given to the player on both machines, Buy Army's Castle: the map's question, his home and another lord's territory refused (with the ST's pages), then Leicester chosen and built. The castle, the gold, the garrison and the treasure must be the ST's, and so must the screens (but the pages', which their pace shows at other moments).
8. **The other lords' turns** (`test/turns.py`, run apart: `st` then `nx`): Cedric chosen, as in check 4, then End Turn on each of his turns. At each of his month screens, the game's tables must be, byte for byte, the ST's: the territories, the lords, the ladies, the armies, the garrisons, the turns, the lords' numbers, the hate, the month and the raids'. Seven turns, all the ST's: mustering, raids, marches home, attacks on open territories, battles, sieges, a lord besieging Cedric's castle and the battle against him (its menu left to choose itself, as the ST's does after 150 blanks), and the month's events. On the ST, Cedric's castle falls on the eighth, and the game ends (the endings aren't in yet). A battle against the player uses random numbers as its figures move, so the two only stay in step while the player takes as long to choose on both.

**`test/st_ref.py`** is the reference for the game: a **headless Atari ST** running `DOC.TOS` itself, from its first instruction, on a 68000 emulator (Musashi, through `machine68k`). It models as much of TOS and the ST as the game uses:
- GEMDOS's files (from the disk image), memory and the protection's `Pexec`;
- XBIOS's screens, palettes, `Random`, `Vsync` and `Supexec`, AES's few answers, and line-A's pointer;
- the palette registers, the sound chip and the 50 Hz vertical blank, which runs the program's own routines from TOS's queue.

The mouse is set as the program's own handler sets it. It runs the opening, the choice of character, Sherwood Forest and into the first month in a couple of seconds. It records every screen, and keeps the program's memory at any address asked for.

The parchment pages' expected screens come from **`test/pagemodel.py`**, which draws them in Python. **`test/st68k.py`** checks that model against **`DOC.TOS`'s own code**: it runs the program's routines on a 68000 emulator, with a small model of the ST's operating system, and every page of the opening and every character's welcome must come out the same, pixel for pixel. `python3 test/st68k.py` runs that check.

## Building on macOS
```
pip3 install zxbasic                 # Boriel's zxbasm assembler
./build.sh [path/to/image.st]        # default: ../../Original_Atari/Disk_Images/Defender_of_the_Crown.st
pip3 install z80 machine68k          # for the checks
python3 test/run_nex.py
python3 test/st68k.py                # pagemodel.py against DOC.TOS's own code
```
This writes `build/sd/DOTC-ATARI/`, the game's folder: `DOTC-ATARI.NEX`, with the pictures in `DOTC_GFX/`. The other files in `build/` are what the build makes on the way (`st_mem.bin`, `st_defs.asm`, `font.bin`, `parch0.bin`, `parch1.bin`, `pointer.bin`, `music.bin`, `music_driver.bin`, `pic_names.bin`, `main.bin`, `main.map`, `preview/`).

## Running
- **On the Next:** copy the `DOTC-ATARI` folder (from `build/sd/`) to the SD card, open it in the NextZXOS Browser and run `DOTC-ATARI.NEX`. It reads the pictures from `DOTC_GFX/`, beside it. It needs core 3.1.5 or later. If a picture can't be read, the border turns red.
- **The territories (for fun):** as in the IBM PC port, each territory's gold a month and vassals are in `TERR.DAT`, beside `DOTC-ATARI.NEX`, which the game reads when it starts. The build writes it from `DOC.TOS`'s own values (and the same as `TERRDEF.DAT`, the defaults), and copies the territory editor, `TERREDIT.BAS`, from `../Territory_Editor` (shared with the IBM PC port) beside it. Run `TERREDIT.BAS` from the Browser in the `DOTC-ATARI` folder to change them (see the IBM PC port's notes on its keys). The ST's gold is the IBM PC's, but its vassals differ in nine territories, so each game keeps its own `TERR.DAT`. The vassals are the garrison each territory starts with. The build writes `TERR.DAT` afresh, so keep your own aside before copying a new build to the card.
- **The disk image:** `Original_Atari/Disk_Images/Defender_of_the_Crown.st`, the one-disk version (its `DOC.TOS` is the original disk 1's, byte for byte). Two of its pictures were damaged on every dump found, and both have been patched into the image: `BATSPR.NQO` (the battle's menu, numbers and figures) with the copy on the original disk 2, and `LCSHAD5.NQO` (the love scene's candle-light frames) rebuilt from the Amiga version's `love3.scene` (see `Original_Amiga/README.md`). The build reads `.ST` and Pasti `.STX` images (zipped or not), and takes any damaged picture from another dump put beside the image, if one has it whole.

## Next steps
- **The orders:** Hold Joust, Seek Conquest, Go Raiding and Restart Game (`f_AAF4`), each checked against the headless ST as the month screen is.
- **The sounds:** Buy Army's, and the coins' as the treasure counts up (`f_123E6`, `f_123F6`, `f_10512`).
- **The computer's tournaments** (`f_1496E`), and **your own orders**: Seek Conquest, Go Raiding, Hold Joust and Restart Game.
- **The sounds of the sieges and battles** (`f_10512`, `f_10536`, `f_123EE`).
- **The other scenes' sprites** (`MENUSPR`, `SIDESPR` and the rest), drawn by the same ported routines as the month screen.
- **The digitised sound effects:** twelve samples (7.7-19.8 kHz), played through the Next's DAC.
