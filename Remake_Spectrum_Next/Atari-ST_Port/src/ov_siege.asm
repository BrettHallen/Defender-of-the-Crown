; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_siege.asm: an overlay (8K at 2000h, in slot 1 while it runs): the player's
; own siege of a castle ($119D2), as DOC.TOS has it (its addresses in the
; comments): the castle and his catapult ($11E4C, ov_battle's), the page naming
; its lord, then each day the panel ($114CC: the men, the wall, the days left,
; the loads), the arm pulled back until the button ($10D2E), where the load
; lands ($11C88), its flight ($10614) and what it does ($117F0, $11880,
; $1192A, $11D62); until the days are gone or the battle is chosen. The ST
; draws on two screens in turn; here the back page is drawn and shown.

#include "defs.asm"
#include "../build/main_syms.asm"

CATPULT1    EQU 15
CATPULT2    EQU 16
FRAMES      EQU A4 - $1076          ; 14 bytes a frame: sx, sy, w, h, dx, dy (words, high byte first)
DAYS        EQU A4 - $18C
STONES      EQU A4 - $18E           ; then fire (- 190h), disease (- 192h)
WALL        EQU A4 - $194
AIM         EQU A4 - $196
FLIGHT      EQU A4 - $198           ; the flight table's index (A4 - 1C6h's words)
CAT_X       EQU $9B                 ; the catapult's place (kept clean: the ST's slot 0 at (0, 75h))
CAT_Y       EQU $75
CAT_W       EQU $1A                 ; (19h + 1 columns, 44h + 1 rows)
CAT_H       EQU $45

            org $2000
            jp o_siege              ; 2000h: player_siege ($119D2): pb_a (the player) against pb_d at pb_t -> pb_x: the wall

; ------------------------------------------------------------------ $119D2: the siege

o_siege:
            ld hl, DAYS             ; 7 days; the aim 4Bh; the wall 100
            ld de, 7
            call st_put
            ld hl, AIM
            ld de, $4B
            call st_put
            ld hl, WALL
            ld de, 100
            call st_put
            xor a                   ; (A4 - 1408h: no fading)
            ld (fading), a
            ld hl, 100
            ld (pb_x), hl
            call siege_scene        ; $11E4C: the castle, the player's catapult
            ld hl, CAT_X            ; its place clean (the castle and the engines), kept
            ld (bp_dx), hl
            ld hl, CAT_Y
            ld (bp_dy), hl
            ld hl, CAT_W
            ld (bp_w), hl
            ld hl, CAT_H - 1
            ld (bp_h), hl
            call restore_rect
            ld hl, sq_engines
            call pieces
            call cat_keep
            ld hl, sq_his_cat
            call pieces
            ld a, (pb_d)            ; the page: his name (A4 + BFEh), type 0 ($132E6(0))
            call lord_name
            ld (fa1), hl
            ld hl, A4 + $BFE
            ld de, text_buf
            call fmt_to
            xor a
            call show_buf
            ld hl, STONES           ; $1147C: 8 stones, 3 fire, 1 disease (the words downwards)
            ld de, 8
            call st_put
            ld hl, STONES - 2
            ld de, 3
            call st_put
            ld hl, STONES - 4
            ld de, 1
            call st_put
sq_loop:
            ld hl, DAYS             ; while days > 0
            call wget
            bit 7, h
            jp nz, sq_end
            ld a, h
            or l
            jp z, sq_end
            call panel              ; $114CC
            cp 4
            jp z, sq_quit
            ld (sq_type), a
            call throw_length       ; $10CC6
            ld (sq_p), hl
            call gauge              ; $10D2E
            ld de, (sq_p)
            call landing            ; $11C88
            ld (sq_h), a
            call throw              ; $10614
            ld a, (sq_type)
            cp 1
            jp nz, sq_fire
            call stone              ; $117F0
            call wall_damage        ; $11D62 (both screens); $10598(0): the stone's sound to its end
            xor a
            call snd_end
            call present
            jp sq_next
sq_fire:
            cp 2
            jp nz, sq_disease
            call fire               ; $11880
            jp sq_next
sq_disease:
            call disease            ; $1192A
sq_next:
            ld hl, 40               ; $4DCE(5)
            call wait_frames
            jp sq_loop
sq_quit:
            ld hl, 40               ; $4DCE(5)
            call wait_frames
sq_end:
            ld a, 1
            ld (fading), a
            ld hl, WALL
            call wget
            ld (pb_x), hl
            ret

; ------------------------------------------------------------------ $114CC: the panel

; the panel over the castle, its numbers; a load chosen (one left: it goes,
; its icon blanked) or the battle; A: 1 stone, 2 fire, 3 disease, 4 the battle
panel:
            ld hl, $42              ; the place kept (in the clean copy)
            ld (kr_x), hl
            ld a, $1B
            ld (kr_y), a
            ld hl, $B5
            ld (kr_w), hl
            ld a, $73
            ld (kr_h), a
            call keep_rect
            ld hl, sq_panel         ; CATPULT2's (8Ah, 0) B4h x 71h at (42h, 1Ch)
            call pieces
            call blank_used
            ld a, 3                 ; the numbers ($50FC, colour 3)
            ld (tx_col), a
            ld a, (pb_a)            ; the army's soldiers and knights, the garrison's
            call army_rec
            ld de, 4
            add hl, de
            ld (pn_army), hl
            ld a, (pb_t)
            call garr_rec
            ld de, 4
            add hl, de
            ld (pn_garr), hl
            ld hl, (pn_army)
            ld de, $61
            ld b, $33
            call num_at
            ld hl, (pn_garr)
            ld de, $AB
            ld b, $33
            call num_at
            ld hl, (pn_army)
            inc hl
            inc hl
            ld de, $61
            ld b, $3B
            call num_at
            ld hl, (pn_garr)
            inc hl
            inc hl
            ld de, $AB
            ld b, $3B
            call num_at
            ld hl, WALL
            ld de, $AB
            ld b, $43
            call num_at
            ld hl, DAYS
            ld de, $A0
            ld b, $4B
            call num_at
            ld hl, DAYS             ; a day gone
            call wget
            dec hl
            ex de, hl
            ld hl, DAYS
            call st_put
            call present
pn_ask:
            call menu               ; $116FA
            cp 4
            jp z, pn_done
            ld (pn_r), a
            dec a                   ; its loads: A4 - 18Eh - 2(r - 1)
            add a, a
            ld e, a
            ld d, 0
            ld hl, STONES
            or a
            sbc hl, de
            push hl
            call wget
            ld a, h
            or l
            pop de
            jp z, pn_ask            ; (none left: asked again)
            dec hl
            ex de, hl
            push de
            call st_put
            pop hl                  ; ($117A6: its icon blanked on CATPULT2 itself: seen in
            ld a, (pn_r)            ;  the next days' panels, blank_used)
pn_done:
            push af
            ld hl, 8                ; $4DCE(1)
            call wait_frames
            ld hl, $42              ; the place back
            ld (bp_dx), hl
            ld hl, $1B
            ld (bp_dy), hl
            ld hl, $B5
            ld (bp_w), hl
            ld hl, $72
            ld (bp_h), hl
            call restore_rect
            call present
            pop af
            ret
pn_icons:   db $43, 8, $4C, $0B, $5A, 7     ; each load's icons on CATPULT2: y, height

; $117A6 blanks a load's icon on CATPULT2 itself ((CFh + 12n, y) 0Ch x h,
; colour 0Ah: n the loads left); the sheet as it is is freed after the siege.
; Here the panel's icons are blanked as it's drawn: each load's n (left) to
; its first count (8, 3, 1), at (CFh + 12n - 8Ah + 42h, y + 1Ch)
blank_used:
            ld a, 1
bu_type:
            ld (bu_t), a
            dec a
            add a, a
            ld e, a
            ld d, 0
            ld hl, STONES
            or a
            sbc hl, de
            call wget
            ld a, l
            ld (bu_n), a
            ld a, (bu_t)
            ld e, a
            ld d, 0
            ld hl, bu_first - 1
            add hl, de
            ld a, (hl)
            ld (bu_end), a
bu_icon:
            ld a, (bu_end)
            ld b, a
            ld a, (bu_n)
            cp b
            jp nc, bu_next
            ld l, a                 ; x: 87h + 12n
            ld h, 0
            ld de, 12
            call mul16
            ld de, $CF - $8A + $42
            add hl, de
            ld (bp_dx), hl
            ld a, (bu_t)
            dec a
            add a, a
            ld e, a
            ld d, 0
            ld hl, pn_icons
            add hl, de
            ld a, (hl)
            add a, $1C
            ld (bp_dy), a
            xor a
            ld (bp_dy + 1), a
            ld (bp_h + 1), a
            inc hl
            ld a, (hl)
            ld (bp_h), a
            ld hl, $0C
            ld (bp_w), hl
            ld a, $0A
            ld (bp_col), a
            call fill_rect
            ld hl, bu_n
            inc (hl)
            jp bu_icon
bu_next:
            ld a, (bu_t)
            inc a
            cp 4
            jp c, bu_type
            ret
bu_first:   db 8, 3, 1

; the word at HL at (DE, B) ($50FC, in tx_col)
num_at:
            ld (tx_x), de
            ld a, b
            ld (tx_y), a
            xor a
            ld (tx_y + 1), a
            call wget
            jp number

; $116FA: the panel's lines until one is chosen (the pointer on them): y below
; 80h, the loads' three, (56h, 61h) to (86h, 7Ch), 0Bh a line; else the
; battle's, (78h, 82h) to (C4h, 8Ch): A 1-4. The tune stops ($104F6)
menu:
            call wait_release       ; $6158, $4D48
            ld hl, $6156            ; (the pointer on the loads' first line: ptr_menu)
            ld de, $7C86
            ld a, $0B
            call ptr_menu
            call pointer_on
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
            ld a, (ptr_y)           ; which lines
            cp $80
            ld hl, mn_loads
            jp c, mn_lines
            ld hl, mn_battle
mn_lines:
            ld de, mn_x0
            ld bc, 7
            ldir
            xor a
            ld (mn_item), a
            ld hl, (ptr_x)
            ld de, (mn_x0)
            or a
            sbc hl, de
            jp c, mn_btn
            ld hl, (mn_x1)
            ld de, (ptr_x)
            or a
            sbc hl, de
            jp c, mn_btn
            ld a, (mn_y0)
            ld b, a
            ld a, (ptr_y)
            sub b
            jp c, mn_btn
            ld c, a
            ld a, (mn_y1)
            sub b
            cp c
            jp c, mn_btn
            ld a, c                 ; its line, and the line's top
            ld e, 0
            ld d, $0B
mn_row:
            cp d
            jp c, mn_got
            sub d
            inc e
            jp mn_row
mn_got:
            ld a, e
            ld l, a
            add a, a                ; (top: y0 + 0Bh * line)
            add a, a
            add a, l
            add a, a
            add a, l
            ld b, a
            ld a, (mn_y0)
            add a, b
            ld (mn_row_y), a
            ld a, (mn_add)
            add a, e
            inc a
            ld (mn_item), a
mn_btn:
            call button_down
            jp nz, mn_down
            call right_down
            jp nz, mn_down
            ld a, (mn_item)
            or a
            jp z, mn_out
            ld a, (mn_lit)
            or a
            jp z, mn_light
            ld a, (mn_lit_y)
            ld b, a
            ld a, (mn_row_y)
            cp b
            jp z, mn_loop
            call mn_xor
mn_light:
            ld a, (mn_row_y)
            ld (mn_lit_y), a
            ld hl, (mn_x0)
            ld (mn_lit_x0), hl
            ld hl, (mn_x1)
            ld (mn_lit_x1), hl
            call mn_xor
            ld a, 1
            ld (mn_lit), a
            jp mn_loop
mn_out:
            ld a, (mn_lit)
            or a
            call nz, mn_xor
            jp mn_loop
mn_down:
            ld a, (mn_lit)
            or a
            call nz, mn_xor
            ld a, (mn_item)
            or a
            jp z, mn_loop
            call pointer_off        ; $4D32, $104F6
            call music_stop
            ld a, (mn_item)
            ret
; the lit line turned over again (or lit): $5E7A, 6 high
mn_xor:
            ld hl, (mn_lit_x0)
            ld (bp_dx), hl
            ld hl, (mn_lit_x1)
            ld de, (mn_lit_x0)
            or a
            sbc hl, de
            ld (bp_w), hl
            ld a, (mn_lit_y)
            ld l, a
            ld h, 0
            ld (bp_dy), hl
            ld hl, 5
            ld (bp_h), hl
            call xor_rect
            ld a, (mn_lit)
            xor 1
            ld (mn_lit), a
            jp jshow
; x0, x1, y0, y1, the first line's number less 1
mn_loads:   dw $56, $86
            db $61, $7C, 0
mn_battle:  dw $78, $C4
            db $82, $8C, 3

; ------------------------------------------------------------------ $10CC6, $10D2E: the throw's length, the arm

; HL = the throw's length: stone 186h-19Ah, fire and disease 154h-168h
throw_length:
            ld a, (sq_type)
            cp 1
            ld bc, $86 * 256 + $9A  ; (+ 100h)
            jp z, tl_go
            ld bc, $54 * 256 + $68
tl_go:
            call rand_range
            inc h
            ret

; $10D2E: the load in the arm (frame A2h, C0h or B1h, dy + random(2)), the
; button awaited (up, then down); then the arm pulled back a row each step until
; the button, or 20 rows: HL = the rows + 0Bh
gauge:
            ld a, (sq_type)         ; $10FA4
            call load_frame
            ld de, 2
            call random
            ld (ga_r), hl
            call cat_put
            call ga_draw
            call present
            call wait_release       ; $6158, $4D6A, $6158
ga_up:
            call ga_buttons
            jp z, ga_up
            call wait_release
ga_step:
            call cat_put            ; (70 polls)
            ld hl, 1
            call wait_frames
            call ga_draw
            call present            ; (Setscreen; 70 polls; sound 9)
            ld hl, 1
            call wait_frames
            ld a, 9
            call snd_start
            ld hl, (ga_r)
            inc hl
            ld (ga_r), hl
ga_pulled:
            ld b, 3                 ; (170 polls, or the button)
ga_wait:
            push bc
            ld hl, 1
            call wait_frames
            call ga_buttons
            pop bc
            jp nz, ga_done
            djnz ga_wait
            ld hl, (ga_r)
            ld de, 20
            call lt_s
            jp c, ga_step
ga_done:
            xor a                   ; $10598(0): the step's sound to its end
            call snd_end
            ld hl, (ga_r)
            ld de, $0B
            add hl, de
            ret
ga_draw:
            ld hl, (ga_r)
            jp frame_at
; NZ if a button is down
ga_buttons:
            call vblank
            call button_down
            ret nz
            jp right_down

; ------------------------------------------------------------------ $11C88: where it lands

; HL = the pull, DE = the length: v = HL * 1000 / DE; A4 - 198h = v / 10 - 2;
; A: 2 within 2 of the aim (the wall hit), 1 short, 3 over the wall (v < 55h,
; the wall 50h or less; above it: 2), 4 far over
landing:
            push de
            ld de, 1000
            call mul16
            pop de
            call div16
            ld (ld_v), hl
            ld c, 10
            call divs_c
            dec hl
            dec hl
            ex de, hl
            ld hl, FLIGHT
            call st_put
            ld hl, AIM
            call wget
            push hl
            dec hl
            dec hl
            ld (ld_lo), hl
            pop hl
            inc hl
            inc hl
            ld (ld_hi), hl
            ld hl, (ld_v)           ; v < lo: 1
            ld de, (ld_lo)
            call lt_s
            ld a, 1
            ret c
            ld hl, (ld_hi)          ; v <= hi: 2
            ld de, (ld_v)
            call lt_s
            ld a, 2
            ret nc
            ld hl, (ld_v)           ; v >= 55h: 4
            ld de, $55
            call lt_s
            ld a, 4
            ret nc
            ld hl, $50              ; the wall above 50h: 2, else 3
            push hl
            ld hl, WALL
            call wget
            ex de, hl
            pop hl
            call lt_s
            ld a, 2
            ret c
            inc a
            ret

; ------------------------------------------------------------------ $10614: the throw

throw:
            ld a, 1
            ld (tw_snd), a
            ld a, 5
            ld (tw_wait), a
            ld a, (sq_type)         ; e = $10FA4(type) + 1
            call frame_no
            inc a
            ld (tw_e), a
            ld hl, FLIGHT           ; the flight's first rise: A4 - 1C6h's word A4 - 198h
            call wget
            add hl, hl
            ld de, A4 - $1C6
            add hl, de
            ld a, (sq_h)
            cp 4
            jp nz, tw_word
            inc hl                  ; (4: the next word)
            inc hl
tw_word:
            call wget
            ld a, (sq_h)
            ld b, 7
            dec a
            jp nz, tw_h2
            dec hl                  ; 1: less 1, 7 frames
            jp tw_last
tw_h2:
            ld b, 9
            dec a
            jp z, tw_last           ; 2: 9
            ld b, $0C
            dec a
            jp nz, tw_last          ; 4: 0Ch
            inc hl                  ; 3: + 2, 0Ch
            inc hl
tw_last:
            ld (tw_y0), hl
            ld a, (tw_e)
            add a, b
            ld (tw_last_e), a
            call cat_put            ; the arm thrown (frame e)
            ld a, (tw_e)
            call frame_rec
            ld hl, 0
            call frame_at
            call present            ; (Setscreen, Vsync, $4DEE(6))
            ld hl, 7
            call wait_frames
            call cat_put            ; the arm up, the load at y = 75h - y0 (frame e + 2)
            ld hl, sq_arm
            call pieces
            ld a, (tw_e)
            add a, 2
            ld (tw_e), a
            ld de, (tw_y0)
            ld hl, $75
            or a
            sbc hl, de
            ld (tw_y), hl
            ld hl, $96              ; the flight's column kept clean (96h, 0Ah) 1Eh x 87h
            ld (kr_x), hl
            ld a, $0A
            ld (kr_y), a
            ld hl, $1F
            ld (kr_w), hl
            ld a, $88
            ld (kr_h), a
            call keep_rect
            call tw_draw
            call present
            ld a, 6                 ; sound 6: the throw
            call snd_start
tw_loop:
            ld a, (tw_last_e)
            ld b, a
            ld a, (tw_e)
            cp b
            jp z, tw_end
            ld a, (sq_h)            ; the bounce: h 1, or a fire or disease's h 2, its last
            cp 1                    ; frame but one, y below 100: y + 2 (wait 2 from then)
            jp z, tw_bounce
            cp 2
            jp nz, tw_fly
            ld a, (sq_type)
            cp 2
            jp c, tw_fly
tw_bounce:
            ld a, (tw_last_e)
            dec a
            ld b, a
            ld a, (tw_e)
            cp b
            jp nz, tw_fly
            ld hl, (tw_y)
            ld de, 100
            call lt_s
            jp nc, tw_fly
            ld a, (tw_snd)          ; (sound 0Bh once: the bounce)
            or a
            jp z, tw_up
            ld a, $0B
            call snd_start
            ld a, 2
            ld (tw_wait), a
            xor a
            ld (tw_snd), a
tw_up:
            ld hl, (tw_y)
            inc hl
            inc hl
            ld (tw_y), hl
            jp tw_show
tw_fly:
            ld hl, tw_e             ; e + 1, y0 - 3, y - y0 - 1
            inc (hl)
            ld hl, (tw_y0)
            ld de, -3
            add hl, de
            ld (tw_y0), hl
            ex de, hl
            ld hl, (tw_y)
            or a
            sbc hl, de
            dec hl
            ld (tw_y), hl
tw_show:
            call col_put            ; the last frame gone, this one on
            call tw_draw
            call present
            ld a, (tw_wait)
            ld l, a
            ld h, 0
            call wait_frames
            jp tw_loop
tw_end:
            ld a, 1                 ; $10598(1): stopped (then $10598(0): nothing left)
            call snd_end
            call col_put
            jp present
tw_draw:
            ld a, (tw_e)
            call frame_rec
            ld hl, (tw_y)
            jp frame_at
; the flight's column back
col_put:
            ld hl, $96
            ld (bp_dx), hl
            ld hl, $0A
            ld (bp_dy), hl
            ld hl, $1F
            ld (bp_w), hl
            ld hl, $87
            ld (bp_h), hl
            jp restore_rect

; ------------------------------------------------------------------ $117F0, $11880, $1192A, $11D62: what it does

; a stone on the wall (h 2): the wall 10 less (10 below 50), the aim 5 lower (sound 2)
stone:
            ld a, (sq_h)
            cp 2
            ret nz
            call snd_start          ; (A 2: its sound)
            ld hl, WALL
            call wget
            push hl
            ld de, 50
            call lt_s
            pop hl
            ld de, 10
            jp c, st_wall
            ld de, -10
            add hl, de
            ex de, hl
st_wall:
            ld hl, WALL
            call st_put
            ld hl, AIM
            call wget
            ld de, -5
            add hl, de
            ex de, hl
            ld hl, AIM
            jp st_put

; fire inside (h 3): the garrison's soldiers less soldiers * (8-11 + 1) / 100 + 1 (sound 10)
fire:
            ld a, (sq_h)
            cp 3
            ret nz
            ld a, $0A               ; $10512(0Ah)
            call snd_play
            ld bc, 8 * 256 + 12
            call rand_range
            inc hl
            push hl
            call soldiers
            pop de
            call mul16
            ld c, 100
            call divs_c
            inc hl
            jp kill
; disease inside (h 3): less (loads left) * (soldiers / 12-23) (sound 10)
disease:
            ld a, (sq_h)
            cp 3
            ret nz
            ld a, $0A               ; $10512(0Ah)
            call snd_play
            call loads_left         ; $11496
            ld (ds_n), hl
            ld bc, 12 * 256 + 24
            call rand_range
            push hl
            call soldiers
            pop bc
            call divs_c
            ld de, (ds_n)
            call mul16
kill:
            push hl
            call soldiers
            pop de
            or a
            sbc hl, de
            bit 7, h
            jp z, kl_put
            ld hl, 0
kl_put:
            push hl                 ; (garr_rec loses DE)
            ld a, (pb_t)
            call garr_rec
            ld bc, 4
            add hl, bc
            pop de
            jp st_put
; HL = the garrison's soldiers
soldiers:
            ld a, (pb_t)
            call garr_rec
            ld de, 4
            add hl, de
            jp wget
; HL = the loads left, 0 if 1 or none
loads_left:
            ld hl, STONES
            call wget
            push hl
            ld hl, STONES - 2
            call wget
            pop de
            add hl, de
            push hl
            ld hl, STONES - 4
            call wget
            pop de
            add hl, de
            ld a, h
            or a
            ret nz
            ld a, l
            cp 2
            ret nc
            ld hl, 0
            ret

; $11D62: the wall's damage (n = 10 - wall / 10, 7 at most; frame CFh + n),
; then the arm up again; none if n is 0
wall_damage:
            ld hl, WALL
            call wget
            ld c, 10
            call divs_c
            ex de, hl
            ld hl, 10
            or a
            sbc hl, de
            ld a, l
            cp 8
            jp c, wd_n
            ld a, 7
wd_n:
            or a
            ret z
            add a, $CF
            call frame_rec
            ld hl, 0
            call frame_at
            ld hl, sq_arm
            jp pieces

; ------------------------------------------------------------------ CATPULT1's frames

; A = the type's frame ($10FA4): stone A2h, fire C0h, disease B1h
frame_no:
            cp 1
            ld b, $A2
            jp z, fn_got
            cp 2
            ld b, $C0
            jp z, fn_got
            ld b, $B1
fn_got:
            ld a, b
            ret
; the type's frame to fr_rec
load_frame:
            call frame_no
; frame A's record to fr_rec (sx, sy, w, h, dx, dy: as the Next's words)
frame_rec:
            ld l, a
            ld h, 0
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            or a
            sbc hl, de
            add hl, hl              ; 14n
            ld de, FRAMES
            add hl, de
            ld de, fr_rec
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
; fr_rec's frame at (dx, dy + HL), transparent, on the back page
frame_at:
            ld de, (fr_rec + 10)
            add hl, de
            ld (fr_at + 1 + 10), hl
            ld hl, fr_rec
            ld de, fr_at + 1
            ld bc, 10
            ldir
            ld hl, fr_at
            jp pieces

; ------------------------------------------------------------------ the places kept

; the back page's (kr_x, kr_y), kr_w x kr_h to the clean copy (restore_rect's)
keep_rect:
            ld hl, (kr_x)
            ld (kr_col), hl
            ld hl, (kr_w)
            ld (kr_n), hl
kr_column:
            ld hl, (kr_col)
            ld a, (kr_y)
            ld e, a
            ld d, BACK_PAGE
            call l2_addr            ; (slot 7)
            push hl
            ld hl, (kr_col)
            ld a, l
            rlca
            rlca
            rlca
            and 7
            ld c, a
            ld a, h
            add a, a
            add a, a
            add a, a
            or c
            add a, CLEAN_PAGE
            call spr_map            ; (slot 0)
            pop hl
            ld a, h
            and $1F
            ld d, a
            ld e, l
            ld a, (kr_h)
            ld c, a
            ld b, 0
            ldir
            ld hl, (kr_col)
            inc hl
            ld (kr_col), hl
            ld hl, (kr_n)
            dec hl
            ld (kr_n), hl
            ld a, h
            or l
            jp nz, kr_column
            jp bl_done

; the catapult's place: the back page's to cat_buf (cat_keep), or back (cat_put)
cat_keep:
            xor a
            jp cat_go
cat_put:
            ld a, 1
cat_go:
            ld (ck_put), a
            ld hl, CAT_X
            ld (kr_col), hl
            ld hl, cat_buf
            ld (ck_buf), hl
            ld b, CAT_W
ck_column:
            push bc
            ld hl, (kr_col)
            ld a, (ck_put)
            or a
            call nz, dirty
            ld e, CAT_Y
            ld d, BACK_PAGE
            call l2_addr
            ld de, (ck_buf)
            ld a, (ck_put)
            or a
            jp z, ck_copy
            ex de, hl
ck_copy:
            ld bc, CAT_H
            ldir
            ld a, (ck_put)
            or a
            jp z, ck_next
            ex de, hl
ck_next:
            ld (ck_buf), de
            ld hl, (kr_col)
            inc hl
            ld (kr_col), hl
            pop bc
            djnz ck_column
            ret
; column HL among the back page's changed ones (HL kept)
dirty:
            push hl
            ex de, hl
            ld hl, (dirty_lo)
            or a
            sbc hl, de
            jp c, dt_lo
            ld (dirty_lo), de
dt_lo:
            ld hl, (dirty_hi)
            or a
            sbc hl, de
            jp nc, dt_hi
            ld (dirty_hi), de
dt_hi:
            pop hl
            ret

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

; HL = signed HL / C (C 2-127), towards 0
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

garr_rec:
            ld hl, GARRISONS
            ld de, 10
            jp st_record
army_rec:
            ld hl, ARMIES
            ld de, 10
            jp st_record
; HL = lord A's name (DOC.TOS's own: an offset from A4)
lord_name:
            call lord_rec
            inc hl
            inc hl
            call wget
            ld de, A4
            add hl, de
            ret

; the string at HL to DE (its %s: fa1's string), DE left on the 0
fmt_to:
ft_char:
            ld a, (hl)
            inc hl
            cp '%'
            jp nz, ft_put
            inc hl                  ; (the s)
            push hl
            ld hl, (fa1)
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

sq_engines: db CATPULT2             ; ($11E4C's)
            dw $4D, $8F, $9F, $38, $7A, $8F
            db CATPULT2
            dw $FA, $8A, $42, $3D, $FE, $5F
            db CATPULT2
            dw 0, $94, $49, $33, 3, $8B
            db 0
sq_his_cat: db CATPULT1
            dw $ED, $69, $19, $0A, $9B, $9D
            db 0
sq_arm:     db CATPULT1
            dw $11F, $2A, $10, $31, $9F, $75
            db 0
sq_panel:   db CATPULT2
            dw $8A, 0, $B4, $71, $42, $1C
            db 0
fr_at:      db CATPULT1
            ds 12
            db 0

; ------------------------------------------------------------------ the overlay's own

sq_type:    db 0
sq_h:       db 0
sq_p:       dw 0
pn_army:    dw 0
pn_garr:    dw 0
pn_r:       db 0
bu_t:       db 0
bu_n:       db 0
bu_end:     db 0
mn_x0:      dw 0
mn_x1:      dw 0
mn_y0:      db 0
mn_y1:      db 0
mn_add:     db 0
mn_item:    db 0
mn_row_y:   db 0
mn_lit:     db 0
mn_lit_y:   db 0
mn_lit_x0:  dw 0
mn_lit_x1:  dw 0
ga_r:       dw 0
ld_v:       dw 0
ld_lo:      dw 0
ld_hi:      dw 0
tw_snd:     db 0
tw_wait:    db 0
tw_e:       db 0
tw_last_e:  db 0
tw_y0:      dw 0
tw_y:       dw 0
ds_n:       dw 0
fa1:        dw 0
fr_rec:     ds 12
kr_x:       dw 0
kr_y:       db 0
kr_w:       dw 0
kr_h:       db 0
kr_col:     dw 0
kr_n:       dw 0
ck_put:     db 0
ck_buf:     dw 0
cat_buf:    ds CAT_W * CAT_H
