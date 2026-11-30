; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; main.asm: the game for the Next, from the Atari ST version (DOC.TOS and its
; MUSIC.DAT). So far (the first step): the ST's 43 pictures in their own
; colours, and its music, played by its own driver ported to the Z80 (ym.asm).
; Left and right go through the pictures, up and down through the tunes,
; Enter plays the tune again, Space stops it, V stretches the picture to 4:3.
;
; Memory (8K pages; slots are the Z80's 8K windows):
;   slots 0, 1  0000h  the ROM (esxDOS's calls need it); slot 0 reads pictures
;   slots 2-4   4000h  the data segment (pages 12-14)
;   slots 5-6   A000h  this code and the music data: the vectors at DF00h, the stack below
;   slot 7      E000h  the window onto Layer 2's pages (and the files' while reading)
;
;   pages 12-14  the data segment     pages 50-59  Layer 2: the back page
;   pages 40-49  Layer 2: the screen  pages 60-63  the picture read from the card
;
; Assemble with Boriel's zxbasm (pip install zxbasic):
;   zxbasm --zxnext src/main.asm -o build/main.bin
; It INCBINs the converter's files from build/ (tools/convert.py).

#include "defs.asm"

            org $A000

start:
            di
            ld sp, STACK_TOP
            nextreg $07, 3          ; 28 MHz
            xor a
            out ($FE), a            ; black border (hidden by Layer 2 320x256 anyway)
            ld bc, $7FFD            ; the 48K BASIC ROM at 0000h, as esxDOS calls need
            ld a, $10               ; (and RAM bank 0 at C000h, as it is)
            out (c), a
            ld b, $1F
            ld a, $04
            out (c), a
            nextreg $50, $FF        ; slots 0, 1: the ROM
            nextreg $51, $FF
            nextreg $52, DS_PAGE    ; slots 2-4: the data segment
            nextreg $53, DS_PAGE + 1
            nextreg $54, DS_PAGE + 2
            ld hl, HI_TAB & $FFFF   ; the high nibbles' table
            xor a
hi_fill:
            ld c, a
            rrca
            rrca
            rrca
            rrca
            and $0F
            ld (hl), a
            ld a, c
            inc a
            inc l
            jp nz, hi_fill
            ld a, SCREEN_PAGE
            ld (win_page), a
            nextreg $57, a

; ------------------------------------------------------------------ Layer 2, 320x256

            call clear_buffers      ; colour 0 (the ST's border colour) all round
            nextreg $15, $00        ; sprites off; layer order: sprites, Layer 2, ULA
            nextreg $70, $10        ; Layer 2 320x256 8-bit, palette offset 0
            nextreg $12, SCREEN_BANK
            nextreg $16, 0          ; no scroll
            nextreg $71, 0
            nextreg $17, 0
            nextreg $1C, $01        ; reset the Layer 2 clip window index
            nextreg $18, 0          ; x1 (in 320 mode the x values are halved)
            nextreg $18, 159        ; x2
            nextreg $18, 0          ; y1
            nextreg $18, 255        ; y2
            call set_palette        ; (all black so far)
            ld bc, LAYER2_PORT
            ld a, $02               ; Layer 2 on
            out (c), a
            call stretch_init       ; (V: the picture on 240 lines, by the copper)

; ------------------------------------------------------------------ the joysticks

            ld a, $05               ; NextReg 05h: both joysticks as Mega Drive pads (1: port 1Fh,
            call get_reg            ; 2: 37h; a Kempston stick reads the same), the 50/60 Hz and
            ld (joy_mode), a        ; scandoubler bits kept; put back on quitting
            and $05
            or $6A
            nextreg $05, a

; ------------------------------------------------------------------ the AY

            ld a, $08               ; NextReg 08h bit 1: Turbosound on (the AY selection works)
            call get_reg
            or $02
            nextreg $08, a
            ld a, $09               ; NextReg 09h bit 5: AY 0 in mono, as the ST's one sound chip
            call get_reg
            or $20
            nextreg $09, a
            call ym_silence

; ------------------------------------------------------------------ the timer

            ld a, $11               ; the CTC's clock and the AY's follow the video timing (NextReg 11h bits 2-0)
            call get_reg
            and $07
            add a, a
            ld l, a
            ld h, 0
            push hl
            ld de, ctc_steps
            add hl, de
            ld a, (hl)
            inc hl
            ld h, (hl)
            ld l, a
            ld (ctc_step), hl
            pop hl
            ld de, ay_scales
            add hl, de
            ld a, (hl)
            inc hl
            ld h, (hl)
            ld l, a
            ld (ym_scale), hl

            ld a, vectors >> 8      ; hardware IM2, the vectors at DF00h
            ld i, a
            im 2
            nextreg $C0, $01        ; vector bits 7-5 = 000, hardware IM2 mode
            nextreg $C4, $00        ; no ULA frame or line interrupt
            nextreg $C5, $01        ; CTC channel 0 only
            nextreg $C6, $00        ; no UART
            nextreg $C8, $FF        ; clear anything pending
            nextreg $C9, $FF
            nextreg $CA, $FF
            ld bc, CTC0
            ld a, $03               ; reset the channel (twice, as the Klive book's demo)
            out (c), a
            out (c), a
            ld a, $A7               ; interrupt on, timer, prescaler 256, time constant follows, reset, control
            out (c), a
            ld a, CTC_TC
            out (c), a
            ld bc, CTC1             ; channel 1 counts channel 0's periods (its ZC/TO is 1's trigger)
            ld a, $03
            out (c), a
            out (c), a
            ld a, $45               ; counter, no interrupt, time constant follows, control
            out (c), a
            xor a                   ; 256
            out (c), a
            in a, (c)
            ld (ctc1_last), a
            ei

; ------------------------------------------------------------------ the pictures and tunes

            xor a
            ld (cur_pic), a
            ld (cur_tune), a
            call view_picture
            ld a, (cur_tune)
            call ym_start
view_loop:
            call get_key
            cp KEY_RIGHT
            jp z, vl_next
            cp KEY_LEFT
            jp z, vl_prev
            cp KEY_UP
            jp z, vl_tune_up
            cp KEY_DOWN
            jp z, vl_tune_down
            cp KEY_ENTER
            jp z, vl_tune
            cp KEY_SPACE
            jp nz, view_loop
            call music_stop
            jp view_loop
vl_next:
            ld a, (cur_pic)
            inc a
            cp NUM_PICS
            jp c, vl_show
            xor a
            jp vl_show
vl_prev:
            ld a, (cur_pic)
            sub 1
            jp nc, vl_show
            ld a, NUM_PICS - 1
vl_show:
            ld (cur_pic), a
            call view_picture
            jp view_loop
vl_tune_up:
            ld a, (cur_tune)
            inc a
            and NUM_TUNES - 1
            ld (cur_tune), a
            jp vl_tune
vl_tune_down:
            ld a, (cur_tune)
            dec a
            and NUM_TUNES - 1
            ld (cur_tune), a
vl_tune:
            ld a, (cur_tune)
            call ym_start
            jp view_loop

; picture cur_pic: read, drawn on the back page, shown with its colours
view_picture:
            ld a, (cur_pic)
            call load_picture
            ret c
            call show_picture
            ld a, 1
            ld (pal_late), a
            jp present

; ------------------------------------------------------------------ helpers

; A = Next register A (at the start, with interrupts off)
get_reg:
            ld bc, REG_SELECT
            out (c), a
            inc b
            in a, (c)
            ret

#include "sys.asm"
#include "gfx.asm"
#include "ym.asm"

; ------------------------------------------------------------------ data

; each CTC period in 65536ths of a 50 Hz frame: 256 * 64 * 50 * 65536 / the CTC
; clock, for each video timing (NextReg 11h): 28, 28.57, 29.46, 30, 31, 32, 33
; MHz (VGA 0-6) and 27 MHz (HDMI)
ctc_steps:  dw 1917, 1879, 1822, 1790, 1732, 1678, 1627, 1988
; the AY's clock (the CPU's / 16) over the ST's YM (2 MHz), * 32768, the same way
ay_scales:  dw 28672, 29257, 30171, 30720, 31744, 32768, 33792, 27648
ctc_step:   dw 1917
frame_acc:  dw 0                ; towards the next vertical blank
ticks:      dw 0                ; the vertical blanks (50 a second)
ctc_count:  db 0                ; the interrupts
ctc1_last:  db 0                ; CTC channel 1's count at the last interrupt
ci_n:       db 0                ; channel 0's periods since then, still to count
; the keys
sk_caps:    db 0
sk_v:       db 0                ; V held
stretched:  db 0                ; the copper stretches the picture
cp_lines:   dw 312              ; the frame's lines
cp_j:       db 0
keys_held:  dw 0
keys_waiting: dw 0
joy_mode:   db 0                ; NextReg 05h as it was (the joysticks' modes)
joy_seen:   db 0                ; the joysticks: bits held at a blank since the last read
key_seen:   ds 8                ; the keyboard's rows: the keys down at a blank since the last read
sk_rows:    ds 8
sk_joy:     db 0
key_rep_at: dw 0                ; when the keys held repeat (ticks)
; the files and pictures
lp_pg:      db 0
file_handle: db 0
pic_name:   db "DOTC_GFX/12345678.PIC", 0
pic_names:  incbin "../build/pic_names.bin"     ; the pictures' names, 8 letters each
cur_pic:    db 0
cur_tune:   db 0
; the screen
win_page:   db 0                ; slot 7's page
spr_page:   db $FF              ; slot 0's (FFh: the ROM)
dirty_lo:   dw 320              ; the back page's columns changed since the last present
dirty_hi:   dw 0                ; (none: lo > hi)
cb_col:     dw 0
cb_end:     dw 0
pal_next:   ds 32               ; the colours set_palette will show (the Next's 2 bytes each)
pal_late:   db 0                ; 1: set_palette with the next present
sp_pair:    db 0
sp_n:       db 0
code_end:

            org $DF00
vectors:    dw other_isr, other_isr, other_isr, ctc_isr     ; line, UART 0 Rx, UART 1 Rx, CTC 0
            dw other_isr, other_isr, other_isr, other_isr   ; CTC 1-4
            dw other_isr, other_isr, other_isr, other_isr   ; CTC 5-7, ULA
            dw other_isr, other_isr, other_isr, other_isr   ; UART 0 Tx, UART 1 Tx, (spare)
vectors_end:

            end start
