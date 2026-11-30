; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_month.asm: an overlay (8K at 2000h, in slot 1 while it runs): the months
; ($3782, $D76A), the player's turn ($D7FE), its screen ($E69C: the map,
; $F442, with the territories in their lords' colours, and the status panel)
; and its orders ($A93E, $AAF4), as DOC.TOS has them (its addresses in the
; comments). The text on the panel is DOC.TOS's own, from its data.
;
; Not yet: the computer's lords' turns ($F72C), the month's events ($10286),
; the orders but End Turn ($AAF4), the coins' sound in the treasure's count.

#include "defs.asm"
#include "../build/main_syms.asm"

BUY_ARMY_ON EQU 1                       ; (Buy Army: under way, not yet checked against the ST)

            org $2000
            jp o_month_loop         ; 2000h: month_loop

; ------------------------------------------------------------------ helpers

; HL = the word at HL (high byte first)
wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
            ret

; carry if HL < DE, signed (HL, DE lost)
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

; HL = field DE of the player's lord's record
player_field:
            push de
            ld a, (V_PLAYER + 1)
            call lord_rec
            pop de
            add hl, de
            ret

; the back page to the screen, the pointer kept on it
show:
            ld a, (ptr_shown)
            push af
            call pointer_off
            call present
            pop af
            or a
            ret z
            jp pointer_on

; ------------------------------------------------------------------ $3782, $D76A: the months

o_month_loop:
            ld de, 0                ; $3750: the game's state from the start
            ld hl, A4 - $132E
            call st_put
            ld hl, A4 - $14AE
            call st_put
            ld hl, A4 - $132C
            call st_put
            ld hl, A4 - $132A
            call st_put
            ld hl, V_MONTH
            call st_put
            ld hl, A4 - $C
            call st_put
            ld hl, A4 - $1164
            call st_put
            ld hl, A4 - $149C
            ld de, $FFFE
            call st_put
ml_month:
            call month              ; ($3782: until the game is over: not yet)
            jp ml_month

month:
            ld a, (V_PLAYER + 1)    ; $5ACC: the player's income
            call income
            ld hl, A4 - $1CA        ; $D544
            ld de, 0
            call st_put
            ld hl, A4 - $140C
            call st_put
            ld b, 7                 ; each side's turn, from V_SIDE's (7 of them, as the ST)
mo_side:
            push bc
            ld a, (V_SIDE + 1)
            ld (mo_s), a
            inc a                   ; $D71C: the next (1-6)
            cp 7
            jp c, mo_next_side
            ld a, 1
mo_next_side:
            ld (V_SIDE + 1), a
            ld a, (mo_s)            ; its income to its treasure
            call income
            push hl
            ld a, (mo_s)
            call lord_rec
            ld de, $14
            add hl, de
            push hl
            call wget
            pop de
            pop bc
            add hl, bc
            ex de, hl
            call st_put
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (mo_s)
            cp b
            call z, player_turn     ; ($F72C, the computer's: not yet)
            pop bc
            djnz mo_side
            ld hl, V_MONTH          ; the month done
            call wget
            inc hl
            ex de, hl
            ld hl, V_MONTH
            jp st_put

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

; ------------------------------------------------------------------ $D7FE: the player's turn

player_turn:
            ld hl, A4 - $C          ; ($AD58: a lady kidnapped: not yet) the screen to be drawn
            ld de, 0
            call st_put
pt_order:
            call orders
            call act
            or a
            jp z, pt_order
            ret

; $AAF4: order A -> A: 1 the turn over, 0 the orders again
act:
            cp 7                    ; End Turn
            jp nz, act_other
            ld a, 1
            ret
act_other:
            cp 4                    ; Buy Army ($DA6E): then the orders again, the screen as it is
            jp nz, act_not_yet      ; (BUY_ARMY_ON: 0 until it matches the ST's)
            ld a, BUY_ARMY_ON
            or a
            jp z, act_not_yet
            call buy_army
            ld hl, A4 - $C
            ld de, 1
            call st_put
            xor a
            ret
act_not_yet:
            ld hl, A4 - $C          ; (the others: not yet) the orders again, the screen as it is
            ld de, 1
            call st_put
            xor a
            ret

; ------------------------------------------------------------------ $A93E: the orders

; -> A: 1 Hold Joust, 2 Seek Conquest, 3 Go Raiding, 4 Buy Army, 8 Restart Game, 7 End Turn
orders:
            call music_stop
            ld a, (A4 - $C + 1)
            or a
            call z, month_screen
            ld hl, A4 - $C
            ld de, 0
            call st_put
            call pointer_off
            call keep_screen        ; (what the menu covers, kept: $47E2)
            ld a, PIC_STATUS        ; the menu: STATUS's (0, 85h), 5Ah x 41h, at (0, 86h)
            call pic_slot
            ld (bp_slot), a
            ld hl, 0
            ld (bp_sx), hl
            ld (bp_dx), hl
            ld hl, $85
            ld (bp_sy), hl
            ld hl, $86
            ld (bp_dy), hl
            ld hl, $5A
            ld (bp_w), hl
            ld hl, $41
            ld (bp_h), hl
            call blit_sprite
            call present
            call wait_release       ; $6158
            call raster_clear
            call pointer_on         ; $4D48
            ld hl, $8E0C            ; $5F62(0Ch, 8Eh, 4Fh, C0h, 9, 5)
            ld de, $C04F
            xor a
            call menu_poll
            ld (or_n), a
            call pointer_off        ; $4D32
            ld hl, 0                ; the menu gone ($47E2: 112 x 66 from the kept copy)
            ld (bp_dx), hl
            ld hl, $86
            ld (bp_dy), hl
            ld hl, 112
            ld (bp_w), hl
            ld hl, $41
            ld (bp_h), hl
            call restore_rect
            call present
            ld a, (or_n)
            cp 5
            ret c
            ld a, 8                 ; (5: Restart Game, 6: End Turn)
            ret z
            ld a, 7
            ret

; $5F62 in a loop, until the button is down on an item: the menu from (L, H)
; to (E, D), rows of 9, the row under the pointer lit (6 rows high); A 1: the
; buying's menu, its Buy / Sell switch too -> A: the item; A4-1432h the
; button (1 the left, 2 the right)
menu_poll:
            ld (mp_x0), hl
            ld (mp_x1), de
            ld (mp_buy), a
            xor a
            ld (or_lit), a
mp_loop:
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
            jp nz, mp_moved
            ld a, (ptr_y)
            cp b
            jp z, mp_still
mp_moved:
            call raster_clear
            call pointer_off
            call pointer_on
mp_still:
            call or_item            ; A: the item under the pointer (0 none), or_row its row
            ld (or_n), a
            call button_down        ; the buttons: 1 the left, 2 the right
            ld c, 1
            jp nz, mp_button
            call right_down
            ld c, 2
            jp nz, mp_button
            ld c, 0
mp_button:
            ld a, c
            ld (A4 - $1432 + 1), a
            xor a
            ld (A4 - $1432), a
            ld a, c
            or a
            jp nz, mp_down
            ld a, (or_n)            ; up, on an item: lit (and another's put out first)
            or a
            jp z, mp_out
            ld a, (or_lit)
            or a
            jp z, mp_light
            ld a, (or_lit_row)
            ld b, a
            ld a, (or_row)
            cp b
            jp z, mp_loop
            call or_xor             ; (the next poll lights the new one)
            xor a
            ld (or_lit), a
            jp mp_loop
mp_light:
            ld a, (or_row)
            ld (or_lit_row), a
            call or_xor
            ld a, 1
            ld (or_lit), a
            jp mp_loop
mp_out:
            call or_out_lit
            jp mp_loop
mp_down:
            call or_out_lit
            ld a, (mp_buy)
            or a
            call nz, buy_switch
            ld a, (or_n)
            or a
            jp z, mp_loop
            ret
or_out_lit:
            ld a, (or_lit)
            or a
            ret z
            xor a
            ld (or_lit), a
            ; (on into or_xor)
; $5E7A: the lit row's colours turned over: (x0, or_lit_row), (x1 - x0) x 6
or_xor:
            ld a, (mp_x0)
            ld l, a
            ld h, 0
            ld (bp_dx), hl
            ld a, (mp_x1)
            sub l
            ld l, a
            ld (bp_w), hl
            ld a, (or_lit_row)
            ld l, a
            ld (bp_dy), hl
            ld hl, 5
            ld (bp_h), hl
            call xor_rect
            jp show

; A: the item under the pointer (x0-x1, y0-y1, 9 a row), or_row its row's top
or_item:
            ld hl, (ptr_x)
            ld a, (mp_x0)
            ld e, a
            ld d, 0
            or a
            sbc hl, de
            jp c, oi_none
            ld a, (mp_x1)
            sub e
            inc a
            ld e, a
            or a
            sbc hl, de
            jp nc, oi_none
            ld a, (mp_y0)
            ld e, a
            ld a, (mp_y1)
            sub e
            inc a
            ld d, a
            ld a, (ptr_y)
            sub e
            jp c, oi_none
            cp d
            jp nc, oi_none
            ld b, 0
oi_row:
            cp 9
            jp c, oi_got
            sub 9
            inc b
            jp oi_row
oi_got:
            ld a, b                 ; the row's top: y0 + 9n
            add a, a
            add a, a
            add a, a
            add a, b
            add a, e
            ld (or_row), a
            ld a, b
            inc a
            ret
oi_none:
            xor a
            ret

; ------------------------------------------------------------------ $DA6E: Buy Army

; soldiers (1 crown), knights (8), catapults (15) for the home castle's
; garrison, bought, or sold back (no more than were there when the buying
; began); castles (20): not yet (the map's choice of a territory, $4E0C)
buy_army:
            ld de, 6                ; the home's garrison
            call player_field
            call wget
            ld a, l
            ld (ba_home), a
            ld hl, GARRISONS
            ld de, 10
            call st_record
            ld (ba_garr), hl
            ld de, 4                ; $DA2C: what it had (A4-1156h, -1158h, -115Ah)
            add hl, de
            ld de, A4 - $1156
            ld bc, 6
            ex de, hl               ; (the words in the order of the garrison's: soldiers first, at -1156h)
            ld a, (de)
            ld (A4 - $1156), a
            inc de
            ld a, (de)
            ld (A4 - $1156 + 1), a
            inc de
            ld a, (de)
            ld (A4 - $1158), a
            inc de
            ld a, (de)
            ld (A4 - $1158 + 1), a
            inc de
            ld a, (de)
            ld (A4 - $115A), a
            inc de
            ld a, (de)
            ld (A4 - $115A + 1), a
            ld de, 0
            ld hl, A4 - $115C
            call st_put
            ld hl, A4 - $115E       ; (the menu to be drawn)
            call st_put
            ld de, 1
            ld hl, A4 - $1154       ; buying (-1: selling)
            call st_put
            ld hl, A4 - $1D18
            call st_put
            call ba_treasure
            ld (ba_t0), hl
            jp ba_menu
ba_item:
            ld de, 1
            ld hl, A4 - $115E
            call st_put
            ld a, (or_n)
            cp 1
            jp nz, ba_2
            ld de, 4
            ld bc, 1
            ld hl, A4 - $1156
            ld ix, A4 + $1B30
            call ba_unit
            jp ba_done
ba_2:
            cp 2
            jp nz, ba_3
            ld de, 6
            ld bc, 8
            ld hl, A4 - $1158
            ld ix, A4 + $1B3A
            call ba_unit
            jp ba_done
ba_3:
            cp 3
            jp nz, ba_4
            ld de, 8
            ld bc, 15
            ld hl, A4 - $115A
            ld ix, A4 + $1B42
            call ba_unit
            jp ba_done
ba_4:
            call ba_treasure        ; $E008: a castle: 20 (the rest: not yet)
            ld de, 20
            call lt_s
            jp nc, ba_done
            ld hl, A4 + $1B4C
            call ba_short
ba_done:
            call ba_treasure        ; (the coins' sound when it changed: not yet)
            ld (ba_t0), hl
            ; (the treasure and the army again, cleared in colour 9)
            ld hl, $69
            ld de, 6
            call ba_clear
            call ba_treasure
            push hl
            ex de, hl
            ld hl, V_SHOWN_T
            call st_put
            pop hl
            call number
            ld hl, $78
            ld de, 7
            call ba_clear
            call army
            call number
ba_menu:
            call buy_menu           ; $D83E
            cp 5
            jp c, ba_item
            ld de, 0
            ld hl, A4 - $1D18
            call st_put
            ld a, 1
            ret

; HL = the player's treasure
ba_treasure:
            ld de, $14
            call player_field
            jp wget

; (0Ah, HL) 2Dh x (DE + 1) in colour 9; the text after it in colour 14 at (0Ah, HL)
ba_clear:
            ld (bp_dy), hl
            ld (tx_y), hl
            ld (bp_h), de
            ld hl, $0A
            ld (bp_dx), hl
            ld (tx_x), hl
            ld hl, $2D
            ld (bp_w), hl
            ld a, 9
            ld (bp_col), a
            ld a, $0E
            ld (tx_col), a
            jp fill_rect

; $DEE8 (buying), $E22A (selling): the garrison's field DE, BC crowns each,
; HL what it had, IX its name (for "not enough")
ba_unit:
            ld (bu_had), hl
            ld (bu_price), bc
            ld (bu_name), ix
            ld hl, (ba_garr)
            add hl, de
            ld (bu_field), hl
            ld a, (A4 - $1154 + 1)
            cp $FF
            jp z, bu_sell
            call ba_treasure        ; buying: 5 (right), 1 (left), or as many as the treasure takes
            ld (bu_t), hl
            ld a, (A4 - $1432 + 1)
            cp 2
            jp nz, bu_left
            ld hl, (bu_price)
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, de
            ex de, hl
            ld hl, (bu_t)
            call lt_s
            ld a, 5
            jp nc, bu_buy
            jp bu_div
bu_left:
            cp 1
            jp nz, bu_div
            ld hl, (bu_t)
            ld de, (bu_price)
            call lt_s
            ld a, 1
            jp nc, bu_buy
bu_div:
            ld hl, (bu_t)           ; t / price (t at least 0)
            ld de, (bu_price)
            ld a, 0
bu_div_sub:
            or a
            sbc hl, de
            jp c, bu_buy
            inc a
            jp bu_div_sub
bu_buy:
            or a
            jp z, bu_short          ; ($123E6: its sound, not yet) none: "not enough"
            ld (bu_n), a            ; ($123F6: its sound, not yet)
            call bu_cost
            ld hl, (bu_t)
            or a
            sbc hl, de
            call bu_set_t
            ld hl, (bu_field)
            call wget
            ld a, (bu_n)
            ld e, a
            ld d, 0
            add hl, de
            jp bu_set_field
bu_short:
            ld hl, (bu_name)
            jp ba_short
bu_sell:
            ld hl, (bu_field)       ; selling: 5 (right), 1 (left), of those bought
            call wget
            push hl
            ld hl, (bu_had)
            call wget
            ex de, hl
            pop hl
            or a
            sbc hl, de              ; HL: the spare
            ld a, (A4 - $1432 + 1)
            ld b, 5
            cp 2
            jp z, bs_need
            ld b, 1
            cp 1
            ret nz                  ; ($123E6: its sound, not yet)
bs_need:
            ld a, h                 ; spare >= B?
            bit 7, a
            ret nz
            or a
            jp nz, bs_ok
            ld a, l
            cp b
            ret c
bs_ok:
            ld a, b
            ld (bu_n), a
            ld hl, (bu_field)
            call wget
            ld e, b
            ld d, 0
            or a
            sbc hl, de
            call bu_set_field
            call ba_treasure
            push hl
            call bu_cost
            pop hl
            add hl, de
bu_set_t:
            ex de, hl
            push de
            ld de, $14
            call player_field
            pop de
            jp st_put
bu_set_field:
            ex de, hl
            ld hl, (bu_field)
            jp st_put
; DE = bu_n * bu_price
bu_cost:
            ld a, (bu_n)
            ld b, a
            ld hl, 0
            ld de, (bu_price)
bc_add:
            add hl, de
            djnz bc_add
            ex de, hl
            ret

; $DD72: "not enough" for the thing named at HL (DOC.TOS's own words), on the parchment
ba_short:
            ld b, h
            ld c, l
            ld hl, A4 + $1B0C
            ld de, text_buf
            call fmt_str
            call keep_screen        ; (the screen as it is, put back after the page)
            ld hl, text_buf
            ld de, 0
            ld a, 1
            call text_page_buf
            jp show

; the string at HL to DE, its %s the string at BC
fmt_str:
            ld a, (hl)
            inc hl
            cp '%'
            jp nz, fs_char
            inc hl                  ; (the s)
fs_arg:
            ld a, (bc)
            or a
            jp z, fmt_str
            ld (de), a
            inc bc
            inc de
            jp fs_arg
fs_char:
            ld (de), a
            inc de
            or a
            jp nz, fmt_str
            ret

; HL = the player's army: his men and his home's garrison's (soldiers and knights)
army:
            ld a, (V_PLAYER + 1)
            ld hl, ARMIES + 4
            ld de, 10
            call st_record
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            pop de
            add hl, de
            push hl
            ld de, 6
            call player_field
            call wget
            ld a, l
            ld hl, GARRISONS + 4
            ld de, 10
            call st_record
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            pop de
            add hl, de
            pop de
            add hl, de
            ret

; $D83E: the buying's menu (STATUS's (5Bh, 86h), 5Ah x 40h at (0, 86h), the
; first time), the garrison's soldiers, knights and catapults -> A: the item
buy_menu:
            ld a, PIC_STATUS
            call pic_slot
            ld (bp_slot), a
            ld a, (A4 - $115E + 1)
            or a
            jp nz, bm_drawn
            ld hl, $5B
            ld (bp_sx), hl
            ld hl, $86
            ld (bp_sy), hl
            ld (bp_dy), hl
            ld hl, 0
            ld (bp_dx), hl
            ld hl, $5A
            ld (bp_w), hl
            ld hl, $40
            ld (bp_h), hl
            call blit_sprite
bm_drawn:
            call wait_release       ; $6158
            ld hl, $3D              ; the numbers' place cleared: (3Dh, 98h) 18h x 19h, colour 9
            ld (bp_dx), hl
            ld hl, $98
            ld (bp_dy), hl
            ld hl, $18
            ld (bp_w), hl
            ld (bp_h), hl
            ld a, 9
            ld (bp_col), a
            call fill_rect
            xor a
            ld (tx_col), a
            ld hl, $34
            ld (tx_x), hl
            ld b, 3
            ld hl, (ba_garr)
            ld de, 4
            add hl, de
            ld a, $98
bm_number:
            push bc
            push hl
            ld e, a
            ld d, 0
            ld (tx_y), de
            add a, 9
            push af
            call wget
            call number
            pop af
            pop hl
            inc hl
            inc hl
            pop bc
            djnz bm_number
            call show
            call raster_clear
            call pointer_on         ; $4D48
            ld hl, $9806            ; $5F62(6, 98h, 55h, C4h, 9, 5)
            ld de, $C455
            ld a, 1
            call menu_poll
            push af
            call pointer_off
            pop af
            ret

; $D83E's switch: the button on (6-55h, 8Ah-91h): buying to selling, or back
buy_switch:
            ld a, (A4 - $1432 + 1)
            or a
            ret z
            ld hl, (ptr_x)
            ld de, 6
            or a
            sbc hl, de
            ret c
            ld de, $56 - 6
            or a
            sbc hl, de
            ret nc
            ld a, (ptr_y)
            cp $8A
            ret c
            cp $92
            ret nc
            ld a, (A4 - $1154 + 1)  ; 1 <-> -1
            neg
            ld e, a
            ld d, e
            ld d, 0
            cp 1
            jp z, bw_put
            ld d, $FF
bw_put:
            ld hl, A4 - $1154
            call st_put
            call pointer_off
            ld a, PIC_STATUS
            call pic_slot
            ld (bp_slot), a
            ld hl, $5B
            ld (bp_sx), hl
            ld a, (A4 - $1154 + 1)
            cp 1
            jp nz, bw_sell
            ld hl, $89              ; buying: (5Bh, 89h) 5Ah x 0Eh at (0, 89h)
            ld (bp_sy), hl
            ld (bp_dy), hl
            ld hl, 0
            ld (bp_dx), hl
            ld hl, $5A
            ld (bp_w), hl
            ld hl, $0E
            ld (bp_h), hl
            jp bw_draw
bw_sell:
            ld hl, $7B              ; selling: (5Bh, 7Bh) 33h x 7 at (4, 8Bh)
            ld (bp_sy), hl
            ld hl, $8B
            ld (bp_dy), hl
            ld hl, 4
            ld (bp_dx), hl
            ld hl, $33
            ld (bp_w), hl
            ld hl, 7
            ld (bp_h), hl
bw_draw:
            call blit_sprite
            call show
            call pointer_on
            jp wait_release

; ------------------------------------------------------------------ $E69C: the month's screen

month_screen:
            call map_screen         ; $F442
            ld a, (V_PLAYER + 1)    ; the army: the lord's and his home's garrison's men
            ld hl, ARMIES + 4
            ld de, 10
            call st_record
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            pop de
            add hl, de
            ld (ms_army), hl
            ld de, 6
            call player_field
            call wget
            ld (ms_home), hl
            ld a, l
            ld hl, GARRISONS + 4
            ld de, 10
            call st_record
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            pop de
            add hl, de
            ld de, (ms_army)
            add hl, de
            ld (ms_army), hl
            call castles            ; $15164: its territories without castles, + 1
            inc a
            ld (ms_lands), a
            ld hl, 24               ; $4DCE(3)
            call wait_frames
            ld a, PIC_STATUS        ; the panel: STATUS's (0, 0), 3Fh x 82h
            call pic_slot
            ld (bp_slot), a
            ld hl, 0
            ld (bp_sx), hl
            ld (bp_sy), hl
            ld (bp_dx), hl
            ld (bp_dy), hl
            ld hl, $3F
            ld (bp_w), hl
            ld hl, $82
            ld (bp_h), hl
            call blit_sprite
            ld de, $16              ; the face: as things go (the first months: the first)
            ld hl, (V_MONTH)
            ld a, l                 ; (high byte first: L the high)
            or a
            jp nz, ms_face_test
            ld a, h
            cp 3
            jp c, ms_face
ms_face_test:
            ld a, (ms_lands)
            cp 9
            jp c, ms_face_2
            ld hl, (ms_army)
            ld de, $A1
            call lt_s
            ld de, $16
            jp nc, ms_face
ms_face_2:
            ld de, $1A
            ld a, (ms_lands)
            cp 2
            jp nc, ms_face
            ld hl, (ms_army)
            ld de, $32
            call lt_s
            ld de, $1A
            jp nc, ms_face
            ld de, $1E
ms_face:
            call player_field       ; its (x, y), then the size at +22h, +24h
            push hl
            call wget
            ld (bp_sx), hl
            pop hl
            inc hl
            inc hl
            call wget
            ld (bp_sy), hl
            ld de, $22
            call player_field
            push hl
            call wget
            ld (bp_w), hl
            pop hl
            inc hl
            inc hl
            call wget
            ld (bp_h), hl
            ld hl, $50
            ld (bp_dx), hl
            ld hl, $0C
            ld (bp_dy), hl
            ld a, PIC_FACES
            call pic_slot
            ld (bp_slot), a
            call blit_sprite
            ld a, $0E               ; the texts: in colour 14, centred in 35h
            ld (tx_col), a
            ld hl, $35
            ld (tx_width), hl
            ld a, 1                 ; the name: its first word under the face, and at the top
            ld (tx_flag), a
            ld hl, $46
            ld (tx_x), hl
            ld hl, $41
            ld (tx_y), hl
            call ms_name
            call text_centred
            ld hl, 5
            ld (tx_x), hl
            ld (tx_y), hl
            call ms_name
            call text_centred
            xor a                   ; where he is
            ld (tx_flag), a
            ld hl, $13
            ld (tx_y), hl
            ld de, 8
            call player_field
            call wget
            ld a, l
            call terr_rec           ; (its name: the long 4 bytes before its record, -1CDCh)
            ld de, -2
            add hl, de
            call wget
            ld de, A4
            add hl, de
            call text_centred
            ld de, $0E              ; $ED3C: leadership, jousting, swordplay, in words
            ld hl, $27
            call ms_skill
            ld de, $0C
            ld hl, $37
            call ms_skill
            ld de, $10
            ld hl, $47
            call ms_skill
            ld hl, $0A              ; the army, the income
            ld (tx_x), hl
            ld hl, $78
            ld (tx_y), hl
            ld hl, (ms_army)
            call number
            ld a, (V_PLAYER + 1)
            call income
            ld (ms_income), hl
            ld de, $5A
            ld (tx_y), de
            call number
            ld de, 4                ; his lady, if he has one: her face, and her name
            call player_field
            call wget
            ld a, h
            and l
            inc a
            jp z, ms_date
            ld a, l
            ld (ms_lady), a
            ld hl, LADIES + $0E
            ld de, 34
            call st_record
            push hl
            call wget
            ld (bp_sx), hl
            pop hl
            inc hl
            inc hl
            push hl
            call wget
            ld (bp_sy), hl
            pop hl
            inc hl
            inc hl
            push hl
            call wget
            ld (bp_w), hl
            pop hl
            inc hl
            inc hl
            call wget
            ld (bp_h), hl
            ld hl, $FD
            ld (bp_dx), hl
            ld hl, $0C
            ld (bp_dy), hl
            ld a, PIC_FACES
            call pic_slot
            ld (bp_slot), a
            call blit_sprite
            ld a, (ms_lady)
            add a, a
            add a, a
            add a, a
            add a, $28
            ld l, a
            ld h, 0
            ld (bp_sy), hl
            ld hl, 0
            ld (bp_sx), hl
            ld hl, $FC
            ld (bp_dx), hl
            ld hl, $3E
            ld (bp_dy), hl
            call ms_label
ms_date:
            ld hl, $C8              ; the date: cleared, the month's name, the year
            ld (bp_dx), hl
            ld hl, $B3
            ld (bp_dy), hl
            ld hl, $62
            ld (bp_w), hl
            ld hl, 7
            ld (bp_h), hl
            ld a, 9
            ld (bp_col), a
            call fill_rect
            ld hl, V_MONTH          ; month + 9: its remainder by 12, and its 12ths
            call wget
            ld de, 9
            add hl, de
            ld de, 12
            ld b, 0
ms_div:
            or a
            sbc hl, de
            jp c, ms_divided
            inc b
            jp ms_div
ms_divided:
            add hl, de
            ld a, l
            add a, a
            add a, a
            add a, a
            add a, $28
            ld l, a
            ld h, 0
            ld (bp_sy), hl
            ld hl, $38
            ld (bp_sx), hl
            push bc
            call ms_label
            pop bc
            ld hl, $108
            ld (tx_x), hl
            ld hl, $B3
            ld (tx_y), hl
            ld a, $1E
            ld (tx_col), a
            ld l, b
            ld h, 0
            ld de, 1149
            add hl, de
            call number
            call show
            ld de, $14              ; the treasure, counted up to (from what was shown, less the income)
            call player_field
            call wget
            ld (ms_treas), hl
            ld a, 1
            ld (digit_mode), a
            ld a, $0E
            ld (tx_col), a
            ld hl, $0A
            ld (tx_x), hl
            ld hl, $69
            ld (tx_y), hl
            ld hl, (ms_treas)       ; d = treasure - shown
            ld de, (V_SHOWN_T)      ; (high byte first)
            ld a, d
            ld d, e
            ld e, a
            or a
            sbc hl, de
            ld de, (ms_income)
            push hl
            call lt_s               ; d < income?
            pop hl
            jp c, ms_less
            ld de, (ms_income)
            or a
            sbc hl, de
            jp z, ms_count
            call ms_shown_t_inc
            jp ms_count
ms_less:
            call ms_shown_t_inc
            ld a, (V_SHOWN_T)
            bit 7, a
            jp z, ms_count
            ld hl, V_SHOWN_T
            ld de, 0
            call st_put
ms_count:
            ld hl, V_SHOWN_T        ; while shown < treasure, and not this month's yet
            call wget
            ld de, (ms_treas)
            call lt_s
            jp nc, ms_counted
            ld hl, V_SHOWN_M
            call wget
            push hl
            ld hl, V_MONTH
            call wget
            pop de
            or a
            sbc hl, de
            jp z, ms_counted
            ld hl, V_SHOWN_T
            call wget
            inc hl
            push hl
            ex de, hl
            ld hl, V_SHOWN_T
            call st_put
            pop hl
            call number
            call show
            jp ms_count
ms_counted:
            ld hl, (ms_treas)
            call number
            call show
            xor a
            ld (digit_mode), a
            ld hl, V_MONTH
            call wget
            ex de, hl
            ld hl, V_SHOWN_M
            jp st_put

; shown = treasure - income
ms_shown_t_inc:
            ld hl, (ms_treas)
            ld de, (ms_income)
            or a
            sbc hl, de
            ex de, hl
            ld hl, V_SHOWN_T
            jp st_put

; HL = the player's lord's name (its first long's low word: an offset from A4)
ms_name:
            ld de, 2
            call player_field
            call wget
            ld de, A4
            add hl, de
            ret

; the skill at field DE in words at y HL ($ED3C)
ms_skill:
            ld (tx_y), hl
            ld hl, 5
            ld (tx_x), hl
            call player_field
            call wget
            ld a, l
            ld hl, A4 + $3664       ; 9 and more
            cp 9
            jp nc, ms_word
            ld hl, A4 + $366C       ; 7, 8
            cp 7
            jp nc, ms_word
            ld hl, A4 + $3672       ; 5, 6
            cp 5
            jp nc, ms_word
            ld hl, A4 + $367A       ; less
ms_word:
            jp text_centred

; ALPHA's (bp_sx, bp_sy) 37h x 7, plane 3, in colour 14 at (bp_dx, bp_dy)
ms_label:
            ld hl, $37
            ld (bp_w), hl
            ld hl, 7
            ld (bp_h), hl
            ld a, 3
            ld (bp_plane), a
            ld a, $0E
            ld (bp_col), a
            ld a, PIC_ALPHA
            call pic_slot
            ld (bp_slot), a
            jp blit_plane

; $15164: A = the player's lord's territories without a castle
castles:
            xor a
            ld (ca_n), a
            ld a, 1
ca_terr:
            ld (in_t), a
            call terr_rec
            push hl
            call wget
            ld a, h
            or a
            jp nz, ca_no
            ld a, (V_PLAYER + 1)
            cp l
            jp nz, ca_no
            pop hl
            push hl
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp nz, ca_no
            ld hl, ca_n
            inc (hl)
ca_no:
            pop hl
            ld a, (in_t)
            inc a
            cp 19
            jp c, ca_terr
            ld a, (ca_n)
            ret

; ------------------------------------------------------------------ $F442: the map

map_screen:
            call pointer_off
            ld a, PIC_TACTMAP
            ld (cur_pic), a
            call load_picture
            call picture_to_clean
            call clean_to_back
            call mark_all
            ld a, PIC_TACTSPR
            call pic_slot
            ld (ms_spr), a
            ld a, 1
map_terr:
            ld (td_t), a
            call terr_draw
            ld a, (td_t)
            inc a
            cp 19
            jp c, map_terr
            ld a, 1                 ; shown, its colours with it ($420E)
            ld (pal_late), a
            call present
            jp pointer_on

; $F4F6: territory td_t in its lord's colour (TACTSPR's plane 1 for its shape),
; the player where he is and at home, a castle (not a lord's home's)
terr_draw:
            ld a, (td_t)
            call terr_rec
            ld (td_rec), hl
            call wget
            ld a, 9                 ; no lord: colour 9
            inc hl
            ld b, a
            ld a, h
            or l
            ld a, b
            jp z, td_col
            dec hl
            add hl, hl
            ld de, V_COLOURS + 1
            add hl, de
            ld a, (hl)
td_col:
            ld (bp_col), a
            ld a, 1
            ld (bp_plane), a
            ld a, (ms_spr)
            ld (bp_slot), a
            ld hl, (td_rec)         ; +8, +A, +C, +E, +10h, +12h: sx, sy, w, h, dx, dy
            ld de, 8
            add hl, de
            ld de, bp_sx
            ld b, 6
td_fields:
            ld a, (hl)              ; (high byte first, to low byte first)
            inc hl
            ld c, (hl)
            inc hl
            ex de, hl
            ld (hl), c
            inc hl
            ld (hl), a
            inc hl
            ex de, hl
            djnz td_fields
            call blit_plane
            ld de, 8                ; where he is: (15h, B6h), Bh x Ah at +18h, +1Ah
            call player_field
            call wget
            ld a, (td_t)
            cp l
            jp nz, td_home
            ld hl, $15
            ld (bp_sx), hl
            ld hl, $B6
            ld (bp_sy), hl
            ld hl, $0B
            ld (bp_w), hl
            ld hl, $0A
            ld (bp_h), hl
            ld de, $18
            call td_at
            call blit_sprite
td_home:
            ld de, 6                ; his home: (2Ah, B7h), 4 x 5 at +14h, +16h
            call player_field
            call wget
            ld a, (td_t)
            cp l
            jp nz, td_castle
            ld hl, $2A
            ld (bp_sx), hl
            ld hl, $B7
            ld (bp_sy), hl
            ld hl, 4
            ld (bp_w), hl
            ld hl, 5
            ld (bp_h), hl
            ld de, $14
            call td_at
            call blit_sprite
td_castle:
            ld hl, (td_rec)         ; a castle (+2), not a lord's home's ($F3EA): (ACh, 58h), 5 x 6
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            ret z
            ld a, (td_t)
            cp 1
            ret z
            cp 5
            ret z
            cp 8
            ret z
            cp 11
            ret z
            cp 13
            ret z
            cp 15
            ret z
            ld hl, $AC
            ld (bp_sx), hl
            ld hl, $58
            ld (bp_sy), hl
            ld hl, 5
            ld (bp_w), hl
            ld hl, 6
            ld (bp_h), hl
            ld de, $14
            call td_at
            jp blit_sprite

; bp_dx, bp_dy = the territory's words at DE, DE + 2
td_at:
            ld hl, (td_rec)
            add hl, de
            push hl
            call wget
            ld (bp_dx), hl
            pop hl
            inc hl
            inc hl
            call wget
            ld (bp_dy), hl
            ret

; ------------------------------------------------------------------ the overlay's own

mo_s:       db 0
in_l:       db 0
in_t:       db 0
in_sum:     dw 0
or_n:       db 0
mp_x0:      db 0
mp_y0:      db 0
mp_x1:      db 0
mp_y1:      db 0
mp_buy:     db 0
ba_home:    db 0
ba_garr:    dw 0
ba_t0:      dw 0
bu_had:     dw 0
bu_price:   dw 0
bu_name:    dw 0
bu_field:   dw 0
bu_t:       dw 0
bu_n:       db 0
or_row:     db 0
or_lit:     db 0
or_lit_row: db 0
ms_army:    dw 0
ms_home:    dw 0
ms_lands:   db 0
ms_income:  dw 0
ms_treas:   dw 0
ms_lady:    db 0
ms_spr:     db 0
ca_n:       db 0
td_t:       db 0
td_rec:     dw 0
