# Defender of the Crown - Spectrum Next remake
Versions of Defender of the Crown for the ZX Spectrum Next, in Z80 assembly, in two folders:
- **[IBM-PC_Port](IBM-PC_Port)**: the complete game, built from the IBM PC booter's **Tandy 1000** program (`AC` in GAME.DAT). It follows the [Mac remake](../Remake)'s port of the original, routine by routine. The pictures are shown pixel for pixel on Layer 2 (320×256, 256 colours), and the three-voice music is played by the original's own driver on the Next's AY chips. This README is about this version.
- **[Territory_Editor](Territory_Editor)**: `TERREDIT.BAS`, which changes each territory's gold and vassals, for both versions: each version's build puts it beside its game.
- **[Atari-ST_Port](Atari-ST_Port)**: a version from the Atari ST's, under way: so far the ST's opening (the credits, the title, the story on the parchment, the choice of character, Sherwood Forest), shown exactly as the ST shows it, a new game's setup and the month's screen with its orders' menu, checked against the ST's own program, with its music played by the ST's own driver ported to the Z80 (see its [README](Atari-ST_Port/README.md); the Atari ST version's analysis is in [../Original_Atari](../Original_Atari)).

The [Player's Guide](Defender_of_the_Crown_for_Spectrum_Next_Player_Guide.pdf) and the videos of the IBM PC version on a real Next (`test_videos/`) are here beside them.

## TL;DR Summary
Copy the DOTC-IBM folder in [IBM-PC_Port/build/sd/](/Remake_Spectrum_Next/IBM-PC_Port/build/sd) (contains DOTC-IBM.NEX and DOTC_GFX folder) to your SD card and run the NEX file.

## Status: the whole game
`DOTC-IBM.NEX` plays the whole game, from the opening to the end, as the original did in Tandy mode:
- the credits on the scroll, and the title with its sparkles;
- the credits again with the cast, and the introduction, all over the opening theme. After the original's credits comes one of the Next's own: "ZX Spectrum Next remake using Claude Opus 5.5, Nov. 2026";
- the choice of character: the cursor keys or the joystick move the choice, and **Enter** or fire chooses;
- Sherwood, with Robin's two speeches and the campfire flickering.

**S** skips the rest of the opening, and Sherwood (the Mac remake's own key).

**V** switches the picture between pixel-exact (at the start) and stretched. The PC showed its 320×200 picture on a 4:3 screen, with pixels taller than they were wide. On the Next's 320×256 they are about square, so the picture looks a little squashed. Stretched, the Next's copper shows the 200 lines on 240 of the 256, one line in five twice, which gives back the original's proportions. It changes only how the picture is shown, not how it is drawn, and costs the program nothing.

One change from the original: the introduction moves on to the choice of character when the opening theme ends. The original, like the Mac remake, waits for the PC-speaker version of the theme, which runs about 15 s longer than the Tandy music, so it sat silent all that time. Sherwood is as the original: each of Robin's speeches lasts as long as its tune (about 14 s), and the month begins after the second.

The colours are the Tandy's 16, in the Next's 9-bit palette. The Tandy's middle level is rounded down there, not up, so the six dark colours are a little darker than the PC's but stay clearly apart from the light ones. Rounded up, two Saxon lords' cyans looked almost the same on the map.

Then the game itself begins, month by month:
- the setup: the homes, the lords, the ladies, the garrisons, the armies and the enmities, from the original's own random numbers;
- the map, with each owner's territories in its colour and the castles;
- the status panel: your lord's skills, the campaign army, the income counting into the treasure (with the speaker's beeps), your portrait by morale, your lady if you have one, and the month;
- the events: the Vikings, the Danes, the Norman plotters, the Sheriff, the sabotage, Robin's raid, the German knights and the revolt;
- the computer lords' turns: each picks its order (buy, march on a target, a Norman's raid, go home), and their armies fight it out on the map;
- a battle where your castle or army is attacked: the tactics menu (Up, Down, Enter) and the men fighting, round by round;
- **Hold Tournament** (5 gold), and the computer lords' tournaments: the trumpeters' fanfare, then up to three rounds. Each round you choose the stakes, Fame (your leadership) or Land (a territory without a castle), and your opponent. The knights ride in, then the joust down the lane: after Enter, the cursor keys or the joystick steer your lance's point (up, down, left and right, or two keys together for a diagonal) at the oncoming knight's shield, and the outcome plays out over the stands. Each key press moves the point one step (2 sideways, 4 up or down) while the gallop bobs it, so tap rather than hold. A hit is judged as the Tandy program does: however much better your opponent jousts, a narrow hit always wins (the Mac remake, as the EGA program, allows none then). The computer lords call tournaments from 1150 on: each Saxon with 5 gold has about a 1 in 8 chance a month when it isn't marching home or buying. A near miss runs again; striking the horse means disgrace. **S** skips the fanfare and the knights riding in;
- **Go Raiding**: choose another lord's home castle (Sherwood asks Robin, whose help makes you stronger), then the attack at night against the guards, with two more fighting behind you, and in the hall against the lord himself. In the sword fight **Enter** (or fire) thrusts, up raises the sword, down parries, left and right step back and forward with the sword in the middle, and two keys together step with it raised (up and left, up and right) or parrying (down and left, down and right); the strength bars show who's winning. Win and you take half his gold; lose and you're captured and pay a ransom; retreat and lose your leadership;
- **a kidnapped lady**: at the start of your month, the offer to rescue her from the Norman holding her. Win both fights and the romance follows: the lady, the bedchamber by the fire, the window; she is yours, with her ward's land;
- **The keys**: the cursor keys move, and two held together (one up or down and one left or right) move diagonally, on the map, in the joust and in the sword fight. A joystick in either of the Next's ports (a Mega Drive pad or a Kempston stick: the game sets both ports to Mega Drive mode while it runs, and puts your setting back when you end the game) works as the cursor keys, a diagonal as the two keys together, and any fire button as **Enter**;
- **Your Orders?**: the cursor keys or the joystick move the bar, **Enter** chooses, **Left** and **Right** change the amounts in Buy Home Army and Transfer Forces. Held, a key repeats, as on the PC, and as with the PC's keyboard buffer a key pressed and let go between the game's reads still counts (the keyboard is read 60 times a second in the interrupt):
  - **Seek Conquest**: send your campaign army into a neighbouring territory (with Robin's men, if you asked him), Transfer Forces, Read Map, See Robin; safe passage through a friendly Saxon's land, and battles;
  - **a siege**: marching on a lord's castle with a catapult brings up the bombardment. Choose the ammunition (Up, Down, Enter), then **Enter** starts the pull, the arm draws back by itself, and **Enter** again lets go: the longer the pull, the higher the shot (a full pull flies over the castle). Watch the shot fly. Each day's hits wear down the castle's walls, and after the last day your army storms it, against what is left of its protection. Without a catapult, the castle can't be besieged;
  - **Buy Home Army**: soldiers, knights, catapults and castles;
  - **Read Map**: a territory's income, vassals and owner;
  - **Pass** ends your month. **Options** sets the music on or off, starts a new game, or ends this one, which resets the Next back to its menu.

- **the end**: hold all three Norman castles and you win: the Final Victory, the land at peace and THE END. If a Saxon rival takes all three, or your home castle falls, you lose. Either way the game asks whether you'd like to play again.

Checked on a real Next so far: the opening, including its pictures, colours, music and keys. The rest has been checked in the emulator test below.

A note of the music sometimes holds on a little too long: the Mac remake's Tandy music does the same, so it is the original's.

## How it works
The paths here are in `IBM-PC_Port/`.
- **`tools/convert.py`** reads GAME.DAT as the Mac remake does (`Remake/src/dat.c`, `assets.c`) and writes:
  - the 20 Tandy pictures for the SD card (`sd/DOTC-IBM/DOTC_GFX/CA.PIC`-`CT.PIC`): each in four 8K pages, as 160 pairs of columns at 4 bits a pixel, with its 16 palette registers. `preview/` holds a PNG of each as the Next will show it;
  - the data segment (`ds.bin`: BH, the game's texts, tables and variables);
  - the Tandy sprite files (`spr_font.bin`, the font and box pieces; `spr_chars.bin`, the name boxes; `spr_portraits.bin`, the map's territory shapes, the castles, the army and the portraits), decoded as `assets.c` does. A masked sprite keeps, for each column, only the span between its see-through ends;
  - the PC-speaker tunes' note lengths (`speaker.bin`): in every mode the game times itself by them, with the Tandy music laid over the top;
  - the Tandy music data (`bg.bin`), and the tables that turn the Tandy chip's tones and volumes into the AY's.
- **`src/main.asm`** is the program: the memory map, the start-up and the variables. It includes:
  - **`sys.asm`**: the CTC interrupt, which keeps the original's clocks (the BIOS's 18.2 ticks a second, the PC display's 60 retraces a second, and the music driver's own rate) and the speaker tune's timing. The interrupt comes about 1,700 times a second, from CTC channel 0. Channel 1 counts channel 0's periods, so each interrupt knows how many have passed since the last. An interrupt the Next couldn't take in time is lost (a long DMA copy holds the CPU, and interrupts are off while a file is read), but its time still counts, and the music keeps its tempo however busy the screen is. Also the keys, read as the PC's scan codes, the waits, the S skip, and loading pictures through esxDOS;
  - **`gfx.asm`**: two Layer 2 buffers standing for the original's screen and back page. The game draws on the back page, and `present` copies the columns that changed to the screen with the DMA. It also has the Tandy program's drawing: rectangles, sprites (copied, XORed or masked), letters, pixels, the palette, and pictures unpacked from the cache;
  - **`opening.asm`**: `new_game`'s opening (AB 10B2), the dialog boxes and their menus (7A80), the sparkles (179A), the choice of character and the campfire (18C9);
  - **`game.asm`**: the game's logic, as the Mac remake's `game.c` and `month.c`: the random numbers (seeded from the Next's real-time clock, as the original from the PC's; on a Next without a clock, or with it unset, seeded again when you choose your character, from how long that took, or every game would be set up the same), the month (1B44), the map (4013), the status panel (90A3), the events (2F4E), the orders (1A91) and the options (1957);
  - **`defs.asm`**: the constants the program and its overlays share.
- **The overlays** (`src/ov_*.asm`) hold the rest of the game's logic, as the 16K of code at A000h-DFFFh can't. Each is an 8K page, assembled at 2000h after the program (they call it by the labels in its map: `tools/syms.py`). A stub in the program pages one into slot 1 while it runs, and puts back what was there after (`ovl_go`):
  - **`ov_setup.asm`**: the setup of a new game (AB 21CC-2556);
  - **`ov_war.asm`**: the computer lords (`ai.c`), the armies, attacks, battles and the computer lords' sieges (`war.c`);
  - **`ov_conq.asm`**: choosing a territory, Buy Home Army, Read Map and Seek Conquest (`month.c`, `conquest.c`);
  - **`ov_siege.asm`**: the siege's bombardment: the ammunition, the catapult and the shot's flight (`war.c`);
  - **`ov_tourn.asm`**: the tournament, its rounds, the knights riding in, the joust and its outcome (`tourney.c`);
  - **`ov_raid.asm`**: Go Raiding, the sword fight, the rescue offer and the romance (`raid.c`), in page 1 (bank 0's other half).
- **The scenes' sprites** (`DOTC_GFX/SIEGE.SPR`, `TOURN.SPR`, `LANE.SPR`, `LADIES.SPR`, `ROMANCE.SPR`, `WINDOW.SPR`) are read from the card when a scene first needs them (`load_sprites`), into the pages the opening's pictures leave free once the game begins. The ladies' pictures, each larger than an 8K page, are kept in strips side by side. The scenes' and the battle's masked sprites are kept as runs of solid pixels, copied whole, between the see-through ones.
- **The picture's proportions** (`gfx.asm` `stretch_on`): a copper program, written at the start for the frame's line count (HDMI, VGA, 50 or 60 Hz), sets Layer 2's vertical scroll back by a line every 6 display lines, in the blanking at each line's end, so the picture's 200 lines fill 240.
- **The sprite slots** (`gfx.asm`): the game's 12 moving sprites, drawn masked over what they cover each frame and taken off again after it, as the Mac remake's `gfx_sprites_draw` and `gfx_sprites_erase`. What they cover is kept in pages 37-39.
  - **`tandy.asm`**: the Tandy music driver (AC 7444-7C53), reading the music data through slot 1 from inside the interrupt.
- **Memory:**

  | Slot | Address | Holds |
  |---|---|---|
  | 0 | 0000h | the ROM; sprites and the picture cache are read here |
  | 1 | 2000h | the ROM; the music driver reads its data here |
  | 2-4 | 4000h | the data segment: `DSEG + offset` is the original's `DS:offset` |
  | 5-6 | A000h | the code; the interrupt vectors at DF00h, the stack below them |
  | 7 | E000h | the window onto Layer 2's pages, and the files' while loading |

  Pages 1-4, 19 and 23 hold the overlays, 6-9 the sword fight's and battle's sprites, 12-14 the data segment, 16-18 the music, 20-36 the other sprites, 37-39 what the sprite slots cover, 40-59 Layer 2's two buffers, 60-83 the opening's six pictures (then the scenes' sprites), 84-91 the map, and 92-95 any other picture, one at a time. All of it fits in the Next's 1MB. The opening's pictures are read from the card before it starts, so it never waits for the card while it plays. The map is unpacked once, at the start, to a byte a pixel, so the DMA can put it back on the screen in about 10 ms each time the game redraws it.
- **`tools/make_nex.py`** packs the program and its data into `DOTC-IBM.NEX`.
- **The territory editor** (`../Territory_Editor`) is built by its own `build.sh`, which `build.sh` runs; then it is copied beside the game. `tools/convert.py` writes `TERR.DAT` with `Territory_Editor/terr_dat.py`.

The Z80 code follows Tomaž Kragelj's [ZX Spectrum Next Assembly Developer Guide](https://github.com/tomaz/zx-next-dev-guide) for Layer 2, the palette and the AY (Turbosound), Klive IDE's [book](https://kliveide.net/en/book/) for the CTC and the hardware IM2 controller, the Next wiki for the DMA, and the [NextZXOS and esxDOS APIs](https://gitlab.com/thesmog358/tbblue/-/blob/master/docs/nextzxos/NextZXOS_and_esxDOS_APIs.pdf) document for the file calls.

## The checks
In `IBM-PC_Port/`, as above.
**`test/run_nex.py`** runs `DOTC-IBM.NEX` without a Next. It loads the file as NextZXOS does and runs it on a Z80 emulator at its own speed, with a model of the Next around it: the MMU, the NEXTREG instructions, Layer 2 and its palette, the DMA, the AY, the keyboard, the CTC's interrupt every 16,384 T-states through the IM2 controller (one held while the CPU can't take it, the others lost, as on the Next), channel 1 counting its periods, and esxDOS's file calls. It checks:
1. **The music driver.** For each of the eight songs, the Z80 driver and a Python copy of the Mac remake's run side by side, for up to four minutes. After every one of the driver's interrupts, the AY must hold what the Tandy chip would.
2. **The opening, against the Mac remake itself.** `test/ref` builds the remake's own game and drawing code without SDL, on a virtual clock, and records every screen it shows in Tandy mode (see its README). The Next must show exactly the same screens, pixel for pixel and colour for colour, each first shown at about the same time. It is checked three ways: with no keys up to the choice of character, with S pressed during the credits, and with a character chosen, through Sherwood. The choice of character is the one screen that comes at another time: when the Tandy music ends, about 15 s before the reference's, which the check also checks.

   The times can trail by up to about 0.6 s. The remake draws at once, but the Next takes time: about 70 ms to unpack a picture from its cache, and about 0.2 ms for each letter and 0.4 ms for each piece of a box's edge (a box of 13 lines takes about 0.13 s). Each wait after a drawing is counted from its end, so the delays add up until the next wait for a tune's end or for a key evens them out. The campfire may also run a cycle more or less than the remake's: how the BIOS ticks and the retraces fall together varies from run to run, on the PC as here.
3. **The setup and the first month.** With a character chosen, the status panel, the orders menu and Pass: the same screens again, up to where the remake's computer lords take their turns. Then the data segment at the orders menu (the sides, the territories, the armies, the ladies, the enmities, the random numbers and the status panel's lines) must hold what the remake's does, byte for byte.
4. **Nine months of the computer lords' turns**, with Enter pressed at each menu (Pass) a second after it comes up, in both: the same screens, including a battle where a Norman attacks the player's army, and the same data segment at the end, the lords' searches and orders too. Each screen is timed from the last Enter before it, as the Next's drawing falls behind the remake's from month to month (up to 2 s by a month's end).
5. **The map's orders**: Buy Home Army (buying, a refusal, selling back), and Read Map, Transfer Forces and a march into Lincolnshire, each with its keys and the same screens and data segment as the remake.
6. **A siege**: an army with a catapult sent into Norfolk, the six days' bombardment (each ammunition and pull chosen with keys), the battle at the walls, then the next month up to its orders: the same screens and data segment. A battle's rounds run at about the original's pace (the whole battle about 2% longer than the remake's); the screens are timed from the bombardment's last key.
7. **A tournament**: Hold Tournament at the first orders, the fanfare, a joust for fame, a near miss and a second pass, then the next month up to its orders: the same screens and data segment. The knights ride in when the tournament's tune ends: on the Next when its Tandy music does, about 4.6 s before the remake's speaker timing, so the screens from there on are timed in their own part. The Next draws the outcome over the stands at about 34 frames a second against the remake's 60, so that part trails by up to 3 s.
8. **Go Raiding**: side 3's castle chosen on the map, the attack at night, a thrust every 20 frames of the fight (Enter on the 20th read of the keys a frame apart, in both: the same moves whatever each's drawing speed), the player captured and ransomed, then the next month to its orders: the same screens and data segment.
9. **A rescue**: a kidnapped lady (Rosalind of Bedford, held at Norfolk, its lord's swordplay made 1) and Robin's help asked: a computer lord's tournament, the offer taken, The Attack and The Defense won (a thrust every 4 frames), the romance (the lady's blinks, the bedchamber's three steps by the fire, the window), her ward's land the player's, then the next month to its orders: the same screens and data segment.
10. **The game's end**, three ways: at the first orders the data segment is changed as the test build's keys change it (the three Norman castles the player's; all three a Saxon rival's; the home castle a Norman's), then Pass and Enter at each wait: the ending's dialogs, the land, THE END and Would you like to play again?, the same screens as the remake. Losing, the question comes when the Tandy music ends, before the remake's speaker timing, as at the opening.

The reference's recordings for these are made as `test/ref/README.md` shows.

## Building on macOS
You need Python 3 and Boriel's `zxbasm` assembler, which comes with ZX Basic:
```sh
python3 -m pip install --user zxbasic
```
(If `zxbasm` isn't found afterwards, add the folder pip printed to your `PATH`, or use `pipx install zxbasic`.)

Then:
```sh
cd Remake_Spectrum_Next/IBM-PC_Port
./build.sh                 # uses ../../Original_IBM/ega/GAME.DAT
./build.sh /path/to/GAME.DAT
```
This writes `IBM-PC_Port/build/sd/DOTC-IBM/`, the game's folder: `DOTC-IBM.NEX`, with the pictures in `DOTC_GFX/`, and the territories' file and its editor (`TERR.DAT`, `TERRDEF.DAT`, `TERREDIT.BAS`; the editor is shared with the Atari ST port and kept in [`Territory_Editor`](Territory_Editor), where the build makes it before copying it here). Beside it, `DOTC-IBM-TEST.NEX` is the same game with three keys for testing the endings without hours of play: hold **W**, **L** or **H** as Your Orders? comes up, then give any order. When the month is over, **W** wins (the three Norman castles are yours), **L** loses them to a Saxon rival, and **H** loses your home castle to a Norman.

To run the checks, install the emulator (`python3 -m pip install --user z80`), record the reference ([`IBM-PC_Port/test/ref/README.md`](IBM-PC_Port/test/ref/README.md)), then, in `IBM-PC_Port/`:
```sh
python3 test/run_nex.py build
```

## Running
- **On the Next:** copy the `DOTC-IBM` folder (from `IBM-PC_Port/build/sd/`) to the SD card, open it in the NextZXOS Browser and run `DOTC-IBM.NEX`. It reads the pictures from `DOTC_GFX/`, beside it. It needs core 3.1.5 or later (any Next from the second Kickstarter has one). If a picture can't be read, the border turns red.
- **The territories (for fun):** each territory's gold a month and vassals are in `TERR.DAT`, beside `DOTC-IBM.NEX`, which the game reads when it starts, as the Mac remake's `Territories.ini`. Run **`TERREDIT.BAS`** (the same editor for both ports, from [`Territory_Editor`](Territory_Editor), copied beside each game by its build) from the Browser to change them: it lists the 18 territories with their gold and vassals. Type a territory's number, then its new gold and vassals (0 to 127; **Enter** alone keeps a value). **S** saves, **R** puts back the values the game came with (from `TERRDEF.DAT`; then **S** to keep them), **Q** quits. The vassals of the six territories with a castle are not used: they are the lords' homes, whose garrisons the game sets itself. Without `TERR.DAT` the game plays with its own values. The build writes `TERR.DAT` afresh, so copying a new build's `DOTC-IBM` folder to the card puts the game's values back: keep your own `TERR.DAT` aside first.
- **On the Mac:** open it in a Next emulator such as [ZEsarUX](https://github.com/chernandezba/zesarux) or [#CSpect](http://www.cspect.org) (CSpect needs Mono on macOS), with `IBM-PC_Port/build/sd` as its SD card folder.

## Speed
The sword fight draws each frame in about 25-35 ms, where the original's drew in no time and then waited three refreshes of the PC's 60. The Next takes that drawing out of the wait, so the frames come exactly as often as the original's, 20 a second (they used to come about 15% slower). The first frame of each fight is held as the original holds it, so the keys are read at the same moments as there. The joust's lance already kept its pace. The battles and the outcome of a joust over the stands are drawn a little slower than the original's (a battle about 2% longer).
