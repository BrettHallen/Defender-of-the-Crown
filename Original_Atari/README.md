# Atari ST Defender of the Crown — analysis

Source: `Defender_of_the_Crown.st` (849,920 bytes).

## Disk
- Standard GEMDOS FAT12 floppy: 512-byte sectors, 10 sectors/track, 2 sides, 83 tracks. No custom track loader.
- The boot sector was overwritten by a "Sagrotan 4.14" anti-virus boot program at some point (harmless).
- This is a cracked single-disk compilation of the two-disk original (the game still contains "Insert other disk and press mouse button").

| File | Size | What it is |
|---|---|---|
| `DOC.TOS` | 106,502 | Game executable — Megamax C, unpacked, uncompressed |
| `MUSIC.DAT` | 52,224 | Encrypted sound driver + YM music + digitised samples |
| `P` | 56 | Protection stub (see below) |
| `PICS/*.NQO` | 43 files | Compressed 320×200×16 pictures |
| `DESKTOP.INF` | 478 | GEM desktop settings |

Extract with `python3 tools/st_extract.py Defender_of_the_Crown.st extracted`.

## Pictures (`.NQO`)
Unpacker is at `DOC.TOS` text+$4108.

| Offset | Contents |
|---|---|
| 0 | Layout mode: `1` = column-major (160 byte-columns × 200 rows); otherwise plane-major (each of the 4 bitplanes in turn, row by row) |
| 1 | Flag byte (stored at screen+$7D20, read after `Setpalette`) |
| 2–33 | 16 palette words, ST `0RGB` (3 bits per gun) |
| 34– | RLE: `$00 n` or `$FF n` = run of n × that byte (n=0 means 256); any other byte is a literal |

Output is a standard 32,000-byte ST low-res screen. `tools/nqo2png.py` converts them, and all 43 are in `analysis/png/`, with an overview in `analysis/contact_sheet.png`.

41 of the 43 files decode to exactly their file length.
- `BATSPR.NQO` has trailing zero padding after its data. It is fine.
- **`LCSHAD5.NQO` was lost on every known dump** (its five clusters held zeros and a stray piece of directory). `LCSHAD3`-`5` are not pictures but the love scene's candle light: each bitplane is one 1-bit frame, copied in turn into `ROOMWALL`'s plane 3 (text+$13F88), 12 frames in all. `LCSHAD5` (the last four) has been rebuilt from the Amiga version's `love3.scene` and patched into `Defender_of_the_Crown.st`; see `../Original_Amiga/README.md`. The image before that patch is `Disk_Images/_to_delete/Defender_of_the_Crown_before_LCSHAD5.st`.

Picture contents: title, Saxon/Norman castles (`SCASTLE`, `NCASTLE`, `SAXLONG`, `NORMLONG`), jousting (`GALLERY`, `SIDE`, `SIDESPR`, `JOUSTOP`, `JTOPSPR`, `GKNIGHT`), sword fighting (`INTERIOR`, `FIGHTERS`, `FSHADOW`, `COURT`), siege (`CATPULT1/2`), battle (`BATBACK`, `BATSPR`, `CHARGE1`), maps (`COMMAP`, `TACTMAP`, `TACTSPR`), UI (`MENUSPR`, `STATUS`, `PARCH`, `ALPHA` font sheet, `NAMES`), portraits (`FACES`), story scenes (`TRUMP`, `TENTS`, `PLOTTERS`, `CROWNING`, `BEDROOM`, `ROOMWALL`, `GIRL1/2`, `BDRMSPR`, `LCSHAD3-5`), and `SPRITES` (castle icons and "The End").

## Game code (`DOC.TOS`)
- Text $166AA, data $38AE, BSS $2532. Compiled with Megamax C.
- A4 is the data base: data offset X is at `X(a4)` and BSS is at negative offsets. A5 is the jump table at text+0.
- All game text is plain ASCII English in the data segment: event messages, story screens, credits, cast list, territory names, and menu captions.
- Picture slot table: initialised at text+$79C6 (16-byte records holding a pointer to the `.nqo` name). Loader at text+$3DB8, using `Dsetpath "pics"` then `Fopen`.
- Disassembly: `analysis/disasm/DOC_TOS.s` (addresses are text-relative).
- Decompiled: `analysis/decompiled/DOC_TOS.c`, by Ghidra 11.2.1 (510 of the 515 functions, jump-table thunks included). It's a reading aid, not compilable. Data and BSS are named by their offset from A4 (`B_1352` is -$1352(a4), `D_1ece` is $1ECE(a4)), strings are noted where they're used, and known functions are named.
- At start-up the program moves its data segment up past the BSS, so A4 sits between them: negative offsets are BSS, positive are data. Its tables (pictures, page types, letter widths, characters) are filled by one straight-line routine at text+$7960-$A93C.
- Picture numbers follow its table of pictures (0 ALPHA … 42 NAMES). Each entry holds the picture's slot and three parchment colours from its own palette. Pictures are unpacked into six screen-sized slots (`pic_slot` $3CAE); `show_picture` ($420E) switches the screen to a slot, fading if a flag is set ($4356 out, $440A in).
- The vertical-blank routine ($37C4, in the VBL queue) counts the game's waits down (50 a second on a European ST, 60 on a US one), cycles the colours a picture's flag byte names (every 8th blank, $3AC4), and lets the cursor keys move the mouse pointer ($3B2C).
- The opening: `f_13962` (card, title, credits and story pages), the choice of character `f_1004C`, Sherwood Forest `f_13BF0`. A parchment page is `text_page` ($132E6): PARCH's planes painted as stencils ($4A84) in the picture's colours, the text laid out by $13580 in the ALPHA font ($5234), shown for (letters ÷ 10) × 30 blanks.
- `Hatari_Recording/` holds a recording of the ST running the opening in Hatari, which the Spectrum Next port's timings are checked against.

## Protection
At text+$35FE the game builds the filename `A:p` with obfuscated arithmetic, then `Pexec`s it. Afterwards it reads system variable `$43A` as the 32-bit key for `MUSIC.DAT`. On this disk `P` is a cracker's stub that just stores `$46DE4E55` in `$43A`.

## Sound (`MUSIC.DAT`)
Loaded as $CD00 bytes, and every longword is EORed with the key (text+$10494). Decrypt with `python3 tools/music_dat.py extracted/MUSIC.DAT analysis/MUSIC_decrypted.bin analysis/samples`.

The decrypted blob is position-independent 68000 code plus data (`analysis/disasm/MUSIC_driver.s`):

| Offset | Entry |
|---|---|
| $0000 | Save/configure MFP |
| $007A | Restore MFP |
| $00C2 | Play digitised sample `d0` (Timer A interrupt at $16E) |
| $0135 | "Sample playing" flag |
| $0AC6 | Start YM tune `d0` |
| $0BB6 | VBL music player (installed in the VBL queue at $4D6) |
| $0CAE | Stop sample |
| $0CC0 | Stop music |

**YM music:** a 3-voice player with voice structs at $B30/$B5A/$B84 ($2A bytes each). Each frame it builds a register shadow at $FD0–$FDB and writes YM registers 0–10. It drops every 6th frame at 60 Hz to keep 50 Hz tempo. The song table at $117E has 8 entries (8 bytes each: speed byte, plus three pattern-list offsets); tune 7 reuses tune 0's voices.

**Samples:** 12 slots at $A66 (start/end offsets relative to $1BF4), about 45 KB of unsigned 8-bit PCM. Rates are set by MFP Timer A: 7680, 9600 or 19,819 Hz. Slots 7 and 8 loop. Playback uses the usual three-channel YM volume trick through a 256 × 8-byte register table at $1C6 (the polarity is inverted). WAVs are in `analysis/samples/`.

## Relevance to the Spectrum Next version
- **Palette:** the ST's 512-colour palette (3 bits per gun) is the same as the Next's 9-bit RGB333 palette, so every ST colour maps exactly.
- **Resolution:** Next Layer 2 320×256×8bpp can show the 320×200 pictures at native resolution, with no rescaling or recolouring.
- **Music:** the YM2149 is register-compatible with the Next's AY-3-8912 chips. Tone and noise periods need scaling for the clock (ST 2 MHz vs Next 1.75 MHz, ×7/8). The tunes could be converted by decoding the pattern format or by logging the register shadow each frame.
- **Samples:** the samples could be played through the Next's DAC (Specdrum/Covox ports), driven by DMA or the CTC.

## Open items
- A clean dump of disk 2 (tracks 80-81) would show the real `LCSHAD5.NQO`, to check the rebuilt one against.
- Decode the YM pattern/note format in `MUSIC_decrypted.bin` ($11BE–$1BF3) into a tracker-style listing.
- Identify what each of the 12 samples is and where the game triggers it.
- Map sprite sheets to their frame rectangles (the cut-out tables live in `DOC.TOS`).
