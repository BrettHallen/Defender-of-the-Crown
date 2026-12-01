; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; opening.asm: the opening, as DOC.TOS has it (its addresses in the comments):
; the presenters' card, the title, the credits and the story on the parchment
; ($13962), the choice of character ($1004C) and Sherwood Forest ($13BF0).
;
; The parchment pages (text_page, $132E6): the picture shown, with PARCH's
; three layers painted on it, each in one of the picture's own colours (its
; entry in the table of pictures), and the text centred on it, word-wrapped,
; in the ALPHA font, in the first of those colours; shown for (letters / 10)
; * 30 blanks, or until the button goes down; then the picture again. (The
; opening's own pages: * 20, so its last page goes as its tune ends.)
;
; The times between screens: the ST took them to draw (it unpacked a picture,
; or painted the parchment and the text, at 8 MHz); the Next takes much less,
; so each screen waits (pace_until) for the time Hatari's recording of the ST
; shows, counted from the screen before (pace_mark). All in blanks at 60 a
; second (sys.asm: blanks), as the recording's ST, an American one: its
; drawing times are the recording's frames, its waits the code's.

; ------------------------------------------------------------------ $13962: the opening

; A = 0 if it ran to the end, 1 if the button cut it short
opening:
            ld a, 20                ; (the pages a third quicker than the ST's, so the last goes as tune 0 ends)
            ld (tp_rate), a
            xor a                   ; $12362: tune 0
            call ym_start
            xor a
            ld (skipped), a
            ld (fading), a
            ld a, PIC_BACKGRND      ; black
            ld hl, 0
            call show_pic
            ld hl, pg_card          ; the presenters' card (1.60 s to draw)
            ld de, 96
            ld a, 0
            call text_page
            ld hl, 80               ; $4DCE(10)
            call wait_frames
            call wait_release       ; $6158
            ld a, PIC_TITLE         ; (the 80 blanks, and 0.40 s to draw)
            ld hl, 80 + 24
            call show_pic
            ld hl, 300              ; $4D92(10): the title, while its colours cycle
            call wait_click
            jp nz, op_cut
            ld a, PIC_SAXLONG       ; (the 300 blanks, and 0.43 s to draw)
            ld hl, 300 + 26
            call show_pic
            ld ix, op_pages         ; the original's credits
            call op_run
            or a
            ret nz
ng_credit:                          ; the Next's own credit page (not the ST's), before the cast
            ld hl, pg_credit
            ld de, 60
            xor a
            call text_page
            ld a, (skipped)
            or a
            jp nz, op_cut
ng_credit_end:
            ld ix, op_pages_2       ; the cast and the story
            ; (on into op_run)
; the pages listed at IX -> A: 0 all of them, 1 cut short
op_run:
op_page:
            ld l, (ix + 0)          ; the page's strings, and its time after the last screen
            ld h, (ix + 1)
            ld a, h
            or l
            ret z                   ; (A = 0: all of it)
            ld e, (ix + 2)
            ld d, (ix + 3)
            push ix
            xor a
            call text_page
            pop ix
            ld a, (skipped)
            or a
            jp nz, op_cut
            ld de, 4
            add ix, de
            jp op_page
op_cut:
            ld a, 1
            ret

; ------------------------------------------------------------------ $1004C: the choice of character

; -> A: the character, 1 Wilfred, 2 Geoffrey, 3 Cedric, 4 Wolfric
choose_character:
            ld a, 30                ; (the ST's own pace for the pages from here)
            ld (tp_rate), a
            ld a, PIC_NAMES         ; (2.33 s to draw)
            ld hl, 140
            call show_pic
            call wait_release       ; $6158
            call raster_clear       ; $4D48 (drawn out of the display's way)
            call pointer_on
cc_wait:
            call raster_next        ; (each of the display's frames, in its gap: moved and drawn there)
            ld hl, (ptr_x)          ; moved: drawn again, out of the display's way
            ld a, (ptr_y)
            push af
            push hl
            call pointer_move
            pop hl
            pop bc
            ld de, (ptr_x)
            or a
            sbc hl, de
            jp nz, cc_moved
            ld a, (ptr_y)
            cp b
            jp z, cc_still
cc_moved:
            call raster_clear
            call pointer_off
            call pointer_on
cc_still:
            call button_down
            jp z, cc_wait
            call pointer_off        ; $4D32
            ld a, (ptr_y)           ; the top half: 1 (Wilfred), the bottom 2 (Geoffrey); the right half 2 more
            ld b, 1
            cp 100
            jp c, cc_half
            ld b, 2
cc_half:
            ld hl, (ptr_x)
            ld de, 161
            or a
            sbc hl, de
            jp c, cc_chosen
            inc b
            inc b
cc_chosen:
            ld a, b
            ld (character), a
            call player_home        ; ($123EE: nothing) the player's home castle, his character there
            call pace_mark
            ld hl, welcome          ; "Welcome, Sir %s!": the character's name
            ld de, text_buf
            call fmt_name
            ld hl, text_buf
            ld de, 30
            ld a, 1
            call text_page_buf
            ld a, (character)
            ret

; the string at HL to DE, its %s the character's name (NAMES_TAB + 30 * character: an offset from A4)
fmt_name:
            ld a, (hl)
            inc hl
            cp '%'
            jp nz, fn_char
            inc hl                  ; (the s)
            push hl
            ld a, (character)
            ld l, a
            ld h, 0
            ld b, h
            ld c, l
            add hl, hl              ; * 30
            add hl, hl
            add hl, hl
            add hl, hl
            or a
            sbc hl, bc
            add hl, hl
            ld bc, NAMES_TAB + 2    ; (the long's low word, high byte first)
            add hl, bc
            ld b, (hl)
            inc hl
            ld c, (hl)
            ld hl, A4
            add hl, bc
fn_name:
            ld a, (hl)
            or a
            jp z, fn_name_end
            ld (de), a
            inc hl
            inc de
            jp fn_name
fn_name_end:
            pop hl
            jp fmt_name
fn_char:
            ld (de), a
            inc de
            or a
            jp nz, fmt_name
            ret

; ------------------------------------------------------------------ $13BF0: Sherwood Forest

sherwood:
            ld a, 1                 ; $123CC: tune 1
            call ym_start
            ld a, PIC_NORMLONG
            ld hl, 25
            call show_pic
            ld hl, pg_sherwood1
            ld de, 64
            ld a, 0
            call text_page
            ld hl, pg_sherwood2
            ld de, 61
            ld a, 0
            call text_page
            jp music_stop           ; (the ST's tune 1 repeats: silent when the month comes)

; ------------------------------------------------------------------ pictures

; $3CAE + $420E: picture A shown, HL blanks after the last screen (pace_mark):
; read from the card and unpacked meanwhile; faded out and in if fading is on
show_pic:
            ld (sh_pic), a
            ld (sh_wait), hl
            call load_picture
            ret c
            call picture_to_clean
            ld a, (sh_pic)
            ld (cur_pic), a
            ld hl, (sh_wait)
            call pace_until
            ld a, (fading)
            or a
            jp z, sh_plain
            call fade_out           ; $4356, then the screen, its colours black
            call clean_to_back
            call vblank
            call copy_back
            call fade_in            ; $440A, $42B4
            call frame_done
            jp pace_mark
sh_plain:
            call clean_to_back      ; Setscreen, then $42B4: the colours, a blank
            ld a, 1
            ld (pal_late), a
            call present
            jp pace_mark

; ------------------------------------------------------------------ $132E6: a parchment page

; the strings listed at HL (offsets in DOC.TOS's data, ending 0) on the page
; of type A, DE blanks after the last screen; skipped set if the button cut it short
text_page:
            push af
            push de
            ex de, hl               ; the strings, one after the other
            ld hl, text_buf
tp_string:
            ld a, (de)
            ld c, a
            inc de
            ld a, (de)
            ld b, a
            inc de
            or c
            jp z, tp_built
            push de
            ld de, A4
            ex de, hl
            add hl, bc
tp_copy:
            ld a, (hl)
            ld (de), a
            or a
            jp z, tp_copied
            inc hl
            inc de
            jp tp_copy
tp_copied:
            ex de, hl
            pop de
            jp tp_string
tp_built:
            ld (hl), 0
            pop de
            pop af
            ld hl, text_buf
            ; (on into text_page_buf)

; the text at HL (ending 0) on the page of type A, DE blanks after the last screen
text_page_buf:
            ld (tp_type), a
            ld (tp_wait), de
            ld (tp_text), hl
            ld a, (hl)
            or a
            ret z
            ld a, (fading)          ; (no fading for the page)
            ld (tp_fading), a
            ld a, (tp_type)         ; (the big page up, type 0: anim_tick draws nothing under it;
            or a                    ; the strip, type 1, leaves the picture above it in view, and
            ld a, 1                 ; the ST draws on it)
            jp z, tp_up
            xor a
tp_up:
            ld (page_up), a
            xor a
            ld (fading), a
            ld a, (cur_pic)         ; the parchment's colours: the picture's entry, words 2-4
            ld l, a
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            add hl, hl
            ld de, PIC_RECORDS + 5
            add hl, de
            ld a, (hl)              ; (its first, the number's remainder by 16: the text's too)
            and $0F
            ld (tp_cols + 1), a
            inc hl
            inc hl
            ld a, (hl)
            ld (tp_cols + 3), a     ; the second: the third layer's
            inc hl
            inc hl
            ld a, (hl)
            ld (tp_cols + 2), a     ; the third: the second layer's
            ld a, (tp_type)         ; the page type's place (words 4, 5)
            add a, a
            add a, a
            add a, a
            add a, a
            ld l, a
            ld h, 0
            ld de, PAGE_TYPES + 8
            add hl, de
            ld d, (hl)
            inc hl
            ld e, (hl)
            ld (tp_x), de
            inc hl
            inc hl
            ld a, (hl)
            ld (tp_y), a
            call parchment
            call layout             ; -> HL: the letters counted
            push hl
            ld hl, (tp_wait)
            call pace_until
            ld a, 1                 ; shown, the picture's own colours ($420E of the copy)
            ld (pal_late), a
            call present
            call pace_mark
            pop hl                  ; $4D92(letters / 10): (letters / 10) * 30 blanks (tp_rate)
            ld c, 10
            call div_hl_c
            ex de, hl
            ld hl, 0
            ld a, (tp_rate)
            ld b, a
tp_rate_add:
            add hl, de
            djnz tp_rate_add
            ld a, h                 ; (less the blank present waits for)
            or l
            jp z, tp_wait_n
            dec hl
tp_wait_n:
            call wait_click
            jp z, tp_done
            ld a, 1                 ; the button down: the rest skipped
            ld (skipped), a
tp_done:
            call clean_to_back      ; the picture again ($420E)
            ld a, 1
            ld (pal_late), a
            call present
            call pace_mark
            xor a
            ld (page_up), a
            ld a, (tp_fading)
            ld (fading), a
            ret

; HL = HL / C (C < 128), A the remainder
div_hl_c:
            xor a
            ld b, 16
dhc_bit:
            add hl, hl
            rla
            cp c
            jp c, dhc_next
            sub c
            inc l
dhc_next:
            djnz dhc_bit
            ret

; the parchment's layers (PARCH0/1/2_PAGE: Layer 2's shape, 1-3 the top layer) on the
; back page, each in its colour (tp_cols)
parchment:
            ld a, (tp_type)
            cp 2
            ld hl, P2_X0
            ld de, P2_X1
            ld bc, P2_Y0 * 256 + P2_Y1
            ld a, PARCH2_PAGE
            jp z, pa_have
            ld a, (tp_type)
            or a
            ld hl, P0_X0
            ld de, P0_X1
            ld bc, P0_Y0 * 256 + P0_Y1
            ld a, PARCH0_PAGE
            jp z, pa_have
            ld hl, P1_X0
            ld de, P1_X1
            ld bc, P1_Y0 * 256 + P1_Y1
            ld a, PARCH1_PAGE
pa_have:
            ld (pa_page), a
            ld (pa_x), hl
            ld (pa_end), de
            ld a, b
            add a, TOP
            ld (pa_y0), a
            ld a, c
            sub b
            ld (pa_rows), a
            call mark_all
pa_column:
            ld hl, (pa_x)           ; the column's pages: the layers' in slot 0, the back page's in 7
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
            ld hl, pa_page
            add a, (hl)
            call spr_map
            pop af
            add a, BACK_PAGE
            call win_map
            ld a, (pa_x)
            and $1F
            ld h, a                 ; HL: the layers' column (slot 0), DE: the back page's
            ld a, (pa_y0)
            ld l, a
            ld d, h
            ld a, d
            or WINDOW >> 8
            ld d, a
            ld e, l
            ld a, (pa_rows)
            ld b, a
            ld ix, tp_cols
pa_row:
            ld a, (hl)
            or a
            jp z, pa_next
            ld (pa_idx + 2), a      ; (the layer: its colour)
pa_idx:
            ld a, (ix + 0)
            ld (de), a
pa_next:
            inc l
            inc e
            djnz pa_row
            ld hl, (pa_x)
            inc hl
            ld (pa_x), hl
            ld de, (pa_end)
            or a
            sbc hl, de
            jp c, pa_column
            jp bl_done

; ------------------------------------------------------------------ $13580: the text's layout

; tp_text on the page, centred line by line, word-wrapped, at tp_x, tp_y; -> HL: the letters
; counted (as the original counts them: a line's break counted with the next line)
layout:
            ld a, (tp_type)         ; the text's room: its top and its width
            cp 1
            ld a, $47
            ld hl, $EF
            jp nz, ly_room
            ld a, $19
            ld hl, $13F
ly_room:
            ld (ly_top), a
            ld (ly_wide), hl
            ld de, -$22
            add hl, de
            ld (ly_max), hl
            ld hl, 0
            ld (ly_n), hl
            ld (ly_widths), hl
            ld (ly_counts), hl
            xor a
            ld (ly_line), a
            ld hl, (tp_text)
            ld (ly_p), hl
ly_char:
            ld hl, (ly_p)
            ld a, (hl)
            or a
            jp z, ly_lines
            cp 10
            jp nz, ly_letter
            call ly_new_line        ; a line's break
            jp ly_count
ly_letter:
            call letter_width       ; the line's width with it
            call ly_width_ptr
            ld a, (hl)
            add a, c
            ld (hl), a
            inc hl
            ld a, (hl)
            adc a, 0
            ld (hl), a
            ld d, a
            dec hl
            ld e, (hl)
            ld hl, (ly_max)
            ex de, hl
            or a
            sbc hl, de
            jp c, ly_count          ; (below the room)
ly_back:                            ; too wide: back to the last space, taking off each letter's
            ld hl, (ly_p)           ; width and count (the one that went over too)
            ld a, (hl)
            cp $20
            jp z, ly_wrap
            call letter_width
            call ly_width_ptr
            ld a, (hl)
            sub c
            ld (hl), a
            inc hl
            ld a, (hl)
            sbc a, 0
            ld (hl), a
            call ly_count_ptr
            ld e, (hl)
            inc hl
            ld d, (hl)
            dec de
            ld (hl), d
            dec hl
            ld (hl), e
            ld hl, (ly_p)
            dec hl
            ld (ly_p), hl
            ld hl, (ly_n)
            dec hl
            ld (ly_n), hl
            jp ly_back
ly_wrap:
            call ly_new_line
ly_count:
            call ly_count_ptr       ; counted on this line
            ld e, (hl)
            inc hl
            ld d, (hl)
            inc de
            ld (hl), d
            dec hl
            ld (hl), e
            ld hl, (ly_p)
            inc hl
            ld (ly_p), hl
            ld hl, (ly_n)
            inc hl
            ld (ly_n), hl
            jp ly_char
ly_lines:                           ; the first line's place: the top less half the lines' height
            ld a, (ly_line)
            inc a
            ld (ly_nlines), a
            ld l, a
            ld h, 0
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            add hl, de              ; * 9
            srl h
            rr l                    ; / 2
            ld a, (ly_top)
            ld e, a
            ld d, 0
            ex de, hl
            or a
            sbc hl, de
            ld a, h                 ; at least 6
            or a
            jp m, ly_six
            ld a, l
            cp 6
            jp nc, ly_top_ok
ly_six:
            ld l, 6
ly_top_ok:
            ld a, (tp_y)
            add a, l
            ld (ly_y), a
            ld hl, (tp_text)
            ld (ly_p), hl
            xor a
            ld (ly_line), a
ly_draw_line:
            call ly_width_ptr       ; x: the place, plus half the room left
            ld e, (hl)
            inc hl
            ld d, (hl)
            ld hl, (ly_wide)
            or a
            sbc hl, de
            sra h
            rr l
            jp nc, ly_half          ; (divs: towards 0, so an odd negative one up)
            bit 7, h
            jp z, ly_half
            inc hl
ly_half:
            ld de, (tp_x)
            add hl, de
            ld (ly_x), hl
            call ly_count_ptr
            ld e, (hl)
            inc hl
            ld d, (hl)
            ld (ly_left), de
ly_draw_char:
            ld hl, (ly_left)
            ld a, h
            or l
            jp z, ly_line_done
            dec hl
            ld (ly_left), hl
            ld hl, (ly_p)
            ld a, (hl)
            inc hl
            ld (ly_p), hl
            cp 10
            jp z, ly_advance
            push af
            call glyph
            pop af
ly_advance:
            call letter_width       ; (a line's break moves it on too: 5)
            ld hl, (ly_x)
            ld b, 0
            add hl, bc
            ld (ly_x), hl
            jp ly_draw_char
ly_line_done:
            ld a, (ly_y)
            add a, 9
            ld (ly_y), a
            ld hl, ly_line
            inc (hl)
            ld a, (hl)
            ld hl, ly_nlines
            cp (hl)
            jp c, ly_draw_line
            ld hl, (ly_n)
            ret

; the next line, its width and count 0
ly_new_line:
            ld hl, ly_line
            inc (hl)
            call ly_width_ptr
            xor a
            ld (hl), a
            inc hl
            ld (hl), a
            call ly_count_ptr
            xor a
            ld (hl), a
            inc hl
            ld (hl), a
            ret

; HL: this line's width, its count
ly_width_ptr:
            ld a, (ly_line)
            ld l, a
            ld h, 0
            add hl, hl
            ld de, ly_widths
            add hl, de
            ret
ly_count_ptr:
            ld a, (ly_line)
            ld l, a
            ld h, 0
            add hl, hl
            ld de, ly_counts
            add hl, de
            ret

; $138FC: C = the width of letter A (a-z, A-Z from DOC.TOS's tables, else 5); A kept
letter_width:
            ld c, 5
            cp 'a'
            jp c, lw_upper
            cp 'z' + 1
            jp nc, lw_done
            push hl
            ld hl, WIDTH_TAB - $11F0 + 1
            jp lw_read
lw_upper:
            cp 'A'
            jp c, lw_done
            cp 'Z' + 1
            jp nc, lw_done
            push hl
            ld hl, WIDTH_TAB - $117C + 1
lw_read:
            push de
            ld e, a
            ld d, 0
            add hl, de
            add hl, de
            ld c, (hl)
            pop de
            pop hl
lw_done:
            ret

; $5234: letter A at ly_x, ly_y in the text's colour (tp_cols + 1): its 8x8 from the font
glyph:
            ld l, a
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            ld de, font
            add hl, de
            ld (gl_rows), hl
            ld hl, (ly_x)
            ld (gl_x), hl
            ld b, 8                 ; C: the column's bit
            ld c, $80
gl_column:
            push bc
            ld hl, (gl_x)           ; (past the screen's right: none)
            ld de, 320
            or a
            sbc hl, de
            jp nc, gl_next
            add hl, de
            ld a, (ly_y)
            ld e, a
            ld d, BACK_PAGE
            call l2_addr
            pop bc
            push bc
            ld de, (gl_rows)
            ld b, 8
            ld a, (tp_cols + 1)
            ld (gl_colour + 1), a
gl_row:
            ld a, (de)
            and c
            jp z, gl_off
gl_colour:
            ld (hl), 0
gl_off:
            inc de
            inc l
            djnz gl_row
gl_next:
            ld hl, (gl_x)
            inc hl
            ld (gl_x), hl
            pop bc
            srl c
            djnz gl_column
            ret

; ------------------------------------------------------------------ the pages' strings

; each page: its strings (offsets in DOC.TOS's data, ending 0)
pg_card:    dw $1ECE, $1EFE, $1F2E, 0
; (the drawing times in blanks: the recording's 59, 78, 79, 77, 78, 75, 87, 75 at 60 Hz)
op_pages:   dw pg_1, 59, pg_2, 78, pg_3, 79, 0
op_pages_2: dw pg_4, 77, pg_5, 78, pg_6, 75, pg_7, 87, pg_8, 75, 0
pg_credit:  dw cr_text - A4, 0      ; (the Next's own: its text here, not in DOC.TOS's data)
cr_text:    db "ZX Spectrum Next remake", 10, 10, "using Claude Opus 5.5,", 10, 10, "Dec 2026", 0
pg_1:       dw $1F50, $1F86, 0
pg_2:       dw $1FB4, $1FE2, 0
pg_3:       dw $2038, $20A6, 0
pg_4:       dw $20D6, $2106, $2140, 0
pg_5:       dw $2152, $2188, 0
pg_6:       dw $21C2, $21F8, 0
pg_7:       dw $2220, $225A, $2296, $22CE, $2308, 0
pg_8:       dw $233C, $2374, $23B0, 0
pg_sherwood1: dw $23D2, $2432, $24AE, 0
pg_sherwood2: dw $2534, $2598, $2600, $2634, 0
welcome     EQU A4 + $385A              ; "Welcome, Sir %s!"
