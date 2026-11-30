# Context for the Atari ST port: what the IBM PC port to the Next taught us

This note is for the Atari ST thread. It sums up the Spectrum Next version of Defender of the Crown built from the IBM PC booter's Tandy 1000 program (`Remake_Spectrum_Next/IBM-PC_Port`, complete as of 30 Nov 2026). It covers the Next techniques, tools, decisions and lessons that carry over to a port from the Atari ST version, and what to expect to change. The IBM PC port's own README (`Remake_Spectrum_Next/README.md`) has the full details.

## Where things are

```
Defender-of-the-Crown/
  Original_IBM/ega/GAME.DAT      the IBM PC booter's disk image, the IBM PC port's only input
  Original_IBM/Analysis/         the IBM PC version's analysis (GAME_LOGIC.md, DOC_vs_AB.md, ...), with Graphics/ and Sound/ beside it
  Original_Atari/                the Atari ST version and its analysis (the other thread)
  Remake/                        the Mac remake (C, SDL3): the IBM PC port's reference, routine by routine
  Remake_Spectrum_Next/
    README.md                    both Next versions; mostly the IBM PC one
    IBM-PC_Port/                 build.sh, src/ (Z80), tools/ (Python), test/, build/sd/DOTC-IBM/
    Atari-ST_Port/               this one
    Territory_Editor/            TERREDIT.BAS (the territory editor) for both versions: its text, make_bas.py, terr_dat.py, build.sh
    test_videos/                 the user's recordings of the IBM PC port on his Next
    Defender_of_the_Crown_for_Spectrum_Next_Player_Guide.pdf
```

**Names:** the IBM PC build is `DOTC-IBM`: its SD card folder `build/sd/DOTC-IBM/` holds `DOTC-IBM.NEX` and `DOTC-IBM-TEST.NEX`. The Atari ST build should be `DOTC-ATARI` (`DOTC-ATARI.NEX`), so both can sit side by side on the card. Files inside a game's folder (`DOTC_GFX/`, `TERR.DAT`) are opened relative to it, so they keep their names.

The IBM PC port reads everything from the player's own `GAME.DAT` at build time, so the repository has no game data in it. Do the same for the Atari ST: convert from the user's own Atari ST files in a build script.

## Working with the user (Brett)

- **Git:** he handles the repository himself. Don't commit or push.
- **Markdown:** never add a line saying the game's own files aren't included (or anything about them) to any markdown. He removes it every time.
- **READMEs:** he edits them on his Mac (he wrote the TL;DR). Before overwriting one, compare the Mac's copy with yours and merge his edits.
- **Testing:** he tests on his real Next (with an RTC set by NXTP at boot), records videos in `test_videos/`, and reports what he sees. HDMI at 50 Hz.
- **The original's rules:** when the original does something surprising, he prefers the original's coding rules (for example, how often the computer lords hold tournaments). Ask before "improving" the gameplay.
- **Credit card:** the opening shows a card of the Next's own after the original's credits: "ZX Spectrum Next remake using Claude Opus 5.5, Nov. 2026".
- **Players' keys** (he settled these; keep them the same in the Atari ST version):
  - the cursor keys move, and two together give a diagonal (the Next has no numpad, so the README never mentions one);
  - Enter, or any fire button, chooses;
  - **S** skips: the opening up to the choice of character, Sherwood, and the tournament's fanfare and ride-in. S rather than Enter, so the skip can't also choose in the box that follows;
  - **V** switches between pixel-exact (the default) and the picture stretched to 4:3 by the copper;
  - held keys repeat;
  - Kempston/MD joysticks in either port work as the cursor keys and Enter.
- **Documents:** there's a Player's Guide (a Docs artifact, exported to the PDF beside the ports) and a territory editor (below); the Atari ST version will want both.

## The Next, as the IBM PC port uses it

### Screen
- Layer 2 at 320×256, 256 colours, stored a column at a time (each 8K page holds 32 columns of 256 bytes). The game's 320×200 picture starts at row `TOP` = 28.
- Two Layer 2 screens: banks 20-24 and 25-29, which are pages 40-49 and 50-59. The game draws on the back page, then `present` copies only the columns that changed to the visible one, by DMA.
- The palette: the Tandy's 16 colours become Next 9-bit colours (`tools/convert.py` `to_333`).
  - The user found two light blues hard to tell apart over HDMI, so a Tandy level of 170 maps to Next level 4 ("darken all mid colours").
  - The Atari ST's palette is 3 bits a channel (512 colours) on the original ST, the same as the Next's RGB333. Its colours should map exactly: check whether the files need STE's 4-bit values.
- 4:3: the copper can stretch the picture's 200 lines over the display's height. V toggles it, and pixel-exact is the default.

### Memory (8K pages through the MMU, NextRegs 50h-57h)
| Pages | Holds |
|---|---|
| 0, 5 | the program, A000h-DFFFh (stack at DE00h) |
| 1, 2, 3, 4, 19, 23 | the overlays: raid, setup, war, conquest, siege, tournament |
| 6-9 | the sword fight and battle sprites (Ba) |
| 12-14 | the data segment, at 4000h (DSEG) |
| 15 | THE END, the strength bars, the sparks (Bb) |
| 16-18 | the music data |
| 20-22, 24-36 | the font and other sprite sheets, the portraits |
| 37-39 | the sprite slots' saved backgrounds |
| 40-59 | Layer 2, the screen and the back page |
| 60-83 | the scene pool: each scene's sprites loaded from the card when needed (siege 60-62, tournament 60-66, lane 67-78, ladies 60-76, romance 60-71, window 60-64), and the saved back page |
| 84-91 | the map, a byte a pixel |
| 92-95 | the spare picture buffer |

- **Slot 7 (E000h) is the window.** Data in other pages is reached by mapping its page there.
- **Overlays:** 8K pages that run at 2000h.
  - Each overlay includes `defs.asm` and `build/main_syms.asm`, which `tools/syms.py` builds from the program's map.
  - The program calls into them through stubs: `call ovl_go` / `db page` / `dw entry`, where each entry is a jump table at 2000h.
  - zxbasm has one label space, so an overlay's labels must not clash with the program's. Give each overlay its own prefix.
- **Pictures** are files on the SD card (`DOTC_GFX/CA.PIC`-`CT.PIC`), each 4 pages of 4-bit pixel pairs plus 16 palette registers. They're loaded when shown, and the most-used ones are kept in memory.

### Sprites and drawing
- **The sprite file format** (`tools/convert.py`, `sprite_blob`):
  - Each item has a header: kind, flags, width (a word), height, and `adv`.
  - The flags: bit 0 masked; bit 1 runs format; bit 2 a wide sprite split into strips, continued in item `adv`.
  - The runs format is column by column: the first row, the row count and the length, then pairs of a solid run (its count and pixels) and a gap (its count).
  - Runs are on for the battle and sword fight sprites and every scene file. Items over a page are split into strips numbered 64 and up.
- **The blitter** (`gfx.asm`) copies runs with an unrolled block of 64 LDIs (`ldi_n`). It's the hot path.
- **Sprite slots:** 12 slots, each 8 bytes. `sprites_draw` saves what each slot covers, then draws, and `sprites_erase` puts the background back.
- **DMA:** a 16-byte zxnDMA program, `dma_copy`, sent by `dma_go` with 16 OUTIs. The source address goes at offset +2, the destination at +11, and the length at +4.
- **Speed:** a sword fight frame takes 25-35 ms to draw. The original drew in no time and then waited 3 retraces.
  - `pace_wait` waits until the frame is due, so the drawing time comes out of the wait and the frames keep the original's pace.
  - The first frame of an animation is held for the original's wait (`pace_reset` / `pace_held`), so keys are read at the same moments.
  - `present` skips its retrace wait if a retrace already passed since the last present.

### Timing
- CTC channel 0 interrupts about 1,709 times a second through the hardware IM2 controller. The interrupt routine (`ctc_isr`, `sys.asm`) keeps the original's three clocks: the 18.2 Hz BIOS ticks, the 60 Hz retrace and the music driver's rate.
- **Lost interrupts:**
  - The Next holds only one pending interrupt. Big DMA copies stop the CPU, and interrupts are off while esxDOS reads a file, so interrupts were lost.
  - The music slowed audibly in the storming battle after a siege, and only there.
  - **The fix:** CTC channel 1, in counter mode (control 45h, time constant 0), counts channel 0's periods, since channel 0's ZC/TO triggers channel 1. Each interrupt reads how many periods passed and catches up. Keep this from the start.
- **Random numbers:** the original seeds from the time of day. The Next reads its RTC through esxDOS `M_GETDATE`.
  - Without a clock, or with it unset, the seed would be the same every game, because the ticks since loading are always the same.
  - So the game then reseeds when the player chooses a character, from how long they took (`clockless_seed`).

### Sound
- **AY 0** plays the music: the Tandy driver, ported to Z80, with each Tandy tone and volume mapped to the AY's (`ay_period.bin`, `ay_volume.bin`).
- **AY 1** plays the PC speaker's tunes and beeps.
- After the intro, the game moves on when the Tandy music ends, which is earlier than the speaker timing the Mac remake waits for. The tests allow for this.
- **For the Atari ST:** the ST's sound chip is a YM2149, which is register-compatible with the AY-3-8910 in the Next's Turbosound. The ST's music data and its player's register writes should play almost directly on an AY, with no tone mapping. The ST and the Next clock their chips differently (2 MHz against about 1.75 MHz), so tone periods need scaling, or the AY's clock set to match if the Next allows it. Any digitised samples need separate handling: the Next has a DAC (Covox/SpecDrum ports, or DMA to the DAC).

### Input
- **Keyboard:** the interrupt latches the 8 keyboard rows (`key_latch`) into `key_seen`, so a quick tap between the game's reads still counts. `scan_keys` merges what's latched with what's held.
- **Repeat:** a held key repeats, after a 9-tick delay, then every 2 ticks.
- **Diagonals:** two cursor keys held together (bits 3-6 of the held keys) give the numpad codes the original reads:

  | Held | Gives |
  |---|---|
  | up + left | 7 (47h) |
  | up + right | 9 (49h) |
  | down + left | 1 (4Fh) |
  | down + right | 3 (51h) |
- **Joysticks:** NextReg 05h sets the joystick modes (MD1 48h, MD2 22h, keeping bits 05h, restored on quit). Ports 1Fh and 37h give bit 0 right, 1 left, 2 down, 3 up, and 4-6 fire. A port reading FFh means nothing is connected.

### Files and packaging
- `tools/make_nex.py` packs the program and its data pages into `DOTC-IBM.NEX`.
- esxDOS file calls go through `files_on` / `files_off`.
  - `load_file` reads into pages through slot 7, and turns the border red when a file is missing.
  - The optional territory file restores the border, so a missing one doesn't show red.
- `build.sh` makes two NEX files:
  - `DOTC-IBM.NEX`, the game;
  - `DOTC-IBM-TEST.NEX`, built with `#define ENDTEST` through `src/main_test.asm`, which adds W, L and H at the orders to reach each ending (won; lost to a rival; home castle lost).

  zxbasm supports `#ifdef`/`#define`. The overlays are assembled against each build's own symbols.
- **The territory file** (the Mac remake has `Territories.ini`; the user asked for the same on the Next):
  - `TERR.DAT` sits beside `DOTC-IBM.NEX`: a +3DOS header (for loading at 49152), then 16-byte records. The first is "DOTC TERRITORIES"; then come territories 1-18, each with its name (12 letters), a castle flag, its gold and its vassals, then a 0.
  - The game reads the file at startup into the territory table. Values over 127 are ignored, and it skips the header if there is one.
  - `TERRDEF.DAT` keeps the game's own values, for the editor's reset.
  - `TERREDIT.BAS` lists the territories and edits gold and vassals; S saves, R resets, Q quits.
  - Every prompt is kept to 32 columns with room for the answer, because a wrapped input line scrolls the screen. The user caught that.
- **The editor is shared**, in `Remake_Spectrum_Next/Territory_Editor/` (its README has the details). Its `build.sh` makes `TERREDIT.BAS` from `TERREDIT.txt`. A version's `build.sh` runs it and copies `TERREDIT.BAS` beside the `.NEX`. Its converter writes `TERR.DAT` and `TERRDEF.DAT` with `terr_dat.territories_file()`, passing the game's own 18 names, castle flags, gold and vassals. The Atari ST version should do the same, rather than keep its own copy of `make_bas.py`.
- **`make_bas.py`** (in `Territory_Editor/`) turns BASIC as text into a +3DOS `.BAS` file that autostarts. Its output matches Remy Sharp's `txt2bas` byte for byte, without needing Node. It knows only the 48K keywords, which NextBASIC runs as they are.

## How the IBM PC port was checked

- **`test/run_nex.py`** runs the `.NEX` on a Python Z80 emulator (`pip install z80`) with a model of the Next around it:
  - the MMU, the NextRegs, Layer 2 and its palette, the DMA (2 T-states a byte), the AY;
  - the keyboard and joysticks;
  - the CTC and IM2, holding one interrupt and losing the rest as the Next does, with channel 1 counting;
  - the esxDOS calls, including `M_GETDATE`, with a `no_clock` switch.
- **The reference:** `test/ref` builds the Mac remake's own game, drawing and sound code without SDL, on a virtual clock. It records every screen it shows in Tandy mode, plus the times of its key reads ("marks").
- **Comparing:** the Next must show the same screens pixel for pixel, each first shown within a slack of the reference's. Pokes into the data segment set up scenes such as a siege, a rescue or an ending.
- **Keys during fights:** time-based key injection fails in fights, because drawing speed differs. The answer was a count mode (`REF_POLL_N`): a key is given on every Nth "paced" read (reads 30 ms to 0.25 s after the previous one). A run of quick reads (a flush) only resets the count when the read before it was also quick, and reads while a given key is still held still count. `REF_POLL_LOG` logs the reference's reads for comparison.
- **There are 12 checks:**
  1. the music driver against a Python copy of the Mac remake's, after every interrupt;
  2. the opening, three ways;
  3. the first month;
  4. the months;
  5. buying and conquest;
  6. a siege;
  7. a tournament;
  8. a raid;
  9. a rescue;
  10. the won ending;
  11. the ending lost to a rival;
  12. the ending lost with the home castle.
- **For the Atari ST:** there may be no Mac remake to compare against. The equivalent would be a reference built from the ST analysis, or recordings from an ST emulator (Hatari can save screenshots and run headless). Decide early how the port will be checked, because the screen-by-screen comparison caught most of the bugs.

## Bugs worth remembering (Z80 pitfalls that happened)

- **`dsp`** (DSEG + offset) clobbered DE, so Greek Fire divided by 4000h and killed no one. Helpers must say what they keep.
- **`cm_swing`** used IX as a table pointer while something it called clobbered IX. Keep such pointers in memory.
- **`load_sprites`** used a 10-byte stride instead of 6. Only entry 0 worked, so a stride bug hid until scene 1.
- **The blitter's width counter** (`bl_w`) counts down to 0 during the blit. A routine that read it afterwards drew the lady's strips on top of each other, so read sizes from the item header (`item_size`).
- **The siege's wall damage** disappeared the next day, because the back page wasn't saved (`save_back`) after each day.
- **The model had the same page in two MMU slots** and didn't keep them coherent (the menu bar went missing). That was a test bug, not a game bug: suspect the model too.
- **A failed build left the old `.NEX`** in place (the folder had been renamed, so `../Original_IBM` vanished). Check for errors after every build.

## Decisions and facts about the game (from the IBM PC code; check the ST's)

- **Computer lords' tournaments:** each Saxon holds one 1 time in 8 a month, from 1150 on. The user remembered them as more frequent in the CGA version, but chose to keep the coded rate.
- **Targets:** the computer lords never weigh gold when choosing what to attack. Gold only picks where they build castles.
  - Unowned land scores 1000 minus the steps to it; ties go to the first one found.
  - Another lord's land scores attacker strength minus defenders plus enmity. More vassals make it less attractive.
  - A castle counts only with a catapult.
  - The user noticed this when he made a territory rich with the editor. The ST version may differ: worth checking in its code.
- **Homes:** the six castle territories are fixed: Saxons Cumbria, Nottingham and Clwyd; Normans Norfolk, Buckingham and Cornwall. Which lord gets which is random each game. The player is always side 1, and his home is one of the three Saxon castles.
- **The joust:** a narrow hit always counts, as in the IBM PC CGA and Tandy programs (the EGA program can refuse it).
- **The Enemy strength bar:** its sprite's fill runs past the point where shortening starts (x 280), so a small piece stays at the right end. That's the original's own drawing, and the Mac remake keeps it as a quirk.
- **A hanging music note** now and then is the original's too.
- **Endings:** you win with all three Norman castles. You lose if a Saxon rival holds them or your home falls. Each ending shows THE END (Bb item 6), then asks to play again.

## What will change with the Atari ST as the basis

- **No Z80 to follow:** the ST's code is 68000, big-endian, so there's no routine-by-routine port of existing x86 code through a C remake. The work becomes: understand the ST's logic from its disassembly, then write Z80 for it, much as the Mac remake did for the PC.
- **Pictures:** ST low resolution is 320×200 in 16 colours, held as 4 interleaved bitplanes, 16 pixels per group. Convert them to the Next's layout at build time, like `convert.py` does for the Tandy's 4-bit pairs. The Layer 2 layout, `TOP`, the palette loading and `present` can all stay.
- **Sound:** the YM2149, as above. This is the biggest win, so the music should be closer to the original than the Tandy conversion.
- **Reusable as is** (from `IBM-PC_Port`):
  - the Layer 2, DMA, MMU and overlay machinery;
  - the interrupt and timekeeping, including channel 1 counting;
  - keyboard, joystick, S and V handling;
  - the esxDOS file code;
  - `make_nex.py`, `make_bas.py`, the territory editor idea, `build.sh`'s layout and the test model;
  - the sprite runs format and blitter, if the ST's sprites can be converted to it.
