; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; ov_gfx.asm: an overlay (8K at 2000h, in slot 1 while it runs): the game's
; drawing, as DOC.TOS's own routines do it, on the back page (Layer 2's shape),
; from the pictures it keeps in slots (DOC.TOS's 6-byte table at -1328h: here
; slot_pic, each slot 4 pages from SLOT_PAGE, a .PIC file as read: 160 column
; pairs, 200 bytes each, 40 to a page, the left pixel in the high nibble).
;
; The ST's routines work a 16-pixel word at a time, across its 4 bitplanes;
; what they do to each pixel is kept exactly, quirks and all:
;   $48D0 (blit_sprite): the source's pixels, colour 0 left out (the 4
;     planes ORed for the mask), over the destination
;   $4A84 (blit_plane): where one plane of the source is set, colour bp_col
;   $5DA0 (fill_rect), $5E7A (xor_rect: each colour c to 15 - c)
; Each takes h + 1 rows (a DBRA's count). The sprites take w columns, and one
; more unless the source's (x & 15) + w is a multiple of 16 (the last word's
; mask is a pixel wider than it should be); none go past column 319 (the
; width is cut to 319 - x first). The rectangles take exactly w.
;
; An overlay begins with a table of jumps, its entries: the program calls
; them through its stubs (main.asm ovl_go), which page it in and back out.

#include "defs.asm"
#include "../build/main_syms.asm"

            org $2000
            jp g_pic_slot           ; 2000h
            jp g_blit_sprite        ; 2003h
            jp g_blit_plane         ; 2006h
            jp g_fill_rect          ; 2009h
            jp g_xor_rect           ; 200Ch
            jp g_text_centred       ; 200Fh
            jp g_number             ; 2012h
            jp g_glyph              ; 2015h
            jp g_restore_rect       ; 2018h
            jp g_keep_screen        ; 201Bh
            jp g_pixel              ; 201Eh

; ------------------------------------------------------------------ $3CAE: the slots

; A = the picture -> A = its slot: read into one if it isn't in one (a free
; slot, or the next in turn when none is)
g_pic_slot:
            ld (ps_pic), a
            ld hl, slot_pic
            ld bc, NUM_SLOTS << 8
ps_find:
            cp (hl)
            jp z, ps_have
            inc hl
            inc c
            djnz ps_find
            ld hl, slot_pic
            ld bc, NUM_SLOTS << 8
ps_free:
            ld a, (hl)
            cp $FF
            jp z, ps_take
            inc hl
            inc c
            djnz ps_free
            ld a, (slot_next)
            ld c, a
            inc a
            cp NUM_SLOTS
            jp c, ps_next
            xor a
ps_next:
            ld (slot_next), a
ps_take:
            ld b, 0
            ld hl, slot_pic
            add hl, bc
            ld a, (ps_pic)
            ld (hl), a
            ld a, c
            ld (ps_slot), a
            add a, a
            add a, a
            add a, SLOT_PAGE
            ld c, a
            ld a, (ps_pic)
            call load_pic_at
            ld a, (ps_slot)
            ret
ps_have:
            ld a, c
            ret

; ------------------------------------------------------------------ the pixels

; the source's column HL (0-319), row DE: HL its address (slot 0), A its
; nibble's mask (F0h: the high, the column even; 0Fh: the low)
src_col:
            push de
            srl h                   ; the pair
            rr l
            push af                 ; (carry: odd)
            ld a, l
            ld c, 0                 ; its page: pair / 40
sc_div:
            cp 40
            jp c, sc_mod
            sub 40
            inc c
            jp sc_div
sc_mod:
            ld l, a                 ; HL = (pair % 40) * 200
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl              ; 8
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl              ; 32
            add hl, de              ; 40
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl              ; 160
            add hl, de              ; 200
            ld a, (bp_slot)
            add a, a
            add a, a
            add a, SLOT_PAGE
            add a, c
            call spr_map
            pop af
            pop de
            ld a, $F0               ; (the column odd: the low nibble)
            jp nc, sc_even
            ld a, $0F
sc_even:
            add hl, de              ; the row
            ret

; the back page's column HL, row E: HL its address (slot 7); the column marked changed
dst_col:
            push hl
            push de
            ex de, hl
            ld hl, (dirty_lo)       ; dirty_lo = min, dirty_hi = max
            or a
            sbc hl, de
            jp c, dc_lo
            ld (dirty_lo), de
dc_lo:
            ld hl, (dirty_hi)
            or a
            sbc hl, de
            jp nc, dc_hi
            ld (dirty_hi), de
dc_hi:
            pop de
            pop hl
            ld a, (dst_base)        ; (the back page; the love scene's canvases)
            ld d, a
            jp l2_addr

; ------------------------------------------------------------------ $48D0, $4A84

; the columns drawn (gw), as the ST's word masks make them; Z if none
geom:
            ld hl, 319              ; room: 319 - x
            ld de, (bp_dx)
            or a
            sbc hl, de
            jp z, ge_none
            jp m, ge_none
            ld de, (bp_w)           ; cut to it
            push hl
            or a
            sbc hl, de
            pop hl
            jp m, ge_cut
            ex de, hl
ge_cut:
            ld (gw), hl             ; and one more unless (sx & 15) + w is a multiple of 16
            ld a, (bp_sx)
            and $0F
            add a, l
            and $0F
            jp z, ge_rows
            inc hl
            ld (gw), hl
ge_rows:
            ld a, (bp_h)            ; the rows: h + 1
            inc a
            ld (gh), a
            ld a, h
            or l
            ret                     ; (NZ)
ge_none:
            xor a
            ret

g_blit_sprite:
            call geom
            ret z
            xor a
            ld (gk), a
            jp gb_go
g_blit_plane:
            call geom
            ret z
            ld a, (bp_plane)        ; the plane's bit in each nibble
            ld b, a
            ld a, $11
            inc b
            jp gp_bit_go
gp_bit:
            add a, a
gp_bit_go:
            djnz gp_bit
            ld (gp_mask), a
            ld a, 1
            ld (gk), a
gb_go:
            ld hl, 0
            ld (gi), hl
gb_column:
            ld hl, (bp_dx)          ; the destination's column
            ld de, (gi)
            add hl, de
            ld a, (bp_dy)
            ld e, a
            call dst_col
            ld (gb_dst), hl
            ld hl, (bp_sx)          ; the source's
            ld de, (gi)
            add hl, de
            ld de, (bp_sy)
            call src_col
            ld de, (gb_dst)
            ld c, a                 ; C: the nibble's mask
            ld a, (gh)
            ld b, a
            ld a, (gk)
            or a
            jp nz, gb_plane
gb_sprite:
            ld a, (hl)
            and c
            jp z, gs_none
            cp $10
            jp c, gs_put
            rrca
            rrca
            rrca
            rrca
gs_put:
            ld (de), a
gs_none:
            inc hl
            inc e
            djnz gb_sprite
            jp gb_next
gb_plane:
            ld a, (gp_mask)
            and c
            ld c, a
gp_row:
            ld a, (hl)
            and c
            jp z, gp_none
            ld a, (bp_col)
            ld (de), a
gp_none:
            inc hl
            inc e
            djnz gp_row
gb_next:
            ld hl, (gi)
            inc hl
            ld (gi), hl
            ld de, (gw)
            or a
            sbc hl, de
            jp c, gb_column
            jp bl_done

; ------------------------------------------------------------------ $5DA0, $5E7A

g_fill_rect:
            xor a
            jp gr_go
g_xor_rect:
            ld a, 1
gr_go:
            ld (gk), a
            ld hl, (bp_w)
            ld a, h
            or l
            ret z
            ld (gw), hl
            ld a, (bp_h)
            inc a
            ld (gh), a
            ld hl, 0
            ld (gi), hl
gr_column:
            ld hl, (bp_dx)
            ld de, (gi)
            add hl, de
            ld a, (bp_dy)
            ld e, a
            call dst_col
            ld a, (gh)
            ld b, a
            ld a, (gk)
            or a
            jp nz, gr_xor
            ld a, (bp_col)
gr_fill:
            ld (hl), a
            inc l
            djnz gr_fill
            jp gr_next
gr_xor:
            ld a, (hl)
            xor $0F
            ld (hl), a
            inc l
            djnz gr_xor
gr_next:
            ld hl, (gi)
            inc hl
            ld (gi), hl
            ld de, (gw)
            or a
            sbc hl, de
            jp c, gr_column
            ret

; ------------------------------------------------------------------ $5234: a letter

; letter A in colour tx_col at (tx_x, tx_y): ALPHA's 8x8 cell (A % 32, A / 32),
; its plane 3 (a colour of 16 or more: less 16, and the cell 10 on); in
; digit_mode, A a figure (0-9): ALPHA's coloured figures (row 21h), whole
g_glyph:
            ld (gg_c), a
            ld a, PIC_ALPHA
            call g_pic_slot
            ld (bp_slot), a
            ld hl, (tx_x)
            ld (bp_dx), hl
            ld hl, (tx_y)
            ld (bp_dy), hl
            ld a, (digit_mode)
            or a
            jp z, gg_plain
            ld a, (gg_c)            ; (c * 8, 21h), 7 x 5
            ld l, a
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            ld (bp_sx), hl
            ld hl, $21
            ld (bp_sy), hl
            ld hl, 7
            ld (bp_w), hl
            ld l, 5
            ld (bp_h), hl
            jp g_blit_sprite
gg_plain:
            ld a, (tx_col)
            ld c, a
            ld a, (gg_c)
            ld b, a
            ld a, c
            cp 16
            jp c, gg_col
            sub 16
            ld c, a
            ld a, b
            add a, 10
            ld b, a
gg_col:
            ld a, c
            ld (bp_col), a
            ld a, b                 ; (c % 32) * 8, (c / 32) * 8
            and 31
            ld l, a
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            ld (bp_sx), hl
            ld a, b
            and $E0
            rrca
            rrca
            ld l, a
            ld h, 0
            ld (bp_sy), hl
            ld hl, 7
            ld (bp_w), hl
            ld (bp_h), hl
            ld a, 3
            ld (bp_plane), a
            jp g_blit_plane

; ------------------------------------------------------------------ $137FC: a line of text

; the text at HL (ending 0; tx_flag 1: or at its first space) in colour tx_col,
; centred in tx_width from tx_x (its first letter at 2 at least), at tx_y
g_text_centred:
            ld (tc_str), hl
            ld de, 0                ; its width
            ld a, (hl)
tc_measure:
            or a
            jp z, tc_measured
            call letter_width
            ld b, 0
            ex de, hl
            add hl, bc
            ex de, hl
            inc hl
            ld a, (tx_flag)
            or a
            ld a, (hl)
            jp z, tc_measure
            cp ' '
            jp nz, tc_measure
tc_measured:
            ld hl, (tx_width)       ; x + (width - its width) / 2 (to 0)
            or a
            sbc hl, de
            bit 7, h
            jp z, tc_half
            ex de, hl
            ld hl, 0
            or a
            sbc hl, de
            srl h
            rr l
            ex de, hl
            ld hl, 0
            or a
            sbc hl, de
            jp tc_halved
tc_half:
            srl h
            rr l
tc_halved:
            ld de, (tx_x)
            add hl, de
            ld (tc_x0), de
            bit 7, h                ; at 2 at least
            jp nz, tc_two
            ld a, h
            or a
            jp nz, tc_at
            ld a, l
            cp 2
            jp nc, tc_at
tc_two:
            ld hl, 2
tc_at:
            ld (tx_x), hl
            ld hl, (tc_str)
            ld a, (hl)
tc_letter:
            or a
            jp z, tc_done
            ld (tc_str), hl
            push af
            call g_glyph
            pop af
            call letter_width
            ld hl, (tx_x)
            ld b, 0
            add hl, bc
            ld (tx_x), hl
            ld hl, (tc_str)
            inc hl
            ld a, (tx_flag)
            or a
            ld a, (hl)
            jp z, tc_letter
            cp ' '
            jp nz, tc_letter
tc_done:
            ld hl, (tc_x0)
            ld (tx_x), hl
            ret

; ------------------------------------------------------------------ $50FC: a number

; HL (0-9999) in colour tx_col: four places of 8 from tx_x, at tx_y, the
; leading 0s left out
g_number:
            ld (gn_v), hl
            ld hl, (tx_x)
            ld (gn_x0), hl
            xor a
            ld (gn_any), a
            ld de, 1000
            call gn_place
            ld de, 100
            call gn_place
            ld de, 10
            call gn_place
            ld a, 1
            ld (gn_any), a
            ld de, 1
            call gn_place
            ld hl, (gn_x0)
            ld (tx_x), hl
            ret
gn_place:
            ld hl, (gn_v)           ; the figure: v / DE, v left the rest
            ld b, 0
gn_sub:
            or a
            sbc hl, de
            jp c, gn_got
            inc b
            jp gn_sub
gn_got:
            add hl, de
            ld (gn_v), hl
            ld a, b
            or a
            jp nz, gn_draw
            ld a, (gn_any)
            or a
            jp z, gn_skip
            xor a
gn_draw:
            ld (gn_any), a          ; (non-zero, or 0 drawn after one: either way on)
            ld a, 1
            ld (gn_any), a
            ld a, b
            call g_glyph
gn_skip:
            ld hl, (tx_x)
            ld de, 8
            add hl, de
            ld (tx_x), hl
            ret

; ------------------------------------------------------------------ the clean copy

; the back page to the clean copy, all 10 pages
g_keep_screen:
            ld b, 10
            ld c, 0
ks_page:
            push bc
            ld a, BACK_PAGE
            add a, c
            call win_map
            ld a, CLEAN_PAGE
            add a, c
            call spr_map
            ld hl, WINDOW
            ld de, 0
            ld bc, $2000
            ldir
            pop bc
            inc c
            djnz ks_page
            jp bl_done

; the clean copy's (bp_dx, bp_dy), bp_w x (bp_h + 1) to the back page
g_restore_rect:
            ld hl, 0
            ld (gi), hl
rr_column:
            ld hl, (bp_dx)
            ld de, (gi)
            add hl, de
            push hl
            ld a, (bp_dy)
            ld e, a
            call dst_col
            ld (gb_dst), hl
            pop hl                  ; the clean copy's: its page in slot 0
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
            call spr_map
            ld hl, (gb_dst)
            ld a, h
            and $1F
            ld d, a
            ld e, l
            ex de, hl
            ld de, (gb_dst)
            ld a, (bp_h)
            ld c, a
            ld b, 0
            inc bc
            ldir
            ld hl, (gi)
            inc hl
            ld (gi), hl
            ld de, (bp_w)
            or a
            sbc hl, de
            jp c, rr_column
            jp bl_done

; ------------------------------------------------------------------ $4CAA: a pixel

; A = the colour of bp_slot's pixel (bp_sx, bp_sy)
g_pixel:
            ld hl, (bp_sx)
            ld de, (bp_sy)
            call src_col
            ld c, a
            ld a, (hl)
            and c
            cp $10
            jp c, gx_low
            rrca
            rrca
            rrca
            rrca
gx_low:
            push af
            call bl_done
            pop af
            ret

; ------------------------------------------------------------------ the overlay's own

ps_pic:     db 0
ps_slot:    db 0
gw:         dw 0                ; the columns
gh:         db 0                ; the rows
gi:         dw 0                ; the column now
gk:         db 0                ; 0: sprite (fill), 1: plane (xor)
gp_mask:    db 0
gb_dst:     dw 0
gg_c:       db 0
tc_str:     dw 0
tc_x0:      dw 0
gn_v:       dw 0
gn_x0:      dw 0
gn_any:     db 0
