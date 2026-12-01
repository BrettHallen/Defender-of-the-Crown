; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_love.asm: an overlay (8K at 2000h, in slot 1 while it runs): the love
; scene after a lady's rescue ($1409A), as DOC.TOS has it (its addresses in the
; comments), its page (D+2C48, D+2D00) shown by the raid before it:
;   $143F0: BEDROOM, two figures from BDRMSPR coming together, six steps,
;     drawn in turn on the picture's slot and a copy of it ($4646), what each
;     covers kept in slot 0 and put back ($1493E: $47E2's whole words); tune 5
;   $14122: ROOMWALL with her portrait (her picture's pieces, A4 - 172Ch's
;     frames from her own), her eyes in five frames back and forth, drawn in
;     turn on ROOMWALL's slot and a copy (each frame over the last there)
;   $13F88: ROOMWALL in candle-light: each plane of LCSHAD3, LCSHAD4 and LCSHAD5
;     in turn its plane 3 ($46F6), with LCSHAD3's colours ($430C)
; The ST draws on its slots and shows one (Setscreen); here each slot drawn on
; is a canvas in Layer 2's shape (10 pages), copied to the back page to be shown.

#include "defs.asm"
#include "../build/main_syms.asm"

CV_A        EQU 110                 ; the canvases: the slot shown first, its copy, slot 0
CV_B        EQU 120
CV_S        EQU 130
FRAMES      EQU A4 - $1076          ; 14 bytes a frame: sx, sy, w, h, dx, dy (words, high byte first)
LFRAMES     EQU A4 - $172C          ; the ladies' frames, the same
PIC_LCSHAD5 EQU $22
PIC_BDRMSPR EQU $23
PIC_BEDROOM EQU $24
PIC_ROOMWALL EQU $27
PIC_LCSHAD3 EQU $28
PIC_LCSHAD4 EQU $29

            org $2000
            jp o_love               ; 2000h: love_scene ($1409A(A))
            ds $2100 - $            ; (the tables page-aligned)
pl_hi:      ds 256                  ; a source byte's high pixel's bit, as bit 3
pl_lo:      ds 256                  ; its low pixel's

; ------------------------------------------------------------------ $1409A

o_love:
            ld (lv_l), a
            call pointer_off
            xor a                   ; A4 - 1408h = 0
            ld (fading), a
            call bedroom            ; $143F0
            ld hl, 240              ; $4D92(8)
            call wait_click
            call portrait           ; $14122
            ld hl, 60               ; $4D92(2)
            call wait_click
            call candles            ; $13F88
            ld a, BACK_PAGE
            ld (dst_base), a
            ld a, 1                 ; A4 - 1408h = 1
            ld (fading), a
            ret

; ------------------------------------------------------------------ $143F0: the bedroom

bedroom:
            ld a, PIC_BEDROOM       ; its slot (on A), and a copy ($4646: on B)
            ld b, CV_A
            call pic_canvas
            ld a, CV_A
            ld b, CV_B
            call canvas_copy
            ld a, PIC_BDRMSPR
            call pic_slot
            ld (lv_spr), a
            ld a, 1                 ; A4 - 142Ah: shown with its colours, the first time
            ld (lv_first), a
            ld hl, bed_seq
bd_op:
            ld a, (hl)
            inc hl
            or a
            ret z
            cp 1
            jp z, bd_copy
            cp 2
            jp z, bd_figs
            push hl                 ; 3: $123A8: tune 5
            ld a, 5
            call ym_start
            pop hl
            jp bd_op
bd_copy:
            ld a, (hl)              ; $1493E(src, dst, sx, dx)
            ld (wc_s), a
            inc hl
            ld a, (hl)
            ld (wc_d), a
            inc hl
            ld e, (hl)
            inc hl
            ld d, (hl)
            inc hl
            ld (wc_sx), de
            ld e, (hl)
            inc hl
            ld d, (hl)
            inc hl
            ld (wc_dx), de
            push hl
            call wcopy
            pop hl
            jp bd_op
bd_figs:
            ld a, (hl)              ; $14644(n) and $14796(m) on a canvas, shown, 9 blanks
            ld (dst_base), a
            ld (bf_cv), a
            inc hl
            ld a, (hl)
            ld (bf_a), a
            inc hl
            ld a, (hl)
            ld (bf_b), a
            inc hl
            push hl
            ld a, (bf_a)
            call fig_a
            ld a, (bf_b)
            call fig_b
            ld a, (lv_first)        ; the first: $420E (its colours); then Setscreen
            or a
            jp z, bf_show
            xor a
            ld (lv_first), a
            ld a, PIC_BEDROOM
            call pal_of
bf_show:
            ld a, (bf_cv)
            call show_cv
            ld hl, 9                ; $4DEE(8)
            call wait_frames
            pop hl
            jp bd_op

; the steps: 1 $1493E(src, dst, sx, dx); 2 the figures (canvas, n, m); 3 tune 5
bed_seq:
            db 1, CV_A, CV_S
            dw $38, 0
            db 1, CV_A, CV_S
            dw $BD, $A0
            db 2, CV_A, 1, 1
            db 3
            db 1, CV_B, CV_S
            dw $3B, $50
            db 1, CV_B, CV_S
            dw $BA, $F0
            db 2, CV_B, 2, 2
            db 1, CV_S, CV_A
            dw 0, $38
            db 1, CV_S, CV_A
            dw $A0, $BD
            db 1, CV_A, CV_S
            dw $3E, 0
            db 1, CV_A, CV_S
            dw $B7, $A0
            db 2, CV_A, 3, 3
            db 1, CV_S, CV_B
            dw $50, $3B
            db 1, CV_S, CV_B
            dw $F0, $BA
            db 1, CV_B, CV_S
            dw $41, $50
            db 1, CV_B, CV_S
            dw $B4, $F0
            db 2, CV_B, 4, 4
            db 1, CV_S, CV_A
            dw 0, $3E
            db 1, CV_S, CV_A
            dw $A0, $B7
            db 2, CV_A, 5, 5
            db 1, CV_S, CV_B
            dw $50, $41
            db 1, CV_S, CV_B
            dw $F0, $B4
            db 2, CV_B, 5, 6
            db 0

; $14644(n): BDRMSPR's (0, 0) 20h x 3Eh at (50h + 3n, 3Bh), then its frames
; 3Fh + n and 44h + n there
fig_a:
            ld (fg_n), a
            ld c, a
            add a, a
            add a, c
            add a, $50
            ld l, a
            ld h, 0
            ld (fg_x), hl
            ld hl, $3B
            ld (fg_y), hl
            ld hl, 0
            ld de, 0
            ld bc, $20
            ld a, $3E
            call fg_piece
            ld a, (fg_n)
            add a, $3F
            push af
            call fg_frame
            pop af
            add a, 5
            jp fg_frame
; $14796(n): BDRMSPR's (83h, 0) 1Ah x 3Fh at (C8h - 3n, 44h), then its frames
; 4Ah + n and 50h + n there
fig_b:
            ld (fg_n), a
            ld c, a
            add a, a
            add a, c
            ld c, a
            ld a, $C8
            sub c
            ld l, a
            ld h, 0
            ld (fg_x), hl
            ld hl, $44
            ld (fg_y), hl
            ld hl, $83
            ld de, 0
            ld bc, $1A
            ld a, $3F
            call fg_piece
            ld a, (fg_n)
            add a, $4A
            push af
            call fg_frame
            pop af
            add a, 6
            jp fg_frame
; BDRMSPR's (HL, DE) BC x A at (fg_x, fg_y)
fg_piece:
            ld (bp_sx), hl
            ld (bp_sy), de
            ld (bp_w), bc
            ld l, a
            ld h, 0
            ld (bp_h), hl
            ld hl, (fg_x)
            ld (bp_dx), hl
            ld hl, (fg_y)
            ld (bp_dy), hl
            ld a, (lv_spr)
            ld (bp_slot), a
            jp blit_sprite
; FRAMES' frame A at (fg_x + its dx, fg_y + its dy)
fg_frame:
            ld hl, FRAMES
            ld de, 14
            call st_record
            call frame_rect
            ld hl, (fg_x)
            add hl, de
            ld (bp_dx), hl
            ld hl, (fg_y)
            add hl, bc
            ld (bp_dy), hl
            ld a, (lv_spr)
            ld (bp_slot), a
            jp blit_sprite

; the frame at HL: bp_sx, bp_sy, bp_w, bp_h from it; DE its dx, BC its dy
frame_rect:
            ld de, bp_sx
            call fr_word
            ld de, bp_sy
            call fr_word
            ld de, bp_w
            call fr_word
            ld de, bp_h
            call fr_word
            ld d, (hl)
            inc hl
            ld e, (hl)
            inc hl
            ld b, (hl)
            inc hl
            ld c, (hl)
            ret
fr_word:
            ld a, (hl)
            inc hl
            inc de
            ld (de), a
            dec de
            ld a, (hl)
            inc hl
            ld (de), a
            ret

; ------------------------------------------------------------------ $14122: her portrait

portrait:
            ld a, PIC_ROOMWALL      ; ROOMWALL on A ($3CAE(27h))
            ld b, CV_A
            call pic_canvas
            ld a, CV_A
            ld (dst_base), a
            ld a, (lv_l)            ; her picture (lady +6) and her frames (+0Ch)
            call lady_rec
            ld de, 6
            add hl, de
            call wget
            ld a, l
            call pic_slot
            ld (lv_spr), a
            ld a, (lv_l)
            call lady_rec
            ld de, $0C
            add hl, de
            call wget
            ld a, l
            ld (lv_f), a
            call lv_frame           ; her first piece at its (dx, dy)
            ld (lv_x), de
            ld (lv_y), bc
            call lv_at
            ld a, (lv_f)            ; the second at those plus its own
            inc a
            call lv_frame
            ld hl, (lv_x)
            add hl, de
            ex de, hl
            ld hl, (lv_y)
            add hl, bc
            ld c, l
            ld b, h
            call lv_at
            ld a, (lv_f)            ; her eyes' place: those plus the third's
            add a, 2
            ld (lv_f), a
            call lv_frame
            ld hl, (lv_x)
            add hl, de
            ld (lv_x), hl
            ld hl, (lv_y)
            add hl, bc
            ld (lv_y), hl
            ld a, PIC_ROOMWALL      ; $420E: shown, its colours
            call pal_of
            ld a, CV_A
            call show_cv
            ld a, CV_A              ; $4646: a copy on B
            ld b, CV_B
            call canvas_copy
            ld hl, 16               ; $4DCE(2)
            call wait_frames
            ld a, 1                 ; her eyes: each frame on the other canvas, shown, 7 blanks;
            ld (lv_buf), a          ; from the first to the fifth and back, five times
            ld (lv_dir), a
            ld a, (lv_f)
            ld (lv_e), a
            xor a
            ld (lv_pass), a
pt_pass:
            ld a, (lv_f)            ; at the first - 1 or the fifth + 1: back the other way
            dec a
            ld b, a
            ld a, (lv_e)
            cp b
            jp z, pt_turn
            ld a, (lv_f)
            add a, 5
            ld b, a
            ld a, (lv_e)
            cp b
            jp z, pt_turn
            ld a, (lv_buf)
            call pt_cv
            ld (dst_base), a
            ld a, (lv_e)
            call lv_frame
            ld hl, $2F
            ld (bp_w), hl
            ld hl, 6
            ld (bp_h), hl
            ld de, (lv_x)
            ld bc, (lv_y)
            call lv_at
            ld a, (lv_buf)
            call pt_cv
            call show_cv
            ld a, (lv_buf)
            xor 1
            ld (lv_buf), a
            ld a, (lv_dir)
            ld b, a
            ld a, (lv_e)
            add a, b
            ld (lv_e), a
            ld hl, 7                ; 7 x Vsync
            call wait_frames
            jp pt_pass
pt_turn:
            ld a, (lv_dir)
            neg
            ld (lv_dir), a
            ld b, a
            ld a, (lv_e)
            add a, b
            ld (lv_e), a
            ld a, (lv_pass)
            inc a
            ld (lv_pass), a
            cp 5
            jp c, pt_pass
            ld a, (lv_buf)
            call pt_cv
            jp show_cv
; A = the canvas of buffer A (0 ROOMWALL's, 1 its copy)
pt_cv:
            or a
            ld a, CV_A
            ret z
            ld a, CV_B
            ret

; her frame A: bp_sx, bp_sy, bp_w, bp_h from it; DE its dx, BC its dy
lv_frame:
            ld hl, LFRAMES
            ld de, 14
            call st_record
            jp frame_rect
; her picture's piece (bp_...) at (DE, BC) on dst_base
lv_at:
            ld (bp_dx), de
            ld (bp_dy), bc
            ld a, (lv_spr)
            ld (bp_slot), a
            jp blit_sprite

; HL = lady A's record (LADIES: her house's lord +0, her place +2; 34 bytes)
lady_rec:
            ld hl, LADIES
            ld de, 34
            jp st_record
wget:
            ld d, (hl)
            inc hl
            ld e, (hl)
            ex de, hl
            ret

; ------------------------------------------------------------------ $13F88: candle-light

candles:
            ld a, PIC_ROOMWALL      ; ROOMWALL afresh, on A
            ld b, CV_A
            call pic_canvas
            ld a, PIC_LCSHAD3       ; LCSHAD3's plane 0 its plane 3 ($46F6), LCSHAD3's colours
            call pic_slot           ; ($430C), shown ($420E)
            push af
            ld c, 0
            call plane3
            pop af
            call pal_slot
            ld a, PIC_ROOMWALL
            ld (cur_pic), a
            ld a, CV_A
            call show_cv
            ld a, PIC_LCSHAD4       ; (read before: $3CAE(29h), $3CAE(22h))
            call pic_slot
            ld a, PIC_LCSHAD5
            call pic_slot
            ld hl, cd_pics
cd_pic:
            ld a, (hl)
            or a
            ret z
            inc hl
            push hl
            ld (cd_p), a
            xor a
cd_plane:
            ld (cd_n), a            ; each plane its plane 3, shown, 8 blanks ($4DEE(7))
            ld a, (cd_p)
            call pic_slot
            push af
            ld a, (cd_n)
            ld c, a
            pop af
            call plane3
            ld a, CV_A
            call show_cv
            ld hl, 8
            call wait_frames
            ld a, (cd_n)
            inc a
            cp 4
            jp c, cd_plane
            pop hl
            jp cd_pic
cd_pics:    db PIC_LCSHAD3, PIC_LCSHAD4, PIC_LCSHAD5, 0

; plane C of slot A's picture as plane 3 of canvas A's (all 320 x 200)
plane3:
            ld (p3_slot), a
            ld a, c                 ; the tables: bit C of each pixel, as bit 3
            ld (p3_n), a
            ld hl, pl_hi
pl_tab:
            ld a, l
            rrca
            rrca
            rrca
            rrca
            call p3_bit
            ld (hl), a
            inc h
            ld a, l
            call p3_bit
            ld (hl), a
            dec h
            inc l
            jp nz, pl_tab
            xor a
p3_pair:
            ld (p3_p), a            ; the source: its slot's page pair / 40, offset (pair % 40) * 200
            ld c, 0
p3_div:
            cp 40
            jp c, p3_mod
            sub 40
            inc c
            jp p3_div
p3_mod:
            ld l, a
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, de
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, de
            push hl
            ld a, (p3_slot)
            add a, a
            add a, a
            add a, SLOT_PAGE
            add a, c
            call spr_map
            ld a, (p3_p)            ; the canvas: columns 2 * pair and the next
            ld l, a
            ld h, 0
            add hl, hl
            ld d, CV_A
            ld e, 0
            call l2_addr
            ex de, hl
            pop hl
            ld a, SCREEN_H
            ld (p3_r), a
p3_row:
            ld c, (hl)
            ld b, pl_hi >> 8
            ld a, (bc)
            ex de, hl
            xor (hl)
            and 8
            xor (hl)
            ld (hl), a
            inc h
            inc b
            ld a, (bc)
            xor (hl)
            and 8
            xor (hl)
            ld (hl), a
            dec h
            inc l
            ex de, hl
            inc hl
            ld a, (p3_r)
            dec a
            ld (p3_r), a
            jp nz, p3_row
            ld a, (p3_p)
            inc a
            cp 160
            jp c, p3_pair
            jp bl_done
; A = bit p3_n of A's low nibble, as bit 3
p3_bit:
            and $0F
            push bc
            ld c, a
            ld a, (p3_n)
            ld b, a
            inc b
            ld a, c
            jp pb_go
pb_shift:
            rrca
pb_go:
            djnz pb_shift
            pop bc
            and 1
            rlca
            rlca
            rlca
            ret

; ------------------------------------------------------------------ the canvases

; picture A ($3CAE: its slot, read if need be) on canvas B, the rest colour 0
pic_canvas:
            push bc
            call pic_slot
            ld (ps_last), a
            pop bc
            ld a, b
            ld (pv_cv), a
            ld c, b                 ; all 10 pages 0 first
            ld b, 10
            call cl_pages
            xor a
pv_pair:
            ld (pv_p), a
            ld c, 0
pv_div:
            cp 40
            jp c, pv_mod
            sub 40
            inc c
            jp pv_div
pv_mod:
            ld l, a
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, de
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, de
            push hl
            ld a, (ps_last)
            add a, a
            add a, a
            add a, SLOT_PAGE
            add a, c
            call spr_map
            ld a, (pv_p)
            ld l, a
            ld h, 0
            add hl, hl
            ld a, (pv_cv)
            ld d, a
            ld e, 0
            call l2_addr
            ex de, hl
            pop hl
            ld b, HI_TAB >> 8
            ld a, SCREEN_H
            ld (pv_r), a
pv_row:
            ld c, (hl)
            ld a, (bc)
            ld (de), a
            ld a, c
            and $0F
            inc d
            ld (de), a
            dec d
            inc hl
            inc e
            ld a, (pv_r)
            dec a
            ld (pv_r), a
            jp nz, pv_row
            ld a, (pv_p)
            inc a
            cp 160
            jp c, pv_pair
            jp bl_done

; canvas A to canvas B (all 10 pages, by the DMA)
canvas_copy:
            ld c, a
            ld e, 10
cc_page:
            push bc
            push de
            ld a, c
            call spr_map
            ld a, b
            call win_map
            ld hl, 0
            ld de, WINDOW
            ld bc, $2000
            call dma_run
            pop de
            pop bc
            inc b
            inc c
            dec e
            jp nz, cc_page
            jp bl_done

; canvas A shown: to the back page, then the screen (the colours too if pal_of set them)
show_cv:
            ld b, BACK_PAGE
            call canvas_copy
            call mark_all
            jp present

; $420E's colours: picture A's (its slot's), with the next present; its parchment colours too
pal_of:
            ld (cur_pic), a
            call pic_slot
            ; (on into pal_slot)
; slot A's colours (its .PIC's, at 1F40h of its last page) to pic_pal and pic_flag
pal_slot:
            add a, a
            add a, a
            add a, SLOT_PAGE + 3
            call spr_map
            ld hl, $1F40
            ld de, pic_pal
            ld bc, 33
            ldir
            ld a, 1
            ld (pal_late), a
            jp bl_done

; $1493E: canvas wc_s's (wc_sx & ~15, 37h), 5 words (80 columns) x 91h rows, to
; canvas wc_d's (wc_dx & ~15, 37h) ($47E2(s, d, sx, 37h, 36h, 90h, dx, 37h))
wcopy:
            ld a, (wc_sx)
            and $F0
            ld (wc_sx), a
            ld a, (wc_dx)
            and $F0
            ld (wc_dx), a
            ld a, 80
wc_col:
            ld (wc_n), a
            ld hl, (wc_sx)          ; the source: slot 0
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
            ld c, a
            ld a, (wc_s)
            add a, c
            call spr_map
            ld a, l
            and $1F
            ld h, a
            ld l, TOP + $37
            push hl
            ld hl, (wc_dx)          ; the destination: slot 7
            ld a, (wc_d)
            ld d, a
            ld e, $37
            call l2_addr
            ex de, hl
            pop hl
            ld bc, $91
            ldir
            ld hl, (wc_sx)
            inc hl
            ld (wc_sx), hl
            ld hl, (wc_dx)
            inc hl
            ld (wc_dx), hl
            ld a, (wc_n)
            dec a
            jp nz, wc_col
            jp bl_done

; ------------------------------------------------------------------ data

lv_l:       db 0                    ; the lady
lv_spr:     db 0                    ; the slot drawn from
lv_first:   db 0
lv_f:       db 0                    ; her frames: the first (then her eyes' first)
lv_e:       db 0
lv_dir:     db 0
lv_buf:     db 0
lv_pass:    db 0
lv_x:       dw 0
lv_y:       dw 0
bf_cv:      db 0
bf_a:       db 0
bf_b:       db 0
fg_n:       db 0
fg_x:       dw 0
fg_y:       dw 0
wc_s:       db 0
wc_d:       db 0
wc_sx:      dw 0
wc_dx:      dw 0
wc_n:       db 0
pv_cv:      db 0
pv_p:       db 0
pv_r:       db 0
ps_last:    db 0
p3_slot:    db 0
p3_n:       db 0
p3_p:       db 0
p3_r:       db 0
cd_p:       db 0
cd_n:       db 0
