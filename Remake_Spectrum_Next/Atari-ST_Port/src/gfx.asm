; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; gfx.asm: the screen (from the IBM PC port's gfx.asm). Two Layer 2 320x256
; buffers stand for the ST's: the screen (shown) and the back page, which
; everything is drawn on before present copies it to the screen (the Next's
; DMA). A pixel is a byte, the ST's colour 0-15, and the Next's palette holds
; the picture's 16 colours: the ST's 512 (3 bits a gun) are exactly the Next's
; RGB333, so each is shown as on the ST. The 320x200 picture sits in rows TOP
; to TOP + 199; the rows above and below are colour 0, as the ST's border.
; Columns are whole in memory (x * 256 + y), 32 to an 8K page, which slot 7
; (WINDOW) is moved onto as needed.

; ------------------------------------------------------------------ the window

; slot 7 onto page A (unless it is there already); HL kept
win_map:
            push hl
            ld hl, win_page
            cp (hl)
            jp z, wm_done
            ld (hl), a
            nextreg $57, a
wm_done:
            pop hl
            ret

; slot 0 onto page A (FFh: the ROM); HL kept
spr_map:
            push hl
            ld hl, spr_page
            cp (hl)
            jp z, sm_done
            ld (hl), a
            nextreg $50, a
sm_done:
            pop hl
            ret

bl_done:
            ld a, $FF               ; the ROM again
            jp spr_map

; column HL (0-319), row E (0-199) of the buffer whose first page is D: its
; page in the window, HL its address there
l2_addr:
            push hl
            ld a, l                 ; the page: D + x / 32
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
            add a, d
            call win_map
            pop hl
            ld a, l                 ; E000h + (x & 31) * 256 + TOP + y
            and $1F
            or WINDOW >> 8
            ld h, a
            ld a, e
            add a, TOP
            ld l, a
            ret

; both buffers and the clean copy all colour 0
clear_buffers:
            ld b, 10
            ld c, CLEAN_PAGE
            call cl_pages
            ld b, 20
            ld c, SCREEN_PAGE
cl_pages:
cl_page:
            push bc
            ld a, c
            call win_map
            ld hl, WINDOW
            ld de, WINDOW + 1
            ld bc, $1FFF
            ld (hl), 0
            ldir
            pop bc
            inc c
            djnz cl_page
            ret

; ------------------------------------------------------------------ pictures

; the picture in PIC_PAGE (load_picture) to the clean copy (CLEAN_PAGE: Layer 2's
; shape, its rows above and below colour 0), its colours to pic_pal, its flag to pic_flag
picture_to_clean:
            ld a, PIC_PAGE + 3      ; its colours (1F40h in its last page) and its flag (1F60h)
            call spr_map
            ld hl, $1F40
            ld de, pic_pal
            ld bc, 33
            ldir
            xor a                   ; the 160 column pairs, 40 to a page
            ld (sp_pair), a
sp_pairs:
            ld a, (sp_pair)
            cp 160
            jp z, bl_done           ; (slot 0: the ROM again)
            ld c, 0                 ; the source page: pair / 40, offset (pair % 40) * 200
sp_div:
            cp 40
            jp c, sp_mod
            sub 40
            inc c
            jp sp_div
sp_mod:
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
            push hl
            ld a, PIC_PAGE
            add a, c
            call spr_map
            ld a, (sp_pair)         ; the destination: columns 2 * pair and the next
            ld l, a
            ld h, 0
            add hl, hl
            ld d, CLEAN_PAGE
            ld e, 0
            call l2_addr
            ex de, hl               ; DE: column 2p, row 0; D + 1: column 2p + 1
            pop hl                  ; HL: the pair's 200 bytes (2p in the high nibbles)
            ld a, SCREEN_H / 8
            ld (sp_n), a
            ld b, HI_TAB >> 8       ; (BC: the high nibble of C, from the table)
            ld a, SCREEN_H / 8
            ld (sp_n), a
sp_rows:                            ; 8 rows at a time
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
            ld a, (sp_n)
            dec a
            ld (sp_n), a
            jp nz, sp_rows
            ld hl, sp_pair
            inc (hl)
            jp sp_pairs

; ------------------------------------------------------------------ the palette

; The shown palette is hw_pal: the ST's 16 colours (words: 0RGB, 3 bits a
; gun), each written to Layer 2's first palette as the Next's RGB333, which
; is the same: RRRGGGBB, then the low blue bit. The interrupt's colour
; cycling writes it too, so the program's own writes are with interrupts off.

; hw_pal's colours A to C to the Next's palette (in the interrupt, or with it off)
pal_out_range:
            push af
            nextreg $40, a          ; (entry A on)
            ld l, a
            ld h, 0
            add hl, hl
            ld de, hw_pal
            add hl, de
            pop af
            ld b, a
po_entry:
            ld e, (hl)              ; E: GB, D: R
            inc hl
            ld d, (hl)
            inc hl
            ld a, d                 ; R << 5
            rrca
            rrca
            rrca
            and $E0
            ld d, a
            ld a, e                 ; G << 2
            rrca
            rrca
            and $1C
            or d
            ld d, a
            ld a, e                 ; B >> 1
            and $07
            srl a
            or d
            nextreg $44, a
            ld a, e
            and $01
            nextreg $44, a
            ld a, b
            cp c
            ret z
            inc b
            jp po_entry

; all of hw_pal to the Next's palette (interrupts off meanwhile, then as they were)
pal_out:
            ld a, i                 ; (P/V: interrupts on)
            di
            push af
            xor a
            ld c, 15
            call pal_out_range
            pop af
            ret po
            ei
            ret

; pic_pal (the picture's colours) shown as they are, its colour cycling on
set_palette:
            ld hl, pic_pal
            ld de, hw_pal
            ld bc, 32
            ldir
            ld a, (pic_flag)
            ld (cyc_flag), a
            jp pal_out

; $4356: the shown colours faded to black: each pass, each gun down one (a
; colour with any left), then two blanks; until a pass finds none left
fade_out:
            xor a                   ; (the colours cycled no more: the blank's cycling
            ld (cyc_flag), a        ; would turn them under the fade, which never ends)
fo_pass:
            xor a
            ld (fd_more), a
            ld hl, hw_pal
            ld b, 16
fo_colour:
            ld e, (hl)
            inc hl
            ld d, (hl)
            ld a, d                 ; (the colour above 0)
            or e
            jp z, fo_next
            ld a, 1
            ld (fd_more), a
            ld a, e
            and $07
            jp z, fo_g
            dec e
fo_g:
            ld a, e
            and $70
            jp z, fo_r
            ld a, e
            sub $10
            ld e, a
fo_r:
            ld a, d
            and $07
            jp z, fo_put
            dec d
fo_put:
            ld (hl), d
            dec hl
            ld (hl), e
            inc hl
fo_next:
            inc hl
            djnz fo_colour
            call pal_out
            call vblank
            call vblank
            ld a, (fd_more)
            or a
            jp nz, fo_pass
            ret

; $440A: the shown colours all black, then towards pic_pal: each pass, each gun
; that differs up one, then a blank; until a pass finds none differ. Then the
; picture's colours as they are, its colour cycling on, and a blank ($42B4)
fade_in:
            xor a                   ; (none cycled until it's done: set_palette's)
            ld (cyc_flag), a
            ld hl, hw_pal
            ld b, 32
fi_black:
            ld (hl), 0
            inc hl
            djnz fi_black
            call pal_out
fi_pass:
            xor a
            ld (fd_more), a
            ld hl, hw_pal
            ld ix, pic_pal
            ld b, 16
fi_colour:
            ld e, (hl)
            inc hl
            ld d, (hl)
            ld a, (ix + 0)
            cp e
            jp nz, fi_differ
            ld a, (ix + 1)
            cp d
            jp z, fi_next
fi_differ:
            ld a, 1
            ld (fd_more), a
            ld a, (ix + 0)          ; blue
            xor e
            and $07
            jp z, fi_g
            inc e
fi_g:
            ld a, (ix + 0)          ; green
            xor e
            and $70
            jp z, fi_r
            ld a, e
            add a, $10
            ld e, a
fi_r:
            ld a, (ix + 1)          ; red
            xor d
            and $07
            jp z, fi_put
            inc d
fi_put:
            ld (hl), d
            dec hl
            ld (hl), e
            inc hl
fi_next:
            inc hl
            inc ix
            inc ix
            djnz fi_colour
            call pal_out
            call vblank
            ld a, (fd_more)
            or a
            jp nz, fi_pass
            call set_palette
            jp vblank

; ------------------------------------------------------------------ what changed

; every column has
mark_all:
            ld hl, 0
            ld (dirty_lo), hl
            ld hl, 319
            ld (dirty_hi), hl
            ret

; nothing has
mark_none:
            ld hl, 320
            ld (dirty_lo), hl
            ld hl, 0
            ld (dirty_hi), hl
            ret

; the next vertical blank, then the back page to the screen (the columns that
; changed), and the picture's colours if they are waiting (pal_late)
present:
            call vblank
            call copy_back
            ld a, (pal_late)
            or a
            jp z, frame_done
            xor a
            ld (pal_late), a
            call set_palette
            jp frame_done

; the changed columns of the back page to the screen: each 8K page's run of
; them at once (a column is 256 bytes, 32 to a page), by the DMA from slot 0
; (the back page's page) to slot 7 (the screen's)
copy_back:
            ld hl, (dirty_hi)
            ld de, (dirty_lo)
            or a
            sbc hl, de
            jp c, bl_done           ; nothing changed (slot 0: the ROM again)
            ld (cb_col), de
cb_run:
            ld hl, (cb_col)         ; the page: column / 32; the run to the page's last, or dirty_hi
            ld a, l
            or $1F
            ld e, a
            ld d, h
            ld hl, (dirty_hi)
            or a
            sbc hl, de
            jp nc, cb_last
            ld de, (dirty_hi)
cb_last:
            ld (cb_end), de
            ld hl, (cb_col)
            call cb_pages
            ld hl, (cb_end)         ; the length: (end - col + 1) * 256
            ld de, (cb_col)
            or a
            sbc hl, de
            inc l
            ld b, l
            ld c, 0
            ld a, e                 ; the offset: (col & 31) * 256
            and $1F
            ld h, a
            ld l, 0
            ld d, a
            ld a, d
            or WINDOW >> 8
            ld d, a
            ld e, 0
            call dma_run
            ld hl, (cb_end)
            inc hl
            ld (cb_col), hl
            ld de, (dirty_hi)
            ex de, hl
            or a
            sbc hl, de
            jp nc, cb_run
            call mark_none
            jp bl_done

; slots 0 and 7 onto the back page's and the screen's pages for column HL
cb_pages:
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
            push af
            add a, BACK_PAGE
            call spr_map
            pop af
            add a, SCREEN_PAGE
            jp win_map

; the DMA: BC bytes from HL to DE
dma_run:
            ld (dma_copy + 2), hl
            ld (dma_copy + 4), bc
            ld (dma_copy + 11), de
            ld hl, dma_copy
            ld bc, DMA_COPY_LEN * 256 + DMA_PORT
            otir
            ret

; the DMA's program as it is (its addresses and length set) sent
dma_go:
            ld hl, dma_copy
            ld bc, DMA_COPY_LEN * 256 + DMA_PORT
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            outi
            ret

; a new screen is up (the test's model records it here)
frame_done:
            ret

dma_copy:
            db $83                  ; disable the DMA
            db $7D                  ; WR0: A to B, port A's address and the length follow
            dw $0000                ;   port A
            dw $2000                ;   the length
            db $54, $02             ; WR1: port A memory, incrementing; cycle length 2
            db $50, $02             ; WR2: port B memory, incrementing; cycle length 2
            db $AD                  ; WR4: continuous, port B's address follows
            dw WINDOW               ;   port B
            db $82                  ; WR5: stop at the end
            db $CF                  ; WR6: load
            db $87                  ; WR6: enable
DMA_COPY_LEN EQU 16

; ------------------------------------------------------------------ pages

; the clean picture (CLEAN_PAGE) to the back page, all of it marked as changed
clean_to_back:
            ld b, 10
            ld c, 0
ctb_page:
            push bc
            ld a, CLEAN_PAGE
            add a, c
            call spr_map
            pop bc
            push bc
            ld a, BACK_PAGE
            add a, c
            call win_map
            ld hl, 0
            ld de, WINDOW
            ld bc, $2000
            call dma_run
            pop bc
            inc c
            djnz ctb_page
            call bl_done
            jp mark_all

; ------------------------------------------------------------------ the pointer placed

; Not the ST's: with no mouse, the pointer would have to be moved to every menu
; with the keys. With the keys alone (mouse_on clear: no mouse has moved) and
; ptr_auto set (the test's model clears it, to stay as the ST), a menu coming
; up puts it on its first line (it's lit at once), and a map's question on the
; player's army's territory. With a mouse, it stays where it was, as the ST's.

; ptr_auto set and no mouse: NZ (A kept: no)
ptr_keys:
            push bc
            ld b, a
            ld a, (mouse_on)
            or a
            ld a, (ptr_auto)
            jp z, pk_auto
            xor a
pk_auto:
            or a
            ld a, b
            pop bc
            ret

; the pointer to (HL, C) if ptr_keys, as the battle's menu puts it on its first line each round
ptr_first:
            call ptr_keys
            ret z
            jp ptr_put

; a menu from (L, H) to (E, D), rows of A: the pointer to its first line's
; middle; but the same menu again (the last placed, as after a purchase in Buy
; Army) with the pointer still on it: where it is; A, BC, DE, HL kept
ptr_menu:
            push af
            push bc
            push de
            push hl
            ld (pm_rh), a
            call ptr_keys
            jp z, pm_done
            push hl                 ; the same menu as the last?
            ld bc, (pm_last)
            or a
            sbc hl, bc
            pop hl
            jp nz, pm_new
            push hl
            push de
            ex de, hl
            ld bc, (pm_last + 2)
            or a
            sbc hl, bc
            pop de
            pop hl
            jp nz, pm_new
            ld a, (ptr_x + 1)
            or a
            jp nz, pm_place
            ld a, (ptr_x)
            cp l
            jp c, pm_place
            ld c, a
            ld a, e
            cp c
            jp c, pm_place
            ld a, (ptr_y)
            cp h
            jp c, pm_place
            ld c, a
            ld a, d
            cp c
            jp nc, pm_done
pm_new:
            ld (pm_last), hl
            ld (pm_last + 2), de
pm_place:
            ld a, (pm_rh)
            srl a
            add a, h
            ld c, a
            ld a, e
            sub l
            srl a
            add a, l
            ld l, a
            ld h, 0
            call ptr_put
pm_done:
            pop hl
            pop de
            pop bc
            pop af
            ret

; the pointer onto territory A's spot (+14h, +16h: its castle's place), if ptr_keys
ptr_terr:
            call ptr_keys
            ret z
            or a
            ret z
            cp 19
            ret nc
            call terr_rec
            ld de, $14
            add hl, de
            ld d, (hl)
            inc hl
            ld e, (hl)
            inc hl
            inc hl
            ld c, (hl)
            ex de, hl
            inc hl
            inc hl
            inc c
            inc c
            ; (on into ptr_put)
; the pointer to (HL, C), drawn again there if it was shown
ptr_put:
            push hl
            push bc
            ld a, (ptr_shown)
            push af
            call pointer_off
            pop af
            pop bc
            pop hl
            ld (ptr_x), hl
            ld b, a
            ld a, c
            ld (ptr_y), a
            ld a, b
            or a
            ret z
            jp pointer_on

; ------------------------------------------------------------------ the mouse's pointer

; DOC.TOS's own (its line-A sprite at $3878: a dagger, its point at 1, 1):
; each of its 16 lines a mask (colour 0) and the dagger (colour 15), drawn on
; the screen shown, what it covers kept (pointer_off puts that back).
; ptr_x, ptr_y: where it points (0-304, 0-199), as the ST's mouse.

pointer_on:
            ld a, 1
            ld (ptr_shown), a
            ld hl, (ptr_x)          ; its top left: the point less 1, 1
            dec hl
            ld (ptr_left), hl
            ld a, (ptr_y)
            dec a
            ld (ptr_top), a
            ld ix, pointer_def
            ld iy, ptr_saved
            ld a, 0
            ld (pd_col), a
pn_column:
            ld hl, (ptr_left)       ; this column: x = left + col (left of 0 or past 319: none)
            ld a, (pd_col)
            ld e, a
            ld d, 0
            add hl, de
            bit 7, h
            jp nz, pn_skip
            ld de, 320
            or a
            sbc hl, de
            jp nc, pn_skip
            add hl, de
            ld a, (ptr_top)
            ld e, a
            ld d, SCREEN_PAGE
            push hl
            call l2_addr_any        ; HL: its first row (rows may be above 0: TOP is room)
            pop de
            ld a, (pd_col)          ; the bit for this column: in the high byte for 0-7
            ld c, a
            ld b, 16
            ld ix, pointer_def
pn_row:
            ld a, (hl)              ; kept
            ld (iy + 0), a
            inc iy
            push bc
            ld a, c                 ; the mask's bit (words high byte first)
            cp 8
            jp nc, pn_low
            ld e, (ix + 0)
            ld d, (ix + 2)
            jp pn_bit
pn_low:
            sub 8
            ld e, (ix + 1)
            ld d, (ix + 3)
pn_bit:
            ld c, a                 ; bit 7 - (col & 7)
            ld a, 7
            sub c
            ld c, a
            ld b, a
            inc b
            ld a, e
pn_shift_m:
            rrca
            djnz pn_shift_m
            jp nc, pn_no_mask
            ld (hl), 0
pn_no_mask:
            ld b, c
            inc b
            ld a, d
pn_shift_d:
            rrca
            djnz pn_shift_d
            jp nc, pn_no_dagger
            ld (hl), 15
pn_no_dagger:
            pop bc
            inc l
            inc ix
            inc ix
            inc ix
            inc ix
            djnz pn_row
            jp pn_next
pn_skip:
            ld bc, 16               ; (the room kept all the same)
            add iy, bc
pn_next:
            ld a, (pd_col)
            inc a
            ld (pd_col), a
            cp 16
            jp nz, pn_column
            ret

; what the pointer covered put back
pointer_off:
            ld a, (ptr_shown)
            or a
            ret z
            xor a
            ld (ptr_shown), a
            ld iy, ptr_saved
            ld (pd_col), a
pf_column:
            ld hl, (ptr_left)
            ld a, (pd_col)
            ld e, a
            ld d, 0
            add hl, de
            bit 7, h
            jp nz, pf_skip
            ld de, 320
            or a
            sbc hl, de
            jp nc, pf_skip
            add hl, de
            ld a, (ptr_top)
            ld e, a
            ld d, SCREEN_PAGE
            call l2_addr_any
            ld b, 16
pf_row:
            ld a, (iy + 0)
            ld (hl), a
            inc iy
            inc l
            djnz pf_row
            jp pf_next
pf_skip:
            ld bc, 16
            add iy, bc
pf_next:
            ld a, (pd_col)
            inc a
            ld (pd_col), a
            cp 16
            jp nz, pf_column
            ret

; as l2_addr, the row E a signed line (-28 to 227: Layer 2's rows above and below the picture)
l2_addr_any:
            push hl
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
            add a, d
            call win_map
            pop hl
            ld a, l
            and $1F
            or WINDOW >> 8
            ld h, a
            ld a, e
            add a, TOP
            ld l, a
            ret

; the pointer moved by the cursor keys or a joystick: a pixel a blank at first,
; faster as they are held (up to 4)
pointer_move:
            ld a, i                 ; the mouse's moves since: taken (interrupts off meanwhile, if on)
            di
            push af
            ld hl, (mouse_dx)
            ld de, (mouse_dy)
            ld bc, 0
            ld (mouse_dx), bc
            ld (mouse_dy), bc
            pop af
            jp po, pm_mouse
            ei
pm_mouse:
            ld a, h                 ; x: one pixel a count, as the ST's mouse (0-304, $32CE)
            or l
            jp z, pm_mouse_y
            push de
            ld de, (ptr_x)
            add hl, de
            bit 7, h
            jp z, pm_mx_pos
            ld hl, 0
pm_mx_pos:
            ld de, 305
            or a
            sbc hl, de
            jp c, pm_mx_ok
            ld hl, 304 - 305
pm_mx_ok:
            add hl, de
            ld (ptr_x), hl
            pop de
pm_mouse_y:
            ld a, d                 ; y: the count goes up as the mouse goes away (0-199)
            or e
            jp z, pm_keys
            ld a, (ptr_y)
            ld l, a
            ld h, 0
            or a
            sbc hl, de
            bit 7, h
            jp z, pm_my_pos
            ld hl, 0
pm_my_pos:
            ld de, 200
            or a
            sbc hl, de
            jp c, pm_my_ok
            ld hl, 199 - 200
pm_my_ok:
            add hl, de
            ld a, l
            ld (ptr_y), a
pm_keys:
            ld bc, $FEFE            ; Caps Shift held: the cursor keys (Caps + 5-8)
            in a, (c)
            cpl
            and $01
            ld e, 0                 ; E: bit 0 right, 1 left, 2 down, 3 up
            jp z, pm_joy
            ld b, $F7               ; 5: left
            in a, (c)
            cpl
            and $10
            jp z, pm_6
            set 1, e
pm_6:
            ld b, $EF               ; 6 down, 7 up, 8 right
            in a, (c)
            cpl
            ld d, a
            and $10
            jp z, pm_7
            set 2, e
pm_7:
            ld a, d
            and $08
            jp z, pm_8
            set 3, e
pm_8:
            ld a, d
            and $04
            jp z, pm_joy
            set 0, e
pm_joy:
            push de
            call joy_read
            pop de
            and $0F
            or e
            ld e, a
            or a
            jp nz, pm_moving
            ld (ptr_speed), a       ; none: the next move slow again
            ret
pm_moving:
            ld a, (ptr_speed)       ; the speed: 1 for 6 blanks, then up to 4
            inc a
            cp 25
            jp c, pm_speed
            ld a, 24
pm_speed:
            ld (ptr_speed), a
            rrca
            rrca
            rrca
            and $03
            inc a
            ld d, a                 ; D: pixels
            bit 0, e
            jp z, pm_left
            ld hl, (ptr_x)
            ld a, l
            add a, d
            ld l, a
            ld a, h
            adc a, 0
            ld h, a
            push de
            ld de, 304              ; (at most 304, as the ST's own mouse handler, $32CE)
            or a
            sbc hl, de
            jp c, pm_r_ok
            ld hl, 0
pm_r_ok:
            add hl, de
            pop de
            ld (ptr_x), hl
pm_left:
            bit 1, e
            jp z, pm_down
            ld hl, (ptr_x)
            ld a, l
            sub d
            ld l, a
            ld a, h
            sbc a, 0
            ld h, a
            jp nc, pm_l_ok
            ld hl, 0
pm_l_ok:
            ld (ptr_x), hl
pm_down:
            bit 2, e
            jp z, pm_up
            ld a, (ptr_y)
            add a, d
            cp 200
            jp c, pm_d_ok
            ld a, 199
pm_d_ok:
            ld (ptr_y), a
pm_up:
            bit 3, e
            ret z
            ld a, (ptr_y)
            sub d
            jp nc, pm_u_ok
            xor a
pm_u_ok:
            ld (ptr_y), a
            ret

; ------------------------------------------------------------------ 4:3 (V)

; The copper can stretch the picture's 200 lines over the display's 240 (as the
; ST's on a 4:3 monitor), each 6th line shown twice: Layer 2's scroll (NextReg
; 17h) moved back a line every 6. V switches it on and off; pixel-exact first.
; The copper's line 0 is the ULA's first (the 256 lines' 33rd); its WAIT
; matches the line exactly, and it starts again at line 0 each frame
; (mode 11), so the 32 lines above come at the end of the previous frame.

; At the start: the frame's line count (cp_lines); the picture as it is, until V
stretch_init:
            ld a, $11               ; HDMI: 312 (50 Hz), 262 (60 Hz)
            call get_reg
            and 7
            cp 7
            ld hl, 312
            jp z, si_hz
            ld a, $03               ; else by the machine's timing: 128K and +3, 311 and 261
            call get_reg
            rrca
            rrca
            rrca
            rrca
            and 7
            cp 2
            jp z, si_128
            cp 3
            jp z, si_128
            cp 4
            jp nz, si_hz
            ld hl, 320              ; Pentagon (50 Hz only)
            jp si_lines
si_128:
            ld hl, 311
si_hz:
            ld a, $05               ; 60 Hz: 50 lines fewer
            call get_reg
            and 4
            jp z, si_lines
            ld de, -50
            add hl, de
si_lines:
            ld (cp_lines), hl
            ret

; the copper's program written, and started
stretch_on:
            ld a, 1
            ld (stretched), a
            nextreg $62, $00        ; stopped, at instruction 0
            nextreg $61, $00
            ld a, 4                 ; the changes on lines 0-223 (display 33 on): j = 4-39
            ld (cp_j), a
co_mid:
            ld a, (cp_j)
            ld b, a
            add a, a
            add a, b
            add a, a                ; 6j
            sub 24                  ; WAIT line 6j - 24 (the line before 9 + 6j - 32)
            ld l, a
            ld h, 0
            ld a, 19
            sub b
            call co_change
            ld hl, cp_j
            inc (hl)
            ld a, (hl)
            cp 40
            jp nz, co_mid
            ld hl, (cp_lines)       ; then the top 32 lines, at the frame's end: scroll 20 from
            ld de, -33              ; display line 0 (the line before: lines - 33)
            add hl, de
            ld a, 20
            call co_change
            xor a                   ; j = 0-3: lines - 24 + 6j
            ld (cp_j), a
co_top:
            ld a, (cp_j)
            ld b, a
            add a, a
            add a, b
            add a, a
            ld e, a
            ld d, 0
            ld hl, (cp_lines)
            add hl, de
            ld de, -24
            add hl, de
            ld a, 19
            sub b
            call co_change
            ld hl, cp_j
            inc (hl)
            ld a, (hl)
            cp 4
            jp nz, co_top
            ld a, $FF               ; HALT
            nextreg $60, a
            nextreg $60, a
            nextreg $62, $C0        ; on: from instruction 0 at each frame's line 0
            ret

; WAIT for line HL at H 40 (320 pixels: the blanking after Layer 2's right
; edge, 288), then MOVE A into NextReg 17h
co_change:
            push hl
            ld hl, bob              ; (less the gallop's row)
            sub (hl)
            pop hl
            ld c, a
            ld a, h
            and 1
            or $80 + (40 << 1)      ; 1HHHHHHV
            nextreg $60, a
            ld a, l
            nextreg $60, a
            ld a, $17
            nextreg $60, a
            ld a, c
            nextreg $60, a
            ret

; the copper stopped, the picture as it is (200 lines)
stretch_off:
            xor a
            ld (stretched), a
            nextreg $62, $00
            ld a, (bob)
            neg
            nextreg $17, a
            ret

; the joust's gallop ($1554E's second buffer: the picture a row lower, the
; knights not): A = 1 the picture shown a row lower, 0 as it is
set_bob:
            ld (bob), a
            ld a, (stretched)
            or a
            jp nz, stretch_on
            ld a, (bob)
            neg
            nextreg $17, a
            ret

; meanwhile the row above the picture (shown when it is a row lower): A = 1
; the clean copy's first row copied there, 0 colour 0 again
bob_line:
            ld (bl_copy), a
            ld hl, 0
bl_col:
            push hl
            ld a, (bl_copy)         ; (from the clean copy: the screen may not have it yet)
            or a
            jp z, bl_put
            ld d, CLEAN_PAGE
            ld e, 0
            call l2_addr
            ld a, (hl)
bl_put:
            pop hl
            push hl
            push af
            ld d, SCREEN_PAGE       ; (the back page's too: present copies whole columns)
            ld e, -1
            call l2_addr
            pop af
            ld (hl), a
            pop hl
            push hl
            push af
            ld d, BACK_PAGE
            ld e, -1
            call l2_addr
            pop af
            ld (hl), a
            pop hl
            inc hl
            ld a, h
            cp 320 >> 8
            jp nz, bl_col
            ld a, l
            cp 320 & $FF
            jp nz, bl_col
            ret
bob:        db 0
bl_copy:    db 0

; V: one or the other
stretch_toggle:
            ld a, (stretched)
            or a
            jp nz, stretch_off
            jp stretch_on
