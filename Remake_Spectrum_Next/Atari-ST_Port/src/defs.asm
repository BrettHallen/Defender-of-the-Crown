; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; defs.asm: the constants the program shares: the memory map and the ports.

; ------------------------------------------------------------------ the Next

DSEG        EQU $4000           ; the data segment (slots 2-4)
WINDOW      EQU $E000           ; slot 7
DS_PAGE     EQU 12
SCREEN_BANK EQU 20              ; Layer 2's two buffers (16K banks)
BACK_BANK   EQU 25
SCREEN_PAGE EQU SCREEN_BANK * 2 ; pages 40-49
BACK_PAGE   EQU BACK_BANK * 2   ; pages 50-59
PIC_PAGE    EQU 60              ; the picture being shown, as read from the card (4 pages)
HI_TAB      EQU DSEG + $5C00    ; 256 bytes: each byte's high nibble (show_picture)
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

NUM_PICS    EQU 43              ; tools/convert.py PICTURES
NUM_TUNES   EQU 8
