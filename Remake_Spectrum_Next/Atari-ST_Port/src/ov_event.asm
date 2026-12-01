; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_event.asm: an overlay (8K at 2000h, in slot 1 while it runs): the month's
; ten events ($127C8 ... $13144), as DOC.TOS has them (its addresses in the
; comments): each changes the lord's men, gold or lands, shows its scene
; ($1243E) and the ST's page about it.

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp o_event              ; 2000h: event (A: 1-10, B: the lord)
            jp o_lost               ; 2003h: ending_lost ($13C94)
            jp o_won                ; 2006h: ending_won ($13DE0)
            jp o_castle             ; 2009h: castle_scene ($12482(A))
o_castle:
            ld (e_s), a             ; $12482(A): SCASTLE for a Saxon, NCASTLE
            jp sc_castle

; ------------------------------------------------------------------ helpers (as ov_ai's)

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

; ------------------------------------------------------------------ $FD02: a garrison where the army is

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

; $0618: the other lords' armies (but lord A's) at at_t sent home
others_home:
            ld (oh_not), a
            ld a, 1
oh_lord:
            ld (oh_l), a
            call aa_rec
            call wget
            ld a, h
            or a
            jp nz, oh_next
            ld a, (oh_t)
            cp l
            jp nz, oh_next
            ld a, (oh_not)
            ld b, a
            ld a, (oh_l)
            cp b
            call nz, send_home
oh_next:
            ld a, (oh_l)
            inc a
            cp 7
            jp c, oh_lord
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
            ld a, (hl)
            ld (de), a
            inc hl
            inc de
            or a
            jp nz, gs_copy
            ld hl, num_buf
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

; ------------------------------------------------------------------ $10286's ten events

; A: the event (1-10), B: the lord it falls to
o_event:
            ld (e_k), a
            ld a, b
            ld (e_s), a
            ld a, (e_k)
            dec a
            cp 10
            ret nc
            add a, a
            ld e, a
            ld d, 0
            ld hl, ev_table
            add hl, de
            ld a, (hl)
            inc hl
            ld h, (hl)
            ld l, a
            jp (hl)
ev_table:   dw ev_1, ev_2, ev_3, ev_4, ev_5, ev_6, ev_7, ev_8, ev_9, ev_10

; ------------------------------------------------------------------ helpers

; HL = lord e_s's field DE; army A's field DE; garrison A's field DE
s_field:
            ld a, (e_s)
l_field:
            push de
            call lord_rec
            pop de
            add hl, de
            ret
a_field:
            push de
            ld hl, ARMIES
            ld de, 10
            call st_record
            pop de
            add hl, de
            ret
g_field:
            push de
            ld hl, GARRISONS
            ld de, 10
            call st_record
            pop de
            add hl, de
            ret

; HL = army A's record
aa_rec:
            ld hl, ARMIES
            ld de, 10
            jp st_record

; Z if the player is e_s; C if e_s is a Saxon ($5B92: 1-3)
is_player:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (e_s)
            cp b
            ret
is_saxon:
            ld a, (e_s)
            cp 4
            ret

; the scenes ($1243E: the picture shown, then $4D92(2): 60 blanks or the button)
scene:
            cp 12                   ; (SCASTLE: A4 - 140Ch set)
            jp nz, sc_show
            push af
            ld hl, A4 - $140C
            ld de, 1
            call st_put
            pop af
sc_show:
            ld hl, 0
            call show_pic
            ld hl, 60
            jp wait_click
sc_long:                            ; $124CC: SAXLONG for a Saxon, NORMLONG
            call is_saxon
            ld a, PIC_SAXLONG
            jp c, scene
            ld a, PIC_NORMLONG
            jp scene
sc_castle:                          ; $12482: SCASTLE for a Saxon, NCASTLE
            call is_saxon
            ld a, 12
            jp c, scene
            ld a, 11
            jp scene
sc_plot:                            ; $12504: PLOTTERS
            ld a, 31
            jp scene
sc_norm:                            ; $1251A: NORMLONG
            ld a, PIC_NORMLONG
            jp scene

; HL = n's string ($AC34): "%d " (A4 + 22h) and men (A4 + 26h; 1: A4 + 2Ah)
men_str:
            push hl
            ld de, num_buf
            call dec_str
            ld a, ' '
            ld (de), a
            inc de
            pop bc
            ld hl, A4 + $26
            ld a, b
            or a
            jp nz, ms_copy
            ld a, c
            cp 1
            jp nz, ms_copy
            ld hl, A4 + $2A
ms_copy:
            ld a, (hl)
            ld (de), a
            inc hl
            inc de
            or a
            jp nz, ms_copy
            ld hl, num_buf
            ret
; HL = n in decimal (a %d)
num_str:
            ld de, num_buf
            call dec_str
            xor a
            ld (de), a
            ld hl, num_buf
            ret

; fa1 = e_s's name
name_1:
            ld a, (e_s)
            call lord_name
            ld (fa1), hl
            ret

; territory A's owner: lord B (FFh: none)
set_owner:
            call terr_rec
            ld e, b
            ld d, 0
            ld a, b
            cp $FF
            jp nz, st_put
            ld d, a
            jp st_put

; A = the territory the chooser at HL gives, its army's (or, IX field 8,
; its lord's) place left out: that one held by none while it chooses again
choose_not_there:
            ld (cn_fn), hl
            call cn_call
            ld (cn_t), a
            or a
            ret z
            ld a, (cn_t)
            ld b, a
            ld de, (cn_where)
            ld a, (e_s)
            ld hl, ARMIES
            bit 3, e                ; (8: the lord's +8, else the army's +0)
            jp z, cn_army
            call lord_rec
            jp cn_got
cn_army:
            ld de, 10
            call st_record
            ld de, 0
cn_got:
            add hl, de
            call wget
            ld a, h
            or a
            ld a, (cn_t)
            ret nz
            cp l
            ret nz
            ld b, $FF               ; there: held by none, chosen again, given back
            call set_owner
            call cn_call
            push af
            ld a, (e_s)
            ld b, a
            ld a, (cn_t)
            call set_owner
            pop af
            ret
cn_call:
            ld hl, (cn_fn)
            jp (hl)

; $1276C: A = e_s's first territory without a castle (0 none)
first_open:
            ld a, 1
fop_next:
            push af
            call terr_rec
            call wget
            ld a, h
            or a
            jp nz, fop_skip
            ld a, (e_s)
            cp l
            jp nz, fop_skip
            pop af
            push af
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp nz, fop_skip
            pop af
            ret
fop_skip:
            pop af
            inc a
            cp 19
            jp c, fop_next
            xor a
            ret

; $E47A (C set: the least gold) and $E50A(s, 0) (C clear: the most): A = e_s's
; territory but his home with the least / most gold, the first of equals (0 none)
least_gold:
            scf
            jp lg_go
most_gold:
            or a
lg_go:
            ld a, 0
            rla
            ld (lg_least), a
            xor a
            ld (lg_best), a
            ld a, (e_s)
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, l
            ld (lg_home), a
            ld a, 1
lg_next:
            ld (lg_t), a
            call terr_rec
            call wget
            ld a, h
            or a
            jp nz, lg_skip
            ld a, (e_s)
            cp l
            jp nz, lg_skip
            ld a, (lg_home)
            ld b, a
            ld a, (lg_t)
            cp b
            jp z, lg_skip
            ld a, (lg_best)
            or a
            jp z, lg_take
            ld a, (lg_t)            ; this one's gold against the best's
            call lg_gold
            push hl
            ld a, (lg_best)
            call lg_gold
            ex de, hl
            pop hl
            ld a, (lg_least)
            or a
            jp z, lg_more
            call lt_s               ; less: taken
            jp c, lg_take
            jp lg_skip
lg_more:
            ex de, hl               ; more: taken
            call lt_s
            jp nc, lg_skip
lg_take:
            ld a, (lg_t)
            ld (lg_best), a
lg_skip:
            ld a, (lg_t)
            inc a
            cp 19
            jp c, lg_next
            ld a, (lg_best)
            ret
lg_gold:
            call terr_rec
            ld de, 6
            add hl, de
            jp wget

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

; ------------------------------------------------------------------ the events

; $127C8: a third of his army's soldiers desert
ev_1:
            ld a, (e_s)
            ld de, 4
            call a_field
            push hl
            call wget
            ld c, 3
            call divs_c
            ld (e_n), hl
            pop hl
            push hl
            call wget
            ld de, (e_n)            ; (wget loses DE)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (e_n)
            ld a, h
            or l
            ret z
            call sc_long
            call is_player
            jp nz, e1_other
            ld hl, (e_n)
            call num_str
            ld (fa1), hl
            ld hl, A4 + $1176
            jp page
e1_other:
            call name_1
            ld hl, (e_n)
            call men_str
            ld (fa2), hl
            ld hl, A4 + $11D2
            jp page

; $12870: his first territory without a castle (not where his army is) rises:
; the player's lost
ev_2:
            ld hl, first_open
            ld de, 0                ; (the army's place)
            ld (cn_where), de
            call choose_not_there
            ld (e_t), a
            or a
            ret z
            ld a, (e_s)
            call income
            call is_player
            jp nz, e2_other
            ld a, (e_t)
            call terr_name
            ld (fa1), hl
            ld hl, A4 + $11F4
            call page
            ld a, (e_t)
            ld b, 9
            jp terr_taken
e2_other:
            call name_1             ; (D+126C: the territory's name first, then the lord's)
            ld (fa2), hl
            ld a, (e_t)
            call terr_name
            ld (fa1), hl
            ld hl, A4 + $126C
            jp page

; $12AD6: his richest territory (not where he is; his home if none): his
; treasure less its gold (0 at least)
ev_3:
            ld hl, most_gold
            ld de, 8                ; (the lord's place)
            ld (cn_where), de
            call choose_not_there
            or a
            jp nz, e3_t
            ld a, (e_s)
            ld de, 6
            call l_field
            call wget
            ld a, l
e3_t:
            ld (e_t), a
            call terr_rec
            ld de, 6
            add hl, de
            call wget
            ld (e_m), hl
            ld de, $14
            call s_field
            push hl
            call wget
            ld de, (e_m)
            or a
            sbc hl, de
            jp p, e3_put
            ld hl, 0
e3_put:
            ex de, hl
            pop hl
            call st_put
            call is_player
            jp z, e3_plot
            call is_saxon
            jp nc, e3_norman
e3_plot:
            call sc_plot
            call name_1             ; (D+1380, D+13D8: the territory's name first, then the lord's)
            ld (fa2), hl
            ld a, (e_t)
            call terr_name
            ld (fa1), hl
            call is_player
            ld hl, A4 + $1380
            jp z, page
            ld hl, A4 + $13D8
            jp page
e3_norman:
            call sc_long
            ld a, (e_s)             ; (D+1434: the lord's name first, then the territory's)
            call lord_name
            ld (fa1), hl
            ld a, (e_t)
            call terr_name
            ld (fa2), hl
            ld hl, A4 + $1434
            jp page

; $1296C: his poorest territory (not where his army is) goes over: to the
; player if he's a Norman, else to a Norman still at home
ev_4:
            ld hl, least_gold
            ld de, 0
            ld (cn_where), de
            call choose_not_there
            ld (e_t), a
            or a
            ret z
e4_who:
            ld a, (e_s)
            cp 4
            jp c, e4_norman
            ld a, (V_PLAYER + 1)
            jp e4_home
e4_norman:
            ld de, 3
            call random
            ld a, l
            add a, 4
e4_home:
            ld (e_o), a             ; $5C04: his home still his?
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, l
            call terr_rec
            call wget
            ld a, h
            or a
            jp nz, e4_who
            ld a, (e_o)
            cp l
            jp nz, e4_who
            ld a, (e_t)             ; $0618(t, 0): the armies there home
            ld (oh_t), a
            xor a
            call others_home
            ld a, (e_o)
            call income
            ld a, (e_s)
            call income
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (e_o)
            cp b
            jp nz, e4_other
            call name_1
            ld hl, A4 + $12A6
            jp e4_page
e4_other:
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $1306
e4_page:
            push hl                 ; (D+12A6, D+1306: the territory's name first, then the lord's)
            ld hl, (fa1)
            ld (fa2), hl
            ld a, (e_t)
            call terr_name
            ld (fa1), hl
            pop hl
            call page
            ld a, (e_o)
            ld b, a
            ld a, (e_t)
            jp terr_taken

; $12C78: half his income from his treasure
ev_5:
            ld a, (e_s)
            ld de, $12
            call l_field
            call wget
            sra h
            rr l
            ld (e_n), hl
            ld de, $14
            call s_field
            push hl
            call wget
            ld de, (e_n)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            call is_player
            jp nz, e5_other
            call sc_plot
            ld hl, (e_n)
            call gold_str
            ld (fa1), hl
            ld hl, A4 + $1490
            jp page
e5_other:
            call is_saxon
            jp nc, e5_norman
            call sc_plot
            ld hl, A4 + $1502
            jp e5_page
e5_norman:
            call sc_norm
            ld hl, A4 + $155E
e5_page:
            push hl
            call name_1
            ld hl, (e_n)
            call gold_str
            ld (fa2), hl
            pop hl
            jp page

; $12D5A: his catapults lost ($12E06: his army's, else his garrisons')
ev_6:
            ld a, (e_s)
            ld de, 8
            call a_field
            push hl
            call wget
            ld (e_n), hl
            pop de
            ld a, h
            or l
            jp z, e6_garrisons
            ex de, hl
            ld de, 0
            call st_put
            jp e6_lost
e6_garrisons:
            ld a, 1                 ; (each of his territories in turn: the last's count)
e6_next:
            ld (e_t), a
            call terr_rec
            call wget
            ld a, h
            or a
            jp nz, e6_skip
            ld a, (e_s)
            cp l
            jp nz, e6_skip
            ld a, (e_t)
            ld de, 8
            call g_field
            push hl
            call wget
            ld (e_n), hl
            pop hl
            ld de, 0
            call st_put
e6_skip:
            ld a, (e_t)
            inc a
            cp 19
            jp c, e6_next
e6_lost:
            ld hl, (e_n)
            ld a, h
            or l
            ret z
            call is_player
            jp nz, e6_other
            call sc_castle
            ld hl, A4 + $15B0
            jp page
e6_other:
            ld a, (e_s)
            cp 4
            jp c, e6_saxon
            call sc_norm
            call name_1
            ld hl, A4 + $1614
            jp page
e6_saxon:
            call sc_castle
            call name_1
            ld hl, A4 + $166C
            jp page

; $12E9C: a quarter of his home's soldiers lost ($12F72)
ev_7:
            ld a, (e_s)
            ld de, 6
            call l_field
            call wget
            ld a, l
            ld de, 4
            call g_field
            push hl
            call wget
            sra h
            rr l
            sra h
            rr l
            ld (e_n), hl
            pop hl
            push hl
            call wget
            ld de, (e_n)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (e_n)
            ld a, h
            or l
            ret z
            call is_player
            jp nz, e7_other
            call sc_plot
            ld hl, (e_n)
            call men_str
            ld (fa1), hl
            ld hl, A4 + $16B2
            jp page
e7_other:
            ld a, (e_s)
            cp 4
            jp c, e7_saxon
            call sc_long
            ld hl, A4 + $16FA
            jp e7_page
e7_saxon:
            call sc_plot
            ld hl, A4 + $1740
e7_page:
            push hl
            call name_1
            ld hl, (e_n)
            call men_str
            ld (fa2), hl
            pop hl
            jp page

; $12FC0: 20 crowns more
ev_8:
            call is_player
            jp nz, e8_other
            call sc_norm
            call e8_gold
            ld hl, A4 + $1782
            jp page
e8_other:
            ld a, (e_s)
            cp 4
            jp c, e8_saxon
            call sc_castle
            call e8_gold
            call name_1
            ld hl, A4 + $17CC
            jp page
e8_saxon:
            call sc_long
            call e8_gold
            call name_1
            ld hl, A4 + $1804
            jp page
e8_gold:
            ld de, $14
            call s_field
            push hl
            call wget
            ld de, 20
            add hl, de
            ex de, hl
            pop hl
            jp st_put

; $13092: 3 knights more in his army
ev_9:
            ld a, (e_s)
            ld de, 6
            call a_field
            push hl
            call wget
            inc hl
            inc hl
            inc hl
            ex de, hl
            pop hl
            call st_put
            call is_player
            jp nz, e9_other
            call sc_long
            ld hl, A4 + $1844
            jp page
e9_other:
            call is_saxon
            jp nc, e9_norman
            call sc_long
            call name_1
            ld hl, A4 + $189A
            jp page
e9_norman:
            call sc_castle
            call name_1
            ld hl, A4 + $18E0
            jp page

; $13144: some of his army's soldiers go over to another lord's army (a
; Norman's for a Saxon, a Saxon's for a Norman): 1 to half of them less 1
ev_10:
            ld a, (e_s)
            ld de, 4
            call a_field
            call wget
            ld (e_m), hl
            ld a, h
            or l
            ret z
            ld de, 3
            call random
            ld a, l
            inc a
            ld b, a
            call is_saxon
            ld a, b
            jp nc, e10_o
            add a, 3
e10_o:
            ld (e_o), a
            ld hl, (e_m)            ; $5C6C(1, soldiers / 2): 1 + random(soldiers / 2 - 1)
            sra h
            rr l
            dec hl
            ld a, h
            bit 7, a
            jp nz, e10_one
            or l
            jp z, e10_one           ; (a range of 0: taken as 1)
            ex de, hl
            call random
            inc hl
            jp e10_n
e10_one:
            ld hl, 1
e10_n:
            ld (e_n), hl
            ld a, (e_o)             ; his soldiers to the other's
            ld de, 4
            call a_field
            push hl
            call wget
            ld de, (e_n)
            add hl, de
            ex de, hl
            pop hl
            call st_put
            ld a, (e_s)
            ld de, 4
            call a_field
            push hl
            call wget
            ld de, (e_n)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (e_n)
            call men_str
            ld (fa1), hl
            call is_player
            jp nz, e10_o_player
            call sc_plot
            ld a, (e_o)
            call lord_name
            ld (fa2), hl
            ld hl, A4 + $1926
            jp page
e10_o_player:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (e_o)
            cp b
            jp nz, e10_saxon
            call sc_long
            ld a, (e_s)
            call lord_name
            ld (fa2), hl
            ld hl, A4 + $1986
            jp page
e10_saxon:
            call is_saxon
            jp nc, e10_again
            call sc_castle
            ld a, (e_s)
            call lord_name
            ld (fa2), hl
            ld a, (e_o)
            call lord_name
            ld (fa3), hl
            ld hl, A4 + $19B4
            jp page
e10_again:
            call keep_screen        ; (as the ST: the last page's text again)
            ld a, 1
            ld hl, text_buf
            ld de, 0
            call text_page_buf
            call pointer_off
            jp present


; ------------------------------------------------------------------ the endings

; $13C94: the game lost. Tune 6; SCASTLE with SPRITES' three pieces on it,
; shown (300 blanks or the button); tune 6 again, the two pages (type 0);
; 600 blanks or the button
o_lost:
            ld a, 6
            call ym_start
            ld hl, A4 - $140C
            ld de, 1
            call st_put
            ld a, 12
            ld hl, lost_pieces
            call show_with
            ld hl, 300              ; $4D92(10)
            call wait_click
            ld a, 6
            call ym_start
            ld hl, lost_page_1
            call end_page
            ld a, 6
            call ym_start
            ld hl, lost_page_2
            call end_page
            ld hl, 600              ; $4D92(20)
            call wait_click
            ld hl, A4 - $140C
            ld de, 0
            jp st_put
lost_pieces:                        ; SPRITES' (sx, sy) w x h at (dx, dy)
            dw $EC, $11, $46, $23, $C0, $28
            dw $E9, $43, $3D, $22, $8C, $2F
            dw $CA, $22, $14, $12, $C2, $0D
            dw 0
lost_page_1: dw $26A6, $2798, 0
lost_page_2: dw $2802, 0

; $13DE0: the game won. NCASTLE, tune 7, four pages (type 0); CROWNING, 240
; blanks, SPRITES' crown (4, 77h) D4h x 2Ah on it at (36h, 32h); the button
o_won:
            ld a, 11
            ld hl, no_pieces
            call show_with
            ld a, 7
            call ym_start
            ld hl, won_page_1
            call end_page
            ld hl, won_page_2
            call end_page
            ld hl, won_page_3
            call end_page
            ld hl, won_page_4
            call end_page
            ld a, 33
            ld hl, no_pieces
            call show_with
            ld hl, 240              ; $4DCE(30)
            call wait_frames
            ld hl, won_crown
            call pieces
            call present
            call wait_release       ; $4D6A: the button up, then down
            ld hl, $7FFF
            jp wait_click
won_crown:  dw 4, $77, $D4, $2A, $36, $32
no_pieces:  dw 0
won_page_1: dw $28E0, $2918, $2954, $2992, 0
won_page_2: dw $29A0, $29CE, $2A0C, $2A42, $2A82, $2AAA, 0
won_page_3: dw $2AC8, $2B02, $2B3A, $2B74, $2BAE, 0
won_page_4: dw $2BB8, $2BF4, $2C30, 0

; picture A shown as $420E shows it, with SPRITES' pieces listed at HL drawn
; on it first (faded out and in, as the game's pictures are)
show_with:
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
            jp z, sw_plain
            call vblank
            call copy_back
            call fade_in
            jp frame_done
sw_plain:
            ld a, 1
            ld (pal_late), a
            jp present

; SPRITES' pieces listed at HL (sx, sy, w, h, dx, dy; 0 ends) on the back page
pieces:
            ld a, (hl)
            inc hl
            or (hl)
            dec hl
            ret z
            push hl
            ld a, 17                ; (SPRITES)
            call pic_slot
            ld (bp_slot), a
            pop hl
            ld de, bp_sx            ; bp_sx ... bp_dy: six words, one after the other
            ld bc, 12
            ldir
            push hl
            call blit_sprite
            pop hl
            jp pieces

; a page of the strings listed at HL, type 0 ($132E6(0)), over the screen
end_page:
            push hl
            call keep_screen
            pop hl
            xor a
            ld de, 0
            call text_page
            call pointer_off
            jp present

sw_pic:     db 0
sw_list:    dw 0

; ------------------------------------------------------------------ the overlay's own

e_k:        db 0
e_s:        db 0
e_t:        db 0
e_o:        db 0
e_n:        dw 0
e_m:        dw 0
cn_fn:      dw 0
cn_t:       db 0
cn_where:   dw 0
lg_least:   db 0
lg_best:    db 0
lg_home:    db 0
lg_t:       db 0
oh_t:       db 0
oh_not:     db 0
oh_l:       db 0
sh_l:       db 0
sh_home:    dw 0
in_l:       db 0
in_t:       db 0
in_sum:     dw 0
fa1:        dw 0
fa2:        dw 0
fa3:        dw 0
pg_type:    db 0
num_buf:    ds 32
