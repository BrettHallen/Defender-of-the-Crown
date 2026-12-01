; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_raid.asm: an overlay (8K at 2000h, in slot 1 while it runs): the player's
; Go Raiding ($AFC4), as DOC.TOS has it (its addresses in the comments): the
; castle chosen on the map ($D168), the approach ($124CC), the page naming its
; lord, the fight in the courtyard ($B5E0: the player and his man against two
; guards, FIGHTERS on COURT), the second inside ($C478), and what comes of it
; ($B4BC: caught and ransomed, driven off; else his gold taken, $D2FA). And
; the rescue of a lady held at a castle: the offer at the turn's start ($AD58,
; $AC8C), the raid with her there ($AEC4, $5782), what comes of it (wed after
; the love scene, $56F6, $5B48; his own lady back; another's back to her lord,
; his thanks, $B344) or, if it fails or he won't, her ransom ($AE70, $B408,
; $B2BC).

#include "defs.asm"
#include "../build/main_syms.asm"

FIGHTERS    EQU 30
COURT       EQU 27
FRAMES      EQU A4 - $1076          ; 14 bytes a frame: sx, sy, w, h, dx, dy (words, high byte first)
P_STRENGTH  EQU A4 - $188           ; the player's strength in the fights
STAR_ON     EQU A4 - $17E           ; the shooting star: on, x, y, the blanks to the next
STAR_X      EQU A4 - $180
STAR_Y      EQU A4 - $182
STAR_T      EQU A4 - $184
ROBIN_USED  EQU A4 - $186

            org $2000
            jp o_raid               ; 2000h: raid ($AFC4) -> A: 1 the turn over
            jp o_offer              ; 2003h: lady_offer ($AD58) -> A: 1 the turn over

; ------------------------------------------------------------------ $AFC4: Go Raiding

o_raid:
            call pick_castle        ; $D168
            cp $FF
            jp nz, or_go
            ld hl, A4 + $94         ; none: D+94, the orders again
            call page
            xor a
            ret
or_go:
            call raid               ; $B014
            call music_stop         ; (its tune stopped: the ST's plays on over the map)
            ld a, 1
            ret

; $D168: a territory on the map ($4E0C(1)): none: FFh; the question's box:
; Robin ($D550(3)), again; his own: D+972 (his name), again; not its lord's
; home: D+9B0, again
pick_castle:
            call map_draw           ; $4E0C(1): the map ($222(a5)(1), $F442), the question ($4E26)
            call pick_on_map
            cp $FF
            ret z
            or a
            jp nz, pc_have
            ld a, 3
            call robin_page
            jp pick_castle
pc_have:
            ld (rd_t), a
            call terr_rec
            call wget
            ld a, (V_PLAYER + 1)
            cp l
            jp nz, pc_other
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $972
            call page
            jp pick_castle
pc_other:
            ld a, l                 ; its lord's home?
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, (rd_t)
            cp l
            ret z
            ld hl, A4 + $9B0
            call page
            jp pick_castle

; $B014(t): the raid on castle t (its lord d)
raid:
            ld a, (rd_t)
            call terr_rec
            call wget
            ld a, l
            ld (rd_d), a
            ld a, $FF               ; A4 - 17Ah set: the lady held there ($5782), else none
            ld (rd_l), a
            ld a, (A4 - $17A + 1)
            or a
            jp z, rd_tune
            ld a, (rd_t)
            call lady_at
            ld (rd_l), a
rd_tune:
            ld a, 2                 ; $12396: tune 2
            call ym_start
            ld a, (rd_d)            ; $124CC: SAXLONG for a Saxon, NORMLONG; 60 blanks or the button
            cp 4
            ld a, PIC_SAXLONG
            jp c, rd_long
            ld a, PIC_NORMLONG
rd_long:
            ld hl, 0
            call show_pic
            ld hl, 60
            call wait_click
            ld a, (rd_d)            ; D+A2 (his name), type 0
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $A2
            xor a
            call page_type
            ld a, (rd_d)            ; $54D8(d, player, 1): he hates the player the more
            ld b, a
            ld a, (V_PLAYER + 1)
            ld c, 1
            call hate_more
            call fight1             ; $B5E0
            call outcome            ; $B4BC
            cp 3
            ret nz
            call fight2             ; $C478
            call outcome
            cp 3
            ret nz
            ld a, (rd_l)
            cp $FF
            jp nz, rd_lady
            ld hl, A4 - $17C        ; his gold: A4 - 17Ch - 2; $D2FA: 4/10 of it (2 at least)
            call wget
            dec hl
            dec hl
            ex de, hl
            ld hl, A4 - $17C
            call st_put
            ld a, (rd_d)
            call treasure
            push hl
            call wget
            ld de, 4
            call mul16
            ld c, 10
            call divs_c
            ld (rd_cnt), hl
            pop hl
            push hl
            call wget               ; (wget loses DE)
            ld de, (rd_cnt)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (rd_cnt)
            ld de, 2
            push hl
            call lt_s
            pop hl
            jp nc, rd_n_ok
            ld hl, 2
            ld (rd_cnt), hl
rd_n_ok:
            ld a, (V_PLAYER + 1)
            call treasure
            push hl
            call wget
            ld de, (rd_cnt)
            add hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (rd_cnt)           ; D+43A ($ABDC(n), his name) + D+518, type 0
            call gold_str
            ld (fa1), hl
            ld a, (rd_d)
            call lord_name
            ld (fa2), hl
            ld hl, A4 + $43A
            ld de, A4 + $518
            jp page_two

; $B4BC(r): 1 caught: the ransom ($AEDC), D+750 (his name, $ABDC(n)) + D+80E;
; 2 driven off: D+85C; 3 on. -> A: r
outcome:
            ld (rd_r), a
            cp 1
            jp nz, oc_two
            ld a, (V_PLAYER + 1)
            call ransom             ; (his name first here, the ransom second)
            call gold_str
            ld (fa2), hl
            ld a, (rd_d)
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $750
            ld de, A4 + $80E
            call page_two
            ld a, (rd_l)            ; a lady there: her ransom ($AE70)
            cp $FF
            call nz, lady_lost
            jp oc_done
oc_two:
            cp 2
            jp nz, oc_done
            ld de, text_buf         ; D+85C; a lady there: + D+91E, her ransom ($AE70, its
            ld bc, fa1              ; pages' text left in the buffer), then the buffer, type 0
            ld hl, A4 + $85C
            call pt_fmt
            ld a, (rd_l)
            cp $FF
            jp z, oc_show
            ld hl, A4 + $91E
            call pt_fmt
            ld a, (rd_l)
            call lady_lost
oc_show:
            xor a
            call show_buf
oc_done:
            ld a, (rd_r)
            ret

; $AEDC(player): his treasure over 19: 4/5 of it; 16-19: 15; else a catapult of his
; army's lost if he has one (D+68, type 1), 15; else all of it. -> HL: the ransom
; (2 if it was none) (the catapult: army +8, A4 - 4Ah + 10p)
ransom:
            ld (rs_l), a
            call treasure
            push hl
            call wget
            ld (rd_cnt), hl
            ld de, $14
            call lt_s
            jp c, rs_le19
            ld hl, (rd_cnt)
            ld de, 4
            call mul16
            ld c, 5
            call divs_c
            jp rs_take
rs_le19:
            ld hl, (rd_cnt)
            ld de, $10
            call lt_s
            jp c, rs_low
            ld hl, 15
            jp rs_take
rs_low:
            ld a, (rs_l)            ; a catapult (army +8)
            call army_rec
            ld de, 8
            add hl, de
            push hl
            call wget
            ld a, h
            or l
            jp z, rs_none
            bit 7, h
            jp nz, rs_none
            dec hl
            ex de, hl
            pop hl
            call st_put
            ld a, (V_PLAYER + 1)    ; (the player's: D+68)
            ld b, a
            ld a, (rs_l)
            cp b
            ld hl, A4 + $68
            call z, page
            ld hl, 15
            jp rs_take
rs_none:
            pop hl
            ld hl, (rd_cnt)           ; 15 or less: all of it
            ld de, 16
            call lt_s
            ld hl, 0
            jp nc, rs_take
            ld hl, (rd_cnt)
rs_take:
            ld (rd_cnt), hl
            pop hl
            push hl
            call wget
            ld de, (rd_cnt)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (rd_cnt)
            ld a, h
            or l
            ret nz
            ld hl, 2
            ret

; HL = lord A's treasure's place (+14h)
treasure:
            call lord_rec
            ld de, $14
            add hl, de
            ret
; HL = lord A's army's record
army_rec:
            ld hl, ARMIES
            ld de, 10
            jp st_record

; the strings at HL (its %s: fa1, fa2 ...) and DE after it, on the parchment (type 0)
page_two:
            push de
            ld de, text_buf
            ld bc, fa1
            call pt_fmt
            pop hl
            call pt_fmt
            xor a
            ; (on into show_buf)
; text_buf on the parchment, type A ($132CA: the page as built)
show_buf:
            push af
            call keep_screen
            pop af
            ld hl, text_buf
            ld de, 0
            call text_page_buf
            call pointer_off
            jp present
pt_fmt:
            ld a, (hl)
            inc hl
            cp '%'
            jp nz, pf_put
            inc hl
            push hl
            ld a, (bc)
            ld l, a
            inc bc
            ld a, (bc)
            ld h, a
            inc bc
pf_arg:
            ld a, (hl)
            or a
            jp z, pf_arg_end
            ld (de), a
            inc hl
            inc de
            jp pf_arg
pf_arg_end:
            pop hl
            jp pt_fmt
pf_put:
            ld (de), a
            or a
            ret z
            inc de
            jp pt_fmt

; the raid won with lady rd_l there ($B014's end): A4 - 17Ch = the month + 8; her
; house's lord h. The player without a lady: the love scene ($1409A), she his
; ($56F6(l, player, 2)), h's lands his ($5B48), D+14C (her name, h's) + D+1D2 +
; D+210. His own lady: D+26C (the lord's name, hers) + D+2E4, she home ($57C8).
; Another's: D+360 + D+3C8, she home, and h's thanks ($B344). Then the buffer
; as it is, type 0 ($132CA), the music stopped, A4 - 17Ah cleared.
rd_lady:
            ld hl, V_MONTH
            call wget
            ld de, 8
            add hl, de
            ex de, hl
            ld hl, A4 - $17C
            call st_put
            ld a, (rd_l)
            call lady_rec
            call wget
            ld a, l
            ld (rd_h), a
            ld a, (V_PLAYER + 1)    ; his lady (lord +4)
            call lord_rec
            ld de, 4
            add hl, de
            call wget
            ld a, h
            and l
            inc a
            jp nz, rd_his
            ld a, (rd_l)            ; none: the love scene ($1409A: D+2C48 (her name) + D+2D00,
            call lady_name          ; type 0, then the scene), then she's his
            ld (fa1), hl
            ld de, text_buf
            ld bc, fa1
            ld hl, A4 + $2C48
            call pt_fmt
            ld hl, A4 + $2D00
            call pt_fmt
            xor a
            call show_buf
            ld a, (rd_l)
            call love_scene
            ld a, (V_PLAYER + 1)
            ld b, a
            ld c, 2
            ld a, (rd_l)
            call lady_wed
            ld a, (rd_h)
            ld b, a
            ld a, (V_PLAYER + 1)
            ld c, a
            call lands_to
            ld a, (rd_l)
            call lady_name
            ld (fa1), hl
            ld a, (rd_h)
            call lord_name
            ld (fa2), hl
            ld de, text_buf
            ld bc, fa1
            ld hl, A4 + $14C
            call pt_fmt
            ld hl, A4 + $1D2
            call pt_fmt
            ld hl, A4 + $210
            call pt_fmt
            jp rd_end
rd_his:
            ld a, (rd_l)
            cp l
            jp nz, rd_other
            ld a, h
            or a
            jp nz, rd_other
            ld hl, A4 + $26C
            ld de, A4 + $2E4
            call rd_two
            ld a, (rd_l)
            call lady_home
            jp rd_end
rd_other:
            ld hl, A4 + $360
            ld de, A4 + $3C8
            call rd_two
            ld a, (rd_l)
            call lady_home
            ld a, (rd_h)
            ld b, a
            ld a, (rd_l)
            call lady_freed
rd_end:
            xor a                   ; $132CA(0): the buffer as it is
            call show_buf
            call music_stop         ; $104F6
            ld hl, A4 - $17A
            ld de, 0
            jp st_put
; the strings at HL and DE (the lord's name, then the lady's) to text_buf
rd_two:
            push de
            push hl
            ld a, (rd_d)
            call lord_name
            ld (fa1), hl
            ld a, (rd_l)
            call lady_name
            ld (fa2), hl
            pop hl
            ld de, text_buf
            ld bc, fa1
            call pt_fmt
            pop hl
            jp pt_fmt

; ------------------------------------------------------------------ $AD58: a lady held

; At the player's turn, A4 - 178h a lady held (FFFFh none) at her place (lady
; +2): its lord a Saxon: she's home ($57C8; A4 - 178h left as it is, as the ST
; leaves it). Else the music stopped, D+2E (her name, the place's), type 1, and
; the question ($AC8C): 1 the raid on her place ($AEC4: A4 - 17Ah set); 3 Robin
; ($D550(3)), then the raid; 2 not: the player's leadership - 2 ($1522C), her
; ransom ($AE70). Then A4 - 178h = FFFFh. -> A: 1 the raid (the turn over)
o_offer:
            ld a, (V_KIDNAP)
            inc a
            ret z
            ld a, (V_KIDNAP + 1)
            call lady_place
            ld (of_t), a
            call terr_rec
            call wget
            ld a, h
            or a
            jp nz, of_ask
            ld a, l
            cp 4                    ; $5B92
            jp nc, of_ask
            ld a, (V_KIDNAP + 1)
            call lady_home
            xor a
            ret
of_ask:
            call music_stop         ; $104F6
            ld a, (V_KIDNAP + 1)
            call lady_name
            ld (fa1), hl
            ld a, (of_t)
            call terr_name
            ld (fa2), hl
            ld hl, A4 + $2E
            call page
            call offer_q            ; $AC8C
            cp 1
            jp z, of_go
            cp 3
            jp nz, of_no
            ld a, 3                 ; Robin
            call robin_page
of_go:
            ld a, (V_KIDNAP + 1)    ; $AEC4(her place)
            call lady_place
            ld (rd_t), a
            ld hl, A4 - $17A
            ld de, 1
            call st_put
            call raid
            call music_stop         ; (its tune stopped, as after Go Raiding)
            ld a, 1
            jp of_end
of_no:
            ld a, (V_PLAYER + 1)
            ld c, -2
            call lead_add
            ld a, (V_KIDNAP + 1)
            call lady_lost
            xor a
of_end:
            push af
            ld hl, V_KIDNAP
            ld de, $FFFF
            call st_put
            pop af
            ret

; $AC8C: TACTMAP shown ($3CAE(7), $3CAE(4), $420E), STATUS's (91h, 53h) AEh x 2Eh
; on it at (47h, 53h); $5F62(5Fh, 5Bh, D9h, 7Eh, 0Ch, 5) ($5F12(-1, 2): no choice
; of its own) until the button on a line -> A: the line (1-3)
offer_q:
            ld a, PIC_TACTMAP
            ld hl, 0
            call show_pic
            call pointer_off
            ld a, PIC_STATUS
            call pic_slot
            ld (bp_slot), a
            ld hl, $91
            ld (bp_sx), hl
            ld hl, $53
            ld (bp_sy), hl
            ld (bp_dy), hl
            ld hl, $AE
            ld (bp_w), hl
            ld hl, $2E
            ld (bp_h), hl
            ld hl, $47
            ld (bp_dx), hl
            call blit_sprite
            call present
            call wait_release       ; $6158, $4D48
            ld hl, $5B5F            ; (the pointer on the first line, rescue her: ptr_menu)
            ld de, $7ED9
            ld a, $0C
            call ptr_menu
            call pointer_on
            xor a
            ld (oq_lit), a
oq_poll:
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
            jp nz, oq_moved
            ld a, (ptr_y)
            cp b
            jp z, oq_still
oq_moved:
            call raster_clear
            call pointer_off
            call pointer_on
oq_still:
            xor a
            ld (oq_item), a
            ld hl, (ptr_x)
            ld de, $5F
            or a
            sbc hl, de
            jp c, oq_btn
            ld hl, (ptr_x)
            ld de, $DA
            or a
            sbc hl, de
            jp nc, oq_btn
            ld a, (ptr_y)
            cp $5B
            jp c, oq_btn
            cp $7F
            jp nc, oq_btn
            sub $5B
            ld b, 0
oq_row:
            cp $0C
            jp c, oq_got
            sub $0C
            inc b
            jp oq_row
oq_got:
            ld a, b
            inc a
            ld (oq_item), a
            ld a, b                 ; the row's top: 5Bh + 0Ch n
            add a, a
            add a, b
            add a, a
            add a, a
            add a, $5B
            ld (oq_row_y), a
oq_btn:
            call button_down
            jp nz, oq_down
            call right_down
            jp nz, oq_down
            ld a, (oq_item)
            or a
            jp z, oq_out
            ld a, (oq_lit)
            or a
            jp z, oq_light
            ld a, (oq_lit_y)
            ld b, a
            ld a, (oq_row_y)
            cp b
            jp z, oq_poll
            call oq_xor
            xor a
            ld (oq_lit), a
oq_light:
            ld a, (oq_row_y)
            ld (oq_lit_y), a
            call oq_xor
            ld a, 1
            ld (oq_lit), a
            jp oq_poll
oq_out:
            ld a, (oq_lit)
            or a
            jp z, oq_poll
            call oq_xor
            xor a
            ld (oq_lit), a
            jp oq_poll
oq_down:
            ld a, (oq_lit)
            or a
            call nz, oq_xor
            xor a
            ld (oq_lit), a
            ld a, (oq_item)
            or a
            jp z, oq_poll
            call raster_clear
            call pointer_off        ; $4D32 ($123EE: silent)
            call present
            ld a, (oq_item)
            ret
oq_xor:
            ld hl, $5F              ; $5E7A: (5Fh, the row) 7Ah x 5
            ld (bp_dx), hl
            ld hl, $D9 - $5F
            ld (bp_w), hl
            ld a, (oq_lit_y)
            ld l, a
            ld h, 0
            ld (bp_dy), hl
            ld hl, 5
            ld (bp_h), hl
            call xor_rect
            ld a, (ptr_shown)
            push af
            call pointer_off
            call present
            pop af
            or a
            ret z
            jp pointer_on

; ------------------------------------------------------------------ the ladies

; HL = lady A's record (LADIES: her house's lord +0, her place +2, +4; 34 bytes)
lady_rec:
            ld hl, LADIES
            ld de, 34
            jp st_record
; A = lady A's place
lady_place:
            call lady_rec
            inc hl
            inc hl
            call wget
            ld a, l
            ret
; HL = lady A's name
lady_name:
            call lady_rec
            dec hl
            dec hl
            call wget
            ld de, A4
            add hl, de
            ret

; $5782(t): the lady (0-3) whose place is t -> A, FFh none
lady_at:
            ld (la_t), a
            xor a
la_loop:
            ld (la_n), a
            call lady_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or a
            jp nz, la_next
            ld a, (la_t)
            cp l
            ld a, (la_n)
            ret z
la_next:
            ld a, (la_n)
            inc a
            cp 4
            jp c, la_loop
            ld a, $FF
            ret

; $57C8: lady A back where her house's lord is (lord +8)
lady_home:
            ld (lh_l), a
            call lady_rec
            call wget
            ld a, l
            call lord_rec
            ld de, 8
            add hl, de
            call wget
            push hl
            ld a, (lh_l)
            call lady_rec
            inc hl
            inc hl
            pop de
            jp st_put

; $56F6(A, B, C): lady A lord B's (her house's lord's lady none first), her
; house B, her place his home, +4 C
lady_wed:
            ld (lw_l), a
            ld a, b
            ld (lw_p), a
            ld a, c
            ld (lw_s), a
            ld a, (lw_l)
            call lady_rec
            call wget
            ld a, h
            and l
            inc a
            jp z, lw_none
            ld a, l
            call lord_rec
            ld de, 4
            add hl, de
            ld de, $FFFF
            call st_put
lw_none:
            ld a, (lw_p)
            call lord_rec
            ld de, 4
            add hl, de
            ld a, (lw_l)
            ld e, a
            ld d, 0
            call st_put
            ld a, (lw_p)
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            push hl
            ld a, (lw_l)
            call lady_rec
            ld a, (lw_p)
            ld e, a
            ld d, 0
            call st_put
            pop de
            call st_put
            ld a, (lw_s)
            ld e, a
            ld d, 0
            jp st_put

; $5B48(B, C): lord B's territories lord C's
lands_to:
            ld a, b
            ld (lt_h), a
            ld a, c
            ld (lt_p), a
            ld a, 1
lt_loop:
            ld (lt_n), a
            call terr_rec
            push hl
            call wget
            ex de, hl
            pop hl
            ld a, d
            or a
            jp nz, lt_next
            ld a, (lt_h)
            cp e
            jp nz, lt_next
            ld a, (lt_p)
            ld e, a
            call st_put
lt_next:
            ld a, (lt_n)
            inc a
            cp 19
            jp c, lt_loop
            ret

; $E47A: lord A's poorest territory (gold +6), his home not -> A, 0 none
poorest:
            ld (pr_p), a
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, l
            ld (pr_home), a
            xor a
            ld (pr_best), a
            inc a
pr_loop:
            ld (pr_n), a
            call terr_rec
            call wget
            ld a, h
            or a
            jp nz, pr_next
            ld a, (pr_p)
            cp l
            jp nz, pr_next
            ld a, (pr_home)
            ld b, a
            ld a, (pr_n)
            cp b
            jp z, pr_next
            ld a, (pr_best)
            or a
            jp z, pr_take
            ld a, (pr_n)
            call terr_rec
            ld de, 6
            add hl, de
            call wget
            push hl
            ld a, (pr_best)
            call terr_rec
            ld de, 6
            add hl, de
            call wget
            ex de, hl
            pop hl
            call lt_s               ; gold < the best's
            jp nc, pr_next
pr_take:
            ld a, (pr_n)
            ld (pr_best), a
pr_next:
            ld a, (pr_n)
            inc a
            cp 19
            jp c, pr_loop
            ld a, (pr_best)
            ret

; $B344(A, B): lady A, of lord B, back: the buffer, type 0 ($132E6(0)); he hates
; the player less ($54D8(B, player, -5)); his poorest land the player's
; ($E47A): D+5F8 (his name, its), type 1, flashed on the map ($12538); none:
; the player's castle's scene ($12482), D+644, type 1, his leadership + 3
lady_freed:
            ld a, b
            ld (lf_h), a
            xor a
            call show_buf
            ld a, (lf_h)
            ld b, a
            ld a, (V_PLAYER + 1)
            ld c, -5
            call hate_more
            ld a, (lf_h)
            call poorest
            ld (lf_t), a
            or a
            jp z, lf_none
            call terr_rec
            ld a, (V_PLAYER + 1)
            ld e, a
            ld d, 0
            call st_put
            ld a, (lf_h)
            call lord_name
            ld (fa1), hl
            ld a, (lf_t)
            call terr_name
            ld (fa2), hl
            ld hl, A4 + $5F8
            call page
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (lf_t)
            jp terr_taken
lf_none:
            ld a, (V_PLAYER + 1)
            call castle_scene
            ld a, (V_PLAYER + 1)
            ld c, 3
            call lead_add
            ld hl, A4 + $644
            jp page

; $AE70(A): lady A's ransom: the lord of her place has it from her house's lord
; ($B408: $AEDC; the player's: D+6D4 ($ABDC(n), the other's name), or the
; player paying: D+712 (the other's name, $ABDC(n)), type 1); then A4 - 178h's
; lady home ($B2BC: $57C8; her house the player's: D+596 (her name), else
; D+5C4 (her name, her house's lord's), type 1)
lady_lost:
            ld (ll_l), a
            call lady_rec
            call wget
            ld a, l
            ld (ll_h), a
            ld a, (ll_l)
            call lady_place
            call terr_rec
            call wget
            ld a, l
            ld (ll_k), a
            ld a, (ll_h)
            call ransom
            ld (rd_cnt), hl
            ld a, (ll_k)
            call treasure
            push hl
            call wget
            ld de, (rd_cnt)
            add hl, de
            ex de, hl
            pop hl
            call st_put
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (ll_k)
            cp b
            jp nz, ll_payer
            ld a, (ll_h)
            call lord_name
            ld (fa2), hl
            ld hl, (rd_cnt)
            call gold_str
            ld (fa1), hl
            ld hl, A4 + $6D4
            call page
            jp ll_home
ll_payer:
            ld a, (ll_h)
            cp b
            jp nz, ll_home
            ld a, (ll_k)
            call lord_name
            ld (fa1), hl
            ld hl, (rd_cnt)
            call gold_str
            ld (fa2), hl
            ld hl, A4 + $712
            call page
ll_home:
            ld a, (V_KIDNAP + 1)
            call lady_home
            ld a, (V_KIDNAP + 1)
            call lady_name
            ld (fa1), hl
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (ll_h)
            cp b
            ld hl, A4 + $596
            jp z, page
            ld a, (V_KIDNAP + 1)
            call lady_rec
            call wget
            ld a, l
            call lord_name
            ld (fa2), hl
            ld hl, A4 + $5C4
            jp page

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

; ------------------------------------------------------------------ $B5E0: the courtyard

; Two pairs: c = 0 the player against a guard (in front, y A3h), c = 1 his man
; (Robin's, with his help) against another (behind, y A1h), the second's a duel
; of its own. Each pass ($CC: COURT's rows 8Dh-C4h again): c = 1, then 0: the
; player's x towards the pointer's, a pixel (his man in, every 6th pass, to
; 50h); the four pieces (the guard's body, his sword unless he's down, the
; man's body and legs); the gate's edge; the strengths ($C294); the shooting
; star ($C31C); shown (Setscreen, Vsync; ~5 blanks a pass on the ST). Then the
; buttons ($4D26): the right a parry (13h), the left a thrust (14h); the
; steps of the legs, the guards closing in, at the guard's reach his choice
; (Random & 7) and the blows. -> A: 1 the player down, 2 driven out (x < 0Ah),
; 3 past him (x 122h)
fight1:
            xor a                   ; A4 - 1408h = 0, $33E6
            ld (fading), a
            ld a, COURT             ; COURT shown ($420E), its copy the clean one
            ld hl, 0
            call show_pic
            ld de, 100              ; the star's first: Random % 100 + 100
            call random
            ld de, 100
            add hl, de
            ex de, hl
            ld hl, STAR_T
            call st_put
            ld hl, 0
            ld (f_down), hl         ; (f_down, f_gdown)
            ld (f_cnt18), hl
            ld (f_held), hl
            ld (f_gwait), hl
            ld (f_tog), hl
            ex de, hl
            ld hl, STAR_ON
            call st_put
            ld hl, 120              ; the strengths
            ld (f_gstr), hl
            ex de, hl
            ld hl, P_STRENGTH
            call st_put
            ld a, (V_PLAYER + 1)    ; his blow: swordsmanship / 2 + 1
            call lord_rec
            ld de, $10
            add hl, de
            call wget
            ld c, 2
            call divs_c
            inc hl
            ld (f_pblow), hl
            ld de, 4                ; the guard's: Random % 4 + 2
            call random
            inc hl
            inc hl
            ld (f_gblow), hl
            ld hl, ROBIN_USED
            ld de, 0
            call st_put
            ld hl, A4 - $1CA        ; Robin's help: + 2, his man Robin's (frames 0-5)
            call wget
            dec hl
            ld a, h
            or l
            ld hl, f_bounds_own
            jp nz, f1_bounds
            ld hl, (f_pblow)
            inc hl
            inc hl
            ld (f_pblow), hl
            ld hl, A4 - $1CA
            ld de, 0
            call st_put
            ld hl, ROBIN_USED
            ld de, 1
            call st_put
            ld hl, f_bounds_robin
f1_bounds:
            ld de, f_lo_b           ; lo_b, hi_b, lo_l, hi_l; his man's first body and legs
            ld bc, 4
            ldir
            ld hl, f_start          ; the rest as the ST sets them
            ld de, f_vars
            ld bc, f_vars_end - f_vars
            ldir
            ld a, (f_lo_b)
            ld (f_body + 2), a
            ld a, (f_lo_l)
            ld (f_legs + 2), a
            xor a
            ld (f_body + 3), a
            ld (f_legs + 3), a
            ld hl, (blanks)
            ld (f_t0), hl
f1_pass:
            ld hl, 0                ; $CC: rows 8Dh-C4h again
            ld (bp_dx), hl
            ld hl, 320
            ld (bp_w), hl
            ld hl, $8D
            ld (bp_dy), hl
            ld hl, $37
            ld (bp_h), hl
            call restore_rect
            ld a, 1
f1_draw_c:
            ld (f_c), a
            call f_ix               ; IX: the pair's words
            ld l, (ix + F_X)        ; the old x
            ld h, (ix + F_X + 1)
            ld (ix + F_OLDX), l
            ld (ix + F_OLDX + 1), h
            ld a, (f_c)
            or a
            jp z, f1_player
            ld hl, f_cnt18          ; his man: in a pixel every 6th pass, to 50h
            inc (hl)
            ld a, (hl)
            cp 6
            jp nz, f1_clamp
            ld a, (ix + F_X)
            cp $50
            jp nc, f1_clamp
            inc (ix + F_X)
            ld (hl), 0
            jp f1_clamp
f1_player:
            ld a, (f_down)          ; the player, up: towards the pointer's x
            or a
            jp nz, f1_clamp
            ld hl, (ptr_x)
            ld e, (ix + F_X)
            ld d, (ix + F_X + 1)
            push hl
            push de
            call lt_s               ; pointer < x: back
            pop de
            pop hl
            jp c, f1_back
            or a
            sbc hl, de
            jp z, f1_clamp
            inc de
            jp f1_put_x
f1_back:
            dec de
f1_put_x:
            ld (ix + F_X), e
            ld (ix + F_X + 1), d
f1_clamp:
            ld hl, (f_x)            ; the player kept to D2h, the guard up
            ld de, $D3
            call lt_s
            jp c, f1_pieces
            ld a, (f_gdown)
            or a
            jp nz, f1_pieces
            ld hl, $D2
            ld (f_x), hl
f1_pieces:
            ld a, (ix + F_OBODY)    ; the guard's body, his sword (unless he's down, in front)
            ld l, (ix + F_OX)
            ld h, (ix + F_OX + 1)
            call f_frame
            ld a, (f_gdown)
            or a
            jp z, f1_sword
            ld a, (f_c)
            or a
            jp z, f1_man
f1_sword:
            ld a, (ix + F_OSW)
            ld l, (ix + F_OX)
            ld h, (ix + F_OX + 1)
            call f_frame
f1_man:
            ld a, (ix + F_BODY)     ; the man's body and legs
            ld l, (ix + F_X)
            ld h, (ix + F_X + 1)
            call f_frame
            ld a, (ix + F_LEGS)
            ld l, (ix + F_X)
            ld h, (ix + F_X + 1)
            call f_frame
            call clip               ; ($10598(1) if a sound was started: the last pass's blow's)
            ld a, (f_c)
            sub 1
            jp nc, f1_draw_c
            ld hl, f_gate           ; the gate's edge (A4 - D2Eh's piece)
            call pieces
            call bars               ; $C294
            call star               ; $C31C
f1_wait:
            ld hl, (blanks)         ; (~5 blanks a pass: the ST's drawing and Vsync)
            ld de, (f_t0)
            or a
            sbc hl, de
            ld de, 4
            or a
            sbc hl, de
            jp nc, f1_show
            call idle
            jp f1_wait
f1_show:
            call present
            ld hl, (blanks)
            ld (f_t0), hl
            call pointer_move       ; $4D26: the pointer and the buttons
            call f_buttons
            ld (f_b), a
            cp 2                    ; the right: a parry
            jp c, f1_left
            ld a, $13
            ld (f_body), a
            jp f1_steps
f1_left:
            or a
            jp z, f1_up
            ld a, (f_down)
            ld hl, f_held
            or (hl)
            jp nz, f1_up
            ld a, 1
            ld (f_hcnt), a
            ld a, (f_b)
            cp 1
            jp nz, f1_steps
            ld a, $14               ; the left: a thrust (once a press)
            ld (f_body), a
            ld a, 1
            ld (f_held), a
            jp f1_steps
f1_up:
            ld a, (f_hcnt)
            or a
            jp nz, f1_hcnt
            ld a, $12
            ld (f_body), a
            ld a, (f_b)
            or a
            jp nz, f1_steps
            xor a
            ld (f_held), a
            jp f1_steps
f1_hcnt:
            dec a
            ld (f_hcnt), a
f1_steps:
            xor a
f1_step_c:
            ld (f_c), a
            call f_ix
            ld l, (ix + F_X)        ; moved: the legs a step (15h-17h; his man's lo_l-hi_l)
            ld h, (ix + F_X + 1)
            ld e, (ix + F_OLDX)
            ld d, (ix + F_OLDX + 1)
            or a
            sbc hl, de
            jp z, f1_close
            ld a, (ix + F_LEGS)
            add a, (ix + F_SLEGS)
            ld (ix + F_LEGS), a
            ld b, a
            ld a, (f_c)
            or a
            ld hl, f_legs_p
            jp z, f1_lb
            ld hl, f_lo_l
f1_lb:
            ld a, b
            cp (hl)
            jp z, f1_lneg
            inc hl
            cp (hl)
            jp nz, f1_close
f1_lneg:
            ld a, (ix + F_SLEGS)
            neg
            ld (ix + F_SLEGS), a
f1_close:
            ld l, (ix + F_OX)       ; the guard: towards x + 32h
            ld h, (ix + F_OX + 1)
            ld (ix + F_OLDOX), l
            ld (ix + F_OLDOX + 1), h
            ld l, (ix + F_X)
            ld h, (ix + F_X + 1)
            ld de, $32
            add hl, de
            ld (ix + F_TGT), l
            ld (ix + F_TGT + 1), h
            ld a, (f_gdown)         ; (the player's guard down: falling, 2Ah then 2Bh)
            or a
            jp z, f1_approach
            ld a, (f_c)
            or a
            jp nz, f1_approach
            ld a, (f_gdown)
            cp 1
            ld a, $2B
            jp nz, f1_fall
            ld a, 2
            ld (f_gdown), a
            ld a, $2A
f1_fall:
            ld (f_obody), a
            jp f1_next_c
f1_approach:
            ld l, (ix + F_TGT)
            ld h, (ix + F_TGT + 1)
            ld e, (ix + F_OX)
            ld d, (ix + F_OX + 1)
            push hl
            push de
            call lt_s
            pop de
            pop hl
            jp nc, f1_ox_more
            dec de
            jp f1_ox_put
f1_ox_more:
            or a
            sbc hl, de
            jp z, f1_ox_put
            inc de
f1_ox_put:
            ld (ix + F_OX), e
            ld (ix + F_OX + 1), d
            ld l, (ix + F_TGT)
            ld h, (ix + F_TGT + 1)
            or a
            sbc hl, de
            jp nz, f1_omoved
            ld a, (f_c)             ; at his reach
            or a
            jp nz, f1_duel
            ld a, (f_gwait)         ; the guard's choice
            or a
            jp nz, f1_gwait
            ld a, (f_osw)
            cp $25
            jp nz, f1_choose
            ld a, 1
            ld (f_gwait), a
            ld a, $24
            ld (f_osw), a
            jp f1_omoved
f1_choose:
            call st_random          ; Random & 7
            ld a, l
            and 7
            ld b, a
            ld a, (f_body)
            cp $14
            jp nz, f1_attack
            ld a, b
            cp 5
            jp nc, f1_attack
            ld a, $23               ; the player thrusting, < 5: a parry
            ld (f_osw), a
            jp f1_omoved
f1_attack:
            ld a, 2
            ld (f_gwait), a
            ld a, b
            cp 5
            ld a, $22
            jp nc, f1_osw_put
            ld a, 4
            ld (f_gwait), a
            ld a, $25
f1_osw_put:
            ld (f_osw), a
            jp f1_omoved
f1_gwait:
            dec a
            ld (f_gwait), a
            jp f1_omoved
f1_duel:
            ld a, (f_tog)           ; the pair behind: every other pass a step of their swords
            xor 1
            ld (f_tog), a
            jp z, f1_omoved
            ld a, (ix + F_OSW)
            add a, (ix + F_SOSW)
            ld (ix + F_OSW), a
            cp $22
            jp z, f1_osw_neg
            cp $24
            jp nz, f1_dbody
f1_osw_neg:
            ld a, (ix + F_SOSW)
            neg
            ld (ix + F_SOSW), a
f1_dbody:
            ld a, (ix + F_BODY)
            add a, (ix + F_SBODY)
            ld (ix + F_BODY), a
            ld hl, f_lo_b
            cp (hl)
            jp z, f1_body_neg
            inc hl
            cp (hl)
            jp nz, f1_omoved
f1_body_neg:
            ld a, (ix + F_SBODY)
            neg
            ld (ix + F_SBODY), a
f1_omoved:
            ld l, (ix + F_OX)       ; the guard moved: his body a step (26h-28h)
            ld h, (ix + F_OX + 1)
            ld e, (ix + F_OLDOX)
            ld d, (ix + F_OLDOX + 1)
            or a
            sbc hl, de
            jp z, f1_next_c
            ld a, (ix + F_OBODY)
            add a, (ix + F_SOBODY)
            ld (ix + F_OBODY), a
            cp $26
            jp z, f1_ob_neg
            cp $28
            jp nz, f1_next_c
f1_ob_neg:
            ld a, (ix + F_SOBODY)
            neg
            ld (ix + F_SOBODY), a
f1_next_c:
            ld a, (f_c)
            inc a
            cp 2
            jp c, f1_step_c
            ld hl, (f_tgt)          ; the blows, at the guard's reach
            ld de, (f_ox)
            or a
            sbc hl, de
            jp nz, f1_ends
            ld a, (f_gdown)         ; his sword (24h), the player not parrying: the player's
            or a                    ; strength less the guard's blow, back 8 (sound 0Ah)
            jp nz, f1_his_blow
            ld a, (f_osw)
            cp $24
            jp nz, f1_his_blow
            ld a, (f_body)
            cp $13
            jp z, f1_his_blow
            ld hl, P_STRENGTH
            call wget
            ld de, (f_gblow)
            or a
            sbc hl, de
            ex de, hl
            ld hl, P_STRENGTH
            call st_put
            ld hl, (f_x)
            ld de, 9
            push hl
            call lt_s
            pop hl
            jp c, f1_his_blow
            ld de, -8
            add hl, de
            ld (f_x), hl
f1_his_blow:
            ld a, (f_gdown)         ; (his blow landed: sound 0Ah)
            or a
            jp nz, f1_his_q
            ld a, (f_osw)
            cp $24
            jp nz, f1_his_q
            ld a, (f_body)
            cp $13
            jp z, f1_his_q
            ld a, $0A
            call snd_start
f1_his_q:
            ld a, (f_body)          ; the player's thrust, the guard not parrying: his
            cp $14                  ; strength less the player's blow, back 8 (sound 4)
            jp nz, f1_clash
            ld a, (f_osw)
            cp $23
            jp z, f1_clash
            ld a, (f_hcnt)
            ld hl, f_gdown
            or (hl)
            jp nz, f1_clash
            ld hl, (f_gstr)
            ld de, (f_pblow)
            or a
            sbc hl, de
            ld (f_gstr), hl
            ld hl, (f_ox)
            ld de, 8
            add hl, de
            ld (f_ox), hl
            ld a, 4                 ; (sound 4)
            call snd_start
f1_clash:
            ld a, (f_body)          ; a clash, 14h and 24h: sound 0
            cp $14
            jp nz, f1_ends
            ld a, (f_osw)
            cp $24
            jp nz, f1_ends
            xor a
            call snd_start
f1_ends:
            ld a, (f_down)          ; down: the player's strength below 1, or the guard's
            or a
            jp nz, f1_gd
            ld hl, P_STRENGTH
            call wget
            ld de, 1
            call lt_s
            jp nc, f1_gd
            ld a, 1
            ld (f_down), a
f1_gd:
            ld a, (f_gdown)
            or a
            jp nz, f1_until
            ld hl, (f_gstr)
            ld de, 1
            call lt_s
            jp nc, f1_until
            ld a, 1
            ld (f_gdown), a
f1_until:
            ld hl, (f_x)            ; until past (122h), down, or out (0)
            ld de, $122
            call lt_s
            jp nc, f1_over
            ld a, (f_down)
            or a
            jp nz, f1_over
            ld hl, (f_x)
            ld de, 1
            call lt_s
            jp nc, f1_pass
f1_over:
            xor a                   ; $10598(0): the last sound to its end
            call snd_end
            ld a, 1                 ; (A4 - 1408h = 1)
            ld (fading), a
            ld a, (f_down)
            or a
            ld a, 1
            ret nz
            ld hl, (f_x)
            ld de, $0A
            call lt_s
            ld a, 2
            ret c
            inc a
            ret

; $10598(1) if a sound was started ($1D26), once it has had 2 blanks (the ST
; stops it as the next pass draws: its pass is slower than the Next's)
clip:
            ld a, (snd_started)
            or a
            ret z
            ld hl, (blanks)
            ld de, (snd_t0)
            or a
            sbc hl, de
            ld de, 2
            or a
            sbc hl, de
            ret c
            ld a, 1
            jp snd_end

; IX = pair f_c's words (each array two words: c = 0, then 1)
f_ix:
            ld ix, f_vars
            ld a, (f_c)
            or a
            ret z
            inc ix
            inc ix
            ret
; FIGHTERS' frame A at (HL + dx, (IX + F_Y) + dy) on the back page
f_frame:
            push hl
            ld l, a
            ld h, 0
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            or a
            sbc hl, de
            add hl, hl              ; 14 a frame
            ld de, FRAMES
            add hl, de
            ld de, ff_rec + 1
            ld b, 6
ff_word:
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
            djnz ff_word
            pop hl                  ; dx + x, dy + y
            ld de, (ff_rec + 9)
            add hl, de
            ld (ff_rec + 9), hl
            ld l, (ix + F_Y)
            ld h, (ix + F_Y + 1)
            ld de, (ff_rec + 11)
            add hl, de
            ld (ff_rec + 11), hl
            ld hl, ff_rec
            push ix
            call pieces
            pop ix
            ret
; A: the buttons as the ST's A4 - 1432h (1 the left, 2 the right)
f_buttons:
            call right_down         ; (button_down and right_down use BC)
            ld a, 2
            jp nz, fb_left
            xor a
fb_left:
            ld (f_b), a
            call button_down
            ld a, (f_b)
            ret z
            or 1
            ret

; $C294: the strengths: (12h, C1h) 7Ch x 4 in 0Dh, the player's (14h, C2h) x 2 in
; 0Ch; (9Eh, C1h) 7Ch x 4 in 3, the guard's (A0h, C2h) x 2 in 4
bars:
            ld hl, $12
            ld de, $0D7C
            ld bc, $C104
            call bar
            ld hl, P_STRENGTH
            call wget
            ex de, hl
            ld hl, $14
            ld d, $0C
            ld bc, $C202
            call bar
            ld hl, $9E
            ld de, $037C
            ld bc, $C104
            call bar
            ld hl, (f_gstr)
            ex de, hl
            ld hl, $A0
            ld d, 4
            ld bc, $C202
; a bar at (HL, B), E x C in colour D (none if E is not above 0)
bar:
            ld a, e
            or a
            ret z
            bit 7, a
            ret nz
            ld (bp_dx), hl
            ld a, b
            ld (bp_dy), a
            xor a
            ld (bp_dy + 1), a
            ld (bp_w + 1), a
            ld (bp_h + 1), a
            ld a, e
            ld (bp_w), a
            ld a, c
            ld (bp_h), a
            ld a, d
            ld (bp_col), a
            jp fill_rect

; $C31C: the shooting star: on: its place back, 9 right and 5 down, gone past
; y 4Fh; FIGHTERS' (0, 75h) 9 x 5 there, then the tower over it (0, 4Ch) 39h x
; 27h at (67h, 2Ch). Off: the blanks to the next counted down; then Random % 300
; + 400 the next, a new one at (0Fh + Random % 60, 0)
star:
            ld hl, STAR_ON
            call wget
            ld a, h
            or l
            jp z, st_off
            call st_back
            ld hl, STAR_X
            call wget
            ld de, 9
            add hl, de
            ex de, hl
            ld hl, STAR_X
            call st_put
            ld hl, STAR_Y
            call wget
            ld de, 5
            add hl, de
            ex de, hl
            ld hl, STAR_Y
            call st_put
            ld hl, STAR_Y
            call wget
            ld de, $50
            call lt_s
            jp c, st_draw
            ld hl, STAR_ON
            ld de, 0
            call st_put
            jp st_tower
st_draw:
            call st_piece
st_tower:
            ld hl, f_tower
            jp pieces
st_off:
            ld hl, STAR_T
            call wget
            dec hl
            ex de, hl
            ld hl, STAR_T
            call st_put
            ld a, d
            or e
            ret nz
            ld de, 300
            call random
            ld de, 400
            add hl, de
            ex de, hl
            ld hl, STAR_T
            call st_put
            ld hl, STAR_Y
            ld de, 0
            call st_put
            ld hl, STAR_ON
            ld de, 1
            call st_put
            ld de, 60
            call random
            ld de, $0F
            add hl, de
            ex de, hl
            ld hl, STAR_X
            call st_put
st_piece:
            ld hl, STAR_X
            call wget
            ld (f_star + 9), hl
            ld hl, STAR_Y
            call wget
            ld (f_star + 11), hl
            ld hl, f_star
            jp pieces
; the star's place back (10 x 6 from the clean copy)
st_back:
            ld hl, STAR_X
            call wget
            ld (bp_dx), hl
            ld hl, STAR_Y
            call wget
            ld (bp_dy), hl
            ld hl, 10
            ld (bp_w), hl
            ld hl, 5
            ld (bp_h), hl
            jp restore_rect

; ------------------------------------------------------------------ $C478: inside

; The player against a guard on INTERIOR's floor and stairs (y from A4 - 172h's
; table, a word for each 14 of x: the floor A3h, the stairs up to 83h); FSHADOW's
; shadows under them on the floor (x below 6Ch), its two pieces before and after
; them. The guard's strength Random % 50 + 60, his blow Random % 4 + 3; the
; player's swordsmanship / 3 + 1 (+ 2 if Robin's man came: A4 - 186h); his
; strength as the courtyard left it. On the stairs (x 70h-D2h) each of them
; moves 7 every 4th pass, the legs a climb (18h/19h, 29h/26h). Each pass ($CC:
; INTERIOR's rows 58h-C2h again) as the courtyard's, the guard's choice at his
; reach (< 6: a thrust). -> A: 1 the player down, 2 out to the left, 3 through
INTERIOR     EQU 28
FSHADOW     EQU 29
FLOOR       EQU A4 - $172

fight2:
            xor a
            ld (fading), a
            ld a, INTERIOR
            ld hl, 0
            call show_pic
            ld hl, g2_start         ; the variables as the ST sets them
            ld de, g2_vars
            ld bc, g2_vars_end - g2_vars
            ldir
            ld a, (V_PLAYER + 1)    ; his blow: swordsmanship / 3 + 1
            call lord_rec
            ld de, $10
            add hl, de
            call wget
            ld c, 3
            call divs_c
            inc hl
            ld (g2_pblow), hl
            ld de, 4                ; the guard's: Random % 4 + 3
            call random
            ld de, 3
            add hl, de
            ld (g2_gblow), hl
            ld hl, ROBIN_USED       ; Robin's man: + 2
            call wget
            ld a, h
            or l
            jp z, g2_no_robin
            ld hl, (g2_pblow)
            inc hl
            inc hl
            ld (g2_pblow), hl
g2_no_robin:
            ld hl, ROBIN_USED
            ld de, 0
            call st_put
            ld de, 50               ; his strength: Random % 50 + 60
            call random
            ld de, 60
            add hl, de
            ld (g2_gstr), hl
            ld (f_gstr), hl         ; (the bars')
            ld hl, (blanks)
            ld (f_t0), hl
g2_pass:
            ld hl, 0                ; $CC: rows 58h-C2h again
            ld (bp_dx), hl
            ld hl, 320
            ld (bp_w), hl
            ld hl, $58
            ld (bp_dy), hl
            ld hl, $6A
            ld (bp_h), hl
            call restore_rect
            ld hl, (g2_x)
            ld (g2_oldx), hl
            ld a, (g2_delay)        ; moving this pass?
            cp 1
            jp z, g2_move
            dec a
            ld (g2_delay), a
            jp g2_shadows
g2_move:
            ld a, (g2_down)
            or a
            jp nz, g2_shadows
            ld a, (g2_gdown)        ; the guard up and near: back a step
            or a
            jp nz, g2_follow
            ld hl, (g2_gx)
            ld a, (g2_gsp)          ; (a byte)
            ld e, a
            ld d, 0
            or a
            sbc hl, de
            ex de, hl
            ld hl, (g2_x)
            ld bc, $32
            add hl, bc
            call lt_s
            jp c, g2_follow
            ld hl, (g2_x)           ; x > 0Ah + speed: back
            ld a, (g2_sp)           ; (a byte)
            ld e, a
            ld d, 0
            ex de, hl
            ld bc, $0B              ; (x > 0Ah + speed)
            add hl, bc
            ex de, hl
            push hl
            call lt_s
            pop hl
            jp nc, g2_back_ok
            jp g2_shadows
g2_back_ok:
            ld hl, (g2_x)
            ld a, (g2_sp)           ; (a byte)
            ld e, a
            ld d, 0
            or a
            sbc hl, de
            ld (g2_x), hl
            jp g2_shadows
g2_follow:
            ld hl, (ptr_x)          ; towards the pointer by his speed
            ld de, (g2_x)
            push hl
            push de
            call lt_s
            pop de
            pop hl
            jp c, g2_left
            or a
            sbc hl, de
            jp z, g2_shadows
            ld hl, (g2_x)
            ld a, (g2_sp)           ; (a byte)
            ld e, a
            ld d, 0
            add hl, de
            ld (g2_x), hl
            jp g2_shadows
g2_left:
            ld hl, (g2_x)
            ld a, (g2_sp)           ; (a byte)
            ld e, a
            ld d, 0
            or a
            sbc hl, de
            ld (g2_x), hl
g2_shadows:
            ld a, (g2_gsw)          ; the shadows' frames, the frames kept in their bounds
            add a, $0A
            ld (g2_s_gsw), a
            ld a, (g2_body)
            add a, $21
            ld (g2_s_body), a
            ld a, (g2_gbody)
            cp $29
            ld b, $32
            jp nc, g2_sgb
            add a, $0A
            ld b, a
g2_sgb:
            ld a, b
            ld (g2_s_gbody), a
            ld a, (g2_gbody)
            cp $26
            jp c, g2_gb_fix
            cp $2A
            jp c, g2_gb_ok
g2_gb_fix:
            ld a, (g2_gdown)
            or a
            jp nz, g2_gb_ok
            ld a, $26
            ld (g2_gbody), a
            ld a, 1
            ld (g2_gbstep), a
            ld a, $30
            ld (g2_s_gbody), a
g2_gb_ok:
            ld a, (g2_legs)
            cp $18
            ld b, $38
            jp nc, g2_sl
            add a, $21
            ld b, a
g2_sl:
            ld a, b
            ld (g2_s_legs), a
            ld a, (g2_legs)
            cp $15
            jp c, g2_l_fix
            cp $1A
            jp c, g2_l_ok
g2_l_fix:
            ld a, $15
            ld (g2_legs), a
            ld a, 1
            ld (g2_lstep), a
            ld a, $36
            ld (g2_s_legs), a
g2_l_ok:
            ld hl, (g2_x)           ; kept to D2h, the guard up
            ld de, $D3
            call lt_s
            jp c, g2_draw
            ld a, (g2_gdown)
            or a
            jp nz, g2_draw
            ld hl, $D2
            ld (g2_x), hl
g2_draw:
            ld hl, (g2_x)           ; his shadow (on the floor, x < 6Ch)
            ld de, $6C
            call lt_s
            jp nc, g2_gshadow
            ld a, (g2_y)
            cp $A3
            jp nz, g2_gshadow
            ld a, (g2_s_body)
            ld hl, (g2_x)
            ld de, (g2_y)
            call g2_shadow
            ld a, (g2_s_legs)
            ld hl, (g2_x)
            ld de, (g2_y)
            call g2_shadow
g2_gshadow:
            ld hl, (g2_gx)          ; the guard's
            ld de, $6C
            call lt_s
            jp nc, g2_pieces
            ld a, (g2_gdown)
            or a
            jp nz, g2_pieces
            ld a, (g2_gy)
            cp $A3
            jp nz, g2_pieces
            ld a, (g2_s_gsw)
            ld hl, (g2_gx)
            ld de, (g2_gy)
            call g2_shadow
            ld a, (g2_s_gbody)
            ld hl, (g2_gx)
            ld de, (g2_gy)
            call g2_shadow
g2_pieces:
            ld hl, g2_d12           ; FSHADOW's (A4 - D12h's), the guard, the player, FSHADOW's (- D20h's)
            call pieces
            ld a, (g2_gbody)
            ld hl, (g2_gx)
            ld de, (g2_gy)
            call g2_frame
            ld a, (g2_gdown)
            or a
            jp nz, g2_man
            ld a, (g2_gsw)
            ld hl, (g2_gx)
            ld de, (g2_gy)
            call g2_frame
g2_man:
            call clip               ; ($10598(1) if a sound was started)
            ld a, (g2_body)
            ld hl, (g2_x)
            ld de, (g2_y)
            call g2_frame
            ld a, (g2_legs)
            ld hl, (g2_x)
            ld de, (g2_y)
            call g2_frame
            ld hl, g2_d20
            call pieces
            ld hl, (g2_gstr)
            ld (f_gstr), hl
            call bars
g2_wait:
            ld hl, (blanks)
            ld de, (f_t0)
            or a
            sbc hl, de
            ld de, 4
            or a
            sbc hl, de
            jp nc, g2_show
            call idle
            jp g2_wait
g2_show:
            call present
            ld hl, (blanks)
            ld (f_t0), hl
            call pointer_move       ; $4D26
            call f_buttons
            ld (f_b), a
            cp 2                    ; the right: a parry; the left: a thrust (once a press)
            jp c, g2_bleft
            ld a, $13
            ld (g2_body), a
            jp g2_legstep
g2_bleft:
            or a
            jp z, g2_bup
            ld a, (g2_down)
            ld hl, g2_held
            or (hl)
            jp nz, g2_bup
            ld a, 1
            ld (g2_hcnt), a
            ld a, (f_b)
            cp 1
            jp nz, g2_legstep
            ld a, $14
            ld (g2_body), a
            ld a, 1
            ld (g2_held), a
            jp g2_legstep
g2_bup:
            ld a, (g2_hcnt)
            or a
            jp nz, g2_bcnt
            ld a, $12
            ld (g2_body), a
            ld a, (f_b)
            or a
            jp nz, g2_legstep
            xor a
            ld (g2_held), a
            jp g2_legstep
g2_bcnt:
            dec a
            ld (g2_hcnt), a
g2_legstep:
            ld hl, (g2_x)           ; moved: on the floor a step (15h-17h), on the stairs a climb
            ld de, (g2_oldx)
            or a
            sbc hl, de
            jp z, g2_guard
            ld hl, (g2_x)
            call on_floor
            jp nc, g2_climb
            ld a, 1
            ld (g2_sp), a
            ld (g2_delay), a
            ld a, (g2_legs)
            cp $18
            jp c, g2_walk
            ld a, $15
            ld (g2_legs), a
            ld a, 1
            ld (g2_lstep), a
g2_walk:
            ld a, (g2_lstep)
            ld b, a
            ld a, (g2_legs)
            add a, b
            ld (g2_legs), a
            cp $15
            jp z, g2_lneg
            cp $17
            jp nz, g2_guard
g2_lneg:
            ld a, (g2_lstep)
            neg
            ld (g2_lstep), a
            jp g2_guard
g2_climb:
            ld a, 7
            ld (g2_sp), a
            ld a, 4
            ld (g2_delay), a
            ld a, (g2_legs)
            cp $18
            ld a, $18
            jp nz, g2_climb_put
            inc a
g2_climb_put:
            ld (g2_legs), a
g2_guard:
            ld hl, (g2_gx)          ; the guard: towards x + 32h
            ld (g2_goldx), hl
            ld hl, (g2_x)
            ld de, $32
            add hl, de
            ld (g2_tgt), hl
            ld a, (g2_gdelay)
            cp 1
            jp nz, g2_gwaitd
            ld a, (g2_gdown)
            or a
            jp nz, g2_gwaitd
            ld hl, (g2_gx)          ; tgt < gx + speed: left; else right
            ld a, (g2_gsp)          ; (a byte)
            ld e, a
            ld d, 0
            add hl, de
            ex de, hl
            ld hl, (g2_tgt)
            call lt_s
            ld hl, (g2_gx)
            ld a, (g2_gsp)          ; (a byte)
            ld e, a
            ld d, 0
            jp nc, g2_gright
            or a
            sbc hl, de
            jp g2_gput
g2_gright:
            add hl, de
g2_gput:
            ld (g2_gx), hl
            jp g2_gstate
g2_gwaitd:
            ld hl, g2_gdelay
            dec (hl)
g2_gstate:
            ld a, (g2_gdown)
            or a
            jp nz, g2_gfall
            call g2_near            ; at his reach: his choice
            jp nc, g2_gmoved
            ld a, (g2_gwait)
            or a
            jp nz, g2_gwdec
            ld a, (g2_gsw)
            cp $25
            jp nz, g2_choose
            ld a, 1
            ld (g2_gwait), a
            ld a, $24
            ld (g2_gsw), a
            jp g2_gmoved
g2_choose:
            call st_random
            ld a, l
            and 7
            ld b, a
            ld a, (g2_body)
            cp $14
            jp nz, g2_attack
            ld a, b
            cp 5
            jp nc, g2_attack
            ld a, $23
            ld (g2_gsw), a
            jp g2_gmoved
g2_attack:
            ld a, 2
            ld (g2_gwait), a
            ld a, b
            cp 6
            ld a, $22
            jp nc, g2_gsw_put
            ld a, 4
            ld (g2_gwait), a
            ld a, $25
g2_gsw_put:
            ld (g2_gsw), a
            jp g2_gmoved
g2_gwdec:
            dec a
            ld (g2_gwait), a
g2_gmoved:
            ld hl, (g2_gx)          ; moved: his body a step, or a climb
            ld de, (g2_goldx)
            or a
            sbc hl, de
            jp z, g2_floor
            ld hl, (g2_gx)
            call on_floor
            jp nc, g2_gclimb
            ld a, 1
            ld (g2_gsp), a
            ld (g2_gdelay), a
            ld a, (g2_gbody)
            cp $29
            jp nz, g2_gwalk
            ld a, $26
            ld (g2_gbody), a
            ld a, 1
            ld (g2_gbstep), a
g2_gwalk:
            ld a, (g2_gbstep)
            ld b, a
            ld a, (g2_gbody)
            add a, b
            ld (g2_gbody), a
            cp $26
            jp z, g2_gbneg
            cp $28
            jp nz, g2_floor
g2_gbneg:
            ld a, (g2_gbstep)
            neg
            ld (g2_gbstep), a
            jp g2_floor
g2_gclimb:
            ld a, 7
            ld (g2_gsp), a
            ld a, 4
            ld (g2_gdelay), a
            ld a, (g2_gbody)
            cp $29
            ld a, $29
            jp nz, g2_gc_put
            ld a, $26
g2_gc_put:
            ld (g2_gbody), a
            jp g2_floor
g2_gfall:
            cp 1                    ; down: 2Ah, then 2Bh
            ld a, $2B
            jp nz, g2_gfall_put
            ld a, 2
            ld (g2_gdown), a
            ld a, $2A
g2_gfall_put:
            ld (g2_gbody), a
g2_floor:
            ld hl, (g2_x)           ; y from the floor's table
            call floor_y
            ld (g2_y), hl
            ld a, (g2_gdown)
            or a
            jp z, g2_gfloor
            ld a, (g2_gy)           ; down on the stairs: sliding, 4 a pass, to A3h
            cp $84
            jp c, g2_blows
            cp $A3
            jp nc, g2_blows
            add a, 4
            ld (g2_gy), a
            ld a, $2A
            ld (g2_gbody), a
            jp g2_blows
g2_gfloor:
            ld hl, (g2_gx)
            call floor_y
            ld (g2_gy), hl
g2_blows:
            call g2_near
            jp nc, g2_ends
            ld a, (g2_gdown)        ; his sword, the player not parrying
            or a
            jp nz, g2_pblow_q
            ld a, (g2_gsw)
            cp $24
            jp nz, g2_pblow_q
            ld a, (g2_body)
            cp $13
            jp z, g2_pblow_q
            ld hl, P_STRENGTH
            call wget
            ld de, (g2_gblow)
            or a
            sbc hl, de
            ex de, hl
            ld hl, P_STRENGTH
            call st_put
            ld hl, (g2_x)
            ld de, 9
            push hl
            call lt_s
            pop hl
            jp c, g2_pblow_q
            ld de, -8
            add hl, de
            ld (g2_x), hl
g2_pblow_q:
            ld a, (g2_gdown)        ; (his blow landed: sound 0Ah)
            or a
            jp nz, g2_his_q
            ld a, (g2_gsw)
            cp $24
            jp nz, g2_his_q
            ld a, (g2_body)
            cp $13
            jp z, g2_his_q
            ld a, $0A
            call snd_start
g2_his_q:
            ld a, (g2_body)         ; his thrust, the guard not parrying (sound 4)
            cp $14
            jp nz, g2_clash
            ld a, (g2_gsw)
            cp $23
            jp z, g2_clash
            ld a, (g2_hcnt)
            ld hl, g2_gdown
            or (hl)
            jp nz, g2_clash
            ld hl, (g2_gstr)
            ld de, (g2_pblow)
            or a
            sbc hl, de
            ld (g2_gstr), hl
            ld hl, (g2_gx)
            ld de, 8
            add hl, de
            ld (g2_gx), hl
            ld a, 4
            call snd_start
g2_clash:
            ld a, (g2_body)         ; a clash: sound 0
            cp $14
            jp nz, g2_ends
            ld a, (g2_gsw)
            cp $24
            jp nz, g2_ends
            xor a
            call snd_start
g2_ends:
            ld a, (g2_down)
            or a
            jp nz, g2_gd
            ld hl, P_STRENGTH
            call wget
            ld de, 1
            call lt_s
            jp nc, g2_gd
            ld a, 1
            ld (g2_down), a
g2_gd:
            ld a, (g2_gdown)
            or a
            jp nz, g2_until
            ld hl, (g2_gstr)
            ld de, 1
            call lt_s
            jp nc, g2_until
            ld a, 1
            ld (g2_gdown), a
g2_until:
            ld hl, (g2_x)
            ld de, $122
            call lt_s
            jp nc, g2_over
            ld a, (g2_down)
            or a
            jp nz, g2_over
            ld hl, (g2_x)
            ld de, 1
            call lt_s
            jp nc, g2_pass
g2_over:
            xor a                   ; $10598(0)
            call snd_end
            ld a, 1
            ld (fading), a
            ld a, (g2_down)
            or a
            ld a, 1
            ret nz
            ld hl, (g2_x)
            ld de, $0A
            call lt_s
            ld a, 2
            ret c
            inc a
            ret

; carry if at his reach: x + 32h + speed > the guard's x - his speed
g2_near:
            ld hl, (g2_gx)
            ld a, (g2_gsp)          ; (a byte)
            ld e, a
            ld d, 0
            or a
            sbc hl, de
            ex de, hl
            ld hl, (g2_tgt)
            ld a, (g2_sp)
            ld c, a
            ld b, 0
            add hl, bc
            ex de, hl
            jp lt_s                 ; (gx - gsp < tgt + sp)
; NC if HL (an x) is on the stairs (70h-D2h)
on_floor:
            push hl
            ld de, $70
            call lt_s
            pop hl
            ret c
            ld de, $D3
            call lt_s
            ccf
            ret
; HL = the floor's y at x HL (A4 - 172h's word x / 14)
floor_y:
            ld c, 14
            call divs_c
            add hl, hl
            ld de, FLOOR
            add hl, de
            jp wget
; FIGHTERS' frame A at (HL + dx, DE + dy)
g2_frame:
            ld ix, g2_y_tmp
            ld (ix + 0), e
            ld (ix + 1), d
            ld ix, g2_y_tmp - F_Y
            jp f_frame
; FSHADOW's frame A's plane 0 in colour 0 at (HL + dx, DE + 2 + dy)
g2_shadow:
            inc de
            inc de
            push de
            push hl
            call g2_rec
            pop hl
            ld de, (bp_dx)
            add hl, de
            ld (bp_dx), hl
            pop hl
            ld de, (bp_dy)
            add hl, de
            ld (bp_dy), hl
            ld a, FSHADOW
            call pic_slot
            ld (bp_slot), a
            xor a
            ld (bp_plane), a
            ld (bp_col), a
            jp blit_plane
; frame A's record to bp_sx ... bp_dy
g2_rec:
            ld l, a
            ld h, 0
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            or a
            sbc hl, de
            add hl, hl
            ld de, FRAMES
            add hl, de
            ld de, bp_sx
            ld b, 6
gr_word:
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
            djnz gr_word
            ret

; ------------------------------------------------------------------ helpers (as ov_ai's)

wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
            ret

; HL = the side's lord's field DE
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
            ld e, c                 ; (C signed)
            ld a, c
            rla
            sbc a, a
            ld d, a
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
            ld de, bp_sx
            ld bc, 12
            ldir
            push hl
            call blit_sprite
            pop hl
            jp pieces


; ------------------------------------------------------------------ the overlay's own

F_X         EQU 0                   ; each two words: c = 0 (the player's pair), c = 1
F_Y         EQU 4
F_BODY      EQU 8
F_LEGS      EQU 12
F_OSW       EQU 16
F_OBODY     EQU 20
F_OX        EQU 24
F_SLEGS     EQU 28
F_SBODY     EQU 32
F_SOSW      EQU 36
F_SOBODY    EQU 40
F_OLDX      EQU 44
F_OLDOX     EQU 48
F_TGT       EQU 52
f_x         EQU f_vars + F_X
f_body      EQU f_vars + F_BODY
f_legs      EQU f_vars + F_LEGS
f_osw       EQU f_vars + F_OSW
f_obody     EQU f_vars + F_OBODY
f_ox        EQU f_vars + F_OX
f_tgt       EQU f_vars + F_TGT
f_start:    dw $3C, $1E, $A3, $A1, $12, 0, $15, 0, $22, $22, $26, $26, $10E, $118
            dw 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0
f_vars:     ds 56
f_vars_end:
f_bounds_robin: db 0, 2, 3, 5      ; his man's body (lo, hi), legs (lo, hi): Robin's
f_bounds_own:   db 8, $0A, $0B, $0D
f_lo_b:     db 0
f_hi_b:     db 0
f_lo_l:     db 0
f_hi_l:     db 0
f_legs_p:   db $15, $17
f_gate:     db FIGHTERS             ; A4 - D2Eh's: the gate's edge
            dw 67, 129, 14, 70, 305, 117
            db 0
f_tower:    db FIGHTERS
            dw 0, $4C, $39, $27, $67, $2C
            db 0
f_star:     db FIGHTERS
            dw 0, $75, 9, 5, 0, 0
            db 0
ff_rec:     db FIGHTERS
            ds 12
            db 0
f_c:        db 0
f_b:        db 0
f_down:     db 0
f_gdown:    db 0
f_cnt18:    dw 0
f_held:     db 0
f_hcnt:     db 0
f_gwait:    dw 0
f_tog:      dw 0
f_t0:       dw 0
f_gstr:     dw 0
f_pblow:    dw 0
f_gblow:    dw 0
g2_start:   dw $14, 0, $A3, $10E, 0, $85         ; x, oldx, y, gx, goldx, gy
            db $12, $15, 1, 1, 1                ; body, legs, lstep, sp, delay
            db $22, $26, 1, 1, 1, 0             ; gsw, gbody, gbstep, gsp, gdelay, gwait
            db 0, 0, 0, 0                       ; down, gdown, held, hcnt
g2_vars:
g2_x:       dw 0
g2_oldx:    dw 0
g2_y:       dw 0
g2_gx:      dw 0
g2_goldx:   dw 0
g2_gy:      dw 0
g2_body:    db 0
g2_legs:    db 0
g2_lstep:   db 0
g2_sp:      db 0
g2_delay:   db 0
g2_gsw:     db 0
g2_gbody:   db 0
g2_gbstep:  db 0
g2_gsp:     db 0
g2_gdelay:  db 0
g2_gwait:   db 0
g2_down:    db 0
g2_gdown:   db 0
g2_held:    db 0
g2_hcnt:    db 0
g2_vars_end:
g2_tgt:     dw 0
g2_gstr:    dw 0
g2_pblow:   dw 0
g2_gblow:   dw 0
g2_s_gsw:   db 0
g2_s_body:  db 0
g2_s_gbody: db 0
g2_s_legs:  db 0
g2_y_tmp:   dw 0
g2_d12:     db FSHADOW              ; A4 - D12h's
            dw 278, 32, 37, 95, 134, 81
            db 0
g2_d20:     db FSHADOW              ; A4 - D20h's
            dw 294, 128, 16, 56, 304, 102
            db 0
rd_t:       db 0
rd_d:       db 0
rd_r:       db 0
rd_cnt:       dw 0
rd_l:       db 0                ; the lady held there (FFh none)
rd_h:       db 0                ; her house's lord
rs_l:       db 0
of_t:       db 0
oq_item:    db 0
oq_lit:     db 0
oq_lit_y:   db 0
oq_row_y:   db 0
la_t:       db 0
la_n:       db 0
lh_l:       db 0
lw_l:       db 0
lw_p:       db 0
lw_s:       db 0
lt_h:       db 0
lt_p:       db 0
lt_n:       db 0
pr_p:       db 0
pr_home:    db 0
pr_best:    db 0
pr_n:       db 0
lf_h:       db 0
lf_t:       db 0
ll_l:       db 0
ll_h:       db 0
ll_k:       db 0
pg_type:    db 0
fa1:        dw 0
fa2:        dw 0
fa3:        dw 0
num_buf:    ds 32
