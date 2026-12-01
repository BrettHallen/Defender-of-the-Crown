; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_conq.asm: an overlay (8K at 2000h, in slot 1 while it runs): the player's
; Seek Conquest ($3054), as DOC.TOS has it (its addresses in the comments):
; the campaign's menu over the map ($2F62: Move Army, Transfer Men, Read Map,
; See Robin, Continue; a territory clicked: the army there), the move and its
; checks ($220E, $2D96), the attack on a fellow Saxon's land asked about
; ($26EE), Robin in Sherwood ($D550); the battle itself is ov_ai's ($235A).

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp o_seek               ; 2000h: seek_conquest ($3054) -> A: 1 the turn over
            jp see_robin            ; 2003h: see_robin ($D550(A)), for Go Raiding's map

; ------------------------------------------------------------------ $3054: Seek Conquest

; the campaign: the menu again until Continue, or the turn over (a battle, or
; five things done); A: 1 the turn over, 0 the orders again
o_seek:
            xor a
            ld (sk_moves), a
            ld (sk_t), a
            ld (sk_done), a
            ld hl, A4 - $1160       ; (the campaign on)
            ld de, 1
            call st_put
            call map_draw           ; $F442(1)
sk_loop:
            call camp_menu          ; $2EB4
            cp 6
            jp nz, sk_r
            ld a, (A4 - $1162 + 1)  ; a territory clicked: the army there
            ld (sk_t), a
            ld a, 1
            jp sk_move
sk_r:
            cp 1
            jp nz, sk_2
            xor a
            ld (sk_t), a
sk_move:
            ld a, (sk_t)
            call move_army          ; $220E
            cp $FF
            jp z, sk_check
            cp 1
            jp nz, sk_8
            ld a, (V_PLAYER + 1)    ; his own land: from home, not next to where the army
            call lord_rec           ; was ($5BD2, $E604): 2
            ld de, 6
            add hl, de
            push hl
            call wget
            ex de, hl
            pop hl
            inc hl
            inc hl
            call wget
            or a
            sbc hl, de
            jp nz, sk_one
            ld a, (V_PLAYER + 1)
            call army_rec
            push hl
            call wget               ; (where)
            ld a, l
            ld (sk_a), a
            pop hl
            inc hl
            inc hl
            call wget               ; (where it was)
            ld b, l
            ld a, (sk_a)
            call next_to
            jp nz, sk_one
            ld hl, sk_moves
            inc (hl)
            inc (hl)
            jp sk_check
sk_8:
            cp 8
            jp z, sk_one
            cp 6
            jp nz, sk_over
            ld a, (V_PLAYER + 1)    ; $0666: the army back where it was
            call army_rec
            push hl
            inc hl
            inc hl
            call wget
            ex de, hl
            pop hl
            push de
            call st_put
            ld a, (V_PLAYER + 1)
            call lord_rec
            ld de, 8
            add hl, de
            pop de
            call st_put
sk_over:
            ld a, 1
            ld (sk_done), a
            jp sk_check
sk_one:
            ld hl, sk_moves
            inc (hl)
            jp sk_check
sk_2:
            cp 2
            jp nz, sk_5
            call transfer           ; $0ED0
            or a
            jp z, sk_check
            ld a, (sk_moves)
            or a
            jp z, sk_check
            jp sk_one
sk_5:
            cp 5                    ; Continue
            jp nz, sk_4
            ld hl, A4 - $1160
            ld de, 0
            call st_put
            jp sk_one
sk_4:
            cp 4
            jp nz, sk_3
            ld a, 2                 ; See Robin
            call see_robin          ; $D550(2)
            ld a, (sk_moves)
            cp 3
            jp c, sk_one
            jp sk_check
sk_3:
            call map_menu           ; Read Map ($F1C8)
sk_check:
            ld a, (sk_moves)        ; five things done: the turn over
            cp 5
            jp c, sk_more
            ld a, 1
            ld (sk_done), a
sk_more:
            ld a, (sk_done)
            or a
            ret nz
            ld hl, (A4 - $1160)
            ld a, h
            or l
            jp nz, sk_loop
            xor a
            ret

; ------------------------------------------------------------------ $0ED0: Transfer Men

; where the army is: not his: D+19FC (his name, its name), A = 0; else the map
; ($F442(0)), Buy Army's counts set from the garrison there ($DA2C), the
; panel ($0BF2) until Continue, each line moving its men ($1116) the way the
; arrow points (A4 - 1130h: 0 the garrison to the army); the map's corner put
; back; A = 1
transfer:
            ld hl, A4 - $1132       ; (the panel drawn whole the first time)
            ld de, 1
            call st_put
            ld hl, A4 - $1130
            ld de, 0
            call st_put
            ld a, (V_PLAYER + 1)
            call army_rec
            call wget
            ld a, l
            ld (tr_p), a
            call terr_rec
            call wget
            ld a, (V_PLAYER + 1)
            cp l
            jp nz, tr_not
            ld a, h
            or a
            jp z, tr_his
tr_not:
            ld a, (V_PLAYER + 1)
            call lord_name
            ld (fa1), hl
            ld a, (tr_p)
            call terr_name
            ld (fa2), hl
            ld hl, A4 + $19FC
            call page
            xor a
            ret
tr_his:
            call map_redraw         ; $F442(0)
            ld a, (tr_p)            ; $DA2C: Buy Army's counts, the garrison's
            call garr_rec
            ld (tr_from), hl
            ld bc, 4
            ld hl, A4 - $1156
            call tr_had
            ld bc, 6
            ld hl, A4 - $1158
            call tr_had
            ld bc, 8
            ld hl, A4 - $115A
            call tr_had
            ld hl, A4 - $115C
            ld de, 0
            call st_put
            call pointer_off
            call keep_screen        ; (the map's corner kept: $47E2 to scratch slot 0)
tr_loop:
            call tr_panel           ; $0BF2
            cp 4
            jp z, tr_done
            ld hl, A4 - $1132
            ld de, 0
            call st_put
            add a, a                ; the line's field: +4, +6, +8
            add a, 2
            ld (tr_f), a
            ld a, (tr_p)
            call garr_rec
            ld (tr_from), hl
            ld a, (V_PLAYER + 1)
            call army_rec
            ld (tr_to), hl
            ld a, (A4 - $1130 + 1)
            or a
            jp z, tr_move
            ld hl, (tr_from)
            ld de, (tr_to)
            ld (tr_to), hl
            ld (tr_from), de
tr_move:
            ld a, (tr_f)
            ld e, a
            ld d, 0
            ld hl, (tr_from)
            add hl, de
            ld (tr_from), hl
            ld hl, (tr_to)
            add hl, de
            ld (tr_to), hl
            call move_men           ; $1116
            jp tr_loop
tr_done:
            ld hl, 0                ; the map's corner put back
            ld (bp_dx), hl
            ld (bp_dy), hl
            ld hl, $90
            ld (bp_w), hl
            ld hl, $38
            ld (bp_h), hl
            call restore_rect
            call jshow
            ld a, 1
            ret

; the garrison's field BC (tr_from: its record) to HL
tr_had:
            push hl
            ld hl, (tr_from)
            add hl, bc
            call wget
            ex de, hl
            pop hl
            jp st_put

; $1116: the right button: 5 (if there are), the left: 1 (if there is), else
; what there is; from tr_from to tr_to (none: $306, silent: the ST's does nothing)
move_men:
            ld hl, (tr_from)
            call wget
            ld a, (tr_btn)
            cp 2
            jp nz, mm_left
            ld de, 5
            call mm_ge
            jp nc, mm_n
            jp mm_all
mm_left:
            cp 1
            jp nz, mm_all
            ld de, 1
            call mm_ge
            jp nc, mm_n
mm_all:
            ex de, hl               ; (DE: all there is)
mm_n:
            ld a, d
            or e
            ret z
            ld (tr_n), de           ; ($2A0: silent, the ST's does nothing)
            ld hl, (tr_from)
            push hl
            call wget
            ld de, (tr_n)
            or a
            sbc hl, de
            ex de, hl
            pop hl
            call st_put
            ld hl, (tr_to)
            push hl
            call wget
            ld de, (tr_n)
            add hl, de
            ex de, hl
            pop hl
            jp st_put
; NC if HL >= DE (signed), HL and DE kept (lt_s turns their top bits)
mm_ge:
            push hl
            push de
            call lt_s
            pop de
            pop hl
            ret

; $0BF2: the panel: the first time MENUSPR's (0, 90h) 8Fh x 37h at (0, 0) and
; its first line's word (a castle there: D+19E8, else D+19F2) centred in 0Ah
; from 26h at 7 in colour 0Eh; else the numbers' places cleared (colour 9,
; 20h x 16h at 0Ch and 5Dh, from 10h); the garrison's men at 0Ch, the army's at
; 5Dh, a line each from 10h ($50FC, colour 0); $5F62(1Dh, 10h, 7Eh, 2Fh, 8, 5)
; until the button on a line (tr_btn: which), the first line's place
; (1Ch-7Fh, 3-10h) turning the arrow -> A: the line
tr_panel:
            call pointer_off
            ld hl, (A4 - $1132)
            ld a, h
            or l
            jp z, tp_clear
            ld a, PIC_MENUSPR
            ld hl, tr_box
            call piece
            call jshow              ; (the panel first, as the ST's shows it)
            ld a, (tr_p)
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            ld hl, A4 + $19E8
            jp nz, tp_word
            ld hl, A4 + $19F2
tp_word:
            push hl
            ld a, $0E
            ld (tx_col), a
            xor a
            ld (tx_flag), a
            ld hl, $0A
            ld (tx_width), hl
            ld hl, $26
            ld (tx_x), hl
            ld hl, 7
            ld (tx_y), hl
            pop hl
            call text_centred
            jp tp_numbers
tp_clear:
            ld a, 9
            ld (bp_col), a
            ld hl, $10
            ld (bp_dy), hl
            ld hl, $20
            ld (bp_w), hl
            ld hl, $16
            ld (bp_h), hl
            ld hl, $0C
            ld (bp_dx), hl
            call fill_rect
            ld a, 9                 ; (fill_rect leaves bp_col changed)
            ld (bp_col), a
            ld hl, $10
            ld (bp_dy), hl
            ld hl, $20
            ld (bp_w), hl
            ld hl, $16
            ld (bp_h), hl
            ld hl, $5D
            ld (bp_dx), hl
            call fill_rect
tp_numbers:
            xor a
            ld (tx_col), a
            ld a, $10
            ld (tr_y), a
            ld a, 4
tp_row:
            ld (tr_f), a
            ld a, (tr_p)            ; the garrison's
            call garr_rec
            ex de, hl
            ld hl, $0C
            call tp_num
            ld a, (V_PLAYER + 1)    ; the army's
            call army_rec
            ex de, hl
            ld hl, $5D
            call tp_num
            ld a, (tr_y)
            add a, 8
            ld (tr_y), a
            ld a, (tr_f)
            add a, 2
            cp 10
            jp c, tp_row
            call jshow
            ld hl, $1D              ; the lines
            ld (pl_x0), hl
            ld hl, $7E
            ld (pl_x1), hl
            ld a, $10
            ld (pl_y0), a
            ld a, $2F
            ld (pl_y1), a
            ld a, 8
            ld (pl_rh), a
            xor a
            ld (pl_map), a
            ld a, 1
            ld (pl_hdr), a
            call poll
            push af
            xor a
            ld (pl_hdr), a
            ld a, 1                 ; (which button: 2 the right)
            ld (tr_btn), a
            call right_down
            jp z, tp_btn
            ld a, 2
            ld (tr_btn), a
tp_btn:
            pop af
            ret
; the record at DE's field tr_f at (HL, tr_y) ($50FC, in tx_col)
tp_num:
            ld (tx_x), hl
            ld a, (tr_y)
            ld l, a
            ld h, 0
            ld (tx_y), hl
            ld a, (tr_f)
            ld l, a
            ld h, 0
            add hl, de
            call wget
            jp number
tr_box:     dw 0, $90, $8F, $37, 0, 0
tr_arrow:   dw 0, $8B, $0C, 4, $48, 7
tr_head:    dw $48, $90, $47, $0F, $48, 0

; the arrow turned (A4 - 1130h: 1 - it): 1: MENUSPR's (0, 8Bh) 0Ch x 4 at (48h,
; 7); 0: its first line's (48h, 90h) 47h x 0Fh again at (48h, 0); shown
turn_arrow:
            ld hl, (A4 - $1130)
            ld a, h
            ld h, l
            ld l, a
            ex de, hl
            ld hl, 1
            or a
            sbc hl, de
            ex de, hl
            ld hl, A4 - $1130
            call st_put
            call pointer_off
            ld a, (A4 - $1130 + 1)
            or a
            ld hl, tr_arrow
            jp nz, ta_draw
            ld hl, tr_head
ta_draw:
            ld a, PIC_MENUSPR
            call piece
            call jshow
            call pointer_on
            jp wait_release

; ------------------------------------------------------------------ $2EB4, $2F62: the menu

; MENUSPR's (0, 0) 90h x 38h over the map's corner; $5F62(18h, 8, 7Eh, 2Fh, 8,
; 5): A = the line (1-5); off it, COMMAP's colour under the pointer: A4 -
; 1162h = its territory ($4EFC), A = 6
camp_menu:
            call map_redraw         ; $F442(0)
            call pointer_off
            ld a, PIC_MENUSPR
            ld hl, cm_box
            call piece
            call jshow
            ld hl, $18
            ld (pl_x0), hl
            ld hl, $7E
            ld (pl_x1), hl
            ld a, 8
            ld (pl_y0), a
            ld a, $2F
            ld (pl_y1), a
            ld a, 8
            ld (pl_rh), a
            ld a, 1
            ld (pl_map), a
            call poll               ; ($300: silent, the ST's does nothing)
            cp 6
            ret c
            call colour_terr        ; $4EFC
            ld e, a                 ; (FFh: none, as the ST's -1)
            ld d, 0
            cp $FF
            jp nz, cm_terr
            ld d, a
cm_terr:
            ld hl, A4 - $1162
            call st_put
            ld a, 6
            ret
cm_box:     dw 0, 0, $90, $38, 0, 0

; ------------------------------------------------------------------ $220E: Move Army

; A = the territory (0: picked on the map): none in the army, or a castle with
; no catapults (not his own): the ST's pages, FFh; the territory chosen
; ($2D96: FFh none); the army there ($0564); a fellow Saxon's land asked
; about first ($2660: 8 if not); then the battle (ov_ai's $235A) -> A
move_army:
            ld (ma_t), a
            ld a, (ma_t)            ; (its owner)
            call terr_rec
            call wget
            ld a, l
            ld (ma_o), a
            ld a, (V_PLAYER + 1)    ; $07F0: no one in the army
            call army_rec
            ld de, 4
            add hl, de
            push hl
            call wget
            ex (sp), hl
            inc hl
            inc hl
            call wget
            pop de
            ld a, h
            or l
            or d
            or e
            jp nz, ma_catapults
            call ma_his
            jp z, ma_catapults
            ld hl, A4 + $1C04
            jp ma_refused
ma_catapults:
            ld a, (ma_t)            ; a castle, no catapults, not his
            call terr_rec
            inc hl
            inc hl
            call wget
            ld a, h
            or l
            jp z, ma_where
            ld a, (V_PLAYER + 1)
            call army_rec
            ld de, 8
            add hl, de
            call wget
            ld a, h
            or l
            jp nz, ma_where
            call ma_his
            jp z, ma_where
            ld hl, A4 + $1C3E
ma_refused:
            push hl
            ld a, (V_PLAYER + 1)
            call lord_name
            ld (fa1), hl
            pop hl
            call page
            ld a, $FF
            ret
ma_where:
            ld a, (ma_t)
            call choose_terr        ; $2D96
            cp $FF
            ret z
            ld (ma_t), a
            ld a, 1                 ; $10512(1): its sound
            call snd_play
            ld a, (V_PLAYER + 1)    ; $0564: he and his army there
            call lord_rec
            ld de, 8
            add hl, de
            ld a, (ma_t)
            ld e, a
            ld d, 0
            call st_put
            ld a, (V_PLAYER + 1)
            call army_rec
            push hl
            call wget
            ex de, hl
            pop hl
            push hl
            inc hl
            inc hl
            call st_put
            pop hl
            ld a, (ma_t)
            ld e, a
            ld d, 0
            call st_put
            ld a, (ma_t)            ; the owner now
            call terr_rec
            call wget
            ld a, l
            ld (ma_o), a
            ld b, a                 ; another lord's: $2660
            ld a, (V_PLAYER + 1)
            cp b
            jp z, ma_attack
            ld a, b
            cp $FF
            jp z, ma_attack
            call fellow_saxon
            or a
            ld a, 8
            ret nz
ma_attack:
            ld a, (ma_t)
            jp player_attack        ; $235A
; Z if the territory's owner is the player
ma_his:
            ld a, (V_PLAYER + 1)
            ld b, a
            ld a, (ma_o)
            cp b
            ret

; $2D96: territory A (0: picked on the map, $4E0C(0)) for the army: the
; question's own box: Robin ($D550(2)), and again; none, or where the army is
; and his own: D+1E2E, FFh; his home: it; next to where he is ($E604), or
; there: it; else D+1E3E, and again
choose_terr:
            ld (ct_t), a
            ld a, (V_PLAYER + 1)
            call lord_rec
            ld de, 8
            add hl, de
            call wget
            ld a, l
            ld (ct_w), a
ct_loop:
            ld a, (ct_t)
            or a
            jp nz, ct_have
            call map_redraw         ; $4E0C(0): $F442(0), $4E26
            call pick_on_map
            ld (ct_t), a
            or a
            jp nz, ct_have
            ld a, 2
            call see_robin
            jp ct_loop
ct_have:
            cp $FF
            jp z, ct_none
            ld b, a
            ld a, (ct_w)
            cp b
            jp nz, ct_home
            ld a, b
            call terr_rec
            call wget
            ld a, (V_PLAYER + 1)
            cp l
            jp nz, ct_home
            ld a, h
            or a
            jp nz, ct_home
ct_none:
            ld hl, A4 + $1E2E
            call page
            ld a, $FF
            ret
ct_home:
            ld a, (V_PLAYER + 1)
            call lord_rec
            ld de, 6
            add hl, de
            call wget
            ld a, (ct_t)
            cp l
            ret z
            ld a, (ct_w)
            ld b, a
            ld a, (ct_t)
            call next_to
            ld a, (ct_t)
            ret nz
            ld b, a
            ld a, (ct_w)
            cp b
            ld a, b
            ret z
            ld hl, A4 + $1E3E
            call page
            xor a
            ld (ct_t), a
            jp ct_loop

; $E604: NZ if territory B is one of territory A's neighbours (+1Ch, 7 words)
next_to:
            push bc
            call terr_rec
            ld de, $1C
            add hl, de
            pop bc
            ld c, 7
nt_next:
            push hl
            call wget
            ld a, h
            or a
            jp nz, nt_no
            ld a, l
            cp b
            jp z, nt_yes
nt_no:
            pop hl
            inc hl
            inc hl
            dec c
            jp nz, nt_next
            xor a
            ret
nt_yes:
            pop hl
            or 1
            ret

; $2660: the territory's owner a Saxon (not asked yet this game, A4 - 1164h):
; $26EE asks; its first line: A = 1 (not attacked); else the question not
; again, and the player's leadership (+0Eh) 1; A = 0
fellow_saxon:
            ld a, (ma_o)
            cp 4
            jp nc, fs_no
            ld hl, (A4 - $1164)
            ld a, h
            or l
            jp nz, fs_no
            call ask_saxon
            cp 1
            ret z
            ld hl, A4 - $1164
            ld de, 1
            call st_put
            ld a, (V_PLAYER + 1)
            call lord_rec
            ld de, $0E
            add hl, de
            ld de, 1
            call st_put
fs_no:
            xor a
            ret

; $26EE: MENUSPR's (91h, 79h) AEh x 2Eh at (47h, 53h) on the map, D+1C9C (his
; name) centred in 9Ch from 50h at 73h in colour 8; $5F62(5Fh, 67h, D9h, 7Eh,
; 0Ch, 5) until the button on a line -> A; put back
ask_saxon:
            call pointer_off
            call keep_screen
            ld a, PIC_MENUSPR
            ld hl, as_box
            call piece
            ld a, (ma_o)
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $1C9C
            ld de, text_buf
            call fmt_to
            ld a, 8
            ld (tx_col), a
            xor a
            ld (tx_flag), a
            ld hl, $9C
            ld (tx_width), hl
            ld hl, $50
            ld (tx_x), hl
            ld hl, $73
            ld (tx_y), hl
            ld hl, text_buf
            call text_centred
            call jshow
            ld hl, $5F
            ld (pl_x0), hl
            ld hl, $D9
            ld (pl_x1), hl
            ld a, $67
            ld (pl_y0), a
            ld a, $7E
            ld (pl_y1), a
            ld a, $0C
            ld (pl_rh), a
            xor a                   ; (off the lines: on, $5F62's 0)
            ld (pl_map), a
            call poll
            push af                 ; ($300: silent, the ST's does nothing)
            ld hl, $47
            ld (bp_dx), hl
            ld hl, $53
            ld (bp_dy), hl
            ld hl, $AF
            ld (bp_w), hl
            ld hl, $2F
            ld (bp_h), hl
            call restore_rect
            call jshow
            pop af
            ret
as_box:     dw $91, $79, $AE, $2E, $47, $53

; ------------------------------------------------------------------ $D550: See Robin

; A = 2 or 3: tune 1; Sherwood (picture 13) shown, $4D92(4); his help already given:
; D+CA4; fewer than 3 times (A4 - 1C8h): D+D32 and (3: D+DCE, else D+E24), his
; help this month (A4 - 1CAh = 1), A4 - 1C8h + 1; else D+E6A and D+EF8 (each
; on the page of type 2)
see_robin:
            ld (sr_n), a
            ld a, 1                 ; $123CC: tune 1 (left playing: $123DE does nothing)
            call ym_start
            ld a, 13
            ld hl, no_pieces
            call show_pieces
            ld hl, 4
            call wait_click
            ld hl, (A4 - $1CA)
            ld a, h
            or l
            jp z, sr_ask
            ld hl, A4 + $CA4
            ld de, text_buf
            call fmt_to
            jp sr_page
sr_ask:
            ld hl, A4 - $1C8        ; (high byte first)
            call wget
            ld de, 3
            call lt_s
            jp nc, sr_no
            ld hl, A4 + $D32
            ld de, text_buf
            call fmt_to
            ld a, (sr_n)
            cp 3
            ld hl, A4 + $DCE
            jp z, sr_more
            ld hl, A4 + $E24
sr_more:
            call fmt_add
            ld hl, A4 - $1CA
            ld de, 1
            call st_put
            ld hl, (A4 - $1C8)
            ld a, h
            ld h, l
            ld l, a
            inc hl
            ex de, hl
            ld hl, A4 - $1C8
            call st_put
            jp sr_page
sr_no:
            ld hl, A4 + $E6A
            ld de, text_buf
            call fmt_to
            ld hl, A4 + $EF8
            call fmt_add
sr_page:
            ld a, 2
            jp show_buf             ; ($123DE: nothing, on the ST)
no_pieces:  db 0

; ------------------------------------------------------------------ helpers

; HL = the word at HL (high byte first)
wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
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

; HL = territory A's garrison record
garr_rec:
            ld hl, GARRISONS
            ld de, 10
            jp st_record

; HL = lord A's army record
army_rec:
            ld hl, ARMIES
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

; the string at HL to DE (its %s: fa1's string, then fa2's), DE left on the 0
fmt_to:
            push hl
            ld hl, fa1
            ld (ft_next), hl
            pop hl
ft_char:
            ld a, (hl)
            inc hl
            cp '%'
            jp nz, ft_put
            inc hl                  ; (the s)
            push hl
            ld hl, (ft_next)
            ld a, (hl)
            inc hl
            push af
            ld a, (hl)
            inc hl
            ld (ft_next), hl
            ld h, a
            pop af
            ld l, a
ft_arg:
            ld a, (hl)
            or a
            jp z, ft_arg_end
            ld (de), a
            inc hl
            inc de
            jp ft_arg
ft_arg_end:
            pop hl
            jp ft_char
ft_put:
            ld (de), a
            or a
            ret z
            inc de
            jp ft_char
; the string at HL after what's in text_buf
fmt_add:
            ld de, text_buf
fa_end:
            ld a, (de)
            or a
            jp z, fmt_to
            inc de
            jp fa_end

; the string at HL (its %s: fa1's) on the parchment (type 1)
page:
            ld de, text_buf
            call fmt_to
            ld a, 1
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

; picture A shown, the pieces listed at HL on it (as ov_battle's)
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

pl_place:                           ; the pointer on the first line (ptr_menu)
            ld a, (pl_x0)
            ld l, a
            ld a, (pl_y0)
            ld h, a
            ld a, (pl_hdr)          ; (Transfer Men's first line: the arrow; its second)
            or a
            jp z, pp_first
            ld a, (pl_rh)
            add a, h
            ld h, a
pp_first:
            ld a, (pl_x1)
            ld e, a
            ld a, (pl_y1)
            ld d, a
            ld a, (pl_rh)
            jp ptr_menu

; $5F62 until the button is down: on one of the lines from (pl_x0, pl_y0) to
; (pl_x1, pl_y1), pl_rh a line (the one under the pointer lit), A = it; off
; them (pl_map 1), A = COMMAP's colour under the pointer ($4CAA), if not 0
; (else on)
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
            ld a, (pl_hdr)          ; (Transfer Men: its first line turns the arrow)
            or a
            jp z, pl_no_hdr
            call in_header
            jp nc, pl_no_hdr
            call turn_arrow
            jp pl_loop
pl_no_hdr:
            ld a, (pl_map)          ; (off the lines: on, unless the map's colours are asked for)
            or a
            jp z, pl_loop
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

; carry if the pointer is in 1Dh-7Eh, 4-0Fh (the ST's > 1Ch, < 7Fh, > 3, < 10h)
in_header:
            ld hl, (ptr_x)
            ld de, $1D
            or a
            sbc hl, de
            ccf
            ret nc
            ld hl, (ptr_x)
            ld de, $7F
            or a
            sbc hl, de
            ret nc
            ld a, (ptr_y)
            cp 4
            ccf
            ret nc
            cp $10
            ret

; ------------------------------------------------------------------ the overlay's own

sk_moves:   db 0
sk_t:       db 0
sk_done:    db 0
sk_a:       db 0
ma_t:       db 0
ma_o:       db 0
ct_t:       db 0
ct_w:       db 0
sr_n:       db 0
sw_pic:     db 0
sw_list:    dw 0
fa1:        dw 0                ; (fa1, fa2 together: fmt_to reads them in turn)
fa2:        dw 0
ft_next:    dw 0
tr_p:       db 0
tr_f:       db 0
tr_y:       db 0
tr_btn:     db 0
tr_n:       dw 0
tr_from:    dw 0
tr_to:      dw 0
pl_hdr:     db 0
pl_map:     db 0
pl_x0:      dw 0
pl_x1:      dw 0
pl_y0:      db 0
pl_y1:      db 0
pl_rh:      db 0
pl_item:    db 0
pl_lit:     db 0
pl_lit_y:   db 0
pl_row_y:   db 0
