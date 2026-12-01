; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_month.asm: an overlay (8K at 2000h, in slot 1 while it runs): the months
; ($3782, $D76A), the player's turn ($D7FE), its screen ($E69C: the map,
; $F442, with the territories in their lords' colours, and the status panel)
; and its orders ($A93E, $AAF4), as DOC.TOS has them (its addresses in the
; comments). The text on the panel is DOC.TOS's own, from its data. The other
; lords' turns are ov_ai's, the events ov_event's, the orders' own work the
; other overlays'.

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp o_month_loop         ; 2000h: month_loop
            jp o_terr_redraw        ; 2003h: terr_redraw
            jp o_terr_taken         ; 2006h: terr_taken
            jp map_screen           ; 2009h: map_draw ($F442)
            jp pick_map             ; 200Ch: pick_map ($4E26: the question, a click -> A)
            jp o_colour_terr        ; 200Fh: colour_terr ($4EFC)
            jp o_map_redraw         ; 2012h: map_redraw ($F442(0))

; $12538: territory A to lord B (9: to none): the map drawn again ($F442), the
; territory flashed in its new colour and its old, twice, 8 blanks each, then
; drawn as it is ($F4F6)
o_terr_taken:
            ld (td_t), a
            ld a, b
            ld (tt_new), a
            ld a, (td_t)
            call terr_rec
            push hl
            call wget               ; the old colour (9: none)
            ld a, h
            and l
            inc a
            ld a, 9
            jp z, tt_old
            ld a, l
            call tt_colour
tt_old:
            ld (tt_old_col), a
            pop hl
            ld a, (tt_new)          ; the owner, and the new colour
            cp 9
            jp nz, tt_lord
            ld de, $FFFF
            call st_put
            ld a, 9
            jp tt_set
tt_lord:
            ld e, a
            ld d, 0
            call st_put
            ld a, (tt_new)
            call tt_colour
tt_set:
            ld (tt_new_col), a
            ld a, (td_t)            ; (map_screen counts the territories in td_t)
            ld (tt_t), a
            call map_screen         ; $F442(1)
            ld a, (tt_t)
            ld (td_t), a
            ld a, PIC_TACTSPR
            call pic_slot
            ld (ms_spr), a
            ld hl, 8                ; $4DCE(1)
            call wait_frames
            ld b, 2
tt_flash:
            push bc
            ld a, (tt_new_col)
            call tt_shape
            ld a, (tt_old_col)
            call tt_shape
            pop bc
            djnz tt_flash
            call terr_draw
            call show
            ld hl, 8
            jp wait_frames
; A = lord A's colour (V_COLOURS, its low byte)
tt_colour:
            add a, a
            ld e, a
            ld d, 0
            ld hl, V_COLOURS + 1
            add hl, de
            ld a, (hl)
            ret
; the territory's shape (TACTSPR's plane 1) in colour A, shown, 8 blanks
tt_shape:
            ld (bp_col), a
            ld a, 1
            ld (bp_plane), a
            ld a, (ms_spr)
            ld (bp_slot), a
            ld a, (td_t)
            call terr_rec
            ld de, 8
            add hl, de
            ld de, bp_sx
            ld b, 6
tts_field:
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
            djnz tts_field
            call blit_plane
            call show
            ld hl, 8
            jp wait_frames

; territory A drawn on the back page again ($F4F6), and shown
o_terr_redraw:
            ld (td_t), a
            ld a, PIC_TACTSPR
            call pic_slot
            ld (ms_spr), a
            call terr_draw
            jp show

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
            ld hl, (A4 - $132A)     ; $3782: until the game's over (A4 - 132Ah, the
            ld a, h                 ; game restarted; A4 - 132Ch, over)
            or l
            ld hl, (A4 - $132C)
            or h
            or l
            jp nz, ml_over
            call month
            jp ml_month
ml_over:
            ld hl, (A4 - $132E)     ; won: $13DE0; else lost, unless restarted: $13C94
            ld a, h
            or l
            jp nz, ending_won
            ld hl, (A4 - $132A)
            ld a, h
            or l
            ret nz
            jp ending_lost

month:
            ld a, (V_PLAYER + 1)    ; $5ACC: the player's income
            call income
            ld hl, A4 - $1CA        ; $D544
            ld de, 0
            call st_put
            call events             ; $10286
            ld hl, A4 - $140C
            ld de, 0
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
            jp nz, mo_ai
            call player_turn        ; $D7FE
            jp mo_turned
mo_ai:
            call ai_turn            ; $F72C
mo_turned:
            pop bc
            call over_q             ; $52F2: over? A4 - 132Ch set, the month ends
            jp z, mo_on
            ld hl, A4 - $132C
            ld de, 1
            call st_put
            jp mo_done
mo_on:
            djnz mo_side
mo_done:
            ld hl, V_MONTH          ; the month done
            call wget
            inc hl
            ex de, hl
            ld hl, V_MONTH
            jp st_put

; $52F2: NZ if the game's over: restarted (A4 - 132Ah = 1); the player holding
; the three Norman castles (11, 13, 15: won, A4 - 132Eh set); his home not his;
; or a lord holding all 18
over_q:
            push bc
            call oq_check
            pop bc
            ret
oq_check:
            ld hl, (A4 - $132A)     ; (high byte first: 1 is H = 1, L = 0)
            ld a, h
            cp 1
            jp nz, oq_won
            ld a, l
            or a
            jp z, oq_yes
oq_won:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld c, 11
            call oq_holds
            jp nz, oq_home
            ld c, 13
            call oq_holds
            jp nz, oq_home
            ld c, 15
            call oq_holds
            jp nz, oq_home
            ld hl, A4 - $132E
            ld de, 1
            call st_put
            jp oq_yes
oq_home:
            ld a, (V_PLAYER + 1)    ; $5C04: his home his?
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld c, l
            ld a, (V_PLAYER + 1)
            ld b, a
            call oq_holds
            jp nz, oq_yes
            ld b, 1                 ; $53BC: a lord holding them all
oq_lord:
            ld c, 1
oq_terr:
            call oq_holds
            jp nz, oq_next_lord
            inc c
            ld a, c
            cp 19
            jp c, oq_terr
            jp oq_yes
oq_next_lord:
            inc b
            ld a, b
            cp 7
            jp c, oq_lord
            xor a
            ret
oq_yes:
            or 1
            ret
; Z if lord B holds territory C (BC kept)
oq_holds:
            push bc
            ld a, c
            call terr_rec
            call wget
            pop bc
            ld a, h
            or a
            ret nz
            ld a, l
            cp b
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

; ------------------------------------------------------------------ $10286: the month's events

; $10200: a lord the month's event falls to (each lord's number less 1, 2 if
; he's away from home, at least 1; then from the side whose turn it is, the
; first whose rand_range(1, his number) is 1, at home), the event (1-10, or
; none), then his number again: rand_range(15, 20). The events themselves:
; ov_event's (event)
events:
            ld a, 1                 ; $101D6: the numbers
ev_number:
            ld (ev_s), a
            call lord_rec
            ld de, 6                ; $5BD2: at home (+8 where he is, +6 his home)?
            add hl, de
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            pop de
            or a
            sbc hl, de
            ld b, 1
            jp z, ev_less
            ld b, 2
ev_less:
            call ev_n_addr
            push hl
            call wget
            ld e, b
            ld d, 0
            or a
            sbc hl, de
            ld a, h                 ; at least 1
            bit 7, a
            jp nz, ev_one
            or l
            jp nz, ev_put
ev_one:
            ld hl, 1
ev_put:
            ex de, hl
            pop hl
            call st_put
            ld a, (ev_s)
            inc a
            cp 7
            jp c, ev_number
            ld a, (V_SIDE + 1)      ; $10200
            ld (ev_s), a
            ld a, 6
ev_try:
            ld (ev_k), a
            ld a, (ev_s)
            cp 7
            jp c, ev_side
            ld a, 1
            ld (ev_s), a
ev_side:
            call ev_n_addr
            call wget
            ld b, 1
            ld c, l
            call rand_range
            ld a, h
            or a
            jp nz, ev_next
            ld a, l
            cp 1
            jp nz, ev_next
            ld a, (ev_s)            ; $5C04: his home his?
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, l
            call terr_rec
            call wget
            ld a, (ev_s)
            cp l
            jp nz, ev_next
            ld a, h
            or a
            jp z, ev_happens
ev_next:
            ld hl, ev_s
            inc (hl)
            ld a, (ev_k)
            dec a
            jp nz, ev_try
            ret                     ; (no one)
ev_happens:
            ld de, 10               ; the event: random(10) + 1, none if random(4) is 1
            call random
            inc hl
            ld a, l
            ld (ev_k), a
            ld de, 4
            call random
            ld a, h
            or a
            jp nz, ev_which
            ld a, l
            cp 1
            jp nz, ev_which
            xor a
            ld (ev_k), a
ev_which:
            ld a, (ev_k)            ; $127C8 ... $13144: the event (ov_event.asm)
            or a
            jp z, ev_again
            ld b, a
            ld a, (ev_s)
            ld c, a
            ld a, b
            ld b, c
            call event
ev_again:
            ld bc, 15 * 256 + 20    ; his number again
            call rand_range
            ex de, hl
            call ev_n_addr
            jp st_put

; HL = lord ev_s's number's place (A4 - 1D06h + 2s)
ev_n_addr:
            push de                 ; (DE kept: the number to put)
            ld a, (ev_s)
            add a, a
            ld e, a
            ld d, 0
            ld hl, V_LORD_N
            add hl, de
            pop de
            ret

; ------------------------------------------------------------------ $D7FE: the player's turn

player_turn:
            ld hl, A4 - $C          ; the screen to be drawn
            ld de, 0
            call st_put
            call lady_offer         ; $AD58: a lady held: the offer -> A: 1 the turn over
            push af
            ld hl, A4 - $C
            ld de, 0
            call st_put
            pop af
            or a
            ret nz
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
            cp 2                    ; Seek Conquest ($3054): its result (the month's screen again)
            jp nz, act_joust
            jp seek_conquest
act_joust:
            cp 1                    ; Hold Joust ($14A86): the tournament, the player's own
            jp nz, act_buy
            ld a, (V_PLAYER + 1)
            call tournament
            or a
            ret nz                  ; (held: the turn over)
            ld hl, A4 - $C          ; (not: the orders again, the screen as it is)
            ld de, 1
            call st_put
            xor a
            ret
act_buy:
            cp 4                    ; Buy Army ($DA6E): the turn over after it, as the ST's
            jp nz, act_restart
            call buy_army
            ld hl, A4 - $C
            ld de, 1
            call st_put
            ld a, 1
            ret
act_restart:
            cp 3                    ; Go Raiding ($AFC4): its result (the month's screen again)
            jp z, go_raid
            cp 8                    ; Restart Game ($3472): line 1 the game over (A4 - 132Ah,
            jp nz, act_not_yet      ; - 132Ch set), a new one from the choice of character;
            call restart_q          ; line 2 the orders again (A4 - 132Ah cleared)
            push af
            ld hl, A4 - $C          ; (the screen as it is)
            ld de, 1
            call st_put
            pop af
            ld de, 0
            cp 1
            jp nz, ar_put
            inc de
            ld hl, A4 - $132C
            call st_put
ar_put:
            ld hl, A4 - $132A
            call st_put
            ld a, e
            ret

; $34F4: the question over the map: TACTMAP's (61h, 53h) 7Ah x 2Eh kept; STATUS's
; (B7h, 85h) 7Ah x 2Dh there; $5F62(6Eh, 67h, CCh, 7Ch, 0Bh, 5) until the button on
; a line; the place back -> A: the line (1 restart, 2 go on)
restart_q:
            call pointer_off
            call keep_screen
            ld a, PIC_STATUS
            call pic_slot
            ld (bp_slot), a
            ld hl, $B7
            ld (bp_sx), hl
            ld hl, $85
            ld (bp_sy), hl
            ld hl, $7A
            ld (bp_w), hl
            ld hl, $2D
            ld (bp_h), hl
            ld hl, $61
            ld (bp_dx), hl
            ld hl, $53
            ld (bp_dy), hl
            call blit_sprite
            call present
            call wait_release       ; $6158, $4D48
            call raster_clear
            call pointer_on
            ld a, $0B
            ld (mp_rh), a
            ld hl, $676E            ; $5F62(6Eh, 67h, CCh, 7Ch, 0Bh, 5)
            ld de, $7CCC
            xor a
            call menu_poll
            push af
            ld a, 9
            ld (mp_rh), a
            call pointer_off        ; $4D32
            ld hl, $61              ; the place back
            ld (bp_dx), hl
            ld hl, $53
            ld (bp_dy), hl
            ld hl, $7B
            ld (bp_w), hl
            ld hl, $2E
            ld (bp_h), hl
            call restore_rect
            call present
            pop af
            ret

act_not_yet:
            ld hl, A4 - $C          ; (none other: the orders again, the screen as it is)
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
            push af                 ; (the pointer on its first line: ptr_menu)
            ld a, (mp_rh)
            call ptr_menu
            pop af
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

; A: the item under the pointer (x0-x1, y0-y1, mp_rh a row: 9 but for Restart Game's
; question), or_row its row's top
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
            ld a, (mp_rh)
            ld c, a
            ld a, (ptr_y)
            sub e
oi_row:
            cp c
            jp c, oi_got
            sub c
            inc b
            jp oi_row
oi_got:
            ld a, e                 ; the row's top: y0 + mp_rh * n
            inc b
oi_top:
            dec b
            jp z, oi_top_done
            add a, c
            jp oi_top
oi_top_done:
            ld (or_row), a
            ld a, (ptr_y)           ; (its number again)
            sub e
            ld b, 0
oi_n:
            cp c
            jp c, oi_n_done
            sub c
            inc b
            jp oi_n
oi_n_done:
            ld a, b
            inc a
            ret
oi_none:
            xor a
            ret

; ------------------------------------------------------------------ $DA6E: Buy Army

; soldiers (1 crown), knights (8), catapults (15) for the home castle's
; garrison, bought, or sold back (no more than were there when the buying
; began); castles (20): a territory chosen on the map ($4E0C), built there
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
            call castle_buy         ; $E008: a castle (20): NZ if built: the month's screen again
            jp z, ba_done
            call month_screen       ; $E69C
            ld de, 0
            ld hl, A4 - $115E       ; (the menu drawn again)
            call st_put
ba_done:
            call ba_treasure        ; the treasure changed: the coins' sound, to its end ($10512(5))
            push hl
            ld de, (ba_t0)
            or a
            sbc hl, de
            jp z, ba_same
            ld a, 5
            call snd_play
ba_same:
            pop hl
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

; $E008: a castle for 20 crowns: NZ if one was built ($DD38: the gold; $DFA2: a
; territory without one, as the ST finds it; $E076: where)
castle_buy:
            call ba_treasure
            ld de, 20
            call lt_s
            jp nc, cb_gold
            xor a                   ; (not enough: none, as in the IBM PC version; the
            ret                     ; ST shows $DD72's page, "not enough", here)
cb_gold:
            call castle_free        ; $DFA2
            jp nz, castle_where
            ld de, 2                ; "... no territory" with the lord's name
            call player_field
            call wget
            ld de, A4
            add hl, de
            ld b, h
            ld c, l
            ld hl, A4 + $1B5E
            ld de, text_buf
            call fmt_str
            call ba_page
            xor a
            ret

; $DFA2: as DOC.TOS has it (its test sets each territory's owner, from territory
; 0, to 1 if it has no castle, else 0, until one hasn't): NZ if one hasn't
castle_free:
            xor a
cf_terr:
            ld (in_t), a
            call terr_rec
            push hl
            inc hl
            inc hl
            call wget               ; the castle
            ld a, h
            or l
            ld de, 0
            jp nz, cf_owner
            inc de
cf_owner:
            pop hl
            call st_put
            ld a, d
            or e
            ret nz
            ld a, (in_t)
            inc a
            cp 19
            jp c, cf_terr
            xor a
            ret

; $E076: the territory chosen on the map, the player's without a castle (its
; pages say why not); then $E180: built. Off the map: none (Z)
castle_where:
            call pick_territory     ; $4E0C(1)
            cp $FF
            jp nz, cw_terr
            ld hl, A4 + $1B90       ; (none)
            call ba_msg
            xor a
            ret
cw_terr:
            ld (cw_t), a
            call terr_rec
            push hl
            call wget               ; the player's?
            ld a, h
            or a
            jp nz, cw_not_his
            ld a, (V_PLAYER + 1)
            cp l
            jp nz, cw_not_his
            ld a, (cw_t)
            or a
            jp z, cw_not_his
            pop hl
            inc hl
            inc hl
            call wget               ; a castle already?
            ld a, h
            or l
            jp z, castle_build
            ld hl, A4 + $1BDE
            call ba_msg
            jp castle_where
cw_not_his:
            pop hl
            ld hl, A4 + $1BBA
            call ba_msg
            jp castle_where

; $E180: territory cw_t's castle: its gold 2 more, its garrison 10 more
; soldiers, the treasure 20 less; drawn ($F4F6), then 80 blanks
castle_build:
            ld a, (cw_t)
            call terr_rec
            push hl
            inc hl
            inc hl
            ld de, 1
            call st_put             ; +2: the castle
            inc hl
            inc hl
            push hl
            call wget
            inc hl
            inc hl
            ex de, hl
            pop hl
            call st_put             ; +6: the gold
            pop hl
            ld a, (cw_t)
            ld hl, GARRISONS + 4
            ld de, 10
            call st_record
            push hl
            call wget
            ld de, 10
            add hl, de
            ex de, hl
            pop hl
            call st_put
            ld de, 1
            ld hl, A4 - $115C
            call st_put
            call ba_treasure
            ld de, -20
            add hl, de
            call bu_set_t
            ld a, PIC_TACTSPR
            call pic_slot
            ld (ms_spr), a
            ld a, (cw_t)
            ld (td_t), a
            call terr_draw
            call show
            ld a, $0B               ; $10512(0Bh): its sound
            call snd_play
            ld hl, 80               ; $4DCE(10)
            call wait_frames
            or 1                    ; (NZ: built)
            ret

; the string at HL (DOC.TOS's own) on the parchment ($132E6, type 1)
ba_msg:
            ld de, text_buf
            ld bc, A4               ; (no %s in it)
            call fmt_str
            ; (on into ba_page)
ba_page:
            call keep_screen        ; (the screen as it is, put back after the page)
            ld hl, text_buf
            ld de, 0
            ld a, 1
            call text_page_buf
            jp show

; ------------------------------------------------------------------ $4E0C: a territory on the map

; the map ($F442), the question over it (MENUSPR's (0, 39h), 9Ah x 21h at (0, 0Ah)),
; a click: A = the territory under the pointer ($4CAA: COMMAP's colour there,
; $4EFC), FFh none, 0 the question's own
pick_territory:
            call map_screen
pick_map:                        ; ($4E26: on the map as it is)
            ld a, (V_PLAYER + 1)    ; (the pointer on his army's territory, else his home's: ptr_terr)
            call lord_rec
            ld de, 8
            add hl, de
            ld a, (hl)
            inc hl
            or a
            jp nz, pm_home
            ld a, (hl)
            or a
            jp z, pm_home
            cp 19
            jp c, pm_terr
pm_home:
            ld a, (V_PLAYER + 1)
            call lord_rec
            ld de, 7
            add hl, de
            ld a, (hl)
pm_terr:
            call ptr_terr
            call pointer_off
            call keep_screen        ; ($47E2: what it covers)
            ld a, PIC_MENUSPR
            call pic_slot
            ld (bp_slot), a
            ld hl, $39
            ld (bp_sy), hl
            ld hl, 0
            ld (bp_sx), hl
            ld (bp_dx), hl
            ld hl, $9A
            ld (bp_w), hl
            ld hl, $21
            ld (bp_h), hl
            ld hl, $0A
            ld (bp_dy), hl
            call blit_sprite
            call present
            call raster_clear
            call pointer_on         ; $4D48
            xor a                   ; $4D6A: the button down, then up
            ld (pk_down), a
pk_wait:
            call ptr_step
            call button_down
            jp nz, pk_held
            call right_down
            jp nz, pk_held
            ld a, (pk_down)
            or a
            jp z, pk_wait
            jp pk_clicked
pk_held:
            ld a, 1
            ld (pk_down), a
            jp pk_wait
pk_clicked:
            call pointer_off        ; $4D32
            ld hl, 0                ; the question gone ($47E2: 176 x 34 from the kept copy)
            ld (bp_dx), hl
            ld hl, $0A
            ld (bp_dy), hl
            ld hl, 176
            ld (bp_w), hl
            ld hl, $21
            ld (bp_h), hl
            call restore_rect
            call present
            ld a, 2                 ; COMMAP's colour under the pointer
            call pic_slot
            ld (bp_slot), a
            ld hl, (ptr_x)
            ld (bp_sx), hl
            ld a, (ptr_y)
            ld l, a
            ld h, 0
            ld (bp_sy), hl
            call pixel_at
o_colour_terr:
            ld c, a                 ; $4EFC: the colour's territory (two colours shared, split by y)
            ld hl, pk_colours
pk_find:
            ld a, (hl)
            cp $FF
            ret z                   ; (FFh: none)
            cp c
            inc hl
            jp z, pk_found
            inc hl
            inc hl
            inc hl
            jp pk_find
pk_found:
            ld a, (ptr_y)
            cp (hl)                 ; y > the line: the lower's
            inc hl
            ld a, (hl)
            ret c
            ret z
            inc hl
            ld a, (hl)
            ret
; colour, line (y up to it: the first), the first, the second
pk_colours: db 0, $FF, $FF, $FF
            db 5, $FF, 0, 0
            db 6, $4A, 1, 11
            db 7, $61, 2, 12
            db 8, $FF, 3, 3
            db 9, $60, 4, 13
            db 10, $6F, 5, 14
            db 11, $94, 6, 15
            db 12, $FF, 7, 7
            db 13, $82, 8, 16
            db 14, $7E, 9, 17
            db 15, $89, 10, 18
            db $FF

; the pointer moved, and drawn again (out of the display's way) if it has
ptr_step:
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
            jp nz, ps_moved
            ld a, (ptr_y)
            cp b
            ret z
ps_moved:
            call raster_clear
            call pointer_off
            jp pointer_on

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
            jp z, bu_short          ; ($123E6: silent, the ST's does nothing) none: "not enough"
            ld (bu_n), a            ; ($123F6: silent, the ST's does nothing)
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
            ret                     ; (not enough: nothing bought, as in the IBM PC version;
                                    ; the ST shows $DD72's page, "not enough", here)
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
            ret nz                  ; ($123E6: silent, the ST's does nothing)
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
            ld a, 5                 ; $10536(5): the coins' sound, again for each
            call snd_start
            jp ms_count
ms_counted:
            ld hl, (ms_treas)
            call number
            call show
            ld a, 1                 ; $10598(1): stopped
            call snd_end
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
            ld a, (ptr_shown)       ; ($4D32 ... $4D48: the pointer as it was after)
            ld (ms_ptr), a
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
            ld a, (ms_ptr)
            or a
            ret z
            jp pointer_on

; $F442(0): with the map already the picture shown, its territories drawn again
; over the screen as it is (what was drawn on it stays, as on the ST); else the
; map as map_screen draws it
o_map_redraw:
            ld a, (cur_pic)
            cp PIC_TACTMAP
            jp nz, map_screen
            ld a, (ptr_shown)
            ld (ms_ptr), a
            call pointer_off
            ld a, PIC_TACTSPR
            call pic_slot
            ld (ms_spr), a
            ld a, 1
            jp map_terr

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
mp_rh:      db 9                ; the menu's rows' height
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
cw_t:       db 0
ev_s:       db 0
tt_new:     db 0
ms_ptr:     db 0
tt_t:       db 0
tt_old_col: db 0
tt_new_col: db 0
ev_k:       db 0
pk_down:    db 0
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
