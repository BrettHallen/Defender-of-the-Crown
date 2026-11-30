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

; both buffers all colour 0
clear_buffers:
            ld b, 20
            ld c, SCREEN_PAGE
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

; the picture in PIC_PAGE (load_picture) to the back page, its colours to pal_next
show_picture:
            ld a, PIC_PAGE + 3      ; its colours (1F40h in its last page)
            call spr_map
            ld hl, $1F40
            ld de, pal_next
            ld bc, 32
            ldir
            call mark_all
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
            ld d, BACK_PAGE
            ld e, 0
            call l2_addr
            ex de, hl               ; DE: column 2p, row 0; D + 1: column 2p + 1
            pop hl                  ; HL: the pair's 200 bytes (2p in the high nibbles)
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

; pal_next (16 colours, the Next's two bytes each) to Layer 2's first palette
set_palette:
            nextreg $43, $10        ; Layer 2's first palette
            nextreg $40, 0
            ld hl, pal_next
            ld b, 32
spl_byte:
            ld a, (hl)
            nextreg $44, a
            inc hl
            djnz spl_byte
            ret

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
; changed), and the colours waiting (pal_late)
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
            nextreg $17, 0
            ret

; V: one or the other
stretch_toggle:
            ld a, (stretched)
            or a
            jp nz, stretch_off
            jp stretch_on
