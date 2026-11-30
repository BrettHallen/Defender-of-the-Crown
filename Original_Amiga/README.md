# Amiga Defender of the Crown — analysis

Source: `Disk_Images/Defender_of_the_Crown_A.adf` and `Defender_of_the_Crown_B.adf` (901,120 bytes each).

This version is used as a reference for the Atari ST-based Spectrum Next port, and to restore what the ST disks have lost (`LCSHAD5.NQO`, below).

## Folder layout

| Path | What it is |
|---|---|
| `Disk_Images/` | the two Amiga disk images |
| `extracted/Defender1/`, `extracted/Defender2/` | every file on disks A and B (`tools/adf_extract.py`) |
| `analysis/png/` | each scene's background (`NAME.png`, or `NAME_palette.png` if it has none) and its sprites (`NAME_sprites.png`) |
| `analysis/contact_sheet.png` | all 21 backgrounds |
| `analysis/scenes.txt` | what is in each scene: colour cycles, animation sequences, sprites (`tools/scene.py info`) |
| `analysis/disasm/Defender.s` | the program, disassembled and annotated (`tools/amiga_disasm.py`) |
| `analysis/lcshad5/` | the rebuilt ST `LCSHAD5.NQO` and pictures of it (`tools/rebuild_lcshad5.py`) |
| `tools/` | the tools below |
| `AMIGA_SCENES_NOTES.md` | short working notes for the Spectrum Next port |

To make `extracted/` and `analysis/` again:

```
python3 tools/adf_extract.py Disk_Images/Defender_of_the_Crown_A.adf extracted/Defender1
python3 tools/adf_extract.py Disk_Images/Defender_of_the_Crown_B.adf extracted/Defender2
python3 tools/scene.py png analysis/png extracted/*/*.scene
python3 tools/scene.py contact analysis/contact_sheet.png extracted/*/*.scene
python3 tools/amiga_disasm.py extracted/Defender1/Defender analysis/disasm/Defender.s
python3 tools/rebuild_lcshad5.py Disk_Images/Defender_of_the_Crown_A.adf ../Original_Atari/Disk_Images/Defender_of_the_Crown.st analysis/lcshad5
```

## Disks
- Plain AmigaDOS OFS floppies, volumes `Defender1` (A) and `Defender2` (B). No custom track loader; the program reads files by name (`Defender1:love.scene`).
- Disk A is a cracked release: `s/startup-sequence` runs a crack intro (`c/by`, `c/mainscript`) before the game.
- Disk A: the program `Defender` (81,236 bytes), 16 scenes (`love`, `love2`, `love3`, `charge`, `closing`, `dead`, `gallery`, `joust`, `playerwin`, `playerwin2`, `saxonwin`, `splash`, `splash2`, `topview`, `trumps`), the fonts `def.crwn` and `defender`, and `dcintro`, `dcsmooch`, `dcsuccess`, `dcdefeat`, `dctour`, `kaklop.data`, `mud_d.c`.
- Disk B: 24 scenes (maps, siege, sword fight, raids, Sherwood, the character choice and others) and `dcbattle`, `dcrobin`, `dcsiege`, `dcswords`, `clang.dat`.
- The `dc*` files, `kaklop.data` and `clang.dat` are loaded by name by the program (`Defender1:dcsmooch`, `Defender2:Clang.Dat`); they look like music and sound data and have not been decoded.

## The program (`Defender`)
- An AmigaDOS hunk executable built with Manx Aztec C: hunk 0 code ($11618 bytes, 345 relocations), hunk 1 data ($1C04 bytes, 344 relocations), hunk 2 BSS.
- The start-up code ($FE4A) sets A4 to the data hunk + $7FFE. Globals, strings and calls go through A4: `jsr -$7F16(a4)` jumps through a table of `jmp $xxxxxxxx.l` at the start of the data hunk, and `pea -$75E2(a4)` pushes `"Defender1:love.scene"`. A5 is the frame pointer.
- The listing puts code at $0, data at $20000 and BSS at $30000. Every A4 reference carries a comment with the jump target, string or address it means.
- Error messages are in a table of pointers at $204A0 ("Really broken", "Out of memory!", …, "Couldn't make scene!" = 6, "GetScene Has Too Many Sheet Numbers" = 7), called by number through $189C.
- Scenes: `GetScene` ($611E) looks for the scene among those already loaded (by name), otherwise loads it ($62B4).

## Scenes (`*.scene`)
Not IFF and not compressed: raw Amiga bitplanes in Cinemaware's own container. The loader is $62B4, which calls $669E (header), $FD9E (background), reads the palette, then $6734, $67C8 and $697C. All 39 files parse to exactly their length.

| Part | Size | Contents |
|---|---|---|
| header | 10 | word 0 flags: bit 0 set = no background (the scene only adds sprites to the screen); the other 8 bytes are not used |
| background | 40,000 | unless flags bit 0: 5 bitplanes of 320×200 (8000 bytes each, plane 0 first), read in 2000-byte chunks |
| palette | 64 | 32 colour words, `0RGB`, 4 bits a gun |
| cycles | 2 + 14n | a word n, then n 14-byte records; probably colour-cycling ranges (+2/+3 look like the first and last colour: `love` 11–15, the candle; `splash2` 9–31) |
| sequences | 1 + … | a byte n, then n animations: a 6-byte header (word ?, word count, word id), then count 8-byte steps of x, y, frame (the high byte of the third word) and flags; a step of zeros ends one |
| sprites | 2 + … | a word n, then n sprites: width in 16-pixel words, height, a plane mask (the planes the sprite has data for), a fourth byte (unconfirmed; it looks like Amiga's PlaneOnOff), then width×2×height bytes for each plane in the mask, plane by plane |

A sprite with plane mask $10 carries plane 4 only. Drawn into the fifth bitplane, it moves every pixel under it from colour n to n+16. `love3.scene` uses this for its ten candle-light shapes on the bedroom wall, and `sword3` for twelve.

`tools/scene.py` decodes all of this. `info` lists a scene's parts, `png` writes its background and sprites, and `contact` makes a sheet of every background. As a module it gives `parse()`, `background_pixels()` and `sprite_planes()`.

## The ST's lost `LCSHAD5.NQO`, rebuilt from `love3.scene`
On the ST, `LCSHAD3`, `LCSHAD4` and `LCSHAD5` are not pictures. Each of their four bitplanes is one 1-bit frame of the love scene's candle light. DOC.TOS ($13F88) shows `ROOMWALL`, then copies each plane in turn (LCSHAD3 planes 0–3, LCSHAD4 0–3, LCSHAD5 0–3) into `ROOMWALL`'s plane 3, seven blanks apart. That moves the wall's colours 1–7 under the shape to the brighter 9–15. `LCSHAD5.NQO` (4963 bytes in the directory) is lost on every known ST dump: its five clusters hold zeros and a stray piece of directory, so nothing of it survives.

Compared with the Amiga's ten frames (`love3.scene` sprites 0–9), the ST's surviving planes show how the ST frames were made:
- LCSHADn's planes 1 and 3 are Amiga frames 2n−2 and 2n−1: the same shapes to the pixel (three pixels differ in all), one row lower and 9–14 columns further right than on the Amiga, with the wall's mortar lines cut out.
- Planes 0 and 2 are in-between frames. They match the shape halfway between their neighbours (the mean of the two signed distance fields) to within 2–4% of their pixels.
- The mortar "holes" are a fixed set of `ROOMWALL` colour-0 pixels, the same in every frame (wall colour 0 stays black instead of becoming colour 8).

So `LCSHAD5` = [between(7, 8), frame 8, between(8, 9), frame 9]. `tools/rebuild_lcshad5.py` makes it from disk A and the ST image:
1. It fits Amiga frames 4–7 onto the ST planes exactly. Frames 8 and 9 go where the Amiga's own sequence puts them, moved as much as frame 7 was (+10, +1). This placement is the one guess: the ST's moves for frames 4–7 are +14, +11, +9 and +10.
2. Mortar holes are taken from the ST frames where those cover the wall. The 245 colour-0 pixels under frames 8/9 that no ST frame covers are judged from their 9×9 neighbourhoods (nearest neighbours among the known ones).
3. It packs the four planes the way the ST's own files are packed (mode 1, column by column). Its packer reproduces `LCSHAD3`, `LCSHAD4`, `BDRMSPR` and `ROOMWALL` byte for byte. The palette is LCSHAD4's, since the game never shows these pictures' palettes.
4. It checks the in-between frames it would make for LCSHAD3/4 against the ST's own.
5. `--patch OUT.st` writes a copy of the ST image with `PICS/LCSHAD5.NQO` replaced in its own five clusters and its directory size set (4904 bytes). Nothing else changes, and it reads the result back to check.

The result is in `analysis/lcshad5/`: `LCSHAD5.NQO`, `lcshad5_frames.png` (the four frames), `love_shadow_sequence.png` (all twelve frames on `ROOMWALL`, as the game shows them) and `love_shadow.gif`. It has been patched into `../Original_Atari/Disk_Images/Defender_of_the_Crown.st`. The image before the patch is in `../Original_Atari/Disk_Images/_to_delete/Defender_of_the_Crown_before_LCSHAD5.st`.

## Tools
| Tool | Needs | What it does |
|---|---|---|
| `tools/adf_extract.py DISK.adf [OUTDIR]` | Python 3 | lists or extracts an AmigaDOS (OFS or FFS) disk image |
| `tools/scene.py info\|png\|contact …` | numpy, Pillow | decodes `.scene` files (format above) |
| `tools/amiga_disasm.py PROGRAM OUT.s [IMAGE.bin]` | capstone (`pip install capstone`) | loads and relocates a hunk executable and disassembles its code hunk, with Aztec C's A4 references annotated |
| `tools/rebuild_lcshad5.py DISK_A.adf ST.st OUTDIR [--patch OUT.st]` | numpy, Pillow | rebuilds the ST's `LCSHAD5.NQO` (above) |

## Open items
- A clean dump of the ST's disk 2 (tracks 80–81) would give the real `LCSHAD5.NQO`, to check where frames 8 and 9 were placed.
- Confirm the sprite header's fourth byte, the 14-byte cycle records, and the sequence header's first word in the program ($67C8 on, and the code that plays sequences).
- Decode the `dc*` music files, `kaklop.data` and `clang.dat`.
