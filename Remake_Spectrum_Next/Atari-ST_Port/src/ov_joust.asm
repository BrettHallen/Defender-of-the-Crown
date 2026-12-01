; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_joust.asm: an overlay (8K at 2000h, in slot 1 while it runs): the
; tournament ($1496E), as DOC.TOS has it (its addresses in the comments): the
; lord holding it pays, the others come, the fanfare and its page; the matches
; (the player's own on the field: the gallery, the menus, the approach, the
; charge and the clash from the side); the winner's fame or land.

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp o_tournament         ; 2000h: tournament (A: the lord holding it -> A: 1 held)

; ------------------------------------------------------------------ helpers (as ov_ai's and ov_event's)
; HL = the word at HL (high byte first)
wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
            ret

; HL = signed HL / C (C 2-127), towards 0 (as the 68000's DIVS)
divs_c:
            bit 7, h
            jp z, dc_pos
            ex de, hl
            ld hl, 0
            or a
            sbc hl, de
            call dc_pos
            ex de, hl
            ld hl, 0
            or a
            sbc hl, de
            ret
dc_pos:
            ld e, c
            ld d, 0
            jp div16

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

; the string at HL, its %s fa1, fa2, fa3 in turn, on the parchment ($132E6, type 1)
page:
            ld a, 1
page_type:
            ld (pg_type), a
            ld de, text_buf
            ld bc, fa1
pg_char:
            ld a, (hl)
            inc hl
            cp '%'
            jp nz, pg_put
            inc hl                  ; (the s)
            push hl
            ld a, (bc)
            ld l, a
            inc bc
            ld a, (bc)
            ld h, a
            inc bc
pg_arg:
            ld a, (hl)
            or a
            jp z, pg_arg_end
            ld (de), a
            inc hl
            inc de
            jp pg_arg
pg_arg_end:
            pop hl
            jp pg_char
pg_put:
            ld (de), a
            inc de
            or a
            jp nz, pg_char
            call keep_screen        ; (the screen as it is, put back after the page)
            ld a, (pg_type)
            ld hl, text_buf
            ld de, 0
            call text_page_buf
            call pointer_off
            jp present

; HL = HL / DE, unsigned (DE not 0)
div16:
            ld a, d
            or e
            ret z
            push bc
            ld b, h
            ld c, l
            ld hl, 0
            ld a, 16
dv_bit:
            sla c
            rl b
            adc hl, hl
            or a
            sbc hl, de
            jp nc, dv_one
            add hl, de
            jp dv_next
dv_one:
            inc c
dv_next:
            dec a
            jp nz, dv_bit
            ld h, b
            ld l, c
            pop bc
            ret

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

; picture A shown, faded out and in as $420E shows it, with the pieces listed
; at HL drawn on it first
show_pieces:
            ld (sw_pic), a
            ld (sw_list), hl
            call load_picture
            ret c
            call picture_to_clean
            ld a, (sw_pic)
            ld (cur_pic), a
            ld a, (fading)
            or a
            call nz, fade_out
            call clean_to_back
            ld hl, (sw_list)
            call pieces
            ld a, (fading)
            or a
            jp z, sp_plain
            call vblank
            call copy_back
            call fade_in
            jp frame_done
sp_plain:
            ld a, 1
            ld (pal_late), a
            jp present

; the pieces listed at HL on the back page: each a picture (0 ends), then its
; (sx, sy) w x h at (dx, dy)
pieces:
            ld a, (hl)
            or a
            ret z
            inc hl
            push hl
            call pic_slot
            ld (bp_slot), a
            pop hl
            ld de, bp_sx            ; (bp_sx ... bp_dy: six words in a row)
            ld bc, 12
            ldir
            push hl
            call blit_sprite
            pop hl
            jp pieces

; $05B0: lord A home, his army with him
send_home:
            ld (sh_l), a
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld (sh_home), hl
            ld a, (sh_l)
            call lord_rec
            ld de, 8
            add hl, de
            ld de, (sh_home)
            call st_put
            ld a, (sh_l)
            call aa_rec
            push hl
            inc hl
            inc hl
            ld de, (sh_home)
            call st_put
            pop hl
            jp st_put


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

; ------------------------------------------------------------------ $1496E: a tournament

; lord A calls a tournament -> A: 1 if held, 0 if not
o_tournament:
            ld (jt_s), a
            ld hl, (A4 - $149C)     ; $15282: none since the month before last
            ld a, h                 ; (high byte first)
            ld h, l
            ld l, a
            push hl
            ld hl, (V_MONTH)
            ld a, h
            ld h, l
            ld l, a
            dec hl
            dec hl
            pop de
            ex de, hl               ; HL: the last, DE: month - 2
            push de
            call lt_s               ; (last < month - 2: carry)
            pop de
            jp c, tn_free
            ld hl, (A4 - $149C)     ; (equal: held)
            ld a, h
            ld h, l
            ld l, a
            or a
            sbc hl, de
            jp z, tn_free
            ld hl, A4 + $2DC2
            jp tn_none
tn_free:
            ld a, (A4 - $14AE + 1)  ; A4 - 14AEh == 1: none
            cp 1
            jp nz, tn_pay
            ld a, (A4 - $14AE)
            or a
            jp nz, tn_pay
            ld hl, A4 + $2DFE
            jp tn_none
tn_pay:
            ld a, (jt_s)            ; $DCC4: 5 crowns from him
            call lord_rec
            ld de, $14
            add hl, de
            push hl
            call wget
            ld de, 5
            push hl
            call lt_s
            pop hl
            pop de
            jp nc, tn_paid
            ld a, (jt_s)            ; not enough: the player's page (D+1AEA, the item D+2E1C)
            call is_player
            jp nz, tn_no
            ld hl, A4 + $2E1C
            ld (fa1), hl
            ld hl, A4 + $1AEA
            call page
            jp tn_no
tn_paid:
            push de
            ld de, -5
            add hl, de
            ex de, hl
            pop hl
            call st_put
            ld a, (fading)          ; A4 - 1408h: no fading through it
            ld (jt_fading), a
            xor a
            ld (fading), a
            call intro              ; $154CA
            ld a, (jt_s)
            ld (jt_x), a
            ld b, 3                 ; up to three jousts, while won
tn_joust:
            push bc
            ld a, (jt_x)
            call match              ; $14AB2
            ld (jt_r), a
            pop bc
            cp 1
            jp nz, tn_done
            ld a, (V_PLAYER + 1)
            ld (jt_x), a
            djnz tn_joust
            ld a, 21                ; all three won: SIDE, D+2E24 (type 0), $14A9C
            ld hl, no_pieces
            call show_pieces
            ld hl, A4 + $2E24
            xor a
            call page_type
            ld hl, (V_MONTH)
            ld (A4 - $149C), hl
tn_done:
            call music_stop         ; (the tune stopped with the tournament; the ST stops it
            ld a, (jt_fading)       ; only after three wins, $14A9C's $123DE)
            ld (fading), a
            ld a, 1
            ret
tn_none:
            ld a, (jt_s)            ; the player's page, type 1
            call is_player
            jp nz, tn_no
            call page
tn_no:
            xor a
            ret

; Z if lord A is the player
is_player:
            ld b, a
            ld a, (V_PLAYER + 1)
            cp b
            ret

; $154CA: the lords hate the host 1 less ($565A); tune 4; none has jousted
; but the player; TRUMP ($1243E); D+3264 (the host), type 0
intro:
            ld b, 1
in_hate:
            push bc
            ld a, (jt_s)
            ld c, a
            ld a, b
            cp c
            jp z, in_next
            call hate_down
in_next:
            pop bc
            inc b
            ld a, b
            cp 7
            jp c, in_hate
            ld a, 4                 ; $123BA
            call ym_start
            ld hl, A4 - $14AA
            ld b, 14
in_clear:
            ld (hl), 0
            inc hl
            djnz in_clear
            ld a, (V_PLAYER + 1)
            call jousted_set
            ld a, 18                ; $1243E(TRUMP): shown, 60 blanks or the button
            ld hl, no_pieces
            call show_pieces
            ld hl, 60
            call wait_click
            ld a, (jt_s)
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $3264
            xor a
            jp page_type
; HATE[B][jt_s] - 1, -10 at least ($54D8(B, s, -1))
hate_down:
            ld a, b
            ld hl, HATE
            ld de, 14
            call st_record
            ld a, (jt_s)
            add a, a
            ld e, a
            ld d, 0
            add hl, de
            push hl
            call wget
            dec hl
            ld de, -10
            push hl
            call lt_s
            pop hl
            jp nc, hd_put
            ld hl, -10
hd_put:
            ex de, hl
            pop hl
            jp st_put
; A4 - 14AAh + 2A = 1 (lord A has jousted)
jousted_set:
            add a, a
            ld e, a
            ld d, 0
            ld hl, A4 - $14AA
            add hl, de
            ld de, 1
            jp st_put

; ------------------------------------------------------------------ $14AB2: a match

; the player against lord A (the player: one he picks) -> A: 1 won, 2 lost,
; 6 his horse struck
match:
            ld (mt_s), a
            call is_player
            jp nz, mt_opp
            call pick_opponent      ; $15BC0
            ld (mt_s), a
mt_opp:
            ld a, 2                 ; the stake: fame, unless both have open lands
            ld (mt_stake), a
            ld a, (mt_s)
            call open_lands
            jp z, mt_page
            ld a, (V_PLAYER + 1)
            call open_lands
            jp z, mt_page
            call stake_menu         ; $15022 (then no page)
            ld (mt_stake), a
            jp mt_staked
mt_page:
            ld a, (mt_s)            ; D+2EEE (him), type 1
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $2EEE
            call page
mt_staked:
            ld a, (mt_stake)
            cp 1
            call z, land_stake      ; $14EAC
            xor a
            ld (A4 - $14AC), a
            ld (A4 - $14AC + 1), a
mt_round:
            ld a, (V_PLAYER + 1)    ; $1554E(the player's jousting, his)
            call jousting
            ld (ch_p), a
            ld a, (mt_s)
            call jousting
            ld (ch_o), a
            call charge
            ld (mt_r), a
            ld hl, A4 - $14AC + 1
            inc (hl)
            ld a, (hl)
            cp 3                    ; after two (unless 1 or 6): lost
            jp c, mt_4_5
            ld a, (mt_r)
            cp 1
            jp z, mt_result
            cp 6
            jp z, mt_result
            cp 3
            jp nz, mt_two
            ld hl, A4 + $2F16       ; (D+2F16 in the buffer)
            ld de, text_buf
            call fmt_to
mt_two:
            ld a, 2
            ld (mt_r), a
            jp mt_result
mt_4_5:
            ld a, (mt_r)
            cp 4
            jp z, mt_luck
            cp 5
            jp nz, mt_result
mt_luck:
            ld de, 10               ; random(10) < his jousting: lost, else again
            call random
            ld a, (ch_o)
            cp l
            ld a, 3
            jp c, mt_luck_r
            jp z, mt_luck_r
            ld a, 2
mt_luck_r:
            ld (mt_r), a
mt_result:
            ld a, (mt_r)
            cp 1
            jp nz, mt_6
            ld a, $90               ; won: $16234(90h, 85h); 120 blanks; D+2F64 (him), type 1
            ld b, $85
            call falls
            ld a, 8                 ; $10536(8): the crowd, $4DCE(15), $10598(1)
            call snd_start
            ld hl, 120
            call wait_frames
            ld a, 1
            call snd_end
            ld a, (mt_s)
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $2F64
            call page
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (mt_s)
            ld c, a
            ld a, (mt_b)
            call winnings
            jp mt_end
mt_6:
            cp 6
            jp nz, mt_2
            ld a, $99               ; his horse: $16234(99h, 85h)
            ld b, $85
            call falls
            ld hl, A4 + $2F9C
            call buf_add
            ld a, (V_PLAYER + 1)    ; the player and his army home
            ld (sh_l), a
            call send_home
            ld a, (mt_s)
            ld b, a
            ld a, (V_PLAYER + 1)
            ld c, a
            ld a, (mt_a)
            call winnings
            ld a, (V_PLAYER + 1)    ; his open lands lost
            call open_lands
            ld (mt_n), a
            ld a, 1
mt_lose:
            ld (mt_t), a
            call terr_rec
            push hl
            call wget
            ld a, h
            or a
            pop hl
            jp nz, mt_lose_next
            ld a, (V_PLAYER + 1)
            cp l
            jp nz, mt_lose_next
            push hl
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            pop hl
            jp nz, mt_lose_next
            ld de, $FFFF
            call st_put
mt_lose_next:
            ld a, (mt_t)
            inc a
            cp 19
            jp c, mt_lose
            ld a, (mt_n)
            ld (A4 - $14AE + 1), a
            xor a
            ld (A4 - $14AE), a
            ld a, (mt_n)            ; (none left now, fewer than before: D+304E)
            or a
            jp z, mt_6_page
            ld hl, A4 + $304E
            call buf_add
            ld a, 1
            ld (A4 - $14AE + 1), a
mt_6_page:
            xor a
            call show_buf
            jp mt_end
mt_2:
            cp 2
            jp nz, mt_3
            ld a, $8F               ; lost: $16234(8Fh, 86h), D+3088, type 0
            ld b, $86
            call falls
            ld hl, A4 + $3088
            call buf_add
            xor a
            call show_buf
            ld a, (mt_s)
            ld b, a
            ld a, (V_PLAYER + 1)
            ld c, a
            ld a, (mt_a)
            call winnings
            jp mt_end
mt_3:
            ld a, 3                 ; again: $16234(8Fh, 85h), D+313A, type 0
            ld (mt_r), a
            ld a, $8F
            ld b, $85
            call falls
            ld hl, A4 + $313A
            call buf_add
            xor a
            call show_buf
            jp mt_round
mt_end:
            ld a, (mt_s)
            call jousted_set
            ld a, (mt_r)
            ret

; A = lord A's jousting (+0Ch)
jousting:
            call lord_rec
            ld de, $0D
            add hl, de
            ld a, (hl)
            ret

; A = lord A's territories without a castle ($15164), Z if none
open_lands:
            ld (ol_l), a
            xor a
            ld (ol_n), a
            ld a, 1
ol_terr:
            push af
            call terr_rec
            push hl
            call wget               ; (its owner)
            ld a, h
            or a
            jp nz, ol_pop
            ld a, (ol_l)
            cp l
            jp nz, ol_pop
            pop hl
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp nz, ol_next
            ld hl, ol_n
            inc (hl)
            jp ol_next
ol_pop:
            pop hl
ol_next:
            pop af
            inc a
            cp 19
            jp c, ol_terr
            ld a, (ol_n)
            or a
            ret

; $151C0: B won, C lost, stake mt_stake, territory A: land (1): A to B
; ($12538), C's army there home ($05B0); fame (2): leadership B + 1, C - 1
winnings:
            ld (wn_t), a
            ld a, (mt_stake)
            cp 1
            jp nz, wn_fame
            ld a, c
            ld (wn_l), a
            ld a, (wn_t)
            call terr_taken
            ld a, (wn_l)
            call lord_rec
            ld de, 0
            ld a, (wn_l)
            ld hl, ARMIES
            ld de, 10
            call st_record
            call wget
            ld a, h
            or a
            ret nz
            ld a, (wn_t)
            cp l
            ret nz
            ld a, (wn_l)
            ld (sh_l), a
            jp send_home
wn_fame:
            push bc
            ld a, b
            ld c, 1
            call lead_add
            pop bc
            ld a, c
            ld c, $FF
lead_add:                           ; $1522C: lord A's leadership + C (signed), 0-10
            call lord_rec
            ld de, $0F
            add hl, de
            ld a, (hl)
            add a, c
            jp p, la_pos
            xor a
la_pos:
            cp 11
            jp c, la_put
            ld a, 10
la_put:
            ld (hl), a
            ret

; ------------------------------------------------------------------ the text buffer

; the string at HL (DOC.TOS's, no %) at the end of text_buf
buf_add:
            ld de, text_buf
ba_end:
            ld a, (de)
            or a
            jp z, fmt_to
            inc de
            jp ba_end
; the string at HL to DE (ending 0)
fmt_to:
            ld a, (hl)
            ld (de), a
            inc hl
            inc de
            or a
            jp nz, fmt_to
            ret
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

; ------------------------------------------------------------------ menus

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

; $5F62 until the button is down on a line: the lines from (pl_x0, pl_y0) to
; (pl_x1, pl_y1), pl_rh a line, the one under the pointer lit -> A: the line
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
            jp z, pl_loop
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
; the menu's place put back (bp_dx..bp_h set), shown
box_gone:
            call restore_rect
            jp jshow

; ------------------------------------------------------------------ $15BC0: the player's opponent

; one of the lords not yet jousted, picked on the gallery's menu ($15C38);
; its last line: the map's own menu ($F1C8), then the menu again
pick_opponent:
            ld b, 0                 ; the lords 1-6 not yet jousted
            ld c, 1
            ld hl, po_list
po_find:
            push hl
            ld a, c
            add a, a
            ld e, a
            ld d, 0
            ld hl, A4 - $14AA + 1
            add hl, de
            ld a, (hl)
            pop hl
            or a
            jp nz, po_next
            ld (hl), c
            inc hl
            inc b
po_next:
            inc c
            ld a, c
            cp 7
            jp c, po_find
            ld a, b
            ld (po_n), a
po_again:
            call opp_menu
            ld b, a
            ld a, (po_n)
            cp b
            jp nc, po_got
            call map_menu           ; $F1C8
            jp po_again
po_got:
            ld a, b
            dec a
            ld e, a
            ld d, 0
            ld hl, po_list
            add hl, de
            ld a, (hl)
            ret

; $15C38: the gallery ($152AE), MENUSPR's (9Ch, 39h) A3h x 3Fh at (0, 17h),
; the lords' names centred in 8Fh from x 0Ah (colour 0) from y 20h, 8 a line, then
; D+343E; the lines from (19h, 20h) to 8Ch -> A: the line
opp_menu:
            call gallery
            call pointer_off
            call keep_screen
            ld a, PIC_MENUSPR
            ld hl, om_box
            call piece
            xor a                   ; ($137FC(0Ah, y, colour 0, ...))
            ld (tx_col), a
            ld (tx_flag), a
            ld hl, $8F
            ld (tx_width), hl
            ld hl, $20
            ld (tx_y), hl
            ld a, (po_n)
            ld b, a
            ld hl, po_list
om_name:
            ld a, b
            or a
            jp z, om_map
            push bc
            push hl
            ld a, (hl)
            call lord_name
            call om_line
            pop hl
            pop bc
            inc hl
            dec b
            jp om_name
om_map:
            ld hl, A4 + $343E
            call om_line
            call jshow
            ld hl, $19
            ld (pl_x0), hl
            ld hl, $8C
            ld (pl_x1), hl
            ld a, $20
            ld (pl_y0), a
            ld a, (po_n)            ; 1Fh + 8 (n + 1)
            inc a
            add a, a
            add a, a
            add a, a
            add a, $1F
            ld (pl_y1), a
            ld a, 8
            ld (pl_rh), a
            call poll
            push af
            ld hl, 0
            ld (bp_dx), hl
            ld hl, $17
            ld (bp_dy), hl
            ld hl, $A4
            ld (bp_w), hl
            ld hl, $3F
            ld (bp_h), hl
            call box_gone
            pop af
            ret
om_line:
            ld de, $0A
            ld (tx_x), de
            call text_centred
            ld hl, (tx_y)
            ld de, 8
            add hl, de
            ld (tx_y), hl
            ret
om_box:     dw $9C, $39, $A3, $3F, 0, $17

; $152AE: GALLERY with GKNIGHT's knight; his squire and banner (41 blanks);
; then a lady and her three frames (11 blanks each); GALLERY as it was
gallery:
            ld a, 23
            ld hl, ga_knight
            call show_pieces
            ld hl, 3                ; $4DEE(2)
            call wait_frames
            call keep_screen
            ld hl, ga_two
            call pieces
            call jshow
            ld hl, 41               ; $4DEE(40)
            call wait_frames
            ld hl, ga_two_rects
            call rects_back
            call jshow
            ld hl, ga_more
            call pieces
            call jshow
            ld hl, ga_f1
            call ga_frame
            ld hl, ga_f2
            call ga_frame
            ld hl, ga_f1
            call ga_frame
            ld hl, ga_more_rects
            call rects_back
            jp jshow
ga_frame:
            call pieces
            call jshow
            ld hl, 11               ; $4DEE(10)
            jp wait_frames
ga_knight:  db 24
            dw 2, $17, $71, $9D, 0, $1F
            db 0
ga_two:     db 24
            dw $FD, $7D, $0F, $11, $FD, $7D
            db 24
            dw $96, $30, $2D, $19, $40, $6F
            db 0
ga_two_rects: dw $FD, $7D, $10, $11, $40, $6F, $2E, $19, 0
ga_more:    db 24
            dw $E9, $5B, 9, $0E, $E9, $5B
            db 0
ga_f1:      db 24
            dw $80, $88, $0B, $27, $44, $93
            db 0
ga_f2:      db 24
            dw $9C, $87, $0D, $28, $44, $92
            db 0
ga_more_rects: dw $E9, $5B, $0A, $0E, $44, $92, $0E, $28, 0

; the rectangles listed at HL (x, y, w, h; an x of 0 ends it) put back from
; the clean copy
rects_back:
            ld e, (hl)
            inc hl
            ld d, (hl)
            inc hl
            ld a, d
            or e
            ret z
            ld (bp_dx), de
            ld e, (hl)
            inc hl
            ld d, (hl)
            inc hl
            ld (bp_dy), de
            ld e, (hl)
            inc hl
            ld d, (hl)
            inc hl
            ld (bp_w), de
            ld e, (hl)
            inc hl
            ld d, (hl)
            inc hl
            ld (bp_h), de
            push hl
            call restore_rect
            pop hl
            jp rects_back

; ------------------------------------------------------------------ $15022: the stake

; $1504E on the gallery as it is: MENUSPR's (0, 5Bh) 90h x 2Eh at (56h, 53h),
; the lines from (6Ah, 67h) to (D2h, 7Eh), 0Ch a line; the last: the map's
; own menu ($F1C8), then the gallery ($152AE) and the menu again -> A: 1
; land, 2 fame
stake_menu:
            call pointer_off
            call keep_screen
            ld a, PIC_MENUSPR
            ld hl, sm_box
            call piece
            call jshow
            ld hl, $6A
            ld (pl_x0), hl
            ld hl, $D2
            ld (pl_x1), hl
            ld a, $67
            ld (pl_y0), a
            ld a, $7E
            ld (pl_y1), a
            ld a, $0C
            ld (pl_rh), a
            call poll
            push af
            ld hl, $56
            ld (bp_dx), hl
            ld hl, $53
            ld (bp_dy), hl
            ld hl, $91
            ld (bp_w), hl
            ld hl, $2E
            ld (bp_h), hl
            call box_gone
            pop af
            cp 3
            ret c
            call map_menu           ; $F1C8
            call gallery
            jp stake_menu
sm_box:     dw 0, $5B, $90, $2E, $56, $53

; ------------------------------------------------------------------ $14EAC: the land at stake

; one of his territories picked on the map (the others' lands greyed, 431h:
; $14E64): not his home, no castle (the ST's pages say why); against it the
; player's richest without a castle (mt_a), shown on the map as at stake
land_stake:
            call map_draw           ; $F442(1)
            ld a, 1                 ; $14E64: the other lords' colours 431h (XBIOS 7)
ls_grey:
            push af
            ld b, a
            ld a, (mt_s)
            cp b
            jp z, ls_grey_next
            ld a, b
            add a, a
            ld e, a
            ld d, 0
            ld hl, V_COLOURS + 1
            add hl, de
            ld a, (hl)
            and $0F
            add a, a
            ld e, a
            ld d, 0
            ld hl, hw_pal
            add hl, de
            ld (hl), $31
            inc hl
            ld (hl), $04
ls_grey_next:
            pop af
            inc a
            cp 7
            jp c, ls_grey
            call pal_out
            call pick_on_map        ; $4E26
            cp $FF
            jp z, land_stake
            ld (mt_b), a
            or a
            ld hl, A4 + $3198       ; (the question's own place)
            jp z, ls_refused
            call terr_rec
            call wget
            ex de, hl               ; (DE: its owner)
            ld hl, A4 + $31B4       ; not his
            ld a, d
            or a
            jp nz, ls_refused
            ld a, (mt_s)
            cp e
            jp nz, ls_refused
            ld a, (mt_s)
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, (mt_b)
            cp l
            ld hl, A4 + $31E0       ; his home
            jp z, ls_refused
            ld a, (mt_b)
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            ld hl, A4 + $320E       ; a castle
            jp nz, ls_refused
            ld a, (V_PLAYER + 1)    ; the player's richest without a castle ($E50A(player, 1))
            call richest_open
            ld (mt_a), a
            call map_draw           ; $F442(0)
            ld a, (mt_a)
            call terr_rec
            ld de, $FFFF
            call st_put
            ld a, (mt_a)
            call terr_name
            ld (fa1), hl
            ld hl, A4 + $3240
            call page
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (mt_a)
            jp terr_taken           ; $12538(a, player)
ls_refused:
            call page
            jp land_stake

; A = lord A's territory with the most gold, not his home, no castle (0 none)
richest_open:
            ld (ro_l), a
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, l
            ld (ro_home), a
            xor a
            ld (ro_best), a
            ld a, 1
ro_terr:
            ld (ro_t), a
            call terr_rec
            push hl
            call wget
            ld a, h
            or a
            pop de
            jp nz, ro_next
            ld a, (ro_l)
            cp l
            jp nz, ro_next
            ld a, (ro_home)
            ld b, a
            ld a, (ro_t)
            cp b
            jp z, ro_next
            ex de, hl
            push hl
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            pop hl
            jp nz, ro_next
            ld de, 6
            add hl, de
            call wget               ; its gold, against the best's
            ld a, (ro_best)
            or a
            jp z, ro_take
            push hl
            ld a, (ro_best)
            call terr_rec
            ld de, 6
            add hl, de
            call wget
            ex de, hl
            pop hl
            ex de, hl               ; (HL: the best's, DE: this one's)
            call lt_s
            jp nc, ro_next
ro_take:
            ld a, (ro_t)
            ld (ro_best), a
ro_next:
            ld a, (ro_t)
            inc a
            cp 19
            jp c, ro_terr
            ld a, (ro_best)
            ret

; ------------------------------------------------------------------ the frames

; bp_sx ... bp_dy = the frame table's entry A (A4 - 1076h + 14A, high byte first)
frame:
            ld l, a
            ld h, 0
            add hl, hl
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            or a
            sbc hl, de              ; 14A
            ld de, A4 - $1076
            add hl, de
            ld de, bp_sx
            ld b, 6
fr_word:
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
            djnz fr_word
            ret
; the frame's rectangle (as frame left it) put back from the clean copy
frame_back:
            ld hl, (bp_w)
            inc hl
            ld (bp_w), hl
            ld hl, (bp_h)
            inc hl
            ld (bp_h), hl
            jp restore_rect
; the frame (as frame left it) drawn from picture A
frame_draw:
            call pic_slot
            ld (bp_slot), a
            jp blit_sprite
; wait until HL blanks since js_t; js_t moved on by them
step_wait:
            ex de, hl
            ld hl, (js_t)
            add hl, de
            ld (js_t), hl
sw_loop:
            ld a, (sw_poll)
            or a
            call nz, poll_blanks
            ld hl, (blanks)
            ld de, (js_t)
            or a
            sbc hl, de
            bit 7, h
            ret z
            call idle
            jp sw_loop

; the charge: the pointer moved once for each blank since the last time (as
; pointer_move's speeding up expects; the drawing takes most of a step)
poll_blanks:
            ld hl, (blanks)
            ld de, (pb_last)
            or a
            sbc hl, de
            ret z
            ld a, h                 ; (4 at most)
            or a
            jp nz, pb_four
            ld a, l
            cp 5
            jp c, pb_n
pb_four:
            ld a, 4
pb_n:
            ld hl, (blanks)
            ld (pb_last), hl
pb_move:
            push af
            call pointer_move
            pop af
            dec a
            jp nz, pb_move
            ret
step_start:
            ld hl, (blanks)
            ld (js_t), hl
            ret

; ------------------------------------------------------------------ $15DF6: the approach from above

; JOUSTOP, the knights waiting (JTOPSPR); the first rides from frame 57h to
; 6Ah, the second, once the first is past 64h, from 6Ch: a step each 11 blanks
approach:
            ld a, 19                ; (the waiting knights not in the clean copy: the
            ld hl, no_pieces        ; frames put back over them wipe them, as the ST's)
            call show_pieces
            call keep_screen
            ld hl, ap_waiting
            call pieces
            call jshow
            ld a, $57
            ld (ap_e), a
            ld a, $6B
            ld (ap_f), a
            call step_start
ap_step:
            ld hl, 11               ; $4DEE(9) and the drawing
            call step_wait
            ld a, (ap_e)            ; the first's last frame put back
            call frame
            call frame_back
            ld a, (ap_e)            ; (from 64h on the second's too, 6Bh before he rides)
            cp $64
            jp c, ap_first
            ld a, (ap_f)
            call frame
            call frame_back
ap_first:
            ld hl, ap_e             ; the new frames' places put back first (the
            inc (hl)                ; waiting knights under them wiped), then drawn
            ld a, (hl)
            call ap_frame
            ld a, (ap_e)
            cp $65
            jp c, ap_shown
            ld hl, ap_f
            inc (hl)
            ld a, (hl)
            call ap_frame
ap_shown:
            call jshow
            ld a, (ap_e)
            cp $6A
            jp c, ap_step
            ret
ap_frame:
            push af
            call frame
            call frame_back
            pop af
            call frame
            ld a, 20
            jp frame_draw
ap_waiting: db 20
            dw $D3, $0D, $11, $0E, $3D, $5F
            db 20
            dw $9F, $0F, $11, $0E, $DC, $4B
            db 0

; ------------------------------------------------------------------ $1554E: the charge

; the approach; TENTS; the opponent comes (frames 72h to 84h, a step each 3
; and a quarter blanks); the lance's tip at the aim: the pointer's when it
; moves, else drifting; the button strikes, once. -> A: 1 unhorsed, 2
; missed, 3 glanced, 4 no strike, 5 too soon, 6 his horse (text_buf: the
; ST's line about it). The pointer back where it was after it: the ST aims with
; its own copy of the mouse's place (A4 - 142Eh, - 1430h), which its next read
; of the mouse puts back
charge:
            ld hl, (ptr_x)
            ld (ch_px), hl
            ld a, (ptr_y)
            ld (ch_py), a
            call ch_body
            push af
            ld hl, (ch_px)
            ld (ptr_x), hl
            ld a, (ch_py)
            ld (ptr_y), a
            pop af
            ret
ch_body:
            call pointer_off        ; (none in the joust: the keys aim)
            call approach
            ld a, 25
            ld hl, ch_mark
            call show_pieces
            ld hl, $A0              ; the pointer at (A0h, 64h); the aim (65h, 66h)
            ld (ptr_x), hl
            ld a, $64
            ld (ptr_y), a
            ld hl, 0                ; (the last: none, so the first step aims from it)
            ld (ch_lx), hl
            xor a
            ld (ch_ly), a
            ld hl, $65
            ld (ch_x), hl
            ld hl, $66
            ld (ch_y), hl
            ld hl, 10
            ld (ch_dy), hl
            ld a, (ch_p)            ; the latest strike: 84h - jousting / 3
            ld l, a
            ld h, 0
            ld c, 3
            call divs_c
            ld a, $84
            sub l
            ld (ch_thr), a
            xor a
            ld (ch_hit), a
            ld (ch_frac), a
            ld a, 1
            ld (ch_go), a
            ld a, $72
            ld (ch_pos), a
            xor a
            ld (ch_tog), a
            inc a
            call bob_line
            call wait_release
            call music_stop         ; $104F6, $10536(7): the gallop
            ld a, 7
            call snd_start
            ld a, 1
            ld (sw_poll), a
            ld hl, (blanks)
            ld (pb_last), hl
            call step_start
ch_step:
            call snd_busy           ; the gallop again if it's stopped
            jp nz, ch_sounding
            ld a, 7
            call snd_start
ch_sounding:
            ld a, (ch_pos)          ; at the latest strike's place: sound 3
            ld b, a
            ld a, (ch_thr)
            cp b
            jp nz, ch_aim
            ld a, 3
            call snd_start
ch_aim:
            ld a, (ch_hit)          ; the aim
            or a
            jp nz, ch_draw
            ld hl, (ptr_x)          ; (moved by the mouse, the keys, the joystick in the waits)
            ld de, (ch_lx)
            or a
            sbc hl, de
            jp nz, ch_moved
            ld a, (ptr_y)
            ld b, a
            ld a, (ch_ly)
            cp b
            jp nz, ch_moved
            ld hl, (ch_dy)          ; drifting: x + dy / 3, y + dy
            ld c, 3
            call divs_c
            ld de, (ch_x)
            add hl, de
            ld (ch_x), hl
            ld hl, (ch_y)
            ld de, (ch_dy)
            add hl, de
            ld (ch_y), hl
            jp ch_bounds
ch_moved:
            ld hl, (ptr_x)          ; x = 65h + px / 4, y = 66h + py / 3
            srl h
            rr l
            srl h
            rr l
            ld de, $65
            add hl, de
            ld (ch_x), hl
            ld a, (ptr_y)
            ld l, a
            ld h, 0
            ld c, 3
            call divs_c
            ld de, $66
            add hl, de
            ld (ch_y), hl
ch_bounds:
            ld hl, (ch_y)
            ld de, $66
            call lt_s
            jp nc, ch_y_hi
            ld hl, $66
            ld (ch_y), hl
            ld hl, 10
            ld (ch_dy), hl
            jp ch_x_b
ch_y_hi:
            ld de, (ch_y)
            ld hl, $A0
            call lt_s
            jp nc, ch_x_b
            ld hl, $A0
            ld (ch_y), hl
            ld hl, -10
            ld (ch_dy), hl
ch_x_b:
            ld hl, (ch_x)
            ld de, $45
            call lt_s
            jp nc, ch_x_hi
            ld hl, $45
            ld (ch_x), hl
            jp ch_noted
ch_x_hi:
            ld de, (ch_x)
            ld hl, $85
            call lt_s
            jp nc, ch_noted
            ld hl, $85
            ld (ch_x), hl
ch_noted:
            ld hl, (ptr_x)
            ld (ch_lx), hl
            ld a, (ptr_y)
            ld (ch_ly), a
ch_draw:
            call ch_frame
            ld a, (ch_frac)         ; 13 blanks in 4 steps
            inc a
            and 3
            ld (ch_frac), a
            ld hl, 3
            jp nz, ch_wait
            inc hl
ch_wait:
            call step_wait
            ld a, (ch_hit)          ; the button: the strike, once
            or a
            jp nz, ch_next
            call button_down
            jp nz, ch_struck
            call right_down
            jp z, ch_next
ch_struck:
            ld a, (ch_pos)
            ld (ch_hit), a
            ld b, a
            ld a, (ch_thr)
            cp b
            jp c, ch_late
            ld a, $0A               ; (soon enough: it goes on; sound 0Ah)
            call snd_start
            jp ch_next
ch_late:
            xor a
            ld (ch_go), a
ch_next:
            ld hl, ch_pos
            inc (hl)
            ld a, (hl)
            cp $85
            jp nc, ch_over
            ld a, (ch_go)
            or a
            jp nz, ch_step
ch_over:
            xor a
            ld (sw_poll), a
            ld hl, ch_pos
            dec (hl)
            call ch_frame
            ld hl, 64               ; $4DCE(8), $10598(1)
            call wait_frames
            ld a, 1
            call snd_end
            xor a                   ; (the picture as it is again)
            call set_bob
            xor a
            call bob_line
            ld a, (ch_hit)
            or a
            ld hl, A4 + $330C
            ld b, 4
            jp z, ch_said
            ld b, a
            ld a, (ch_thr)
            cp b
            ld hl, A4 + $3354
            ld b, 5
            jp nc, ch_said
            ld hl, (ch_y)           ; below 98h: his horse
            ld de, $99
            call lt_s
            ld a, 6
            ret nc
            ld hl, (ch_x)           ; outside 60h-70h, or above 8Ah: missed
            ld de, $71
            call lt_s
            jp nc, ch_missed
            ld hl, (ch_x)
            ld de, $60
            call lt_s
            jp c, ch_missed
            ld hl, (ch_y)
            ld de, $8A
            call lt_s
            jp c, ch_missed
            ld hl, (ch_x)           ; within 66h-6Ch, 8Dh-93h: unhorsed, else glanced
            ld de, $66
            call lt_s
            jp c, ch_glanced
            ld hl, (ch_x)
            ld de, $6D
            call lt_s
            jp nc, ch_glanced
            ld hl, (ch_y)
            ld de, $8D
            call lt_s
            jp c, ch_glanced
            ld hl, (ch_y)
            ld de, $94
            call lt_s
            jp nc, ch_glanced
            ld a, 1
            ret
ch_glanced:
            ld hl, A4 + $33E4
            ld b, 3
            jp ch_said
ch_missed:
            ld hl, A4 + $3394
            ld b, 2
ch_said:
            push bc
            ld de, text_buf
            call fmt_to
            pop bc
            ld a, b
            ret
; the band (rows 64h-C7h) put back; his frame (ch_pos); the lance's tip
; (CHARGE1's A4 - 4A6h ..., less (y - 66h) high) at the aim; shown
ch_frame:
            ld hl, 0
            ld (bp_dx), hl
            ld hl, 320
            ld (bp_w), hl
            ld hl, $64
            ld (bp_dy), hl
            ld hl, $63
            ld (bp_h), hl
            call restore_rect
            ld a, (ch_pos)
            call frame
            call ch_up
            ld a, 26
            call frame_draw
            ld hl, A4 - $4A6
            ld de, bp_sx
            ld b, 4
cf_word:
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
            djnz cf_word
            ld hl, (ch_y)
            ld de, -$66
            add hl, de
            ex de, hl
            ld hl, (bp_h)
            or a
            sbc hl, de
            ld (bp_h), hl
            ld hl, (ch_x)
            ld (bp_dx), hl
            ld hl, (ch_y)
            ld (bp_dy), hl
            call ch_up
            ld a, 26
            call frame_draw
            call jshow
            ld a, (ch_tog)          ; the picture a row lower on the second buffer's
            call set_bob            ; turns (the knights not)
            ld a, (ch_tog)
            xor 1
            ld (ch_tog), a
            ret
; bp_dy a row up on the second buffer's turns (shown a row lower)
ch_up:
            ld a, (ch_tog)
            or a
            ret z
            ld hl, (bp_dy)
            dec hl
            ld (bp_dy), hl
            ret
ch_mark:    db 26
            dw 1, $24, $12, $2F, $82, $64
            db 0

; ------------------------------------------------------------------ $16234: the clash from the side

; SIDE; SIDESPR's knights: the first (frame 85h) from x 96h, the second
; (8Fh) from 46h; then, from frames A (the second's) and B (the first's) on,
; each step (5 blanks) the band (rows 68h-B8h) put back and both drawn, the
; frames moving to the falls, x1 - 5 and x2 + 5, until x1 < 0
falls:
            ld (fl_e2), a
            ld a, b
            ld (fl_e1), a
            ld a, 21
            ld hl, no_pieces
            call show_pieces
            ld hl, $96
            ld (fl_x1), hl
            ld hl, $46
            ld (fl_x2), hl
            ld a, $85
            ld (fl_n1), a
            ld a, $8F
            ld (fl_n2), a
            ld a, 1
            ld (fl_shown), a
            ld (fl_once), a
            ld (fl_tog), a
            call fl_draw
            ld a, (fl_e1)
            ld (fl_n1), a
            ld a, (fl_e2)
            ld (fl_n2), a
            xor a                   ; $10536(7): the gallop (again after the clash's, once over)
            ld (fl_snd), a
            ld a, 7
            call snd_start
            call step_start
fl_step:
            ld hl, 5                ; $4DEE(2), Setscreen, Vsync and the drawing
            call step_wait
            ld a, (fl_snd)
            or a
            jp z, fl_quiet
            call snd_busy
            jp nz, fl_quiet
            ld a, 7
            call snd_start
fl_quiet:
            call fl_draw
            ld a, (fl_tog)
            xor 1
            ld (fl_tog), a
            ld a, (fl_e2)           ; the second: riding (8Fh, or not past 50h yet)
            cp $8F
            jp z, fl_2_ride
            ld de, (fl_x2)
            ld hl, $50
            call lt_s
            jp c, fl_2_fall
fl_2_ride:
            ld a, (fl_tog)
            add a, $8F
            ld (fl_n2), a
            jp fl_1
fl_2_fall:
            ld a, (fl_e2)
            cp $99
            jp nz, fl_2_down
            ld a, (fl_n2)
            cp $99
            jp nc, fl_2_99
            ld a, $99
            ld (fl_n2), a
            jp fl_1
fl_2_99:
            cp $9E
            jp nc, fl_2_gone
            inc a
            ld (fl_n2), a
            jp fl_1
fl_2_gone:
            xor a
            ld (fl_shown), a
            jp fl_1
fl_2_down:
            ld a, (fl_n2)
            cp $98
            jp nc, fl_2_97
            inc a
            jp fl_2_n
fl_2_97:
            ld a, $97
fl_2_n:
            ld (fl_n2), a
            cp $97
            jp nz, fl_1
            ld a, (fl_once)
            or a
            jp z, fl_1
            xor a
            ld (fl_once), a
            ld hl, (fl_x2)
            ld de, $23
            add hl, de
            ld (fl_x2), hl
fl_1:
            ld a, (fl_e1)           ; the first: riding (85h, or from 8Ch on), else falling
            cp $85
            jp z, fl_1_ride
            ld hl, (fl_x1)
            ld de, $8C
            call lt_s
            jp c, fl_1_on
fl_1_ride:
            ld a, (fl_tog)
            add a, $85
            ld (fl_n1), a
            jp fl_move
fl_1_on:
            ld a, (fl_n1)
            cp $8D
            jp nc, fl_1_8c
            inc a
            jp fl_1_n
fl_1_8c:
            ld a, $8C
fl_1_n:
            ld (fl_n1), a
fl_move:
            ld a, (fl_n2)           ; the second at 91h: sound 3, the clash
            cp $91
            jp nz, fl_moving
            ld a, 3
            call snd_start
            ld a, 1
            ld (fl_snd), a
fl_moving:
            ld hl, (fl_x2)
            ld de, 5
            add hl, de
            ld (fl_x2), hl
            ld hl, (fl_x1)
            ld de, -5
            add hl, de
            ld (fl_x1), hl
            bit 7, h
            jp z, fl_step
            ld a, 1                 ; $10598(1)
            jp snd_end
; the band put back; the first at x1, the second at x2 (while shown); shown
fl_draw:
            ld hl, 0
            ld (bp_dx), hl
            ld hl, 320
            ld (bp_w), hl
            ld hl, $68
            ld (bp_dy), hl
            ld hl, $50
            ld (bp_h), hl
            call restore_rect
            ld a, (fl_n1)
            call frame
            ld hl, (fl_x1)
            ld (bp_dx), hl
            ld a, 22
            call frame_draw
            ld a, (fl_shown)
            or a
            jp z, jshow
            ld a, (fl_n2)
            call frame
            ld hl, (fl_x2)
            ld (bp_dx), hl
            ld a, 22
            call frame_draw
            jp jshow

no_pieces:  db 0

; HL = lord A's army record
aa_rec:
            ld hl, ARMIES
            ld de, 10
            jp st_record

; ------------------------------------------------------------------ the overlay's own

sw_pic:     db 0
sw_list:    dw 0
pg_type:    db 0
fa1:        dw 0
fa2:        dw 0
fa3:        dw 0
jt_s:       db 0
jt_x:       dw 0
jt_r:       db 0
jt_fading:  db 0
mt_s:       db 0
mt_stake:   db 0
mt_r:       db 0
mt_a:       db 0
mt_b:       db 0
mt_n:       db 0
mt_t:       db 0
ch_p:       dw 0
ch_o:       dw 0
ol_l:       db 0
ol_n:       db 0
wn_t:       db 0
wn_l:       db 0
sh_l:       db 0
sh_home:    dw 0
ch_px:      dw 0                ; the pointer before the charge
ch_py:      db 0
pl_x0:      dw 0
pl_x1:      dw 0
pl_y0:      db 0
pl_y1:      db 0
pl_rh:      db 0
pl_item:    db 0
pl_lit:     db 0
pl_lit_y:   db 0
pl_row_y:   db 0
po_n:       db 0
po_list:    ds 8
ro_l:       db 0
ro_t:       db 0
ro_home:    db 0
ro_best:    db 0
js_t:       dw 0
sw_poll:    db 0
pb_last:    dw 0
ap_e:       db 0
ap_f:       db 0
ch_x:       dw 0
ch_y:       dw 0
ch_dy:      dw 0
ch_lx:      dw 0
ch_ly:      db 0
ch_thr:     db 0
ch_hit:     db 0
ch_go:      db 0
ch_pos:     db 0
ch_frac:    db 0
ch_tog:     db 0
fl_e1:      db 0
fl_e2:      db 0
fl_n1:      db 0
fl_n2:      db 0
fl_snd:     db 0
fl_x1:      dw 0
fl_x2:      dw 0
fl_tog:     db 0
fl_shown:   db 0
fl_once:    db 0
