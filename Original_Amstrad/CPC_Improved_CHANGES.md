# CPC_Improved_FR: Megachur's changes to the CPC source

What Megachur changed in Brice Rive's 1988–89 source between April and May 2012. This summary comes from three things:

- a line-by-line comparison of [`ASM_Original_FR/`](ASM_Original_FR) with [`CPC_Improved_FR/ASM/`](CPC_Improved_FR/ASM)
- Megachur's [`changelog.txt`](CPC_Improved_FR/ASM/changelog.txt) and build notes ([`Asm1.asm`](CPC_Improved_FR/ASM/Asm1.asm))
- the CPCrulez thread [Améliorations Defender Of The Crown](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4830) (saved in [`CPCRULEZ.FR_Forum_Posts/`](CPCRULEZ.FR_Forum_Posts), with an [English translation](CPCRULEZ.FR_Forum_Posts/Améliorations_Defender_Of_The_Crown_EN.md)) and the project's commit log on Google Code

This is not a version for the CPC Plus range (464 Plus, 6128 Plus, GX4000), even though the CPCrulez thread [Defender of the Crown CPC+](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4796) carries that name. There is no code for the Plus hardware: no ASIC unlock, no hardware sprites, no extended palette. It runs on an ordinary 64 KB CPC like the 1989 game. A Plus version was only discussed in the thread, and Megachur said he would do the ordinary CPC first.

## In short

- **Gameplay:** the same as the 1989 game, apart from the princess fix. The random number routine was also replaced, which changes the odds of everything the game rolls for. The changelog doesn't mention that.
- **Loading:** Brice Rive's own disk driver and copy protection are gone. The game loads ordinary AMSDOS files and can use drive A or B.
- **Code:** dead code is removed, routines used only once are moved into their callers, some firmware calls are replaced with faster routines of its own, and several routines run faster.
- **Source layout:** the source now builds with WinAPE's assembler. Each overlay (`INTRO`, `JOUTE`, `RAID`, …) is a separate source file, and all the game's text is in `TEXTE_*.ASM` files.

## Gameplay changes

### The princess bug (fixed)

Brice Rive himself listed this among his mistakes on the CPC version, in a note Megachur quotes in the thread: because of a last-minute bug you almost never see the princess scenes. Megachur committed the fix on 13 April 2012 (r482, "correction du bug des princesses").

In the code, the fix is in `LORDRLAD` in `SQUELET.ASM`. A lady can only be kidnapped through the Norman lords' raids, in `LORDRAID`. All of these have to happen:

1. a Norman lord raids, and picks one of lords 1–4 (the Saxons) at random
2. that lord is alive
3. that lord has at least 11 gold
4. the raid succeeds
5. that lord is married

If the lord is married, the 1989 code jumps to `LORDRLAD`, and that routine first rolled another 1-in-3 chance (`LD A,3 / CALL RND / CP 1 / RET NZ`). When that roll failed, the routine simply returned. The lady wasn't kidnapped, and no gold was stolen either: a married lord's successful raids came to nothing two times in three. Megachur commented those four lines out, so every successful raid on a married lord now becomes a kidnapping.

That is only part of the fix. When he announced it (7 April 2012, in the [first thread](https://cpcrulez.fr/forum/viewtopic.php?p=19867#p19867)), Megachur said there were several bugs, and that some things were missing too, for example the lord withdrawing when he marries. Now that the complete `SQUELET.ASM` and `DIVERS.ASM` can be compared, the 1-in-3 roll is the only gameplay change in either file. The rest of the fix must be in `EVENT.ASM` or `RAID.ASM`, which can't be compared yet (see below).

In his last post (6 May 2012) Megachur noted that kidnappings are still uncommon: they need a Norman lord to raid a Saxon castle, and the dice to fall on the lady rather than the gold.

### Random numbers (changed, not in the changelog)

`RND` in `BIBLI.ASM` returns a number from 1 to A.

- **1989:** it took the Z80's R register, shifted it right and XORed it with a byte of the program's own code. The pointer to that byte walked through &4000–&7FFF, one byte per call. It then reduced the result (0–255) into the range.
- **Megachur:** each call shifts one new bit, taken from the parity of R, into a one-byte seed. It keeps the seed's low 5 bits (0–31) and reduces that into the range. His comment notes that the largest range the game asks for is 21.

This change affects play:

- **It's biased towards low results for ranges above 16.** With range 21, results 1–11 come up twice as often as 12–21. The game uses that range for raid success, in `RAID_WON` in `SQUELET.ASM`. The old routine had only a small bias (with 21, results 1–4 were slightly more likely).
- **Successive results are linked.** Four of the five bits in each result are the previous result shifted left, so two calls in a row (as in a Norman lord's raid) are far from independent.

For the Mac and Spectrum Next remakes, follow the 1989 routine or the PC versions' own logic. Don't copy this one.

### Map display registers (fixed)

`AFFMAP` in `DIVERS.ASM` redraws the whole map. In the 1989 code it saved BC and then DE, but restored them in the same order, so it returned with the caller's BC and DE swapped. `SETMAP` in `SQUELET.ASM` protects itself by saving both registers around the call. `EVENT.ASM` and `JOUTE.ASM` call `AFFMAP` directly, and those files can't be compared, so whether the swap caused visible bugs is unknown. Megachur's `AFFMAP` doesn't save BC or DE at all; it leaves that to its callers.

### Other changes

These were raised in the thread but **not** changed. Megachur said in May that he had kept the original gameplay apart from the princesses.

- Conquering an empty enemy territory still means a fight in which you lose a soldier against nobody.
- One of the Saxon lords has one more skill point in total than the others.
- The sword fight is still hard to win.

The thread also says two things changed that can't be checked here, because `JOUTE.ASM` isn't in `ASM_Original_FR/`:

- **Joust animation:** Brice Rive said the joust sprite animation was too choppy. Megachur marked it fixed, apart from the last animation, which would need much more rewriting and perhaps new graphics.
- **Two "odd things":** on 11 April Megachur said he had deliberately removed two odd things along with the princess fix, but didn't say what they were.

### Known bug (not fixed)

From the changelog and Megachur's last post: when a lord moves into a region as its new master while you are in a region with a castle, your army goes into the garrison by itself.

## Loading

The 1989 game had its own disk system (`DISC.ASM`, 680 lines):

- Brice Rive's own driver for the floppy controller chip, with its own directory format on the disk.
- Files coded with an XOR from the R register (`DEFCODE`) and checked with a checksum.
- A motor timer, and the copy-protected disk format described in the README.

Megachur replaced all of it with a 180-line `DISC.ASM` that reads ordinary AMSDOS files through the firmware's cassette/disk vectors (CAS IN OPEN, CAS IN DIRECT, CAS IN CLOSE). Commit r481 on 13 April 2012 calls this "gestion du chargement en fichier (avec les vecteurs systèmes) gestion du lecteur".

- **Starting the game:** with `RUN"-DEFEND`. That runs a small loader (`new_loader.asm`), which turns off AMSDOS's own error messages and loads `MAIN.BIN` at &4000.
- **Disk sides:** each file name still starts with its disk side (`0`–`3`). The game remembers which side is in drive A and which in drive B, and tries the other drive before asking. So with two drives you swap disks less often. If neither drive has the side, it shows "Insérez la face *n*" and waits for a key or the joystick. Megachur added the drive handling on 2 April 2012.
- **Disk images:** the game is now on four standard data-format sides (`CPC_Improved_FR/DSK/`).
- **Leftovers:** the old driver is kept, partly commented out, as `NEW_DISC.ASM` (not used). `INIT.ASM` no longer sets up the disk motor timer.

## Code optimisations

Most of these are listed in [`changelog.txt`](CPC_Improved_FR/ASM/changelog.txt). They don't change what the game does.

- **Dead code removed:**
  - `SAVESCR`, `RESTSCR`, `AFFIMA`, `RGETVASS`
  - `WRTAB16` (its one use is now built into `TXT.ASM`)
  - `ADDHLAA`
  - the `AFFMESS` and `RGHT` text routines
- **Routines used only once moved into their callers:**
  - `RGETINC`, `SALAIRE`, `ISHERE`, `ISSAX`, `LTESTARM`
  - `REG_REG`, `REG_FAC`, `REG_DAT`
  - `JOUTINIT`, `JOUTRUMP`, `VUFILL`
  - the `ISO_VIER` test in `ATTAK.ASM`
- **Faster screen drawing:**
  - `NEXTLINE` (move down one screen line) is now an inline macro, `INLINE_BC26_HL`, so the drawing loops no longer call it.
  - The arrow save/restore copies with four `LDI`s instead of `LDIR`.
  - The font routine (`POLICE.ASM`) writes through HL instead of IY and has its own copies of the firmware's SCR CHAR POSITION and TXT SET CURSOR (`_lbc1a`, `_lbb75`).
  - The menu frame fills its background directly.
- **Constant-time lookups:** `GETLORD` and `GETREG` now find a lord's or region's record with a multiply by 16 instead of a loop. These are the two routines Megachur posted in the thread on 11 April 2012.
- **Names by table:** lord and region names (`GETLNAME`, `GETRNAME`), and the region prepositions shown on the map, now come from tables of addresses (`CHARACTERS_NAMES_IDX`, `LANDS_IDX`, `LANDS_PREPOSI_IDX` in `TEXTE_MAIN.ASM`). The old code counted through the strings with `GETSTR`. Several places in `SQUELET.ASM` that used `GETSTR` directly now call these routines.
- **Text positioning:** the map's text is positioned with a `TXT_LOCATE` macro instead of printing control codes through `AFFMESS`.
- **Named constants:** the region count is now `NB_REGIONS` instead of the literal 18.
- **Calls followed by RET:** replaced with JP where safe. Megachur noted in the thread that `PLACARD` and similar routines read their parameters from the stack, so not every CALL/RET pair can be changed.
- **Character choice:** `CHOOSEB` in `INTRO.ASM` is replaced by `CHOOSE` in `DIVERS.ASM`. The changelog calls `LD HL,(LORD) / LD (HL),A` in the old routine a bug. It wasn't one: `INTRO` is a separate overlay, and there `LORD` is the link table entry holding the variable's *address*, so the two instructions set the right variable. In `DIVERS.ASM` (part of `MAIN.BIN`) `LD (LORD),A` is right, so nothing changes in play.
- **Loading pictures:**
  - Loading a picture is now one call, `load_decomp_scr`: read, black out, decompress. Each overlay then sets the palette with `SETPAL` itself.
  - Music loads through `LOADMUS` rather than `READFILE` + `ON`.

## Source layout and build

- **Assembler:** the source now builds with WinAPE's assembler. Each file writes its own binary (`write direct "a:RAID.BIN"`), and `_compil.asm` builds each disk side in turn.
  - Names that are reserved words there are renamed: `PAUSE` → `WAIT_PAUSE`, `DIRECT` → `DIRECT_READ`, `MOD` → `MODULO`, `TITLE` → `TITLE_FILE`, `END` → `END_FILE`, `REPEAT` → `KEY_REPEAT`.
  - `:` in comments is changed to `-`, `SELECT` to `read`, and the Maxam-style macros and `DBXON`/`!` number tables to standard syntax.
  - Comments and labels are otherwise Brice Rive's.
- **Shared constants:** these are in `constant.asm`: memory map, number of regions and events, which side each overlay is on, the AMSDOS current drive at &AA00.
- **Firmware calls:** most now use names (`TXT_OUTPUT`, `SCR_CHAR_POSITION`) rather than addresses. The changelog lists the firmware calls still used.
- **Text:**
  - All the game's French text is now in twelve `TEXTE_*.ASM` files, one per part of the program (`TEXTE_MAIN`, `TEXTE_MENUS`, `TEXTE_EVENT`, `TEXTE_RAID`, `TEXTE_JOUTE`, …).
  - `MENUS.ASM` is left over and no longer built.
  - Megachur moved the text out so that it could later go into the 6128's extra memory banks. That never happened, but it is what makes a translation practical.
  - The text uses the game's own codes for accented letters: `[` = é, `]` = è, `^` = à, `&` = â, `\` = ê, `@` = î, `` ` `` = ô. `#F9` is a new line, `#FE` marks a menu choice, `#FD` inserts a name, `#FB`/`#FC` a number, and `#FF` ends the text.
- **Credits:** the credits screen (`TEXTE_INTRO.ASM`) adds "Optimisation : Megachur".
- **Debug option:** a `_DEBUG` assembly flag skips the introduction and shows registers.
- **Graphics files:** the build notes say `GKNIGHT.SPR` and `GALLERY.DEF` were taken from another copy of the game ("CACH"). Their data matches the files on the disk images; they just keep their AMSDOS headers.
- **Sound:** `SON.ASM` now assembles `DEFENDER.SON`, the sound effects, which Megachur had to recreate as source first. The result is identical to the 1989 file in `ASM_Original_FR/`.

## What the disk images contain

The four images in `CPC_Improved_FR/DSK/` (`DOTC_CPC_FACE0`, `FACE1`, `FACE2` and `FACE03`, for sides 0–3) are the ones Megachur attached to the thread as `DOTC_optim_DSK.7z`. The files are dated 31 March 2012. The same images, under other names, are in the Google Code project.

They are an **early build**. They already load AMSDOS files, but their `MAIN.BIN` still has:

- the 1-in-3 roll in `LORDRLAD`, so not the princess fix
- the loop version of `GETLORD`
- no "Optimisation : Megachur" credit

To play the final version (r484), the source has to be assembled and written to new disk images. The pictures, sprites, music and `DEFENDER.SON` in `CPC_Improved_FR/DEF`, `SPR` and `MUS` are byte-for-byte the files on those images.

## What can't be compared

`ASM_Original_FR/` now has `DIVERS.ASM` and the complete `SQUELET.ASM`, which Brice Rive posted in the first forum thread. `SQUELET.AS1` is his first, corrupted upload: it stops at line 720, at the end of the joust code (`EXEJOUT2`).

| Post | Date | What Brice Rive posted |
|---|---|---|
| [#14](https://cpcrulez.fr/forum/viewtopic.php?p=19180#p19180) | 27 Feb 2012 | A zip of the whole source as text files (46 KB zipped, per hERMOL). It had no `DIVERS.ASM`, and its `SQUELET.ASM` was corrupted. |
| [#115](https://cpcrulez.fr/forum/viewtopic.php?p=19346#p19346) | 5 Mar 2012 | `DIVERS.ASM`, recovered through CPC++'s printer-port emulation. |
| [#131](https://cpcrulez.fr/forum/viewtopic.php?p=19721#p19721) | 27 Mar 2012 | Says he re-transferred `SQUELET.ASM`. The corrupted upload was missing `EXECARTE` and `EXEINTRO`. |

**Still missing:** `EVENT.ASM`, `JOUTE.ASM` and `RAID.ASM` aren't in the zip or anywhere else in the thread, though `MAIN.ASM` loads all three. Megachur's copies carry Brice Rive's own headers and comments, so he must have had the originals; perhaps Brice sent them to him directly.

Until they turn up, these come from the changelog and the forum threads, not from a comparison:

- the rest of the princess fix
- the joust animation
- the single-use routines merged into `JOUTE` and `RAID`

The disk images may help. They were built on 31 March 2012, before the princess fix, and their `EVENT.BIN`, `RAID.BIN` and `JOUTE.BIN` could be disassembled and compared with Megachur's final source.

## Commit history

From the [Google Code Archive](https://code.google.com/archive/p/amstradz80code/source/default/commits). The project's Subversion working copy holds no commit messages, only the revision it was checked out at: r484, 5 May 2012 (UTC).

| Rev | Date | Message |
|---|---|---|
| 479, 480 | 13 Apr 2012 | Original files and sources of Defender Of The Crown - Amstrad CPC - publication |
| 481 | 13 Apr 2012 | gestion du chargement en fichier (avec les vecteurs systèmes) gestion du lecteur *(file loading through the firmware vectors; drive handling)* |
| 482 | 13 Apr 2012 | correction du bug des princesses *(princess bug fix)* |
| 483 | 13 Apr 2012 | Musics New update - 2011 |
| 484 | 6 May 2012 | New optimizations |

Earlier commits in the project (2009) are Megachur's other Amstrad code, not Defender of the Crown.
