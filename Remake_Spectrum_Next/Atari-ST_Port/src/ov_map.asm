; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_map.asm: an overlay (8K at 2000h, in slot 1 while it runs): the map's own
; menu ($F1C8), as DOC.TOS has it (its addresses in the comments): the map
; with TACTMAP's menu over it; a territory's page ($E36A), a spy's report
; ($F01C: its lord's treasury and army, its garrison, for 5 pieces of gold),
; a lord's page with his face ($EE9E); a territory clicked: its page.

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp o_map_menu           ; 2000h: map_menu ($F1C8) -> A: 0

; ------------------------------------------------------------------ $F1C8: the map's menu

; the map; then the menu, until Continue: 1 a territory's page (picked on
; the map), 2 a spy, 3 a lord's page, 4 Continue; anything else, COMMAP's
; colour clicked: that territory's page ($4EFC)
o_map_menu:
            call map_draw           ; $F442(1)
mm_loop:
            call map_ask            ; $F2AC
            cp 1
            jp nz, mm_2
            xor a                   ; $E36A(0)
            call terr_page
            jp mm_loop
mm_2:
            cp 2                    ; ($300: silent, the ST's does nothing)
            jp nz, mm_3
            call spy
            jp mm_loop
mm_3:
            cp 3
            jp nz, mm_4
            call lord_page
            jp mm_loop
mm_4:
            cp 4
            jp nz, mm_terr
            xor a
            ret
mm_terr:
            call colour_terr        ; $4EFC
            call terr_page          ; $E36A
            jp mm_loop

; $F2AC: the map drawn again ($F442(0)), MENUSPR's (9Eh, 0) 8Fh x 38h at (0, 0)
; over it; $5F62(15h, 0Dh, 7Eh, 2Ch, 8, 5) until the button: on a line, A =
; it; off the menu, A = COMMAP's colour under the pointer ($4CAA), if not 0
; (else on); the menu gone
map_ask:
            call map_draw
            call pointer_off
            call keep_screen
            ld a, PIC_MENUSPR
            ld hl, ma_box
            call piece
            call jshow
            ld hl, $15
            ld (pl_x0), hl
            ld hl, $7E
            ld (pl_x1), hl
            ld a, $0D
            ld (pl_y0), a
            ld a, $2C
            ld (pl_y1), a
            ld a, 8
            ld (pl_rh), a
            call poll
            push af
            ld hl, 0                ; (the ST keeps and puts back its place leaving out
            ld (bp_dx), hl          ; colour 0: where the map has colour 0, a few pixels of
            ld (bp_dy), hl          ; its scratch slot's stay; not copied)
            ld hl, $90
            ld (bp_w), hl
            ld hl, $39
            ld (bp_h), hl
            call restore_rect
            call jshow
            pop af
            ret
ma_box:     dw $9E, 0, $8F, $38, 0, 0

; ------------------------------------------------------------------ $E36A: a territory's page

; territory A (0: picked on the map, $4E0C(0)): its name, its lord (or
; "undefended"), its gold a month and its vassals, on the parchment (type 1);
; none (FFh) or 0: nothing ($306: silent, the ST's does nothing)
terr_page:
            or a
            call z, pick_on_the_map
            cp $FF
            ret z
            or a
            ret z
            ld (tp_t), a            ; ($300: silent, the ST's does nothing)
            call terr_name
            ld (fm_args), hl
            ld hl, A4 + $361C
            ld de, text_buf
            call fmt
            push de
            ld a, (tp_t)            ; $E5B8: its lord's name, if any
            call terr_rec
            call wget
            pop de
            ld a, h
            or a
            jp z, tp_lord
            ld hl, A4 + $363C
            call fmt
            jp tp_gold
tp_lord:
            ld a, l
            push de
            call lord_name
            pop de
            ld (fm_args), hl
            ld hl, A4 + $3632
            call fmt
tp_gold:
            push de
            ld a, (tp_t)            ; its gold ($ABDC) and vassals (+4)
            call terr_rec
            ld de, 4
            add hl, de
            push hl
            call wget
            ld (fm_args + 2), hl
            pop hl
            inc hl
            inc hl
            call wget
            call gold_str
            ld (fm_args), hl
            pop de
            ld hl, A4 + $3648
            call fmt
            ld a, 1
            jp show_buf

; $4E0C(0): the map, the question, a territory -> A (FFh none, 0 the question's)
pick_on_the_map:
            call map_draw
            jp pick_on_map

; ------------------------------------------------------------------ $EE9E: a lord's page

; a territory picked on the map: no lord: D+36FE; else his face and name
; ($EDF6) on the map, and D+3680: his name, his home, his income ($5ACC),
; leadership, swordsmanship, jousting, his hate for the player ($5404)
lord_page:
            call pick_on_the_map
            cp $FF
            ret z
            or a
            ret z
            ld (tp_t), a
            call terr_rec
            call wget
            ld a, h
            or a
            jp z, lp_lord
            ld a, (tp_t)
            call terr_name
            ld (fm_args), hl
            ld hl, A4 + $36FE
            ld de, text_buf
            call fmt
            ld a, 1
            jp show_buf
lp_lord:
            ld a, l
            ld (tp_o), a
            call face
            ld a, (tp_o)
            call lord_name
            ld (fm_args), hl
            ld a, (tp_o)            ; his home
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, l
            call terr_name
            ld (fm_args + 2), hl
            ld a, (tp_o)
            call income
            call gold_str
            ld (fm_args + 4), hl
            ld a, (tp_o)
            call lord_rec
            ld de, $0E
            add hl, de
            push hl
            call wget               ; leadership (+0Eh)
            ld (fm_args + 6), hl
            pop hl
            inc hl
            inc hl
            push hl
            call wget               ; swordsmanship (+10h)
            ld (fm_args + 8), hl
            pop hl
            ld de, -4
            add hl, de
            call wget               ; jousting (+0Ch)
            ld (fm_args + 10), hl
            ld a, (tp_o)            ; $5404(him, the player): A4 - 149Ah + 14 him + 2 player
            ld l, a
            ld h, 0
            add hl, hl
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            or a
            sbc hl, de
            ld a, (V_PLAYER + 1)
            add a, a
            ld e, a
            ld d, 0
            add hl, de
            ld de, A4 - $149A
            add hl, de
            call wget
            ld (fm_args + 12), hl
            ld hl, A4 + $3680
            ld de, text_buf
            call fmt
            ld a, 1
            jp show_buf

; $EDF6: lord A's face (FACES's (+16h, +18h), +22h x +24h) at (54h, 8) on the
; map, his name's first word centred in 28h from 50h at 3Fh in colour 0Eh
; ($137FC); shown
face:
            ld (fc_l), a
            call lord_rec
            ld de, $16
            add hl, de
            ld de, bp_sx
            call fc_word            ; sx, sy
            call fc_word
            push de
            ld de, $22 - $1A
            add hl, de
            pop de
            call fc_word            ; w, h
            call fc_word
            ld hl, $54
            ld (bp_dx), hl
            ld hl, 8
            ld (bp_dy), hl
            ld a, PIC_FACES
            call pic_slot
            ld (bp_slot), a
            call pointer_off
            call blit_sprite
            call jshow              ; (the face first, as the ST's shows it)
            ld a, $0E
            ld (tx_col), a
            ld hl, $28
            ld (tx_width), hl
            ld a, 1
            ld (tx_flag), a
            ld hl, $50
            ld (tx_x), hl
            ld hl, $3F
            ld (tx_y), hl
            ld a, (fc_l)
            call lord_name
            call text_centred
            jp jshow
; the word at HL (high byte first) to DE (low first), both moved on
fc_word:
            ld b, (hl)
            inc hl
            ld a, (hl)
            inc hl
            ld (de), a
            inc de
            ld a, b
            ld (de), a
            inc de
            ret

; ------------------------------------------------------------------ $F01C: a spy

; without 5 pieces of gold: D+1B0C ($DD72, with D+371E); else a territory
; picked on the map: with a lord, his face, D+3724 (it, him, his treasury,
; where his army is), its garrison ($F9AC) and his army there ($FC42);
; without, D+377A (it, its gold a month, its vassals) and its garrison; then
; the 5 paid (none if no territory was picked)
spy:
            ld a, (V_PLAYER + 1)    ; $DD38(5, D+371E)
            call lord_rec
            ld de, $14
            add hl, de
            call wget
            ld de, 5
            call lt_s
            jp nc, sp_paid
            ld hl, A4 + $371E
            ld (fm_args), hl
            ld hl, A4 + $1B0C
            ld de, text_buf
            call fmt
            ld a, 1
            jp show_buf
sp_paid:
            call pick_on_the_map
            cp $FF
            ret z
            or a
            ret z
            ld (tp_t), a            ; ($300: silent, the ST's does nothing)
            call terr_rec
            call wget
            ld a, h
            or a
            jp z, sp_lord
            ld a, (tp_t)            ; no lord: D+377A
            call terr_name
            ld (fm_args), hl
            ld a, (tp_t)
            call terr_rec
            ld de, 4
            add hl, de
            push hl
            call wget
            ld (fm_args + 4), hl
            pop hl
            inc hl
            inc hl
            call wget
            call gold_str
            ld (fm_args + 2), hl
            ld hl, A4 + $377A
            ld de, text_buf
            call fmt
            ld a, 1
            call show_buf
            ld a, (tp_t)
            call garrison
            jp sp_pay
sp_lord:
            ld a, l
            ld (tp_o), a
            call face
            ld a, (tp_t)
            call terr_name
            ld (fm_args), hl
            ld a, (tp_o)
            call lord_name
            ld (fm_args + 2), hl
            ld a, (tp_o)            ; his treasury (+14h)
            call lord_rec
            ld de, $14
            add hl, de
            call wget
            call gold_str
            ld de, num_buf2         ; (gold_str's buffer is used again below)
            push de
            call fmt_copy
            pop hl
            ld (fm_args + 4), hl
            ld a, (tp_o)            ; where his army is
            call army_rec
            call wget
            ld a, l
            call terr_name
            ld (fm_args + 6), hl
            ld hl, A4 + $3724
            ld de, text_buf
            call fmt
            ld a, 1
            call show_buf
            ld a, (tp_t)
            call garrison
            ld a, (tp_o)
            call army_page
sp_pay:
            ld a, (V_PLAYER + 1)    ; the player's treasury - 5
            call lord_rec
            ld de, $14
            add hl, de
            push hl
            call wget
            ld de, -5
            add hl, de
            ex de, hl
            pop hl
            jp st_put

; $F9AC: territory A's garrison: D+37B6 (it; soldiers, knights, catapults)
garrison:
            push af
            call terr_name
            ld (fm_args), hl
            pop af
            call garr_rec
            ld de, 4
            add hl, de
            ld de, fm_args + 2
            ld b, 3
            call words
            ld hl, A4 + $37B6
            ld de, text_buf
            call fmt
            ld a, 1
            jp show_buf

; $FC42: lord A's army: D+37FA (where it is; the garrison there and the
; army, soldiers, knights, catapults side by side)
army_page:
            call army_rec
            ld (ap_r), hl
            call wget               ; where
            ld a, l
            push af
            call terr_name
            ld (fm_args), hl
            pop af
            call garr_rec
            ld (ap_g), hl
            ld ix, fm_args + 2
            ld c, 4
ap_pair:
            ld hl, (ap_g)
            call ap_get
            ld (ix + 0), l
            ld (ix + 1), h
            ld hl, (ap_r)
            call ap_get
            ld (ix + 2), l
            ld (ix + 3), h
            ld de, 4
            add ix, de
            inc c
            inc c
            ld a, c
            cp 10
            jp c, ap_pair
            ld hl, A4 + $37FA
            ld de, text_buf
            call fmt
            ld a, 1
            jp show_buf
; HL = the word at HL + C
ap_get:
            ld e, c
            ld d, 0
            add hl, de
            jp wget

; ------------------------------------------------------------------ helpers

; HL = the word at HL (high byte first)
wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
            ret

; B words from HL (high byte first) to DE (low first)
words:
            ld a, (hl)
            inc hl
            ld c, (hl)
            inc hl
            ex de, hl
            ld (hl), c
            inc hl
            ld (hl), a
            inc hl
            ex de, hl
            djnz words
            ret

; carry if HL < DE, signed
lt_s:
            ld a, h
            xor $80
            ld h, a
            ld a, d
            xor $80
            ld d, a
            or a
            sbc hl, de
            ret

; HL = lord A's army record / territory A's garrison record
army_rec:
            ld hl, ARMIES
            ld de, 10
            jp st_record
garr_rec:
            ld hl, GARRISONS
            ld de, 10
            jp st_record

; HL = lord A's name / territory A's name (DOC.TOS's own: an offset from A4)
lord_name:
            call lord_rec
            inc hl
            inc hl
            call wget
            ld de, A4
            add hl, de
            ret
terr_name:
            call terr_rec
            dec hl
            dec hl
            call wget
            ld de, A4
            add hl, de
            ret

; $5ACC: HL = lord A's income, the territories' it holds (kept at +12h)
income:
            ld (in_l), a
            ld hl, 0
            ld (in_sum), hl
            ld a, 1
in_terr:
            ld (in_t), a
            call terr_rec
            push hl
            call wget
            pop de
            ld a, h
            or a
            jp nz, in_next
            ld a, (in_l)
            cp l
            jp nz, in_next
            ld hl, 6
            add hl, de
            call wget
            ld de, (in_sum)
            add hl, de
            ld (in_sum), hl
in_next:
            ld a, (in_t)
            inc a
            cp 19
            jp c, in_terr
            ld a, (in_l)
            call lord_rec
            ld de, $12
            add hl, de
            ld de, (in_sum)
            call st_put
            ld hl, (in_sum)
            ret

; HL = n's string ($ABDC): "%d " and the pieces of gold (A4 + 4; 1: A4 + 14h)
gold_str:
            push hl
            ld de, num_buf
            call dec_str
            ld a, ' '
            ld (de), a
            inc de
            pop bc
            ld hl, A4 + 4
            ld a, b
            or a
            jp nz, gs_copy
            ld a, c
            cp 1
            jp nz, gs_copy
            ld hl, A4 + $14
gs_copy:
            call fmt_copy
            ld hl, num_buf
            ret

; the string at HL to DE (its 0 too; DE left on the 0)
fmt_copy:
            ld a, (hl)
            ld (de), a
            or a
            ret z
            inc hl
            inc de
            jp fmt_copy

; HL (signed) in decimal at DE, DE after it
dec_str:
            bit 7, h
            jp z, ds_pos
            ld a, '-'
            ld (de), a
            inc de
            ex de, hl
            push hl
            ld hl, 0
            or a
            sbc hl, de
            pop de
ds_pos:
            ld b, 0                 ; (no digit yet)
            ld ix, ds_tens
ds_place:
            ld c, (ix + 0)
            ld a, c
            or (ix + 1)
            jp z, ds_last
            push de
            ld e, c
            ld d, (ix + 1)
            ld a, '0' - 1
ds_sub:
            inc a
            or a
            sbc hl, de
            jp nc, ds_sub
            add hl, de
            pop de
            cp '0'
            jp nz, ds_put
            inc b
            dec b
            jp z, ds_skip
ds_put:
            ld (de), a
            inc de
            ld b, 1
ds_skip:
            inc ix
            inc ix
            jp ds_place
ds_last:
            ld a, l
            add a, '0'
            ld (de), a
            inc de
            ret
ds_tens:    dw 10000, 1000, 100, 10, 0

; the ST's sprintf ($7668) as the game uses it: the format at HL to DE (DE
; left on the 0, to go on from), its %s and %d (a width before the d: spaces
; first) taking fm_args' words in turn
fmt:
            ld bc, fm_args
            ld (fm_next), bc
fm_char:
            ld a, (hl)
            inc hl
            cp '%'
            jp z, fm_pc
            ld (de), a
            or a
            ret z
            inc de
            jp fm_char
fm_pc:
            ld c, 0                 ; the width
fm_width:
            ld a, (hl)
            inc hl
            cp '0'
            jp c, fm_conv
            cp '9' + 1
            jp nc, fm_conv
            sub '0'
            ld b, a
            ld a, c
            add a, a
            add a, a
            add a, c
            add a, a
            add a, b
            ld c, a
            jp fm_width
fm_conv:
            push hl
            push af
            ld hl, (fm_next)        ; the next argument
            ld a, (hl)
            inc hl
            push af
            ld a, (hl)
            inc hl
            ld (fm_next), hl
            ld h, a
            pop af
            ld l, a
            pop af
            cp 's'
            jp z, fm_s
            ld a, c
            ld (fm_w), a            ; (the width: dec_str uses C)
            push de                 ; %d: its digits in num_buf3, the spaces first
            ld de, num_buf3
            call dec_str
            ex de, hl
            ld de, num_buf3
            or a
            sbc hl, de
            ld a, l
            ld (num_len), a         ; (its length)
            pop de
            ld a, (fm_w)
            ld hl, num_len
            sub (hl)
            jp c, fm_digits
            jp z, fm_digits
            ld b, a
            ld a, ' '
fm_space:
            ld (de), a
            inc de
            djnz fm_space
fm_digits:
            ld a, (num_len)
            ld b, a
            ld hl, num_buf3
fm_d:
            ld a, (hl)
            ld (de), a
            inc hl
            inc de
            djnz fm_d
            pop hl
            jp fm_char
fm_s:
            call fmt_copy
            pop hl
            jp fm_char

; text_buf on the page of type A ($132E6)
show_buf:
            push af
            call keep_screen
            pop af
            ld hl, text_buf
            ld de, 0
            call text_page_buf
            call pointer_off
            jp present

; the back page shown, the pointer as it was
jshow:
            ld a, (ptr_shown)
            push af
            call pointer_off
            call present
            pop af
            or a
            ret z
            jp pointer_on

; picture A's piece listed at HL ((sx, sy) w x h at (dx, dy)) on the back page
piece:
            push hl
            call pic_slot
            ld (bp_slot), a
            pop hl
            ld de, bp_sx
            ld bc, 12
            ldir
            jp blit_sprite

pl_place:                           ; the pointer on the first line (ptr_menu)
            ld a, (pl_x0)
            ld l, a
            ld a, (pl_y0)
            ld h, a
            ld a, (pl_x1)
            ld e, a
            ld a, (pl_y1)
            ld d, a
            ld a, (pl_rh)
            jp ptr_menu

; $5F62 until the button is down: on one of the lines from (pl_x0, pl_y0) to
; (pl_x1, pl_y1), pl_rh a line (the one under the pointer lit), A = it; off
; them, A = COMMAP's colour under the pointer ($4CAA), if not 0 (else on)
poll:
            call wait_release       ; $6158, $4D48
            call pl_place
            call pointer_on
            xor a
            ld (pl_lit), a
pl_loop:
            call raster_next
            ld hl, (ptr_x)
            ld a, (ptr_y)
            push af
            push hl
            call pointer_move
            pop hl
            pop bc
            ld de, (ptr_x)
            or a
            sbc hl, de
            jp nz, pl_moved
            ld a, (ptr_y)
            cp b
            jp z, pl_still
pl_moved:
            call raster_clear
            call pointer_off
            call pointer_on
pl_still:
            xor a
            ld (pl_item), a
            ld hl, (ptr_x)
            ld de, (pl_x0)
            or a
            sbc hl, de
            jp c, pl_btn
            ld hl, (pl_x1)
            ld de, (ptr_x)
            or a
            sbc hl, de
            jp c, pl_btn
            ld a, (pl_y0)
            ld b, a
            ld a, (ptr_y)
            sub b
            jp c, pl_btn
            ld c, a
            ld a, (pl_y1)
            sub b
            cp c
            jp c, pl_btn
            ld a, (pl_rh)
            ld d, a
            ld a, c
            ld e, 0
pl_row:
            cp d
            jp c, pl_got
            sub d
            inc e
            jp pl_row
pl_got:
            ld a, e
            inc a
            ld (pl_item), a
            ld a, b                 ; the line's top
            ld b, e
            inc b
pl_top:
            dec b
            jp z, pl_top_done
            add a, d
            jp pl_top
pl_top_done:
            ld (pl_row_y), a
pl_btn:
            call button_down
            jp nz, pl_down
            call right_down
            jp nz, pl_down
            ld a, (pl_item)
            or a
            jp z, pl_out
            ld a, (pl_lit)
            or a
            jp z, pl_light
            ld a, (pl_lit_y)
            ld b, a
            ld a, (pl_row_y)
            cp b
            jp z, pl_loop
            call pl_xor
            xor a
            ld (pl_lit), a
pl_light:
            ld a, (pl_row_y)
            ld (pl_lit_y), a
            call pl_xor
            ld a, 1
            ld (pl_lit), a
            jp pl_loop
pl_out:
            ld a, (pl_lit)
            or a
            jp z, pl_loop
            call pl_xor
            xor a
            ld (pl_lit), a
            jp pl_loop
pl_down:
            ld a, (pl_lit)
            or a
            call nz, pl_xor
            xor a
            ld (pl_lit), a
            ld a, (pl_item)
            or a
            jp nz, pl_item_down
            ld a, PIC_COMMAP        ; off the lines: COMMAP's colour there
            call pic_slot
            ld (bp_slot), a
            ld hl, (ptr_x)
            ld (bp_sx), hl
            ld a, (ptr_y)
            ld l, a
            ld h, 0
            ld (bp_sy), hl
            call pixel_at
            or a
            jp z, pl_loop
            ld (pl_item), a
pl_item_down:
            call pointer_off        ; $4D32
            ld a, (pl_item)
            ret
pl_xor:
            ld hl, (pl_x0)          ; $5E7A: the line's colours turned over, 6 high
            ld (bp_dx), hl
            ld hl, (pl_x1)
            ld de, (pl_x0)
            or a
            sbc hl, de
            ld (bp_w), hl
            ld a, (pl_lit_y)
            ld l, a
            ld h, 0
            ld (bp_dy), hl
            ld hl, 5
            ld (bp_h), hl
            call xor_rect
            jp jshow

; ------------------------------------------------------------------ the overlay's own

tp_t:       db 0
tp_o:       db 0
fc_l:       db 0
ap_p:       db 0
ap_r:       dw 0
ap_g:       dw 0
in_l:       db 0
in_t:       db 0
in_sum:     dw 0
fm_next:    dw 0
fm_args:    ds 16
num_len:    db 0
fm_w:       db 0
num_buf:    ds 32
num_buf2:   ds 32
num_buf3:   ds 8
pl_x0:      dw 0
pl_x1:      dw 0
pl_y0:      db 0
pl_y1:      db 0
pl_rh:      db 0
pl_item:    db 0
pl_lit:     db 0
pl_lit_y:   db 0
pl_row_y:   db 0
