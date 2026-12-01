; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_ai.asm: an overlay (8K at 2000h, in slot 1 while it runs): the computer's
; lords' turns ($F72C), as DOC.TOS has them (its addresses in the comments):
; the garrison left where the army is ($FD02), then the lord's choice ($FE86):
; muster his home's men and spend his gold ($FB2A, $F78A: soldiers, knights,
; catapults, castles $FA0E, $E180), and his income ($5ACC).
;
; Then his attack ($09EA's search, $FE68, $235A: the battles and sieges), his
; army home ($FAAA), a tournament ($1496E, ov_joust's) or a raid ($D262).

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp o_ai_turn            ; 2000h: ai_turn (A: the side)
            jp o_player_attack      ; 2003h: player_attack (A: the territory) -> A: $235A's result

; ------------------------------------------------------------------ helpers

; HL = the word at HL (high byte first)
wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
            ret

; HL = the side's lord's field DE
lord_field:
            push de
            ld a, (ai_s)
            call lord_rec
            pop de
            add hl, de
            ret

; HL = field DE of the side's army (ARMIES + 10s)
army_field:
            push de
            ld a, (ai_s)
            ld hl, ARMIES
            ld de, 10
            call st_record
            pop de
            add hl, de
            ret

; HL = field DE of the garrison of territory A
garr_field:
            push de
            ld hl, GARRISONS
            ld de, 10
            call st_record
            pop de
            add hl, de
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

; ------------------------------------------------------------------ $F72C: a computer's lord's turn

o_ai_turn:
            ld (ai_s), a
            ld a, (A4 - $132A + 1)  ; (the game going on)
            ld hl, A4 - $132A
            or (hl)
            ret nz
            ld de, 6                ; his home his?
            call lord_field
            call wget
            ld a, l
            call terr_rec
            call wget
            ld a, h
            or a
            ret nz
            ld a, (ai_s)
            cp l
            ret nz
            call garrison_left      ; $FD02
            call choose             ; $FCE6: $FE86, then $5ACC
            ld a, (ai_s)
            jp income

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

; away from home, a fifth of the army's soldiers (half at home) is wanted in the
; garrison where it is; if fewer are there, that many (at least 2, if it has
; them) are left there
garrison_left:
            ld de, 0                ; where the army is
            call army_field
            call wget
            ld (gl_where), hl
            ld de, 4                ; its soldiers / 2 at home, / 5 away
            call army_field
            call wget
            ld (gl_sold), hl
            call gl_home
            ld c, 2
            jp z, gl_div
            ld c, 5
gl_div:
            ld hl, (gl_sold)
            call divs_c
            ld (gl_k), hl
            call gl_home
            ret z
            ld a, (gl_where)        ; (its low byte: the territory)
            ld de, 4
            call garr_field
            call wget
            ld de, (gl_k)
            call lt_s
            ret nc                  ; enough there
            ld hl, (gl_k)           ; k, if more than 2; else 2, or all he has if fewer
            ld de, 3
            push hl
            call lt_s
            pop hl
            jp nc, gl_n
            ld hl, (gl_sold)
            ld de, 3
            push hl
            call lt_s
            pop hl
            jp c, gl_n
            ld hl, 2
gl_n:
            ld (gl_k), hl
            ld de, 4
            call army_field
            push hl
            call wget
            ld de, (gl_k)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld a, (gl_where)
            ld de, 4
            call garr_field
            ld de, (gl_k)
            jp wadd

; Z if the army is at the lord's home
gl_home:
            ld de, 6
            call lord_field
            call wget
            ld de, (gl_where)
            or a
            sbc hl, de
            ret

; ------------------------------------------------------------------ $FE86: the lord's choice

choose:
            xor a
            ld (ch_act), a
            ld (ch_done), a
            call at_home            ; $5BD2
            jp nz, ch_attack
            call last               ; $D738: 4 (mustered) last time?
            cp 4
            jp nz, ch_muster
ch_attack:
            call attack_search      ; $09EA: a territory to take?
            or a
            jp z, ch_none
            ld a, 2                 ; $FE68: there, and the battle
            ld (ch_act), a
            call attack
            ld a, 1
            ld (ch_done), a
            jp ch_muster
ch_none:
            ld a, 9                 ; $FAAA: his army home
            ld (ch_act), a
            call go_home
            ld (ch_done), a
ch_muster:
            call at_home            ; at home, nothing done, not mustered last, and random(4): muster
            jp nz, ch_joust
            ld a, (ch_done)
            or a
            jp nz, ch_joust
            call last
            cp 4
            jp z, ch_joust
            ld de, 4
            call random
            ld a, h
            or l
            jp z, ch_joust
            ld a, 4
            ld (ch_act), a
            call muster             ; $FB2A
            ld (ch_done), a
ch_joust:
            ld a, (ch_done)         ; more than 10 crowns, not a joust last, random(10) < 3: a joust
            or a
            jp nz, ch_norman
            ld de, $14
            call lord_field
            call wget
            ld de, 11
            call lt_s
            jp c, ch_norman
            call last
            cp 1
            jp z, ch_norman
            ld de, 10
            call random
            ld a, h
            or a
            jp nz, ch_norman
            ld a, l
            cp 3
            jp nc, ch_norman
            ld a, 1
            ld (ch_act), a
            ld a, (ai_s)            ; $1496E(s): held or not
            call tournament
            ld (ch_done), a
ch_norman:
            ld a, (ch_done)         ; a Norman ($5BAA: 4-6), not that last: $D262
            or a
            jp nz, ch_rest
            ld a, (ai_s)
            cp 4
            jp c, ch_rest
            cp 7
            jp nc, ch_rest
            call last
            cp 3
            jp z, ch_rest
            ld a, 3                 ; $D262: a raid
            ld (ch_act), a
            call raid
            ld (ch_done), a
ch_rest:
            ld a, (ch_done)         ; nothing: 7
            or a
            jp nz, ch_note
            ld a, 7
            ld (ch_act), a
ch_note:
            ld a, (ai_s)            ; $D752: noted (A4 - 108Ah + 2s)
            call turn_addr
            ld a, (ch_act)
            ld e, a
            ld d, 0
            jp st_put

; $5BD2: Z if the lord is at home (+8 where, +6 home)
at_home:
            ld de, 6
            call lord_field
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            pop de
            or a
            sbc hl, de
            ret

; $D738: A = the lord's last choice (its low byte)
last:
            ld a, (ai_s)
            call turn_addr
            inc hl
            ld a, (hl)
            ret

turn_addr:
            add a, a
            ld e, a
            ld d, 0
            ld hl, A4 - $108A
            add hl, de
            ret

; ------------------------------------------------------------------ $FB2A: muster

; his gold spent ($F78A), then 80% of his home's soldiers and knights and all
; its catapults into his army -> A: what $F78A gave
muster:
            call spend
            ld (mu_r), a
            ld de, 6
            call lord_field
            call wget
            ld a, l
            ld (mu_home), a
            ld de, 4                ; soldiers
            call mu_move
            ld de, 6                ; knights
            call mu_move
            ld a, (mu_home)         ; catapults: all
            ld de, 8
            call garr_field
            push hl
            call wget
            push hl
            ld de, 8
            call army_field
            pop de
            call wadd
            pop hl
            ld de, 0
            call st_put
            ld a, (mu_r)
            ret
; field DE: n = garrison * 80 / 100 to the army
mu_move:
            ld (mu_f), de
            ld a, (mu_home)
            call garr_field
            push hl
            call wget
            ld de, 80
            call mul16
            ld de, 100
            call div16
            ld (mu_n), hl
            ld de, (mu_f)
            call army_field
            ld de, (mu_n)
            call wadd
            pop hl
            push hl
            call wget
            ld de, (mu_n)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            jp st_put

; $F78A: his gold spent -> A 1 (spent), 0 (not: a Norman with too little)
spend:
            ld de, 6
            call lord_field
            call wget
            ld a, l
            ld (spd_home), a
            xor a
            ld (spd_flag), a
            ld de, 8                ; no catapults in the army: one for 15 (or none, if he hasn't 15)
            call army_field
            call wget
            ld de, 1
            call lt_s
            jp nc, spd_more
            call spd_treas
            ld de, 15
            call lt_s
            jp nc, spd_cat
            ld a, (ai_s)            ; ($5B92: a Saxon, 1-3)
            cp 4
            ld a, 1
            ret c
            xor a
            ret
spd_cat:
            ld de, -15
            call spd_add_t
            ld a, (spd_home)
            ld de, 8
            call garr_field
            ld de, 1
            call wadd
            ld a, 1
            ld (spd_flag), a
spd_more:
            ld a, (spd_flag)         ; a Norman with less than 20 (and no catapult bought): no
            or a
            jp nz, spd_spend
            call spd_treas
            ld de, 20
            call lt_s
            jp nc, spd_spend
            ld a, (ai_s)
            cp 4
            jp c, spd_spend
            xor a
            ret
spd_spend:
            ld de, $0A              ; (his +0Ah) * treasure / 10: men (a 16th of them knights)
            call lord_field
            call wget
            push hl
            call spd_treas
            pop de
            call mul16
            ld c, 10
            call divs_c
            ld (spd_n), hl
            ex de, hl
            ld hl, 0
            or a
            sbc hl, de
            ex de, hl
            call spd_add_t
            ld hl, (spd_n)
            ld c, 16
            call divs_c
            ld (spd_k), hl
            ld a, (spd_home)
            ld de, 6
            call garr_field
            ld de, (spd_k)
            call wadd
            ld hl, (spd_n)
            ld de, (spd_k)
            or a
            sbc hl, de
            ex de, hl
            ld a, (spd_home)
            push de
            ld de, 4
            call garr_field
            pop de
            call wadd
spd_cats:
            call spd_treas           ; 35 or more: a catapult for 15, again while random(3) is 0
            ld de, 35
            call lt_s
            jp c, spd_castles
            ld de, -15
            call spd_add_t
            ld a, (spd_home)
            ld de, 8
            call garr_field
            ld de, 1
            call wadd
            ld de, 3
            call random
            ld a, h
            or l
            jp z, spd_cats
spd_castles:
            call spd_treas           ; 20 or more, and a territory of his without one ($FA0E): a castle ($E180)
            ld de, 20
            call lt_s
            jp c, spd_done
            call castle_site
            or a
            jp z, spd_done
            call castle_build
            jp spd_castles
spd_done:
            ld a, 1
            ret

spd_treas:
            ld de, $14
            call lord_field
            jp wget
spd_add_t:
            push de
            ld de, $14
            call lord_field
            pop de
            jp wadd

; $FA0E: A = his territory without a castle with the most gold (the first of
; them if none has more), counting territory 0 as DOC.TOS does; 0 none
castle_site:
            xor a
            ld (cs_best), a
            ld (cs_t), a
cs_terr:
            ld a, (cs_t)
            call terr_rec
            push hl
            call wget
            ld a, h
            or a
            jp nz, cs_next
            ld a, (ai_s)
            cp l
            jp nz, cs_next
            pop hl
            push hl
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp nz, cs_next
            ld a, (cs_best)
            or a
            jp z, cs_take
            pop hl
            push hl
            ld de, 6
            add hl, de
            call wget
            push hl
            ld a, (cs_best)
            call terr_rec
            ld de, 6
            add hl, de
            call wget
            ex de, hl
            pop hl
            ex de, hl               ; best's gold < this one's?
            call lt_s
            jp nc, cs_next
cs_take:
            ld a, (cs_t)
            ld (cs_best), a
cs_next:
            pop hl
            ld a, (cs_t)
            inc a
            ld (cs_t), a
            cp 19
            jp c, cs_terr
            ld a, (cs_best)
            ret

; $E180: territory A's castle: its gold 2 more, its garrison 10 more soldiers,
; his treasure 20 less; drawn on the map ($F4F6), then 80 blanks
castle_build:
            ld (cb_t), a
            call terr_rec
            push hl
            inc hl
            inc hl
            ld de, 1
            call st_put             ; +2: the castle
            inc hl
            inc hl
            ld de, 2
            call wadd               ; +6: the gold
            pop hl
            ld a, (cb_t)
            ld de, 4
            call garr_field
            ld de, 10
            call wadd
            ld de, 1
            ld hl, A4 - $115C
            call st_put
            ld de, -20
            call spd_add_t
            ld a, (cb_t)
            call terr_redraw
            ld a, $0B               ; $10512(0Bh): its sound
            call snd_play
            ld hl, 80
            jp wait_frames

; ------------------------------------------------------------------ signed records

; HL = lord A's record (A FFh: -1, the one before the first)
lord_any:
            cp $FF
            jp nz, lord_rec
            ld hl, LORDS - 40
            ret
; HL = army A's record (ARMIES + 10A, A FFh: -1)
army_any:
            cp $FF
            jp nz, aa_rec
            ld hl, ARMIES - 10
            ret
aa_rec:
            ld hl, ARMIES
            ld de, 10
            jp st_record

; HL = the strength of the army or garrison at HL ($07F0): soldiers + 4 * knights
strength:
            ld de, 4
            add hl, de
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            add hl, hl
            add hl, hl
            pop de
            add hl, de
            ret

; HL = lord ai_s's hate for lord A ($5404: HATE + 14s + 2A)
hate_of:
            push af
            ld a, (ai_s)
            ld hl, HATE
            ld de, 14
            call st_record
            pop af
            add a, a
            ld e, a
            ld d, 0
            bit 7, a
            jp z, ho_pos
            dec d
ho_pos:
            add hl, de
            jp wget

; ------------------------------------------------------------------ $09EA: a territory to take

; A = 1 and at_t the territory, if one scores (its search: $0AA0 from where his
; army is, through his own territories, 4 steps at most)
attack_search:
            ld a, (ai_s)
            call aa_rec
            call strength
            ld a, h
            or l
            ret z
            ld hl, A4 - $136        ; $075E: none visited
            ld b, 19 * 2
as_clear:
            ld (hl), 0
            inc hl
            djnz as_clear
            ld hl, as_local         ; the path: where he is, then 0s
            ld b, 10
as_zero:
            ld (hl), 0
            inc hl
            djnz as_zero
            ld de, 8
            call lord_field
            call wget
            ld a, h
            ld (as_local), a        ; (its words high byte first, as the ST's)
            ld a, l
            ld (as_local + 1), a
            ld (aa_t), a
            ld de, 0
            ld hl, A4 - $138
            call st_put
            call st_put             ; (A4 - 136h... no: -13Ah next)
            ld hl, A4 - $13A
            call st_put
            xor a
            ld (aa_d), a
            ld hl, as_local
            ld (aa_p), hl
            call search
            ld hl, A4 - $138
            call wget
            ld a, h
            bit 7, a
            jp nz, as_none
            or l
            jp z, as_none
            ld a, l
            ld (at_t), a
            ld a, 1
            ret
as_none:
            xor a
            ret

; $0AA0(aa_t, aa_d, aa_p): the territories next to aa_t
search:
            ld a, (aa_d)
            cp 4
            ret nc
            ld l, a                 ; its own path: buf[depth], from *aa_p
            ld h, 0
            add hl, hl
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, de              ; 10 a depth
            ld de, as_buf
            add hl, de
            ld (aa_mine), hl
            ex de, hl
            ld hl, (aa_p)
            ld bc, 10
            ldir
            ld a, (aa_t)            ; visited
            call visit
            xor a
sr_next:
            ld (aa_i), a
            ld a, (aa_t)            ; neighbour i: TERRS + 46t + 1Ch + 2i
            call terr_rec
            ld de, $1C
            add hl, de
            ld a, (aa_i)
            add a, a
            ld e, a
            ld d, 0
            add hl, de
            call wget
            ld a, h
            or l
            ret z
            ld a, l
            ld (aa_n), a
            call visited
            jp nz, sr_skip
            ld a, (aa_n)
            call terr_rec
            call wget
            ld a, h
            or a
            jp nz, sr_other
            ld a, (ai_s)
            cp l
            jp z, sr_own
sr_other:
            ld a, (aa_n)            ; another's (or none's): scored ($0BA4)
            call visit
            call score_it
            jp sr_skip
sr_own:
            ld hl, (aa_mine)        ; his: on through it
            ld a, (aa_d)
            inc a
            add a, a
            ld e, a
            ld d, 0
            add hl, de
            ld (hl), 0
            inc hl
            ld a, (aa_n)
            ld (hl), a
            ld hl, (aa_t)           ; (aa_t, aa_d; aa_i, aa_n; aa_mine) kept
            push hl
            ld hl, (aa_i)
            push hl
            ld hl, (aa_mine)
            push hl
            ld (aa_p), hl
            ld a, (aa_n)
            ld (aa_t), a
            ld a, (aa_d)
            inc a
            ld (aa_d), a
            call search
            pop hl
            ld (aa_mine), hl
            pop hl
            ld (aa_i), hl
            pop hl
            ld (aa_t), hl
sr_skip:
            ld a, (aa_i)
            inc a
            cp 7
            jp c, sr_next
            ret

; visited[A] = 1 / NZ if visited[A]
visit:
            call vis_addr
            ld (hl), 0
            inc hl
            ld (hl), 1
            ret
visited:
            call vis_addr
            ld a, (hl)
            inc hl
            or (hl)
            ret
vis_addr:
            add a, a
            ld e, a
            ld d, 0
            ld hl, A4 - $136
            add hl, de
            ret

; $0BA4: aa_n's score ($0812); the best kept (A4 - 13Ah, its territory at -138h, its path at -144h)
score_it:
            call score
            ld (sc_v), hl
            ld de, $FFFF
            or a
            sbc hl, de
            ret z
            ld hl, A4 - $13A
            call wget
            ex de, hl
            ld hl, (sc_v)
            ex de, hl               ; best < score?
            call lt_s
            ret nc
            ld de, (sc_v)
            ld hl, A4 - $13A
            call st_put
            ld a, (aa_n)
            ld e, a
            ld d, 0
            ld hl, A4 - $138
            call st_put
            ld hl, (aa_mine)
            ld de, A4 - $144
            ld bc, 10
            ldir
            ret

; $0812: HL = the score of taking aa_n from where the search is (-1: no)
score:
            ld a, (aa_n)
            or a
            jp z, sc_no
            call terr_rec
            call wget
            ld a, l
            ld (sc_owner), a
            ld a, (ai_s)
            call aa_rec
            call strength
            ld (sc_mine), hl
            ld a, (aa_n)
            ld hl, GARRISONS
            ld de, 10
            call st_record
            call strength
            ld (sc_def), hl
            ld a, (sc_owner)        ; his army there too
            call army_any
            push hl
            call wget
            ld a, (aa_n)
            cp l
            pop hl
            jp nz, sc_alone
            ld a, h                 ; (the high byte: 0)
            call strength
            ld de, (sc_def)
            add hl, de
            ld (sc_def), hl
sc_alone:
            ld a, (sc_owner)
            ld b, a
            ld a, (ai_s)
            cp b
            jp z, sc_no
            ld a, b
            cp $FF
            jp z, sc_none
            call hate_of            ; he must hate him
            ld (sc_hate), hl
            ld de, 1
            call lt_s
            jp c, sc_no
            ld a, (aa_n)            ; a castle: catapults needed
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp z, sc_open
            ld de, 8
            call army_field
            call wget
            ld a, h
            or l
            jp z, sc_no
            ld hl, (sc_def)         ; mine - 2 def + hate (+ mine / 2 if it's his home)
            add hl, hl
            ex de, hl
            ld hl, (sc_mine)
            or a
            sbc hl, de
            ld de, (sc_hate)
            add hl, de
            ld (sc_v), hl
            ld a, (sc_owner)
            call lord_any
            ld de, 6
            add hl, de
            call wget
            ld a, (aa_n)
            cp l
            jp nz, sc_v_ret
            ld hl, (sc_mine)
            ld c, 2
            call divs_c
            ld de, (sc_v)
            add hl, de
            ret
sc_v_ret:
            ld hl, (sc_v)
            ret
sc_open:
            ld hl, (sc_hate)        ; hate + mine - def
            ld de, (sc_mine)
            add hl, de
            ld de, (sc_def)
            or a
            sbc hl, de
            ret
sc_none:
            ld de, 4                ; none's: more soldiers than its vassals: 1000 - depth
            call army_field
            call wget
            push hl
            ld a, (aa_n)
            call terr_rec
            ld de, 4
            add hl, de
            call wget
            ex de, hl
            pop hl
            ex de, hl               ; vassals < soldiers?
            call lt_s
            jp nc, sc_no
            ld a, (aa_d)
            ld e, a
            ld d, 0
            ld hl, 1000
            or a
            sbc hl, de
            ret
sc_no:
            ld hl, $FFFF
            ret

; ------------------------------------------------------------------ $FE68, $235A: the attack

; his army to at_t ($0564), then the battle for it ($235A)
attack:
            ld de, 8                ; $0564: he and his army there (the army's last place kept, +2)
            call lord_field
            ld a, (at_t)
            ld e, a
            ld d, 0
            call st_put
            ld de, 0
            call army_field
            push hl
            call wget
            ex de, hl
            pop hl
            push hl
            inc hl
            inc hl
            call st_put
            pop hl
            ld a, (at_t)
            ld e, a
            ld d, 0
            call st_put
; $235A from its start (the army already there): the defender, the hate, the battle
attack_at:
            ld hl, 0                ; (Robin's men: none)
            ld (rb_n), hl
            ld a, (at_t)            ; the defender: its owner
            call terr_rec
            call wget
            ld a, l
            ld (bt_d), a
            ld b, a
            ld a, 1
            ld (bt_res), a
            ld a, (ai_s)
            cp b
            ret z                   ; (his own: 1)
            ld a, $FF
            ld (bt_res), a
            ld a, b
            cp $FF
            call z, take_open       ; $295E
            ld a, (V_PLAYER + 1)    ; the player attacking a Saxon (or no one: -1 < 4, as the
            ld b, a                 ; ST's $5B92 has it): each Saxon lord but him hates him
            ld a, (ai_s)            ; 5 more (a castle) or 3 ($54D8)
            cp b
            jp nz, at_hate
            ld a, (bt_d)
            cp 4
            jp c, at_saxons
            cp $FF
            jp nz, at_hate
at_saxons:
            ld a, (at_t)
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            ld a, 3
            jp z, at_sx_n
            ld a, 5
at_sx_n:
            ld (at_sx_c), a
            ld a, 1
at_sx:
            ld (at_sx_i), a
            ld b, a
            ld a, (V_PLAYER + 1)
            cp b
            jp z, at_sx_next
            ld a, (at_sx_c)
            ld c, a
            ld a, (ai_s)
            call hate_more
at_sx_next:
            ld a, (at_sx_i)
            inc a
            cp 4
            jp c, at_sx
            jp at_hated
at_hate:
            ld a, (bt_d)            ; $54D8: the defender hates him 2 more
            ld b, a
            ld a, (ai_s)
            ld c, 2
            call hate_more
at_hated:
            ld a, (bt_res)
            cp $FF
            jp nz, bt_after
            ld hl, 0                ; (the wall: none)
            ld (fb_x), hl
            call robin_joins        ; $25E0
            ld a, (at_t)            ; a castle: a siege first ($113C8 -> $120D0)
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp z, bt_field
            call siege
            or a
            jp nz, bt_res_a         ; (6: no catapults against the player)
            ld hl, A4 - $140C
            ld de, 0
            call st_put
bt_field:
            ld a, (V_PLAYER + 1)    ; the player attacking, or his own army or home: his
            ld b, a                 ; battle ($16EE)
            ld a, (ai_s)
            cp b
            jp z, bt_field_pl
            call involved
            jp z, bt_field_ai
bt_field_pl:
            ld a, (ai_s)
            ld (pb_a), a
            ld a, (bt_d)
            ld (pb_d), a
            ld a, (at_t)
            ld (pb_t), a
            ld hl, (fb_x)
            ld (pb_x), hl
            call battle
            jp bt_res_a
bt_field_ai:
            call field_battle       ; $1C76
bt_res_a:
            ld (bt_res), a
bt_after:
            call aftermath          ; $2846
            call messages           ; $2CB0
            ld hl, (rb_n)           ; Robin's men gone again: half of them from the player's
            ld a, h                 ; army (5 soldiers left at least)
            or l
            ret z
            srl h
            rr l
            ex de, hl
            ld a, (V_PLAYER + 1)
            call aa_rec
            ld bc, 4
            add hl, bc
            push hl
            call wget
            or a
            sbc hl, de
            ld de, 5
            call lt_s
            jp nc, rl_put
            ld hl, 5
rl_put:
            ex de, hl
            pop hl
            jp st_put

; $235A for the player (Seek Conquest's $220E, his army already there: $0564):
; A = the territory -> A: 1 his own, 2 taken, 3 his army gone, ... (bt_res)
o_player_attack:
            ld (at_t), a
            ld a, (V_PLAYER + 1)
            ld (ai_s), a
            call attack_at
            ld a, (bt_res)
            ret

; $25E0: the player attacking with Robin's help (A4 - 1CAh, $D534): Robin's men
; ($D630: the defenders' soldiers there and half again, less the player's
; soldiers, 2-50) join his army, with D+1C72's page (rb_n: how many)
robin_joins:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (ai_s)
            cp b
            ret nz
            ld hl, (A4 - $1CA)
            ld a, h
            or l
            ret z
            ld a, (at_t)            ; the garrison's soldiers
            ld hl, GARRISONS + 4
            ld de, 10
            call st_record
            call wget
            ld (rb_n), hl
            ld a, (bt_d)            ; and the defender's army's, if it is there
            call aa_rec
            push hl
            call wget
            ld a, (at_t)
            cp l
            pop hl
            jp nz, rj_half
            ld de, 4
            add hl, de
            call wget
            ld de, (rb_n)
            add hl, de
            ld (rb_n), hl
rj_half:
            ld hl, (rb_n)           ; n + n / 2 - the player's soldiers
            ld c, 2
            call divs_c
            ld de, (rb_n)
            add hl, de
            push hl
            ld a, (V_PLAYER + 1)
            call aa_rec
            ld de, 4
            add hl, de
            call wget
            ex de, hl
            pop hl
            or a
            sbc hl, de
            ex de, hl               ; (2 to 50)
            ld hl, 50
            call lt_s
            jp nc, rj_lo
            ld de, 50
rj_lo:
            ex de, hl
            ld de, 2
            call lt_s
            jp nc, rj_n
            ld hl, 2
rj_n:
            ld (rb_n), hl
            call men_str            ; ($AC34)
            ld (fa1), hl
            ld hl, A4 + $1C72
            call page
            ld a, (V_PLAYER + 1)    ; the player's army's soldiers + n
            call aa_rec
            ld de, 4
            add hl, de
            push hl
            call wget
            ld de, (rb_n)
            add hl, de
            ex de, hl
            pop hl
            jp st_put

; HL = n's string ($AC34): "%d " and the men (A4 + 26h; 1: A4 + 2Ah)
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
            jp nz, mn_copy
            ld a, c
            cp 1
            jp nz, mn_copy
            ld hl, A4 + $2A
mn_copy:
            ld a, (hl)
            ld (de), a
            inc hl
            inc de
            or a
            jp nz, mn_copy
            ld hl, num_buf
            ret

; NZ if the defender is the player and at_t is his home or where his army is
involved:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (bt_d)
            cp b
            jp nz, iv_no
            ld a, b
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, (at_t)
            cp l
            jp z, iv_yes
            ld a, (V_PLAYER + 1)
            call aa_rec
            call wget
            ld a, (at_t)
            cp l
            jp z, iv_yes
iv_no:
            xor a
            ret
iv_yes:
            or 1
            ret

; $54D8: lord B hates lord A C more (both 1-6, not the same; -10 to 10)
hate_more:
            ld d, a
            ld a, b
            cp 1
            ret c
            cp 7
            ret nc
            ld a, d
            cp 1
            ret c
            cp 7
            ret nc
            cp b
            ret z
            push bc
            push de
            ld a, b
            ld hl, HATE
            ld de, 14
            call st_record
            pop de
            ld a, d
            add a, a
            ld e, a
            ld d, 0
            add hl, de
            pop bc
            push hl
            call wget
            ld e, c
            ld d, 0
            add hl, de
            ld de, -10
            push hl
            call lt_s
            pop hl
            jp nc, hm_lo
            ld hl, -10
hm_lo:
            ld de, 11
            push hl
            call lt_s
            pop hl
            jp c, hm_hi
            ld hl, 10
hm_hi:
            ex de, hl
            pop hl
            jp st_put

; $295E: none's territory: random(its vassals) of his men lost; all gone: 3; else
; its garrison the vassals left, 2
take_open:
            ld a, (at_t)
            call terr_rec
            ld de, 4
            add hl, de
            call wget
            ld (to_v), hl
            ex de, hl
            call random
            ld (to_r), hl
            ld a, (ai_s)
            call aa_rec
            ld de, (to_r)
            call losses             ; $21B6
            ld a, (ai_s)
            call aa_rec
            call gone               ; $0534
            jp z, to_held
            call to_player          ; (the player's army gone: D+1CA6)
            ld hl, A4 + $1CA6
            call z, page
            ld a, 3
            jp to_res
to_held:
            ld a, (at_t)
            ld hl, GARRISONS + 4
            ld de, 10
            call st_record
            push hl
            ld hl, (to_v)
            ld de, (to_r)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (to_r)           ; the player's: his losses (D+1CDC), if any
            ld a, h
            or l
            jp z, to_taken
            call to_player
            jp nz, to_taken
            ld hl, (to_r)
            call men_str
            ld (fa1), hl
            ld hl, A4 + $1CDC
            call page
to_taken:
            ld a, 2
to_res:
            ld (bt_res), a
            ret
; Z if the attacker is the player
to_player:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (ai_s)
            cp b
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

; ------------------------------------------------------------------ $1C76: a battle, worked out

; rounds ($1E40, the first tactic) until one side is gone or he withdraws -> A:
; 7 both gone, 4 the garrison, 5 his army, 6 he withdraws ($1DAE)
field_battle:
            ld a, (bt_d)            ; the defender's army there joins the garrison
            call army_any
            push hl
            call wget
            ld a, (at_t)
            cp l
            ld a, h
            pop hl
            jp nz, fb_round
            or a
            jp nz, fb_round
            push hl
            call fb_garr
            ex de, hl
            pop hl
            call merge
fb_round:
            ld a, (ai_s)            ; the hits: his army's, the garrison's ($1FC0(1): 1 in 20 soldiers, 1 in 8 knights)
            call aa_rec
            call hits
            ld (fb_ha), hl
            call fb_garr
            call hits
            ld (fb_hd), hl
            ld a, (ai_s)            ; each more by its lord's leadership / 11 ($214C)
            call lord_any
            ld de, $0E
            add hl, de
            call wget
            ld de, (fb_ha)
            call mul16
            ld c, 11
            call divs_c
            ld de, (fb_ha)
            add hl, de
            call at_least_1
            ld (fb_ha), hl
            ld a, (bt_d)
            call lord_any
            ld de, $0E
            add hl, de
            call wget
            ld de, (fb_hd)
            call mul16
            ld c, 11
            call divs_c
            ld de, (fb_hd)
            add hl, de
            call at_least_1
            ld (fb_hd), hl
            ld hl, (fb_ha)          ; $216E: less (his * the wall + 50) / 100, all at most
            ld de, (fb_x)
            call mul16
            ld de, 50
            add hl, de
            ld c, 100
            call divs_c
            ex de, hl
            ld hl, (fb_ha)
            push hl
            call lt_s               ; (his < the share: all)
            pop hl
            jp c, fb_all
            ld de, (fb_ha)          ; (DE lost by lt_s: again)
            push de
            ld hl, (fb_ha)
            ld de, (fb_x)
            call mul16
            ld de, 50
            add hl, de
            ld c, 100
            call divs_c
            ex de, hl
            pop hl
            or a
            sbc hl, de
            jp fb_share
fb_all:
            ld hl, 0
fb_share:
            ld (fb_ha), hl
            call fb_garr            ; the losses ($21B6)
            ld de, (fb_ha)
            call losses
            ld a, (ai_s)
            call aa_rec
            ld de, (fb_hd)
            call losses
            call fb_garr
            call gone
            ld (fb_g), a
            ld a, (ai_s)
            call aa_rec
            call gone
            ld b, a
            ld a, (fb_g)
            and b
            ld a, 7
            ret nz
            ld a, (fb_g)
            or a
            ld a, 4
            ret nz
            ld a, b
            or a
            ld a, 5
            ret nz
            call withdraws          ; $1DAE
            ld a, 6
            ret nz
            jp fb_round
fb_garr:
            ld a, (at_t)
            ld hl, GARRISONS
            ld de, 10
            jp st_record
at_least_1:
            ld a, h
            bit 7, a
            jp nz, al_one
            or l
            ret nz
al_one:
            ld hl, 1
            ret

; HL = the hits of the army or garrison at HL ($1FC0(1)): $210C(soldiers, 20) + $210C(knights, 8)
hits:
            ld de, 4
            add hl, de
            push hl
            call wget
            ld c, 20
            call chances
            ld (hi_n), hl
            pop hl
            inc hl
            inc hl
            call wget
            ld c, 8
            call chances
            ld de, (hi_n)
            add hl, de
            ret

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

; $1DAE: NZ if his army withdraws from the garrison: no soldiers and fewer
; knights than its men, or fewer men than half its, or soldiers / 2 + knights
; fewer than its knights
withdraws:
            ld a, (ai_s)
            call aa_rec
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
            call fb_garr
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

; ------------------------------------------------------------------ $2846: after the battle

aftermath:
            ld a, (bt_res)
            cp 2
            jp nz, af_3
            ld a, (at_t)            ; taken
            ld b, a
            ld a, (ai_s)
            ld c, a
            ld a, b
            ld b, c
            call terr_taken
            jp af_income
af_3:
            cp 3
            jp nz, af_4
            call back               ; $0666: all gone: back where he came from
            jp af_income
af_4:
            cp 4
            jp nz, af_6
            call won                ; $2AF6
            jp af_income
af_6:
            cp 6
            jp nz, af_5
            call back               ; $2A50
            call join
            jp af_income
af_5:
            cp 5
            jp nz, af_7
            call no_catapults       ; $2A70: his army gone
            ld a, (ai_s)
            call send_home
            call join
            jp af_income
af_7:
            cp 7
            jp nz, af_income
            call no_catapults       ; $2AA0: both gone
            call fb_garr
            ld de, 8
            add hl, de
            ld de, 0
            call st_put
            xor a
            call others_home
            ld a, (at_t)
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp nz, af_income
            ld a, (at_t)
            ld b, 9
            call terr_taken
af_income:
            ld a, (ai_s)            ; both lords' incomes ($5ACC)
            call income
            ld a, (bt_d)
            cp $FF
            ret z
            jp income

; $0666: his army back where it was (+2), and he with it
back:
            ld de, 0
            call army_field
            push hl
            inc hl
            inc hl
            call wget
            ex de, hl
            pop hl
            push de
            call st_put
            pop de
            push de
            ld de, 8
            call lord_field
            pop de
            jp st_put

no_catapults:
            ld de, 8
            call army_field
            ld de, 0
            jp st_put

; $06AE: the defender's army there: the garrison's men join it
join:
            ld a, (bt_d)
            call army_any
            push hl
            call wget
            ld a, (at_t)
            cp l
            ld a, h
            pop hl
            ret nz
            or a
            ret nz
            push hl                 ; (the garrison's men into his army, as $06FC(garrison, army))
            call fb_garr
            pop de
            jp merge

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
            ld a, (at_t)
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

; $2AF6: the garrison gone. His home: his army gone too, his lands the
; winner's (a page says so: D+1DAC; none if they're the player's; D+1D0A if
; the player won it, holding land without a castle); else the other armies
; there home, and it taken
won:
            ld a, (bt_d)
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, (at_t)
            cp l
            jp nz, wn_other
            ld a, (bt_d)            ; his home: his army gone
            call aa_rec
            ld de, $FFFF
            call st_put
            ld de, 0
            inc hl
            inc hl
            call st_put
            call st_put
            call st_put
            ld a, (V_PLAYER + 1)    ; the player's home: no page (the game's over then)
            ld b, a
            ld a, (bt_d)
            cp b
            jp z, wn_all
            ld a, (ai_s)            ; the player the winner, with land without a castle
            cp b                    ; ($15164): A4 - 1164h set, every lord hates him
            jp nz, wn_page          ; the more ($54D8(l, player, 1)), D+1D0A (the
            call no_castle          ; loser's name), type 0
            jp z, wn_page
            ld hl, A4 - $1164
            ld de, 1
            call st_put
            ld a, 1
wn_hate:
            ld (wn_t), a
            ld b, a
            ld a, (V_PLAYER + 1)
            ld c, 1
            call hate_more          ; (none for himself)
            ld a, (wn_t)
            inc a
            cp 7
            jp c, wn_hate
            ld a, (bt_d)
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $1D0A
            xor a
            call page_type
            jp wn_all
wn_page:
            ld a, (bt_d)            ; the page: the loser's name, the winner's
            call lord_name
            ld (fa1), hl
            ld a, (ai_s)
            call lord_name
            ld (fa2), hl
            ld hl, A4 + $1DAC
            call page
wn_all:
            ld a, 1                 ; $5B48: his lands the winner's
wn_lands:
            ld (wn_t), a
            call terr_rec
            push hl
            call wget
            ld a, (bt_d)
            cp l
            pop hl
            jp nz, wn_next
            ld a, (ai_s)
            ld e, a
            ld d, 0
            call st_put
wn_next:
            ld a, (wn_t)
            inc a
            cp 19
            jp c, wn_lands
            jp wn_take
; $15164(player): NZ if he holds a territory without a castle (+2: 0)
no_castle:
            ld a, 1
nc_loop:
            ld (wn_n), a
            call terr_rec
            push hl
            call wget
            ld a, h
            or a
            pop hl
            jp nz, nc_next
            ld a, (V_PLAYER + 1)
            cp l
            jp nz, nc_next
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp z, nc_yes
nc_next:
            ld a, (wn_n)
            inc a
            cp 19
            jp c, nc_loop
            xor a
            ret
nc_yes:
            or 1
            ret
wn_other:
            ld a, (bt_d)            ; his army there: the garrison's catapults gone
            call lord_rec
            ld de, 8
            add hl, de
            call wget
            ld a, (at_t)
            cp l
            jp nz, wn_others
            call fb_garr
            ld de, 8
            add hl, de
            ld de, 0
            call st_put
wn_others:
            ld a, (ai_s)
            call others_home
wn_take:
            ld a, (ai_s)
            ld b, a
            ld a, (at_t)
            jp terr_taken

; $2CB0: the pages: he withdraws from the player (6); both gone (7)
messages:
            ld a, (bt_res)
            cp 6
            jp nz, ms_7
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (bt_d)
            cp b
            ret nz
            ld a, (ai_s)
            call lord_name
            ld (fa1), hl
            ld de, 8
            call lord_field
            call wget
            ld a, l
            call terr_name
            ld (fa2), hl
            ld hl, A4 + $1DD0
            jp page
ms_7:
            cp 7
            ret nz
            ld a, (ai_s)
            call lord_name
            ld (fa1), hl
            ld a, (bt_d)
            call lord_name
            ld (fa2), hl
            ld a, (at_t)
            call terr_name
            ld (fa3), hl
            ld hl, A4 + $1DEC
            jp page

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

; ------------------------------------------------------------------ $120D0: the siege, the computer's

; the castle at at_t besieged by ai_s: the defender's army in (if there, or
; next to his home castle: $11004), then the catapults ($1147C: 8 stones, 3
; fires, 1 plague) until one is left or the wall (100) is down; fb_x = the
; wall left (10 at least). A = 6 if he has no catapults against the player
siege:
            ld de, 8
            call army_field
            call wget
            ld a, h
            or l
            jp nz, sg_go
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (bt_d)
            cp b
            ld a, 6
            ret z
sg_go:
            call defend             ; $11004
            ld a, (V_PLAYER + 1)    ; the player's own: $119D2 (ov_siege)
            ld b, a
            ld a, (ai_s)
            cp b
            jp nz, sg_computer
            ld (pb_a), a
            ld a, (bt_d)
            ld (pb_d), a
            ld a, (at_t)
            ld (pb_t), a
            call player_siege
            ld hl, (pb_x)
            ld (fb_x), hl
            xor a
            ret
sg_computer:
            ld a, 8                 ; $1147C
            ld (sg_ammo + 1), a
            ld a, 3
            ld (sg_ammo + 2), a
            ld a, 1
            ld (sg_ammo + 3), a
            ld hl, 100
            ld (fb_x), hl
sg_loop:
            call sg_left            ; $11496: more than 1 left, and the wall up
            jp z, sg_end
            ld hl, (fb_x)
            ld a, h
            bit 7, a
            jp nz, sg_end
            or l
            jp z, sg_end
sg_pick:
            ld de, 3                ; $122B2: a catapult's load, one there is
            call random
            ld a, l
            inc a
            ld (sg_w), a
            ld e, a
            ld d, 0
            ld hl, sg_ammo
            add hl, de
            ld a, (hl)
            or a
            jp z, sg_pick
            dec (hl)
            ld de, 3                ; $1222E: the shot
            call random
            ld a, (sg_w)
            cp 1
            jp nz, sg_fire
            ld a, h                 ; a stone: random(3) not 0 hits the wall
            or l
            jp z, sg_loop
            ld hl, (fb_x)           ; $117F0: the wall 10 less, 10 below 50
            ld de, 50
            push hl
            call lt_s
            pop hl
            jp c, sg_ten
            ld de, -10
            add hl, de
            jp sg_wall
sg_ten:
            ld hl, 10
sg_wall:
            ld (fb_x), hl
            jp sg_loop
sg_fire:
            ld a, h                 ; fire or plague: random(3) 0 lands
            or l
            jp nz, sg_loop
            ld a, (sg_w)
            cp 2
            jp nz, sg_plague
            ld bc, 8 * 256 + 12     ; $11880: fire kills soldiers * (8-11 + 1) / 100 + 1
            call rand_range
            inc hl
            push hl
            call sg_soldiers
            pop de
            call mul16
            ld c, 100
            call divs_c
            inc hl
            jp sg_kill
sg_plague:
            call sg_left            ; $1192A: plague kills (loads left) * (soldiers / 12-23)
            ld (sg_n), hl
            ld bc, 12 * 256 + 24
            call rand_range
            push hl
            call sg_soldiers
            pop bc
            call divs_c
            ld de, (sg_n)
            call mul16
sg_kill:
            push hl                 ; (the men lost: sg_soldiers loses DE)
            call sg_soldiers
            pop de
            or a
            sbc hl, de
            bit 7, h
            jp z, sg_put
            ld hl, 0
sg_put:
            ex de, hl
            push de
            ld a, (at_t)
            ld de, 4
            call garr_field
            pop de
            call st_put
            jp sg_loop
sg_end:
            ld a, (V_PLAYER + 1)    ; the player's home or his army's place: $11E4C, then 300 blanks
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, (at_t)
            cp l
            jp z, sg_scene
            ld a, (V_PLAYER + 1)
            call aa_rec
            call wget
            ld a, h
            or a
            jp nz, sg_done
            ld a, (at_t)
            cp l
            jp nz, sg_done
sg_scene:
            ld a, (ai_s)
            ld (pb_a), a
            ld a, (bt_d)
            ld (pb_d), a
            ld hl, (fb_x)
            ld (pb_x), hl
            call siege_scene
            ld hl, 300              ; $4D92(10)
            call wait_click
sg_done:
            xor a
            ret
; HL = the garrison's soldiers
sg_soldiers:
            ld a, (at_t)
            ld de, 4
            call garr_field
            jp wget
; HL = the loads left, 0 if 1 or none (Z then)
sg_left:
            ld a, (sg_ammo + 1)
            ld hl, sg_ammo + 2
            add a, (hl)
            inc hl
            add a, (hl)
            ld l, a
            ld h, 0
            cp 2
            jp nc, sl_some
            ld l, 0
sl_some:
            ld a, l
            or a
            ret

; $11004 (the computer's side): the defender's army there joins the garrison;
; or, the castle his home (one of 1, 5, 8, 11, 13, 15) and his army next to
; it, it comes in ($0564) and joins it (the player's army: he's asked, $1125C)
defend:
            ld a, 1                 ; (the player asked, unless it's his home)
            ld (df_ask), a
            ld a, (V_PLAYER + 1)    ; the player's home: D+AB0 (the attacker), type 0
            ld b, a
            ld a, (bt_d)
            cp b
            jp nz, df_army
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, (at_t)
            cp l
            jp nz, df_army
            xor a
            ld (df_ask), a
            ld a, (ai_s)
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $AB0
            xor a
            call page_type
df_army:
            ld a, (bt_d)
            call army_any
            call wget
            ld a, h
            or a
            jp nz, df_no
            ld a, (at_t)
            cp l
            jp z, df_join
            ld a, (V_PLAYER + 1)    ; (the player's army: any castle of his)
            ld b, a
            ld a, (bt_d)
            cp b
            jp z, df_near
            ld a, (at_t)
            ld hl, df_homes
            ld b, 6
df_home:
            cp (hl)
            jp z, df_near
            inc hl
            djnz df_home
df_no:
            ret
df_near:
            ld a, (bt_d)            ; $E604: his army's place next to it?
            call army_any
            call wget
            ld (df_w), hl
            ld a, (at_t)
            call terr_rec
            ld de, $1C
            add hl, de
            ld b, 7
df_next:
            push hl
            call wget
            ld de, (df_w)
            or a
            sbc hl, de
            pop hl
            jp z, df_move
            inc hl
            inc hl
            djnz df_next
            ret
df_move:
            ld a, (V_PLAYER + 1)    ; the player's army next to it: asked ($1125C), unless his home
            ld b, a
            ld a, (bt_d)
            cp b
            jp nz, df_move_go
            ld a, (df_ask)
            or a
            ld a, 1
            jp z, df_choice
            ld a, (at_t)            ; D+B5C (the territory, the attacker), type 0
            call terr_name
            ld (fa1), hl
            ld a, (ai_s)
            call lord_name
            ld (fa2), hl
            ld hl, A4 + $B5C
            xor a
            call page_type
            ld a, (ai_s)
            ld b, a
            ld a, (at_t)
            call siege_ask
df_choice:
            ld (df_c), a
            ld a, (at_t)            ; (his again: the question showed it the attacker's)
            call terr_rec
            ld a, (bt_d)
            ld e, a
            ld d, 0
            call st_put
            ld a, (df_c)
            cp 1
            ret nz
df_move_go:
            ld a, (bt_d)            ; $0564: he and his army there
            call lord_rec
            ld de, 8
            add hl, de
            ld a, (at_t)
            ld e, a
            ld d, 0
            call st_put
            ld a, (bt_d)
            call aa_rec
            push hl
            call wget
            ex de, hl
            pop hl
            push hl
            inc hl
            inc hl
            call st_put
            pop hl
            ld a, (at_t)
            ld e, a
            ld d, 0
            call st_put
df_join:
            ld a, (bt_d)            ; $06FC
            call aa_rec
            push hl
            call fb_garr
            ex de, hl
            pop hl
            jp merge
df_homes:   db 1, 5, 8, 11, 13, 15

; ------------------------------------------------------------------ $FAAA: home

; his army away: home ($05B0); A = 1 if home wasn't next to it (the turn
; spent), 0 if it was, or he was home already
go_home:
            ld a, (ai_s)
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld (gh_home), hl
            ld de, 0
            call army_field
            call wget
            ld de, (gh_home)
            or a
            sbc hl, de
            ld a, 0
            ret z
            add hl, de              ; $E604: home one of its neighbours?
            ld a, l
            call terr_rec
            ld de, $1C
            add hl, de
            ld b, 7
gh_next:
            push hl
            call wget
            ld de, (gh_home)
            or a
            sbc hl, de
            pop hl
            jp z, gh_near
            inc hl
            inc hl
            djnz gh_next
            ld a, 1
            jp gh_send
gh_near:
            xor a
gh_send:
            push af
            ld a, (ai_s)
            call send_home
            pop af
            ret

; ------------------------------------------------------------------ $D262: a raid

; a Saxon lord's castle raided (A: 1 if one was, 0 if none would do): his lady
; carried off ($D4E4) if he has one, none is yet, and not this month or last;
; else 4/10 of his gold taken ($D364: 2 at least for the raider)
raid:
            call raid_target        ; $D404
            cp $FF
            jp nz, rd_one
            xor a
            ret
rd_one:
            ld (rr_t), a
            ld b, a                 ; $54D8: he hates the raider more
            ld a, (ai_s)
            ld c, 1
            call hate_more
            ld a, (rr_t)
            call lord_rec
            ld de, 4
            add hl, de
            call wget
            ld (rr_lady), hl
            ld a, h
            and l
            inc a
            jp z, rd_steal          ; (no lady)
            ld hl, (V_MONTH)        ; (big-endian)
            ld a, h
            ld h, l
            ld l, a
            push hl
            ld hl, (A4 - $17C)
            ld a, h
            ld h, l
            ld l, a
            pop de
            push de
            call lt_s               ; the month after the last: past?
            pop de
            jp nc, rd_steal
            ld hl, (V_KIDNAP)
            ld a, h
            and l
            inc a
            jp nz, rd_steal
            ld a, (ai_s)            ; $D4E4: she's at his home now
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            push hl
            ld a, (rr_lady + 0)
            ld hl, LADIES
            ld de, 34
            call st_record
            inc hl
            inc hl
            pop de
            call st_put
            ld hl, V_KIDNAP
            ld de, (rr_lady)
            call st_put
            ld hl, (V_MONTH)
            ld a, h
            ld h, l
            ld l, a
            inc hl
            ex de, hl
            ld hl, A4 - $17C
            call st_put
            ld a, 1
            ret
rd_steal:
            ld a, (rr_t)            ; $D2FA: 4/10 of his gold
            call lord_rec
            ld de, $14
            add hl, de
            push hl
            call wget
            ld de, 4
            call mul16
            ld c, 10
            call divs_c
            ld (rr_n), hl
            pop de                  ; his, less
            push de
            ex de, hl
            call wget
            ld de, (rr_n)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (rr_n)           ; 2 at least
            ld de, 2
            call lt_s
            jp nc, rd_two
            ld hl, 2
            ld (rr_n), hl
rd_two:
            ld a, (ai_s)            ; the raider's, more
            call lord_rec
            ld de, $14
            add hl, de
            ld de, (rr_n)
            call wadd
            ld a, (V_PLAYER + 1)    ; the player raided ($A0C, type 0)
            ld b, a
            ld a, (rr_t)
            cp b
            ret nz                  ; (A nonzero)
            ld a, (ai_s)
            call lord_name
            ld (fa1), hl
            ld hl, (rr_n)
            call gold_str
            ld (fa2), hl
            ld hl, A4 + $A0C
            xor a
            call page_type
            ld a, 1
            ret

; $D404: A = a Saxon lord, in a random order, still at home, with at least the
; raider's gold or a lady; FFh none
raid_target:
            ld a, 3
            call shuffle
            ld a, 0
rt_next:
            ld (rr_k), a
            ld e, a
            ld d, 0
            ld hl, shuffled
            add hl, de
            ld a, (ai_s)
            cp 4
            ld a, (hl)
            jp nc, rt_saxon
            add a, 3                ; (a Saxon raider: a Norman)
rt_saxon:
            inc a
            ld (rr_t), a
            call lord_rec           ; $5C04: his home his still?
            ld de, 6
            add hl, de
            call wget
            ld a, l
            call terr_rec
            call wget
            ld a, (rr_t)
            cp l
            jp nz, rt_skip
            ld a, h
            or a
            jp nz, rt_skip
            ld a, (rr_t)            ; his gold, the raider's
            call lord_rec
            ld de, $14
            add hl, de
            call wget
            push hl
            ld a, (ai_s)
            call lord_rec
            ld de, $14
            add hl, de
            call wget
            ex de, hl
            pop hl
            call lt_s
            jp nc, rt_found
            ld a, (rr_t)            ; or a lady
            call lord_rec
            ld de, 4
            add hl, de
            call wget
            ld a, h
            and l
            inc a
            jp nz, rt_found
rt_skip:
            ld a, (rr_k)
            inc a
            cp 3
            jp c, rt_next
            ld a, $FF
            ret
rt_found:
            ld a, (rr_t)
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

; ------------------------------------------------------------------ the overlay's own

as_local:   ds 10               ; the search's path from where he is
as_buf:     ds 40               ; each depth's own (5 words)
aa_t:       db 0                ; (with aa_d: a word, kept on the stack)
aa_d:       db 0
aa_p:       dw 0
aa_i:       dw 0
aa_n:       db 0
aa_mine:    dw 0
sc_v:       dw 0
sc_owner:   db 0
sc_mine:    dw 0
sc_def:     dw 0
sc_hate:    dw 0
at_t:       db 0
bt_d:       db 0
bt_res:     db 0
to_v:       dw 0
to_r:       dw 0
ls_n:       dw 0
ls_c:       dw 0
fb_ha:      dw 0
fb_hd:      dw 0
fb_g:       db 0
hi_n:       dw 0
ch_n:       dw 0
ch_f:       db 0
ch_hits:    dw 0
wd_as:      dw 0
wd_ak:      dw 0
wd_gs:      dw 0
wd_gk:      dw 0
sh_l:       db 0
sh_home:    dw 0
oh_not:     db 0
oh_l:       db 0
wn_t:       db 0
wn_n:       db 0
fa1:        dw 0                ; (fa1-fa3 together: page reads them in turn)
fa2:        dw 0
fa3:        dw 0
rb_n:       dw 0
at_sx_c:    db 0
at_sx_i:    db 0
rr_t:       db 0
fb_x:       dw 0
sg_ammo:    ds 4
sg_w:       db 0
sg_n:       dw 0
df_w:       dw 0
df_ask:     db 0
df_c:       db 0
gh_home:    dw 0
rr_k:       db 0
rr_lady:    dw 0
rr_n:       dw 0
pg_type:    db 0
num_buf:    ds 32


ai_s:       db 0
in_l:       db 0
in_t:       db 0
in_sum:     dw 0
gl_where:   dw 0
gl_sold:    dw 0
gl_k:       dw 0
ch_act:     db 0
ch_done:    db 0
mu_r:       db 0
mu_home:    db 0
mu_f:       dw 0
mu_n:       dw 0
spd_home:    db 0
spd_flag:    db 0
spd_n:       dw 0
spd_k:       dw 0
cs_best:    db 0
cs_t:       db 0
cb_t:       db 0
