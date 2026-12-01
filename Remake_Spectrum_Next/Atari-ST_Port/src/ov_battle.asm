; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_battle.asm: an overlay (8K at 2000h, in slot 1 while it runs): a battle
; the player is in ($16EE), as DOC.TOS has it (its addresses in the comments).
; BATBACK's field, BATSPR's men (each side's soldiers and knights, as many
; figures as a fifth of them, five at most), the numbers, and the ST's
; "How shall we fight?" menu, round after round ($1E40 with the tactic
; chosen) until one side is gone, the attacker withdraws, or the player
; retreats. The menu chooses the first tactic itself after 150 blanks.
;
; In: pb_a (the attacker), pb_d (the defender), pb_t (the territory), pb_x
; (a besieged castle's wall left, else 0). Out: A, the result (as $1C76's:
; 4 the garrison gone, 5 the army, 7 both, 6 a withdrawal or retreat).

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp o_battle             ; 2000h: battle
            jp o_siege_ask          ; 2003h: siege_ask (A: the territory, B: the attacker -> A: 1 the army in)
            jp o_siege_scene        ; 2006h: siege_scene (pb_a, pb_d, pb_x)

; ------------------------------------------------------------------ helpers (as ov_ai's)

; HL = the word at HL (high byte first)
wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
            ret

; the word at HL plus DE
wadd:
            push hl
            push de
            call wget
            pop de
            add hl, de
            ex de, hl
            pop hl
            jp st_put

; HL = HL * DE (low 16 bits)
mul16:
            push bc
            ld b, h
            ld c, l
            ld hl, 0
            ld a, 16
mu_bit:
            add hl, hl
            sla e
            rl d
            jp nc, mu_next
            add hl, bc
mu_next:
            dec a
            jp nz, mu_bit
            pop bc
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

at_least_1:
            ld a, h
            bit 7, a
            jp nz, al_one
            or l
            ret nz
al_one:
            ld hl, 1
            ret

; $21B6: DE men lost from the army or garrison at HL: soldiers first, then knights
losses:
            ld (ls_n), de
            ld de, 4
            add hl, de
            call ls_kind
            inc hl
            inc hl
; the count at HL less what's left of ls_n, while both are more than 0
ls_kind:
            push hl
            call wget
            ld (ls_c), hl
            pop hl
ls_loop:
            ld de, (ls_n)
            ld a, d
            bit 7, a
            jp nz, ls_end
            or e
            jp z, ls_end
            ld de, (ls_c)
            ld a, d
            bit 7, a
            jp nz, ls_end
            or e
            jp z, ls_end
            dec de
            ld (ls_c), de
            ld de, (ls_n)
            dec de
            ld (ls_n), de
            jp ls_loop
ls_end:
            ld de, (ls_c)
            push hl
            call st_put
            pop hl
            ret

; $0534: NZ if the army or garrison at HL has no soldiers and no knights
gone:
            ld de, 4
            add hl, de
            push hl
            call wget
            ld a, h
            or l
            pop hl
            jp nz, gn_no
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp nz, gn_no
            or 1
            ret
gn_no:
            xor a
            ret

; $06FC: the men and catapults at HL added to those at DE, none left at HL
merge:
            ld bc, 4
            add hl, bc
            ex de, hl
            add hl, bc
            ex de, hl
            ld b, 3
mg_kind:
            push bc
            push hl
            push de
            call wget               ; HL: the source's
            ex de, hl
            pop hl
            push hl
            call wadd               ; to the destination's
            pop de
            pop hl
            push de
            ld de, 0
            push hl
            call st_put             ; the source's 0
            pop hl
            pop de
            inc hl
            inc hl
            inc de
            inc de
            pop bc
            djnz mg_kind
            ret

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

; $210C: HL = how many of HL tries give random(C) = 0
chances:
            ld (ch_n), hl
            ld a, c
            ld (ch_f), a
            ld hl, 0
            ld (ch_hits), hl
ch_try:
            ld hl, (ch_n)
            ld a, h
            bit 7, a
            jp nz, ch_end
            or l
            jp z, ch_end
            dec hl
            ld (ch_n), hl
            ld a, (ch_f)
            ld e, a
            ld d, 0
            call random
            ld a, h
            or l
            jp nz, ch_try
            ld hl, (ch_hits)
            inc hl
            ld (ch_hits), hl
            jp ch_try
ch_end:
            ld hl, (ch_hits)
            ret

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

; $1DAE: NZ if his army withdraws from the garrison: no soldiers and fewer
; knights than its men, or fewer men than half its, or soldiers / 2 + knights
; fewer than its knights
withdraws:
            ld a, (bt_a)
            call arm_rec
            ld de, 4
            add hl, de
            push hl
            call wget
            ld (wd_as), hl
            pop hl
            inc hl
            inc hl
            call wget
            ld (wd_ak), hl
            call garr_t
            ld de, 4
            add hl, de
            push hl
            call wget
            ld (wd_gs), hl
            pop hl
            inc hl
            inc hl
            call wget
            ld (wd_gk), hl
            ld hl, (wd_as)
            ld a, h
            or l
            jp nz, wd_2
            ld hl, (wd_gs)          ; ak < gs + gk?
            ld de, (wd_gk)
            add hl, de
            ex de, hl
            ld hl, (wd_ak)
            call lt_s
            jp c, wd_yes
wd_2:
            ld hl, (wd_gs)          ; as + ak < (gs + gk) / 2?
            ld de, (wd_gk)
            add hl, de
            ld c, 2
            call divs_c
            push hl
            ld hl, (wd_as)
            ld de, (wd_ak)
            add hl, de
            pop de
            call lt_s
            jp c, wd_yes
            ld hl, (wd_as)          ; as / 2 + ak < gk?
            ld c, 2
            call divs_c
            ld de, (wd_ak)
            add hl, de
            ld de, (wd_gk)
            call lt_s
            jp c, wd_yes
            xor a
            ret
wd_yes:
            or 1
            ret


; ------------------------------------------------------------------ $16EE: the battle

o_battle:
            ld a, (pb_a)
            ld (bt_a), a
            ld a, (pb_d)
            ld (bt_d), a
            ld a, (pb_t)
            ld (bt_t), a
            ld hl, (pb_x)
            ld (bt_x), hl
            xor a
            ld (bt_res), a
            ld a, 3                 ; $12384: the battle's tune
            call ym_start
            ld a, (bt_d)            ; the defender's army there, and no castle: in the garrison
            call arm_rec
            call wget
            ld a, h
            or a
            jp nz, ob_screen
            ld a, (bt_t)
            cp l
            jp nz, ob_screen
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp nz, ob_screen
            call ob_joins           ; (the page)
            ld a, (bt_d)            ; $06FC
            call arm_rec
            push hl
            call garr_t
            ex de, hl
            pop hl
            call merge
ob_screen:
            ld a, 10                ; $3CAE(10), $3CAE(9), $420E: BATSPR's men on BATBACK
            call pic_slot
            ld (bt_slot), a
            ld a, 9
            ld hl, 0
            call show_pic
            call pointer_off
            call records
            call panel              ; $14C4
            call figures            ; $1192
            ld hl, $0006            ; the menu: (6, 0Dh) 88h x 44h at (6, 0Dh)
            ld de, $000D
            ld bc, $0088
            ld ix, $0044
            ld iy, $0D06
            call sprite
            ld a, (V_PLAYER + 1)    ; the player attacking: all six lines ($15CC(12): 8 more)
            ld b, a
            ld a, (bt_a)
            cp b
            ld a, 8
            jp z, ob_menu
            ld hl, $00A8            ; defending: five ($15CC(11)), Wild Retreat's line blank:
            ld de, $0048            ; BATSPR's (A8h, 48h) 32h x 7 over it at (32h, 45h)
            ld bc, $0032
            ld ix, $0007
            ld iy, $4532
            call sprite
            xor a
ob_menu:
            ld (bt_off), a
ob_round:
            call panel              ; $14C4
            call bshow
            call menu               ; $15CC -> the tactic
            ld (bt_tac), a
            call round              ; $1E40
            ld a, (bt_tac)
            cp 6
            ld a, 6
            jp z, ob_end
            call garr_t             ; $0534 both, the garrison, the army
            call gone
            ld (bt_g), a
            ld a, (bt_a)
            call arm_rec
            call gone
            ld b, a
            ld a, (bt_g)
            and b
            ld a, 7
            jp nz, ob_end
            ld a, (bt_g)
            or a
            ld a, 4
            jp nz, ob_end
            ld a, b
            or a
            ld a, 5
            jp nz, ob_end
            ld a, (V_PLAYER + 1)    ; the computer's attack: $1DAE, he withdraws
            ld b, a
            ld a, (bt_a)
            cp b
            jp z, ob_round
            call withdraws
            ld a, 6
            jp nz, ob_end
            jp ob_round
ob_end:
            ld (bt_res), a
            call panel
            call figures
            call pointer_off        ; $4D32, $4DCE(15)
            ld hl, 120
            call wait_frames
            call music_stop         ; $104F6
            ld a, (bt_res)
            ret

; the pages as the army joins the garrison: the player attacking (D+1A3E,
; type 1: the defender's name), or defending (D+1A70, type 0: the attacker's
; name, the territory's)
ob_joins:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (bt_a)
            cp b
            jp nz, oj_defending
            ld a, (bt_d)
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $1A3E
            jp page
oj_defending:
            call lord_name
            ld (fa1), hl
            ld a, (bt_t)
            call terr_name
            ld (fa2), hl
            ld hl, A4 + $1A70
            xor a
            jp page_type

; HL = lord A's army's record; the garrison's
arm_rec:
            ld hl, ARMIES
            ld de, 10
            jp st_record
garr_t:
            ld a, (bt_t)
            ld hl, GARRISONS
            ld de, 10
            jp st_record

; rec1: the player's (the army attacking, or the garrison), rec2 the other's
records:
            call garr_t
            push hl
            ld a, (bt_a)
            call arm_rec
            pop de
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (bt_a)
            cp b
            jp z, rc_set
            ex de, hl
rc_set:
            ld (rec1), hl
            ld (rec2), de
            ret

; BATSPR's (HL, DE), BC x IX at (IYL, IYH) on the back page ($48D0)
sprite:
            ld (bp_sx), hl
            ld (bp_sy), de
            ld (bp_w), bc
            ld (bp_h), ix
            ld a, iyl
            ld l, a
            ld h, 0
            ld (bp_dx), hl
            ld a, iyh
            ld l, a
            ld (bp_dy), hl
            ld a, (bt_slot)
            ld (bp_slot), a
            jp blit_sprite

; ------------------------------------------------------------------ $14C4: the numbers

; BATSPR's (90h, 8) AAh x 4Dh under them, then each side's soldiers, knights
; and catapults in colour 10: the player's from x A8h, the other's F8h
panel:
            ld hl, $0090
            ld de, $0008
            ld bc, $00AA
            ld ix, $004D
            ld iy, $0890
            call sprite
            xor a
            ld (digit_mode), a
            ld a, 10
            ld (tx_col), a
            ld b, $2E
            ld de, 4
            call pl_row
            ld b, $36
            ld de, 6
            call pl_row
            ld b, $3E
            ld de, 8
pl_row:
            ld a, b
            ld (tx_y), a
            xor a
            ld (tx_y + 1), a
            push de
            ld hl, (rec1)
            add hl, de
            call wget
            ld de, $A8
            ld (tx_x), de
            call number
            pop de
            ld hl, (rec2)
            add hl, de
            call wget
            ld de, $F8
            ld (tx_x), de
            jp number

; ------------------------------------------------------------------ $1192: the men

; the flags (each of 10: random(10) > 5), BATBACK's field again (rows 57h-B7h),
; then the figures: the other's knights, the player's, the other's soldiers,
; the player's (each a fifth of them and 1, 5 at most), shown
figures:
            ld b, 10
            ld hl, bt_flags + 1
fg_flag:
            push bc
            push hl
            ld de, 10
            call random
            ld a, l
            cp 6
            ld a, 0
            jp c, fg_flag_put
            inc a
fg_flag_put:
            pop hl
            ld (hl), a
            inc hl
            pop bc
            djnz fg_flag
            ld hl, 0
            ld (bp_dx), hl
            ld hl, 320
            ld (bp_w), hl
            ld hl, $57
            ld (bp_dy), hl
            ld hl, $60
            ld (bp_h), hl
            call restore_rect
            ld hl, (rec2)           ; the other's knights: (1Ch, 88h) 22h x 3Dh at (DCh - 5i, 57h + 7i)
            ld de, 6
            call how_many
            ld iy, $57DC
fg_k2:
            dec a
            jp m, fg_k2_done
            push af
            ld hl, $001C
            ld de, $0088
            ld bc, $0022
            ld ix, $003D
            push iy
            call sprite
            pop iy
            ld a, iyl
            sub 5
            ld iyl, a
            ld a, iyh
            add a, 7
            ld iyh, a
            pop af
            jp fg_k2
fg_k2_done:
            ld hl, (rec1)           ; the player's: (111h, 83h) 27h x 3Dh at (3Ch + 5i, 57h + 7i)
            ld de, 6
            call how_many
            ld iy, $573C
fg_k1:
            dec a
            jp m, fg_k1_done
            push af
            ld hl, $0111
            ld de, $0083
            ld bc, $0027
            ld ix, $003D
            push iy
            call sprite
            pop iy
            ld a, iyl
            add a, 5
            ld iyl, a
            ld a, iyh
            add a, 7
            ld iyh, a
            pop af
            jp fg_k1
fg_k1_done:
            ld hl, (rec2)           ; the other's soldiers: flag n (the count down) ? (22h, 6Dh) 22h at 9Bh : (2, 6Dh) 18h at A0h
            ld de, 4
            call how_many
            ld c, a
            ld b, $5A
fg_s2:
            ld a, c
            or a
            jp z, fg_s2_done
            push bc
            ld e, c
            ld d, 0
            ld hl, bt_flags
            add hl, de
            ld a, (hl)
            or a
            ld de, $006D
            ld ix, $0018
            jp z, fg_s2_b
            ld hl, $0022
            ld bc, $0022
            ld a, $9B
            jp fg_s2_draw
fg_s2_b:
            ld hl, $0002
            ld bc, $0018
            ld a, $A0
fg_s2_draw:
            ld iyl, a
            pop af                  ; (B: the row's y, C the count)
            push af
            ld iyh, a
            call sprite
            pop bc
            dec c
            ld a, b
            add a, 10
            ld b, a
            jp fg_s2
fg_s2_done:
            ld hl, (rec1)           ; the player's: flag n + 5 ? (11Dh, 65h) 22h at 8Ah : (101h, 65h) 1Bh at 8Ch
            ld de, 4
            call how_many
            ld c, a
            ld b, $5A
fg_s1:
            ld a, c
            or a
            jp z, bshow
            push bc
            ld e, c
            ld d, 0
            ld hl, bt_flags + 5
            add hl, de
            ld a, (hl)
            or a
            ld de, $0065
            ld ix, $0018
            jp z, fg_s1_b
            ld hl, $011D
            ld bc, $0022
            ld a, $8A
            jp fg_s1_draw
fg_s1_b:
            ld hl, $0101
            ld bc, $001B
            ld a, $8C
fg_s1_draw:
            ld iyl, a
            pop af
            push af
            ld iyh, a
            call sprite
            pop bc
            dec c
            ld a, b
            add a, 10
            ld b, a
            jp fg_s1

; $1486: A = the figures for the count at HL + DE: none if 0 or less, else n / 5 + 1, 5 at most
; mn_iv: the blanks between the menu's redraws of the men, as the ST's 1000 passes
; take: a redraw's pass draws the men, a knight about twice a soldier's time. Its
; headless runs (both battles: attacking and defending): with the figures drawn
; counted soldiers + 2 knights, 10 or more: about 14 blanks (11 redraws before
; its 150 blanks are up, the last as its button), 6-9: 13 (12), fewer: 12 (13)
men_interval:
            xor a
            ld (mi_n), a
            ld hl, (rec1)
            ld de, 4
            call mi_add
            ld hl, (rec1)
            ld de, 6
            call mi_add2
            ld hl, (rec2)
            ld de, 4
            call mi_add
            ld hl, (rec2)
            ld de, 6
            call mi_add2
            ld a, (mi_n)
            ld hl, 14
            cp 10
            jp nc, mi_set
            dec hl
            cp 6
            jp nc, mi_set
            dec hl
mi_set:
            ld (mn_iv), hl
            ret
mi_add2:
            call how_many
            add a, a
            jp mi_sum
mi_add:
            call how_many
mi_sum:
            ld hl, mi_n
            add a, (hl)
            ld (hl), a
            ret

how_many:
            add hl, de
            call wget
            bit 7, h
            jp nz, hm_none
            ld a, h
            or l
            jp z, hm_none
            ld c, 5
            call divs_c
            ld a, h
            or a
            jp nz, hm_five
            ld a, l
            inc a
            cp 6
            ret c
hm_five:
            ld a, 5
            ret
hm_none:
            xor a
            ret

; the back page shown, the pointer as it was
bshow:
            ld a, (ptr_shown)
            push af
            call pointer_off
            call present
            pop af
            or a
            ret z
            jp pointer_on

; ------------------------------------------------------------------ $15CC: the tactic

; the menu's lines from (1Eh, 1Dh), 8 a line to 7Bh, 44h (+ 8 for the
; attacker's sixth, Wild Retreat): the line under the pointer lit (the first, the pointer
; off the menu: $5F62 with $5F12(5, 10001)); the men again every 12-14 blanks (men_interval)
; and while the button is down; the button on a line chooses it (Wild
; Retreat only if it's still down); after 150 blanks the button is taken as
; down. -> A: 1 Stand & Fight ... 6 Wild Retreat
menu:
            call wait_release       ; $6158
            ld a, (bt_off)          ; (with the keys alone: the pointer on the first line,
            add a, $44              ; Stand & Fight, when the battle's menu first comes up,
            ld d, a                 ; then on the line last chosen, as long as it's on the
            ld e, $7B               ; menu; with a mouse, as the ST's, where it was: ptr_menu)
            ld hl, $1D1E
            ld a, 8
            call ptr_menu
            call pointer_on         ; $4D48
            ld hl, (blanks)
            ld (mn_start), hl
            ld (mn_men_t), hl
            call men_interval
            xor a
            ld (mn_lit), a
mn_loop:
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
            jp nz, mn_moved
            ld a, (ptr_y)
            cp b
            jp z, mn_still
mn_moved:
            call raster_clear
            call pointer_off
            call pointer_on
mn_still:
            ld a, $44               ; the line under the pointer: A (0 none), mn_row its top
            ld hl, bt_off
            add a, (hl)
            ld (mn_y1), a
            xor a
            ld (mn_item), a
            ld hl, (ptr_x)
            ld de, $1E
            or a
            sbc hl, de
            jp c, mn_off
            ld hl, (ptr_x)
            ld de, $7C
            or a
            sbc hl, de
            jp nc, mn_off
            ld a, (ptr_y)
            cp $1D
            jp c, mn_off
            ld b, a
            ld a, (mn_y1)
            cp b
            jp c, mn_off
            ld a, b
            sub $1D
            rrca
            rrca
            rrca
            and $1F
            inc a
            ld (mn_item), a
            dec a
            jp mn_row_a
mn_off:
            xor a                   ; (off the menu: the first line lit)
mn_row_a:
            add a, a
            add a, a
            add a, a
            add a, $1D
            ld (mn_row), a
            call button_down        ; any button
            ld c, 1
            jp nz, mn_btn
            call right_down
            ld c, 1
            jp nz, mn_btn
            ld c, 0
            ld hl, (blanks)         ; 150 blanks: as down
            ld de, (mn_start)
            or a
            sbc hl, de
            ld de, 150
            or a
            sbc hl, de
            jp c, mn_btn
            inc c
            ld a, (mn_item)         ; (off the menu: the first)
            or a
            jp nz, mn_btn
            ld a, 1
            ld (mn_item), a
mn_btn:
            ld a, c
            ld (mn_down), a
            or a
            jp nz, mn_unlight
            ld a, (mn_lit)          ; up: the line lit (another's put out first)
            or a
            jp z, mn_light
            ld a, (mn_lit_row)
            ld b, a
            ld a, (mn_row)
            cp b
            jp z, mn_men_q
            call mn_xor
            xor a
            ld (mn_lit), a
mn_light:
            ld a, (mn_row)
            ld (mn_lit_row), a
            call mn_xor
            ld a, 1
            ld (mn_lit), a
            jp mn_men_q
mn_unlight:
            ld a, (mn_lit)
            or a
            jp z, mn_men_q
            call mn_xor
            xor a
            ld (mn_lit), a
mn_men_q:
            ld a, (mn_down)         ; the men again: the button down, or mn_iv blanks on
            or a
            jp nz, mn_men
            ld hl, (blanks)
            ld de, (mn_men_t)
            or a
            sbc hl, de
            ld de, (mn_iv)          ; (the ST's every 1000 passes of its loop, a pass with the
            or a                    ; men drawn the longer; its choice after 150 blanks, the
            sbc hl, de              ; last redraw as its button: due at mn_iv, 2 mn_iv ...)
            jp c, mn_chosen
            ld hl, (mn_men_t)
            ld de, (mn_iv)
            add hl, de
            ld (mn_men_t), hl
            jp mn_men_draw
mn_men:
            ld hl, (blanks)
            ld (mn_men_t), hl
mn_men_draw:
            call figures
mn_chosen:
            ld a, (mn_item)
            cp 6                    ; Wild Retreat: the button still down?
            jp nz, mn_end_q
            call button_down
            jp nz, mn_end_q
            call right_down
            jp nz, mn_end_q
            xor a
            ld (mn_item), a
mn_end_q:
            ld a, (mn_down)
            or a
            jp z, mn_loop
            ld a, (mn_item)
            or a
            jp z, mn_loop
            ret
; $5E7A: the lit line's colours turned over: (1Eh, mn_lit_row), 5Dh x 6
mn_xor:
            ld hl, $1E
            ld (bp_dx), hl
            ld hl, $7B - $1E
            ld (bp_w), hl
            ld a, (mn_lit_row)
            ld l, a
            ld h, 0
            ld (bp_dy), hl
            ld hl, 5
            ld (bp_h), hl
            call xor_rect
            jp bshow

; ------------------------------------------------------------------ $1E40: a round

; the attacker's army against the garrison, with the tactic bt_tac:
; Wild Retreat (6): the garrison's hits ($1FC0(6)) twice, none for him; else
; each side's hits ($1FC0), less (Outflank, 3) or more each by a lord's
; leadership / 11 (the other's for Outflank), 1 at least; his less the wall's
; share ($216E: 20 more for Defensive Hold, 5); the losses ($21B6)
round:
            ld a, (bt_tac)
            cp 6
            jp nz, rn_hits
            call garr_t
            call hits
            add hl, hl
            ld (rn_hd), hl
            ld hl, 0
            ld (rn_ha), hl
            jp rn_hd_1
rn_hits:
            ld a, (bt_a)
            call arm_rec
            call hits
            ld (rn_ha), hl
            call garr_t
            call hits
            ld (rn_hd), hl
            ld a, (bt_tac)
            cp 3
            jp nz, rn_more
            ld a, (bt_d)            ; Outflank: his less by the defender's leadership, the garrison's by his
            ld de, (rn_ha)
            call lead_share
            ex de, hl
            ld hl, (rn_ha)
            or a
            sbc hl, de
            call at_least_1
            ld (rn_ha), hl
            ld a, (bt_a)
            ld de, (rn_hd)
            call lead_share
            ex de, hl
            ld hl, (rn_hd)
            or a
            sbc hl, de
            ld (rn_hd), hl
            jp rn_hd_1
rn_more:
            ld a, (bt_a)
            ld de, (rn_ha)
            call lead_share
            ld de, (rn_ha)
            add hl, de
            call at_least_1
            ld (rn_ha), hl
            ld a, (bt_d)
            ld de, (rn_hd)
            call lead_share
            ld de, (rn_hd)
            add hl, de
            ld (rn_hd), hl
rn_hd_1:
            ld hl, (rn_hd)
            call at_least_1
            ld (rn_hd), hl
            ld de, (bt_x)           ; $216E: (his * x + 50) / 100, his at most
            ld a, (bt_tac)
            cp 5
            jp nz, rn_x
            ld hl, 20
            add hl, de
            ex de, hl
rn_x:
            ld hl, (rn_ha)
            call mul16
            ld de, 50
            add hl, de
            ld c, 100
            call divs_c
            ex de, hl               ; DE: the share
            ld hl, (rn_ha)
            push de
            push hl
            call lt_s               ; his < the share: all
            pop hl
            pop de
            jp nc, rn_less
            ld d, h                 ; (all of his)
            ld e, l
rn_less:
            or a
            sbc hl, de
            ld (rn_ha), hl
            call garr_t             ; $21B6
            ld de, (rn_ha)
            call losses
            ld a, (bt_a)
            call arm_rec
            ld de, (rn_hd)
            jp losses

; HL = DE * lord A's leadership / 11 ($214C)
lead_share:
            push de
            call lord_rec
            ld de, $0E
            add hl, de
            call wget
            pop de
            call mul16
            ld c, 11
            jp divs_c

; $1FC0: HL = the hits of the army or garrison at HL with the tactic bt_tac:
; soldiers and knights, each 1 in its own (2: 32, 4; 4: 32, 8; 1: 20, 8;
; 3: 8, 2; 5: 32, 10; 6: 20, 4); with Catapult Barrage (4) 4 for each 1 in 8
; of the catapults
hits:
            push hl
            ld a, (bt_tac)
            dec a
            cp 6
            jp c, ht_tac
            ld a, 3                 ; (any other: 32, 8)
ht_tac:
            add a, a
            ld e, a
            ld d, 0
            ld hl, ht_table
            add hl, de
            ld a, (hl)
            ld (ht_sf), a
            inc hl
            ld a, (hl)
            ld (ht_kf), a
            pop hl
            ld de, 4
            add hl, de
            push hl
            call wget
            ld a, (ht_sf)
            ld c, a
            call chances
            ld (ht_n), hl
            pop hl
            inc hl
            inc hl
            push hl
            call wget
            ld a, (ht_kf)
            ld c, a
            call chances
            ld de, (ht_n)
            add hl, de
            ld (ht_n), hl
            pop hl
            ld a, (bt_tac)
            cp 4
            jp nz, ht_end
            inc hl
            inc hl
            call wget
            ld c, 8
            call chances
            add hl, hl
            add hl, hl
            ld de, (ht_n)
            add hl, de
            ret
ht_end:
            ld hl, (ht_n)
            ret
ht_table:   db 20, 8, 32, 4, 8, 2, 32, 8, 32, 10, 20, 4



; ------------------------------------------------------------------ $1125C: your army to the castle?

; Territory A, besieged by lord B: lit on the map in his colours ($12538),
; MENUSPR's question (91h, A8h) AEh x 1Fh at (47h, 54h), the territory's name
; from ALPHA (100h, 8(t - 1)) 3Fh x 7 at (7Ah, 67h), plane 3 in colour 8; its
; two lines from (5Bh, 5Bh) to (E9h, 72h), 0Ch a line (no choice of its own:
; $5F12(-1, 2)). -> A: the line chosen (1: the army goes in)
o_siege_ask:
            ld (sa_t), a
            ld a, b
            ld (sa_a), a
            ld a, (sa_t)
            call terr_taken
            call pointer_off
            call keep_screen        ; ($47E2: what the question covers)
            ld a, PIC_MENUSPR
            ld hl, sa_box
            call piece
            ld a, PIC_ALPHA
            call pic_slot
            ld (bp_slot), a
            ld hl, $100
            ld (bp_sx), hl
            ld a, (sa_t)
            dec a
            add a, a
            add a, a
            add a, a
            ld l, a
            ld h, 0
            ld (bp_sy), hl
            ld hl, $3F
            ld (bp_w), hl
            ld hl, 7
            ld (bp_h), hl
            ld hl, $7A
            ld (bp_dx), hl
            ld hl, $67
            ld (bp_dy), hl
            ld a, 3
            ld (bp_plane), a
            ld a, 8
            ld (bp_col), a
            call blit_plane
            call present
            call wait_release       ; $6158, $4D48
            ld hl, $5B5B            ; (the pointer on the first line: ptr_menu)
            ld de, $72E9
            ld a, $0C
            call ptr_menu
            call pointer_on
            xor a
            ld (mn_lit), a
sa_poll:
            call raster_next        ; $5F62(5Bh, 5Bh, E9h, 72h, 0Ch, 5)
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
            jp nz, sa_moved
            ld a, (ptr_y)
            cp b
            jp z, sa_still
sa_moved:
            call raster_clear
            call pointer_off
            call pointer_on
sa_still:
            xor a
            ld (mn_item), a
            ld hl, (ptr_x)
            ld de, $5B
            or a
            sbc hl, de
            jp c, sa_btn
            ld hl, (ptr_x)
            ld de, $EA
            or a
            sbc hl, de
            jp nc, sa_btn
            ld a, (ptr_y)
            cp $5B
            jp c, sa_btn
            cp $73
            jp nc, sa_btn
            sub $5B
            ld b, 0
sa_row:
            cp $0C
            jp c, sa_got
            sub $0C
            inc b
            jp sa_row
sa_got:
            ld a, b
            inc a
            ld (mn_item), a
            ld a, b                 ; the row's top: 5Bh + 0Ch n
            add a, a
            add a, b
            add a, a
            add a, a
            add a, $5B
            ld (mn_row), a
sa_btn:
            call button_down
            jp nz, sa_down
            call right_down
            jp nz, sa_down
            ld a, (mn_item)         ; up: the line under the pointer lit
            or a
            jp z, sa_out
            ld a, (mn_lit)
            or a
            jp z, sa_light
            ld a, (mn_lit_row)
            ld b, a
            ld a, (mn_row)
            cp b
            jp z, sa_poll
            call sa_xor
            xor a
            ld (mn_lit), a
sa_light:
            ld a, (mn_row)
            ld (mn_lit_row), a
            call sa_xor
            ld a, 1
            ld (mn_lit), a
            jp sa_poll
sa_out:
            ld a, (mn_lit)
            or a
            jp z, sa_poll
            call sa_xor
            xor a
            ld (mn_lit), a
            jp sa_poll
sa_down:
            ld a, (mn_lit)
            or a
            call nz, sa_xor
            xor a
            ld (mn_lit), a
            ld a, (mn_item)
            or a
            jp z, sa_poll
            call pointer_off        ; $4D32 ($123EE: silent, the ST's does nothing)
            ld hl, $47              ; the question gone
            ld (bp_dx), hl
            ld hl, $54
            ld (bp_dy), hl
            ld hl, $AE
            ld (bp_w), hl
            ld hl, $1F
            ld (bp_h), hl
            call restore_rect
            call present
            ld a, (mn_item)
            ret
sa_xor:
            ld hl, $5B              ; $5E7A: (5Bh, the row) 8Eh x 6
            ld (bp_dx), hl
            ld hl, $E9 - $5B
            ld (bp_w), hl
            ld a, (mn_lit_row)
            ld l, a
            ld h, 0
            ld (bp_dy), hl
            ld hl, 5
            ld (bp_h), hl
            call xor_rect
            jp bshow
sa_box:     dw $91, $A8, $AE, $1F, $47, $54

; ------------------------------------------------------------------ $11E4C: the siege of the player's castle

; tune 3; his army marching (SAXLONG for a Saxon defender, NORMLONG, with
; SPRITES' men on it); 80 blanks; the castle (SCASTLE / NCASTLE) with
; CATPULT2's engines, and CATPULT1's: the attacker's catapult (the player
; attacking), or the wall's damage (a tenth of it gone for each 10 below 100,
; 7 at most) and the catapult (the wall below 90); the catapult beside a
; Saxon castle moving; 64 blanks
o_siege_scene:
            ld a, 3                 ; $12384
            call ym_start
            ld a, (pb_d)
            cp 4
            jp nc, ss_norman
            ld a, PIC_SAXLONG
            ld hl, ss_sax_men
            ld b, 12
            jp ss_long
ss_norman:
            ld a, PIC_NORMLONG
            ld hl, ss_norm_men
            ld b, 11
ss_long:
            push bc
            call show_pieces
            pop bc
            ld a, b
            ld (ss_castle), a
            ld hl, 80               ; $4DCE(10)
            call wait_frames
            ld a, (ss_castle)       ; the castle, its pieces on it first
            ld (sw_pic), a
            call load_picture
            ret c
            call picture_to_clean
            ld a, (sw_pic)
            ld (cur_pic), a
            ld a, (fading)
            or a
            call nz, fade_out
            call clean_to_back
            ld hl, ss_engines
            call pieces
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (pb_a)
            cp b
            jp nz, ss_wall
            ld hl, ss_his_cat
            call pieces
            jp ss_show
ss_wall:
            ld hl, (pb_x)           ; the wall below 90: $11D62
            ld de, 90
            call lt_s
            jp nc, ss_show
            ld a, 6                 ; $10512(6), $10536(2): its sounds
            call snd_play
            ld a, 2
            call snd_start
            ld hl, (pb_x)           ; n = 10 - wall / 10, 7 at most
            ld c, 10
            call divs_c
            ex de, hl
            ld hl, 10
            or a
            sbc hl, de
            ld a, l
            cp 8
            jp c, ss_n
            ld a, 7
ss_n:
            or a
            jp z, ss_cat
            ld l, a                 ; its piece: A4 - 524h + 14n (sx, sy, w, h, dx, dy)
            ld h, 0
            add hl, hl
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            or a
            sbc hl, de
            ld de, A4 - $524
            add hl, de
            ld de, ss_damage + 1
            ld b, 6
ss_word:
            ld a, (hl)              ; (high byte first)
            inc hl
            ld c, (hl)
            inc hl
            ex de, hl
            ld (hl), c
            inc hl
            ld (hl), a
            inc hl
            ex de, hl
            djnz ss_word
            ld hl, ss_damage
            call pieces
ss_cat:
            ld hl, ss_catapult
            call pieces
            ld a, 1                 ; $10598(1): stopped
            call snd_end
ss_show:
            ld a, (fading)
            or a
            jp z, ss_plain
            call vblank
            call copy_back
            call fade_in
            call frame_done
            jp ss_moving
ss_plain:
            ld a, 1
            ld (pal_late), a
            call present
ss_moving:
            ld a, (pb_d)            ; a Saxon's: the catapult beside it
            cp 4
            jp nc, ss_wait
            ld hl, A4 - $140C
            ld de, 1
            call st_put
ss_wait:
            ld hl, 64               ; $4DCE(8)
            jp wait_frames
ss_sax_men:  db 17
            dw 3, $4F, $AC, $14, $44, $62
            db 0
ss_norm_men: db 17
            dw 0, $AB, $12F, $0F, 0, $72
            db 0
ss_engines:  db 16
            dw $4D, $8F, $9F, $38, $7A, $8F
            db 16
            dw $FA, $8A, $42, $3D, $FE, $5F
            db 16
            dw 0, $94, $49, $33, 3, $8B
            db 0
ss_his_cat:  db 15
            dw $ED, $69, $19, $0A, $9B, $9D
            db 0
ss_catapult: db 15
            dw $11F, $2A, $10, $31, $9F, $75
            db 0
ss_damage:   db 15
            ds 12
            db 0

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

; picture A's (the slot read if need be) piece listed at HL (six words)
piece:
            push hl
            call pic_slot
            ld (bp_slot), a
            pop hl
            ld de, bp_sx
            ld bc, 12
            ldir
            jp blit_sprite

; ------------------------------------------------------------------ the overlay's own

bt_a:       db 0
bt_d:       db 0
bt_t:       db 0
bt_x:       dw 0
bt_res:     db 0
bt_slot:    db 0
bt_off:     db 0
bt_tac:     db 0
bt_g:       db 0
rec1:       dw 0
rec2:       dw 0
bt_flags:   ds 16
mn_start:   dw 0
mn_men_t:   dw 0
mn_iv:      dw 14
mi_n:       db 0
mn_lit:     db 0
mn_lit_row: db 0
mn_row:     db 0
mn_item:    db 0
mn_down:    db 0
mn_y1:      db 0
rn_ha:      dw 0
rn_hd:      dw 0
ht_sf:      db 0
ht_kf:      db 0
ht_n:       dw 0
ls_n:       dw 0
ls_c:       dw 0
ch_n:       dw 0
ch_f:       db 0
ch_hits:    dw 0
wd_as:      dw 0
wd_ak:      dw 0
wd_gs:      dw 0
wd_gk:      dw 0
fa1:        dw 0
fa2:        dw 0
fa3:        dw 0
pg_type:    db 0
sa_t:       db 0
sa_a:       db 0
ss_castle:  db 0
sw_pic:     db 0
sw_list:    dw 0
