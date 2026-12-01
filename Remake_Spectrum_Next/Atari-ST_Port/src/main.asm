; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; main.asm: the game for the Next, from the Atari ST version (DOC.TOS and its
; MUSIC.DAT). So far: the opening (opening.asm: the credits, the title, the
; story, the choice of character, Sherwood Forest), with the ST's music played
; by its own driver ported to the Z80 (ym.asm). Then, until the game itself
; is here, the 43 pictures and the 8 tunes: left and right go through the
; pictures, up and down through the tunes, Enter plays the tune again, Space
; stops it. V stretches the picture to 4:3 throughout.
;
; Memory (8K pages; slots are the Z80's 8K windows):
;   slots 0, 1  0000h  the ROM (esxDOS's calls need it); slot 0 reads pictures
;   slots 2-4   4000h  the data segment (pages 12-14)
;   slots 5-6   A000h  this code and the music data: the vectors at DF00h, the stack below
;   slot 7      E000h  the window onto Layer 2's pages (and the files' while reading)
;
;   pages 12-14  DOC.TOS's memory    pages 60-63  the picture read from the card
;                (BSS, then data)    pages 64-71  the parchment, type 0 (layers)
;   pages 40-49  Layer 2: the screen  pages 72-81  the parchment, type 1
;   pages 50-59  Layer 2: the back    pages 82-91  the picture, in Layer 2's shape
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

            call clear_buffers      ; colour 0 (the ST's border colour) all round (and the clean copy)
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
            nextreg $43, $10        ; the palette written from now on: Layer 2's first (pal_out_range)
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
            ld a, $08               ; NextReg 08h bit 3: the DACs (Specdrum's port DFh: the sounds)
            call get_reg
            or $08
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
            ld d, h                 ; and in 65536ths of a 60 Hz blank: * 6 / 5
            ld e, l
            ld c, 5
            call div_hl_c
            add hl, de
            ld (blank_step), hl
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
            ld bc, $FBDF            ; the mouse's counts as they are (mouse_latch)
            in a, (c)
            ld (mouse_lx), a
            ld bc, $FFDF
            in a, (c)
            ld (mouse_ly), a
            ei

; ------------------------------------------------------------------ the opening, then the pictures and tunes

            ld a, (start_viewer)    ; (the test's way straight to the pictures)
            or a
            jp nz, viewer
            call terr_load          ; the territories' gold and vassals, if changed (TERR.DAT)
            call opening
            ld (opening_cut), a
            or a                    ; (cut short: its tune stopped too; the ST's plays on)
            call nz, music_stop
            ld hl, A4 - $141E       ; $36F0: the catapult's (anim_tick) state
            ld (hl), $FF
            inc hl
            ld (hl), $FF
            ld hl, A4 - $141C + 1
            ld (hl), 15
            ld hl, A4 - $141A + 1
            ld (hl), 15
            ld hl, A4 - $1420 + 1
            ld (hl), $42
new_games:                          ; $3732: each game (after an ending, the next)
            ld a, 1                 ; from now on, pictures fade out and in (-$1408)
            ld (fading), a
            call hate_init          ; $542A
            call choose_character   ; $1004C (the player's home chosen there)
            ld a, (opening_cut)     ; Sherwood, unless the opening was cut short
            or a
            call z, sherwood
            call new_game           ; $3228
            call month_loop         ; $3782: the months (ov_month.asm), to the game's end
            jp new_games

viewer:
            xor a
            ld (fading), a
            ld (view_pic), a
            ld (cur_tune), a
            call view_picture
            ld a, (start_viewer)    ; (after the game's start, silent as the ST's month: Enter plays)
            or a
            ld a, (cur_tune)
            call nz, ym_start
            call get_key            ; (the keys latched before: the choice's Enter not taken again)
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
            ld a, (view_pic)
            inc a
            cp NUM_PICS
            jp c, vl_show
            xor a
            jp vl_show
vl_prev:
            ld a, (view_pic)
            sub 1
            jp nc, vl_show
            ld a, NUM_PICS - 1
vl_show:
            ld (view_pic), a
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

; picture view_pic shown with its colours
view_picture:
            ld a, (view_pic)
            ld hl, 0
            jp show_pic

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
#include "opening.asm"
#include "game.asm"
#include "ym.asm"
#include "snd.asm"

; ------------------------------------------------------------------ the overlays

; The game beyond its opening is in overlays: 8K pages (defs.asm OV_...)
; assembled at 2000h, each paged into slot 1 while it runs. A stub calls one
; of an overlay's entries (its table of jumps at 2000h):
;       call ovl_go
;       db page
;       dw entry
; with A, BC, DE, HL as the caller left them; the entry returns through
; ovl_ret, which puts back the page that was there (the ROM, or the overlay
; that called it), its A, BC, DE, HL and flags kept. ovl_cur is the page in
; slot 1: the file calls (files_off) put it back.
ovl_go:
            ld (og_a), a
            ld (og_hl), hl
            pop hl                  ; the stub's page and entry
            ld a, (ovl_cur)
            ld (og_prev), a
            ld a, (hl)
            ld (ovl_cur), a
            nextreg $51, a
            inc hl
            ld a, (hl)
            inc hl
            ld h, (hl)
            ld l, a
            ld (og_jump + 1), hl
            ld hl, (og_prev)        ; the page to put back (L), on the stack
            push hl
            ld hl, ovl_ret
            push hl
            ld hl, (og_hl)
            ld a, (og_a)
og_jump:
            jp $2000
ovl_ret:
            ld (og_a), a
            ex (sp), hl             ; L: the page that was there
            ld a, l
            ld (ovl_cur), a
            nextreg $51, a
            pop hl
            ld a, (og_a)
            ret

; the stubs: the overlays' entries, by their names
month_loop:                         ; $3782: the months, for ever
            call ovl_go
            db OV_MONTH
            dw $2000
terr_redraw:                        ; $F4F6: territory A drawn on the map again, shown
            call ovl_go
            db OV_MONTH
            dw $2003
terr_taken:                         ; $12538: territory A to lord B (9: none), flashed on the map
            call ovl_go
            db OV_MONTH
            dw $2006
map_draw:                           ; $F442: the map
            call ovl_go
            db OV_MONTH
            dw $2009
pick_on_map:                        ; $4E26: the map's question, a click -> A: the territory (FFh none, 0 the question)
            call ovl_go
            db OV_MONTH
            dw $200C
seek_conquest:                      ; $3054: the player's Seek Conquest -> A: 1 the turn over
            call ovl_go
            db OV_CONQ
            dw $2000
player_attack:                      ; $235A for the player: A = the territory (his army there) -> A: the result
            call ovl_go
            db OV_AI
            dw $2003
map_redraw:                         ; $F442(0): the map's territories again over the screen as it is (else the map)
            call ovl_go
            db OV_MONTH
            dw $2012
map_menu:                           ; $F1C8: the map's own menu, until Continue
            call ovl_go
            db OV_MAP
            dw $2000
colour_terr:                        ; $4EFC: COMMAP's colour A -> A: its territory (by the pointer's y; FFh none)
            call ovl_go
            db OV_MONTH
            dw $200F
tournament:                         ; $1496E: lord A calls a tournament -> A: 1 held
            call ovl_go
            db OV_JOUST
            dw $2000
ai_turn:                            ; $F72C: side A's turn (a computer's lord)
            call ovl_go
            db OV_AI
            dw $2000
battle:                             ; $16EE: a battle the player is in (pb_a, pb_d, pb_t, pb_x) -> A: the result
            call ovl_go
            db OV_BATTLE
            dw $2000
siege_ask:                          ; $1125C: territory A besieged by lord B: the player's army in? -> A: 1 yes
            call ovl_go
            db OV_BATTLE
            dw $2003
go_raid:                            ; $AFC4: Go Raiding -> A: 1 the turn over
            call ovl_go
            db OV_RAID
            dw $2000
lady_offer:                         ; $AD58: a lady held: the offer to rescue her -> A: 1 the turn over
            call ovl_go
            db OV_RAID
            dw $2003
castle_scene:                       ; $12482(A): SCASTLE for a Saxon lord A, NCASTLE (ov_event's)
            call ovl_go
            db OV_EVENT
            dw $2009
love_scene:                         ; $1409A(A): the love scene with lady A
            call ovl_go
            db OV_LOVE
            dw $2000
robin_page:                         ; $D550(A): Robin in Sherwood (ov_conq's)
            call ovl_go
            db OV_CONQ
            dw $2003
player_siege:                       ; $119D2: the player's siege (pb_a the player, pb_d, pb_t) -> pb_x: the wall
            call ovl_go
            db OV_SIEGE
            dw $2000
siege_scene:                        ; $11E4C: the siege of the player's castle (pb_a, pb_d, pb_x: the wall)
            call ovl_go
            db OV_BATTLE
            dw $2006
event:                              ; $10286's events: event A (1-10) to lord B
            call ovl_go
            db OV_EVENT
            dw $2000
ending_lost:                        ; $13C94: the game lost
            call ovl_go
            db OV_EVENT
            dw $2003
ending_won:                         ; $13DE0: the game won
            call ovl_go
            db OV_EVENT
            dw $2006
pic_slot:                           ; $3CAE: A = the picture -> A = its slot (read from the card if need be)
            call ovl_go
            db OV_GFX
            dw $2000
blit_sprite:                        ; $48D0: bp_slot's (bp_sx, bp_sy), bp_w x bp_h on the back page at (bp_dx, bp_dy), colour 0 not
            call ovl_go
            db OV_GFX
            dw $2003
blit_plane:                         ; $4A84: the same, in colour bp_col where bp_plane is set
            call ovl_go
            db OV_GFX
            dw $2006
fill_rect:                          ; $5DA0: (bp_dx, bp_dy), bp_w x bp_h in colour bp_col
            call ovl_go
            db OV_GFX
            dw $2009
xor_rect:                           ; $5E7A: (bp_dx, bp_dy), bp_w x bp_h, each colour c to 15 - c
            call ovl_go
            db OV_GFX
            dw $200C
text_centred:                       ; $137FC: the text at HL (tx_...)
            call ovl_go
            db OV_GFX
            dw $200F
number:                             ; $50FC: HL in colour tx_col at (tx_x, tx_y)
            call ovl_go
            db OV_GFX
            dw $2012
st_glyph:                           ; $5234: letter A in colour tx_col at (tx_x, tx_y)
            call ovl_go
            db OV_GFX
            dw $2015
restore_rect:                       ; the clean copy's (bp_dx, bp_dy), bp_w x bp_h back on the back page
            call ovl_go
            db OV_GFX
            dw $2018
keep_screen:                        ; the back page to the clean copy (restore_rect's)
            call ovl_go
            db OV_GFX
            dw $201B
pixel_at:                           ; $4CAA: A = the colour of bp_slot's (bp_sx, bp_sy)
            call ovl_go
            db OV_GFX
            dw $201E

; ------------------------------------------------------------------ data

; each CTC period in 65536ths of a 50 Hz frame (the ST's blank): 256 * 64 * 50 *
; 65536 / the CTC clock, for each video timing (NextReg 11h): 28, 28.57, 29.46,
; 30, 31, 32, 33 MHz (VGA 0-6) and 27 MHz (HDMI)
ctc_steps:  dw 1917, 1879, 1822, 1790, 1732, 1678, 1627, 1988
; the AY's clock (the CPU's / 16) over the ST's YM (2 MHz), * 32768, the same way
ay_scales:  dw 28672, 29257, 30171, 30720, 31744, 32768, 33792, 27648
ctc_step:   dw 1917
frame_acc:  dw 0                ; towards the next vertical blank
ticks:      dw 0                ; the vertical blanks (50 a second)
blank_step: dw 2300             ; ctc_step * 6 / 5: each period in 65536ths of a 60 Hz blank
blank_acc:  dw 0                ; towards the next
blanks:     dw 0                ; the game's blanks (60 a second, as an American ST's): its waits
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
cur_pic:    db $FF              ; the picture shown (the game's number)
view_pic:   db 0
cur_tune:   db 0
start_viewer: db 0              ; (1: the pictures and tunes at once)
opening_cut: db 0
; the screen
win_page:   db 0                ; slot 7's page
spr_page:   db $FF              ; slot 0's (FFh: the ROM)
dirty_lo:   dw 320              ; the back page's columns changed since the last present
dirty_hi:   dw 0                ; (none: lo > hi)
cb_col:     dw 0
cb_end:     dw 0
pic_pal:    ds 32               ; the picture's colours (ST words: 0RGB)
pic_flag:   db 0                ; its flag: the colours cycled (first, last nibbles)
hw_pal:     ds 32               ; the colours shown
cyc_flag:   db 0                ; the colours cycled now ($140A)
cyc_count:  db 0                ; blanks to the next move ($1338)
an_last:    dw 0                ; anim_tick's blank
ptr_auto:   db 1                ; the pointer put on a menu's first line (ptr_menu)
pm_last:    dw 0, 0             ; the last menu it was put on: (x0, y0), (x1, y1)
pm_rh:      db 0                ; its rows' height
dst_base:   db BACK_PAGE        ; the pages ov_gfx draws on (the back page's first)
page_up:    db 0                ; the big parchment page up (text_page_buf, type 0)
cc_saved:   dw 0
fd_more:    db 0
pal_late:   db 0                ; 1: set_palette with the next present
fading:     db 0                ; pictures fade out and in ($1408)
pace_t:     dw 0                ; pace_mark's time (blanks)
wf_t:       dw 0                ; wait_frames' and wait_click's start (blanks)
wf_n:       dw 0                ; and how many
tp_rate:    db 30               ; a page's blanks for each ten letters
; the opening
skipped:    db 0                ; the button cut a page short ($1096)
character:  db 0                ; the player's character, 1-4
sh_pic:     db 0
sh_wait:    dw 0
tp_type:    db 0
tp_wait:    dw 0
tp_text:    dw 0
tp_fading:  db 0
tp_cols:    ds 4                ; the parchment's layers' colours (1-3; 1 the text's too)
tp_x:       dw 0
tp_y:       db 0
pa_page:    db 0
pa_x:       dw 0
pa_end:     dw 0
pa_y0:      db 0
pa_rows:    db 0
ly_top:     db 0
ly_wide:    dw 0
ly_max:     dw 0
ly_n:       dw 0
ly_line:    db 0
ly_nlines:  db 0
ly_p:       dw 0
ly_x:       dw 0
ly_y:       db 0
ly_left:    dw 0
ly_widths:  ds 64               ; each line's width and count of letters (32 lines)
ly_counts:  ds 64
gl_rows:    dw 0
gl_x:       dw 0
text_buf:   ds 1024
; the pointer
ptr_x:      dw 160
ptr_y:      db 100
ptr_left:   dw 0
ptr_top:    db 0
ptr_shown:  db 0
ptr_speed:  db 0
pd_col:     db 0
ptr_saved:  ds 256
mouse_lx:   db 0                ; the mouse's counts at the last blank
mouse_ly:   db 0
mouse_dx:   dw 0                ; its moves since pointer_move last took them
mouse_dy:   dw 0
mouse_on:   db 0                ; 1 once it has moved: its buttons count
pointer_def: incbin "../build/pointer.bin"     ; DOC.TOS's pointer: 16 lines of mask, dagger
font:       incbin "../build/font.bin"         ; ALPHA's letters, 8x8
; the overlays
terr_file:  db "TERR.DAT", 0
ovl_cur:    db $FF              ; the page in slot 1 (FFh: the ROM)
og_a:       db 0
og_hl:      dw 0
og_prev:    dw 0
; the drawing's parameters (ov_gfx.asm)
bp_slot:    db 0                ; the source's slot
bp_sx:      dw 0
bp_sy:      dw 0
bp_w:       dw 0
bp_h:       dw 0
bp_dx:      dw 0
bp_dy:      dw 0
bp_plane:   db 0
bp_col:     db 0
tx_x:       dw 0                ; the text's place, colour, and so on
tx_y:       dw 0
tx_col:     db 0
tx_flag:    db 0                ; (1: to its first space)
tx_width:   dw 0
digit_mode: db 0                ; ($-1438: numbers in ALPHA's coloured figures)
pb_a:       db 0                ; the battle's attacker, defender, territory, wall (ov_battle)
pb_d:       db 0
pb_t:       db 0
pb_x:       dw 0
slot_pic:   db $FF, $FF, $FF, $FF, $FF, $FF     ; the picture in each slot
slot_next:  db 0                ; the next to be taken when all are
sp_pair:    db 0
sp_n:       db 0
code_end:

            org $DF00
vectors:    dw other_isr, other_isr, other_isr, ctc_isr     ; line, UART 0 Rx, UART 1 Rx, CTC 0
            dw other_isr, snd_isr, other_isr, other_isr     ; CTC 1-4 (2: the sounds)
            dw other_isr, other_isr, other_isr, other_isr   ; CTC 5-7, ULA
            dw other_isr, other_isr, other_isr, other_isr   ; UART 0 Tx, UART 1 Tx, (spare)
vectors_end:

            end start
