# Territory editor

`TERREDIT.BAS` is a NextBASIC program that changes each territory's gold a month and vassals, for a different game. Both Next versions use it (`DOTC-IBM`, and `DOTC-ATARI` to come). Each version's build puts a copy of the editor beside its `.NEX`, with that game's own `TERR.DAT`, which the game reads when it starts.

## Using it
Run `TERREDIT.BAS` from the Browser, in the game's folder (such as `DOTC-IBM`). It lists the 18 territories with their gold and vassals, and marks the six with a castle (the lords' homes, whose garrisons the game sets itself, so their vassals aren't used).
- Type a territory's number, then its new gold and vassals (0 to 127). **Enter** alone keeps a value.
- **S** saves `TERR.DAT`. The game reads it the next time it starts.
- **R** brings back the values the game came with (from `TERRDEF.DAT`), then **S** to keep them.
- **Q** quits.

Without `TERR.DAT` the game plays with its own values, and it ignores a value over 127. A new build writes `TERR.DAT` afresh, so keep your own aside before copying a new build's folder to the card.

## The files
- **`TERREDIT.txt`**: the program, as text. Every prompt stays within 32 columns with room for the answer and the cursor, as a wrapped input line scrolls the screen.
- **`make_bas.py`**: turns the text into the `.BAS` file NextBASIC loads and runs: a +3DOS file that starts by itself. It knows only the 48K keywords, which NextBASIC runs as they are, and its output matches Remy Sharp's `txt2bas` byte for byte, with no Node.js needed.
- **`build.sh`**: makes `TERREDIT.BAS` from `TERREDIT.txt`. Each version's `build.sh` runs it, then copies `TERREDIT.BAS` into its SD card folder.
- **`terr_dat.py`**: the format of `TERR.DAT`, for each version's converter. The converter passes in the game's own names, castles, gold and vassals, and writes the result as `TERR.DAT` and `TERRDEF.DAT`.

## TERR.DAT
A +3DOS header: a CODE file for 49152, as NextBASIC's `SAVE ... CODE` writes it. After it come 16-byte records, 304 bytes in all:

| Record | Bytes |
|---|---|
| 0 | `DOTC TERRITORIES` |
| 1-18, the territories | the name (12 letters, padded with spaces), 1 for a castle (else 0), the gold, the vassals, 0 |

A game reads the file at startup, skipping the header if there is one, and checks that it starts `DO`. It then puts each value of 0 to 127 into its territory table. The IBM PC version does this in `terr_load` (`IBM-PC_Port/src/sys.asm`).
