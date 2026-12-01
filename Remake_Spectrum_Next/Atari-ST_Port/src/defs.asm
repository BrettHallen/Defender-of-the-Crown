; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; defs.asm: the constants the program shares: the memory map and the ports.

; ------------------------------------------------------------------ the Next

DSEG        EQU $4000           ; DOC.TOS's memory (slots 2-4): its BSS, then its data (A4 between)
WINDOW      EQU $E000           ; slot 7
DS_PAGE     EQU 12
SCREEN_BANK EQU 20              ; Layer 2's two buffers (16K banks)
BACK_BANK   EQU 25
SCREEN_PAGE EQU SCREEN_BANK * 2 ; pages 40-49
BACK_PAGE   EQU BACK_BANK * 2   ; pages 50-59
PIC_PAGE    EQU 60              ; the picture being shown, as read from the card (4 pages)
PARCH0_PAGE EQU 64 - P0_FIRST   ; the parchments' layers (Layer 2's shape): type 0 (pages 64-71),
PARCH1_PAGE EQU 72 - P1_FIRST   ; type 1 (72-81)
PARCH2_PAGE EQU 92 - P2_FIRST   ; type 2 (92-99)
CLEAN_PAGE  EQU 82              ; the picture as it is, in Layer 2's shape (10 pages)
HI_TAB      EQU $9F00           ; 256 bytes: each byte's high nibble (show_picture), past DOC.TOS's memory
STACK_TOP   EQU $DE00
TOP         EQU 28              ; the picture's first row in Layer 2's 256
SCREEN_H    EQU 200

REG_SELECT  EQU $243B           ; Next register select / access ports
AY_SELECT   EQU $FFFD           ; AY register select (and Turbosound chip select)
AY_DATA     EQU $BFFD
LAYER2_PORT EQU $123B
CTC0        EQU $183B           ; CTC channel 0
CTC1        EQU $193B           ; CTC channel 1: counts channel 0's periods
CTC_TC      EQU 64              ; its time constant (with the 256 prescaler)
F_OPEN      EQU $9A             ; esxDOS calls (RST 08h, then the code)
F_CLOSE     EQU $9B
F_READ      EQU $9D
DMA_PORT    EQU $6B

KEY_ENTER   EQU $1C             ; the keys as the IBM PC port names them (its scan codes)
KEY_S       EQU $1F
KEY_SPACE   EQU $39
KEY_UP      EQU $48
KEY_LEFT    EQU $4B
KEY_RIGHT   EQU $4D
KEY_DOWN    EQU $50

NUM_PICS    EQU 43              ; tools/convert.py PICTURES (the game's own numbers)
NUM_TUNES   EQU 8

; ------------------------------------------------------------------ DOC.TOS's memory

#include "../build/st_defs.asm"
A4          EQU ST_A4           ; DOC.TOS's A4: its offsets as the original's (-n: BSS, +n: data)
PIC_RECORDS EQU A4 - $49A       ; 16 bytes a picture: +4, +6, +8 its parchment colours (words, high byte first)
PAGE_TYPES  EQU A4 - $10C6      ; 16 bytes a page type: source x, y, w, h; place x, y; ...
WIDTH_TAB   EQU A4              ; the letters' widths: A4 - 11F0h + 2c (a-z), A4 - 117Ch + 2c (A-Z)
NAMES_TAB   EQU A4 - $17E2      ; 30 bytes a character (1-4): +0 its name (a long: an offset from A4)

PIC_BACKGRND EQU 8              ; the game's picture numbers
PIC_NORMLONG EQU 13
PIC_SAXLONG EQU 14
PIC_TITLE   EQU 32
PIC_NAMES   EQU 42

; DOC.TOS's tables (big-endian words; records by number from 0)
LORDS       EQU A4 - $1972
TERRS       EQU A4 - $1CD8
SAXON_CHARS EQU A4 - $17E2              ; (character c, 1-4: the player's choices)
NORMAN_CHARS EQU A4 - $185A
LADIES      EQU A4 - $1532
ARMIES      EQU A4 - $52
GARRISONS   EQU A4 - $110
HATE        EQU A4 - $149A
V_PLAYER    EQU A4 - $1CF6              ; the player's lord (his home castle's)
V_FIRST     EQU A4 - $108C              ; the side whose turn comes first in the month
V_TURNS     EQU A4 - $108A              ; (7 words)
V_LORD_N    EQU A4 - $1D06              ; a number for each lord (1-6), 10-19
V_MONTH     EQU A4 - $107A              ; the months gone (the date: (month + 9) % 12, 1149 + (month + 9) / 12)
V_SHOWN_T   EQU A4 - $1CEC              ; the treasure the status panel last showed
V_SHOWN_M   EQU A4 - $1CEE              ; and the month it showed it in
V_COLOURS   EQU A4 - $1CEA              ; each lord's colour on the map (words)
V_SIDE      EQU A4 - $108C              ; the side whose turn it is (1-6)
V_KIDNAP    EQU A4 - $178               ; (the lady kidnapped: -1 none)

; the pictures the game draws from (the game's numbers)
PIC_ALPHA   EQU 0
PIC_COMMAP  EQU 2
PIC_TACTSPR EQU 3
PIC_TACTMAP EQU 4
PIC_MENUSPR EQU 5
PIC_FACES   EQU 6
PIC_STATUS  EQU 7

; ------------------------------------------------------------------ the overlays

OV_GFX      EQU 2                       ; ov_gfx.asm: the drawing (8K, at 2000h in slot 1 while it runs)
OV_MONTH    EQU 3                       ; ov_month.asm: the month
OV_AI       EQU 6                       ; ov_ai.asm: the computer's lords' turns
OV_BATTLE   EQU 7                       ; ov_battle.asm: a battle the player is in
OV_EVENT    EQU 8                       ; ov_event.asm: the month's events
OV_JOUST    EQU 9                       ; ov_joust.asm: tournaments
OV_MAP      EQU 4                       ; ov_map.asm: the map's own menu
OV_CONQ     EQU 1                       ; ov_conq.asm: Seek Conquest
OV_SIEGE    EQU 100
OV_RAID     EQU 101                     ; ov_raid.asm: Go Raiding                     ; ov_siege.asm: the player's own siege (past the pictures' pages)
OV_LOVE     EQU 108                     ; ov_love.asm: the love scene (its canvases: pages 110-139)
SLOT_PAGE   EQU 16                      ; the pictures drawn from: 4 pages each (a .PIC file as read)
NUM_SLOTS   EQU 6
