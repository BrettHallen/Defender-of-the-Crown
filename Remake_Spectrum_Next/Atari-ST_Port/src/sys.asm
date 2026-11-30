; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; sys.asm: the timer, the keys and the files (from the IBM PC port's sys.asm).
;
; The timer: CTC channel 0 interrupts every 256 * 64 clocks (about 1709 a
; second at 28 MHz). Each period adds its length, in 65536ths of a 50 Hz
; frame (ctc_step, by the video timing), to frame_acc: each time it wraps is
; one of the ST's vertical blanks (50 a second, as a European ST's, and the
; Next's own), when DOC.TOS's own vertical-blank routine ran ($37C4: its
; countdowns, which the game's waits count, its colour cycling) and the music
; driver (ym_frame), and the keys are latched. ticks counts them. CTC channel 1 counts channel 0's periods, so those of an
; interrupt lost (the DMA holding the CPU, interrupts off while a file is
; read) are counted all the same.
;
; The keys (as the IBM PC port): the cursor keys, Enter, Space and S; two
; cursor keys together as a diagonal; the joysticks (Mega Drive / Kempston,
; either port) as the cursor keys, any fire button as Enter; V switches the
; picture between pixel-exact and stretched to 4:3.

; ------------------------------------------------------------------ the interrupt

ctc_isr:
            push af
            push bc
            push de
            push hl
            push ix
            push iy
            nextreg $C9, $01        ; acknowledge CTC 0, or it blocks the next one
            ld bc, CTC1             ; the periods since the last interrupt, by channel 1's count
            in a, (c)
            ld hl, ctc1_last
            ld b, (hl)
            ld (hl), a
            ld a, b
            sub (hl)
            jp z, ci_done           ; (counted already)
            ld (ci_n), a
ci_period:
            ld hl, ctc_count        ; the interrupts, for short waits
            inc (hl)
            ld de, (blank_step)
            ld hl, (blank_acc)      ; the game's blanks, 60 a second (its waits)
            add hl, de
            ld (blank_acc), hl
            jp nc, ci_50
            ld hl, (blanks)
            inc hl
            ld (blanks), hl
ci_50:
            ld de, (ctc_step)
            ld hl, (frame_acc)      ; the ST's vertical blanks, 50 a second
            add hl, de
            ld (frame_acc), hl
            jp nc, ci_next
            ld hl, (ticks)
            inc hl
            ld (ticks), hl
            call key_latch
            call colour_cycle
            call ym_frame
ci_next:
            ld hl, ci_n
            dec (hl)
            jp nz, ci_period
ci_done:
            pop iy
            pop ix
            pop hl
            pop de
            pop bc
            pop af
            ei
            reti

; at each vertical blank: the keys down in each of the keyboard's 8 rows, kept
; until the program next reads the keys (scan_keys), so a quick tap counts
key_latch:
            call mouse_latch
            ld hl, key_seen
            ld bc, $FEFE
kl_row:
            in a, (c)
            cpl
            or (hl)
            ld (hl), a
            inc hl
            rlc b
            jp c, kl_row
            call joy_read
            ld hl, joy_seen
            or (hl)
            ld (hl), a
            ret

; the PS/2 mouse (the Kempston mouse's ports: X at FBDFh, Y at FFDFh, counts
; that wrap at 256, Y up): what it has moved since the last blank, added to
; mouse_dx and mouse_dy for pointer_move. Once it has moved, mouse_on: its
; buttons count too (a Next with no mouse moving never reads them).
mouse_latch:
            ld bc, $FBDF
            ld hl, mouse_lx
            call ml_axis
            ld hl, (mouse_dx)
            add hl, de
            ld (mouse_dx), hl
            ld bc, $FFDF
            ld hl, mouse_ly
            call ml_axis
            ld hl, (mouse_dy)
            add hl, de
            ld (mouse_dy), hl
            ret
ml_axis:
            in a, (c)               ; DE = the count now less the last (signed)
            ld e, (hl)
            ld (hl), a
            sub e
            ld e, a
            ld d, 0
            ret z
            ld a, 1
            ld (mouse_on), a
            bit 7, e
            ret z
            dec d
            ret

; A = the joysticks (Mega Drive / Kempston, ports 1Fh and 37h): bit 0 right, 1
; left, 2 down, 3 up, 4-6 fire; a port reading FFh (nothing there) left out
joy_read:
            in a, ($1F)
            cp $FF
            jp nz, jr_one
            xor a
jr_one:
            ld c, a
            in a, ($37)
            cp $FF
            jp nz, jr_two
            xor a
jr_two:
            or c
            and $7F
            ret

; $3AC4: every 8th blank, the picture's colours cyc_first to cyc_last (its flag
; byte) moved up one, the last to the first, in the shown palette (hw_pal)
colour_cycle:
            ld hl, cyc_count
            ld a, (hl)
            or a
            jp z, cc_due
            dec (hl)
            ret
cc_due:
            ld (hl), 7
            ld a, (cyc_flag)
            ld c, a                 ; C: the last, B: the first
            and $0F
            ld e, a
            ld a, c
            rrca
            rrca
            rrca
            rrca
            and $0F
            ld b, a
            cp e
            ret nc                  ; (the first not below the last: nothing moves)
            ld d, 0                 ; HL: the last's word
            ld hl, hw_pal
            add hl, de
            add hl, de
            ld a, (hl)              ; (its colour, kept)
            ld (cc_saved), a
            inc hl
            ld a, (hl)
            ld (cc_saved + 1), a
            dec hl
            ld a, e
            sub b
            ld c, a                 ; C: the moves
cc_move:
            dec hl
            ld a, (hl)              ; the one before it, up
            inc hl
            inc hl
            ld (hl), a
            dec hl
            dec hl
            dec hl
            ld a, (hl)
            inc hl
            inc hl
            ld (hl), a
            dec hl
            dec hl
            dec c
            jp nz, cc_move
            ld a, (cc_saved)        ; the last's to the first
            ld (hl), a
            inc hl
            ld a, (cc_saved + 1)
            ld (hl), a
            ld a, b                 ; those colours to the Next's palette
            ld c, e
            jp pal_out_range

; anything else (none is enabled): acknowledge all
other_isr:
            nextreg $C8, $FF
            nextreg $C9, $FF
            nextreg $CA, $FF
            ei
            reti

; ------------------------------------------------------------------ the keys

; the half-row (the port's high byte), the bit, and whether Caps Shift must be
; held (1), must not be (0), or doesn't matter (2)
KEYS        EQU 7               ; (a bit each in a word)
KEYBIT_S    EQU $04             ; S's bit
key_table:
            db KEY_ENTER, $BF, $01, 2
            db KEY_SPACE, $7F, $01, 0
            db KEY_S,     $FD, $02, 2
            db KEY_LEFT,  $F7, $10, 1           ; Caps + 5: left
            db KEY_DOWN,  $EF, $10, 1           ; Caps + 6: down
            db KEY_UP,    $EF, $08, 1           ; Caps + 7: up
            db KEY_RIGHT, $EF, $04, 1           ; Caps + 8: right

; HL = a bit for each key of key_table held now (V, as it goes down, toggles the stretch)
scan_keys:
            ld bc, $FEFE            ; Caps Shift: row FEh, bit 0; V: bit 4
            in a, (c)
            cpl
            and $10
            ld hl, sk_v
            cp (hl)
            ld (hl), a
            jp z, sk_no_v
            or a
            call nz, stretch_toggle
sk_no_v:
            ld hl, key_seen         ; each row: the keys down now, or at a blank since the last read
            ld de, sk_rows
            ld bc, $FEFE
            di
sk_row:
            in a, (c)
            cpl
            or (hl)
            ld (de), a
            ld (hl), 0
            inc hl
            inc de
            rlc b
            jp c, sk_row
            call joy_read
            ld hl, joy_seen
            or (hl)
            ld (hl), 0
            ei
            ld (sk_joy), a
            ld a, (sk_rows)
            and 1
            ld (sk_caps), a
            ld ix, key_table
            ld hl, 0
            ld de, 1                ; the key's bit
            ld a, KEYS
sk_key:
            push af
            push hl
            ld a, (ix + 1)          ; its row: the place of the 0 in the port's high byte
            ld hl, sk_rows
sk_find:
            rrca
            jp nc, sk_found
            inc hl
            jp sk_find
sk_found:
            ld a, (hl)
            pop hl
            and (ix + 2)
            jp z, sk_next           ; not held
            ld a, (ix + 3)
            cp 2
            jp z, sk_held
            ld c, a
            ld a, (sk_caps)
            cp c
            jp nz, sk_next          ; Caps Shift isn't as this key needs
sk_held:
            ld a, l
            or e
            ld l, a
            ld a, h
            or d
            ld h, a
sk_next:
            sla e
            rl d
            ld bc, 4
            add ix, bc
            pop af
            dec a
            jp nz, sk_key
            ld a, (sk_joy)          ; the joysticks as the cursor keys (bits 3-6) and Enter (bit 0)
            ld b, a
            ld a, l
            bit 0, b
            jp z, sj_left
            or $40                  ; right
sj_left:
            bit 1, b
            jp z, sj_down
            or $08
sj_down:
            bit 2, b
            jp z, sj_up
            or $10
sj_up:
            bit 3, b
            jp z, sj_fire
            or $20
sj_fire:
            ld c, a
            ld a, b
            and $70
            ld a, c
            jp z, sj_done
            or $01
sj_done:
            ld l, a
            ret

; A = a key pressed since last time (its code, KEY_...), else 0. Each key counts
; once when it goes down; several at once wait their turn. Held, they repeat:
; after half a second, then 10 times a second.
REPEAT_DELAY EQU 25                 ; vertical blanks (50 a second)
REPEAT_RATE  EQU 5
get_key:
            call scan_keys
            ld de, (keys_held)      ; the new ones: held now, not before
            ld (keys_held), hl
            ld a, h
            or l
            jp z, gk_rep_from
            push hl
            or a
            sbc hl, de
            jp nz, gk_rep_new
            ld hl, (ticks)          ; the same keys held as before: repeat them when due
            ld bc, (key_rep_at)
            or a
            sbc hl, bc
            jp m, gk_rep_not
            ld hl, (ticks)
            ld bc, REPEAT_RATE
            add hl, bc
            ld (key_rep_at), hl
            ld de, 0                ; due: all held count as new
gk_rep_not:
            pop hl
            jp gk_new
gk_rep_new:
            pop hl
gk_rep_from:
            push hl                 ; changed: the first repeat after the delay
            ld hl, (ticks)
            ld bc, REPEAT_DELAY
            add hl, bc
            ld (key_rep_at), hl
            pop hl
gk_new:
            ld a, e
            cpl
            and l
            ld e, a
            ld a, d
            cpl
            and h
            ld d, a
            ld hl, (keys_waiting)
            ld a, l
            or e
            ld l, a
            ld a, h
            or d
            ld h, a
            ld a, h
            or l
            jp z, gk_none
            ld ix, key_table        ; the first waiting
            ld de, 1
gk_find:
            ld a, l
            and e
            jp nz, gk_got
            ld a, h
            and d
            jp nz, gk_got
            sla e
            rl d
            ld bc, 4
            add ix, bc
            jp gk_find
gk_got:
            ld a, e                 ; no longer waiting
            cpl
            and l
            ld l, a
            ld a, d
            cpl
            and h
            ld h, a
            ld (keys_waiting), hl
            ld a, (ix + 0)
            ret
gk_none:
            ld (keys_waiting), hl
            jp key_none

; no key: A = 0 (the test's model can give a key here, as this read's)
key_none:
            xor a
            jp idle

; the program waits here: nothing more to do until the next interrupt (the
; test's model jumps to it at once)
idle:
            jp anim_tick

; ------------------------------------------------------------------ $39D2: the catapult beside a castle

; The ST's blank moves it (A4 - 140Ch set: the sieges, the castle scenes, the
; lost ending): every 11th blank, CATPULT2's frames onto the screen at its
; left (w A4 - 1420h). Four frames in turn (A4 - 141Eh: (0, 11h) 25h high,
; (0, 3Ch) 29h, (0, 68h) 25h, (0, 3Ch) 29h, at (0, 3Ch)), then 40 of three
; others in turn (A4 - 141Ch, A4 - 1418h: (43h, 29h n) 27h high at (0, 3Ah)).
; Here the waits move it, a blank at a time, as drawing in the interrupt
; would page the overlays under the program.
anim_tick:
            ld hl, (blanks)
            ld de, (an_last)
            or a
            sbc hl, de
            ret z
            add hl, de
            ld (an_last), hl
            ld a, (A4 - $140C + 1)
            or a
            ret z
            ld hl, A4 - $141A       ; every 11th
            call an_get
            ld a, d
            or e
            jp z, an_due
            dec de
            jp an_put
an_due:
            ld de, 10
            call an_put
            ld hl, A4 - $141C
            call an_get
            ld a, d
            or e
            jp nz, an_three
            ld hl, A4 - $141E
            call an_get
            inc de
            call an_put
            ld a, d                 ; (-1 to 3: past 3, the three's turn)
            or a
            jp nz, an_four
            ld a, e
            cp 4
            jp c, an_four
            ld de, $FFFF
            ld hl, A4 - $141E
            call an_put
            ld de, 40
            ld hl, A4 - $141C
            call an_put
            jp an_three
an_four:
            ld a, e
            ld hl, $11
            ld bc, $25
            or a
            jp z, an_four_go
            ld hl, $68
            cp 2
            jp z, an_four_go
            ld hl, $3C
            ld bc, $29
an_four_go:
            ld (bp_sy), hl
            ld (bp_h), bc
            ld hl, 0
            ld (bp_sx), hl
            ld hl, $3C
            jp an_draw
an_three:
            ld hl, A4 - $141C
            call an_get
            dec de
            call an_put
            ld hl, A4 - $1418
            call an_get
            ld a, d
            or a
            jp nz, an_zero
            ld a, e
            cp 3
            jp c, an_frame
an_zero:
            xor a
an_frame:
            ld e, a
            ld d, 0
            ld hl, A4 - $1418
            call an_put
            ld h, d                 ; sy = 29h n
            ld l, e
            add hl, hl
            add hl, hl
            add hl, hl
            push hl
            add hl, hl
            add hl, hl
            pop de
            add hl, de
            ld a, e
            ld d, 0
            rra
            rra
            rra
            and $1F
            ld e, a
            add hl, de
            ld (bp_sy), hl
            ld hl, $43
            ld (bp_sx), hl
            ld hl, $27
            ld (bp_h), hl
            ld hl, $3A
an_draw:
            ld (bp_dy), hl
            ld a, (page_up)         ; (a page up: the ST draws under it, on the castle's screen)
            or a
            jp nz, an_next
            ld hl, 0
            ld (bp_dx), hl
            ld hl, (A4 - $1420)     ; (high byte first)
            ld a, h
            ld h, l
            ld l, a
            ld (bp_w), hl
            ld a, 16                ; CATPULT2 (A4 - 1414h's)
            call pic_slot
            ld (bp_slot), a
            call blit_sprite
            ld a, (ptr_shown)
            push af
            call pointer_off
            call present
            pop af
            or a
            call nz, pointer_on
an_next:
            ld hl, A4 - $1418
            call an_get
            inc de
            jp an_put
; DE = the word at HL (high byte first); the word at HL = DE
an_get:
            ld d, (hl)
            inc hl
            ld e, (hl)
            dec hl
            ret
an_put:
            ld (hl), d
            inc hl
            ld (hl), e
            dec hl
            ret

; ------------------------------------------------------------------ the ST's mouse button

; NZ if the "mouse button" is down: Enter or a joystick's fire
button_down:
            ld bc, $BFFE            ; Enter: row BFh, bit 0
            in a, (c)
            cpl
            and $01
            ret nz
            ld a, (mouse_on)        ; the mouse's left button (FADFh bit 1, 0 when down)
            or a
            jp z, bd_joy
            ld bc, $FADF
            in a, (c)
            cpl
            and $02
            ret nz
bd_joy:
            call joy_read
            and $70
            ret

; NZ if the ST's right mouse button is down: the mouse's right, or Space
right_down:
            ld bc, $7FFE            ; Space: row 7Fh, bit 0
            in a, (c)
            cpl
            and $01
            ret nz
            ld a, (mouse_on)
            or a
            ret z
            ld bc, $FADF
            in a, (c)
            cpl
            and $01
            ret

; NZ if the button or S (skip: only where the button cuts a wait short) is down
skip_down:
            call button_down
            ret nz
            ld bc, $FDFE            ; S: row FDh, bit 1
            in a, (c)
            cpl
            and $02
            ret

; $6158: until the button (and S) is up
wait_release:
            call skip_down
            jp nz, wr_held
            call right_down         ; (and the right button: Space, the mouse's)
            ret z
wr_held:
            call idle
            jp wait_release

; ------------------------------------------------------------------ the waits

; The game's waits count blanks at 60 a second (blanks), as on the American
; machines it was timed on (Hatari's recording is of one): its tunes keep the
; same speed at 50 Hz and 60 (ym_60hz), its waits don't, so at 50 Hz (a
; European ST) every page stays up a fifth longer than its music lasts.

; HL blanks
wait_frames:
            ld (wf_n), hl
            ld hl, (blanks)
            ld (wf_t), hl
wf_loop:
            call wf_left
            ret c
            call idle
            jp wf_loop

; $4D92: the button up first, then HL blanks or until it goes down (or S): NZ if it did
wait_click:
            push hl
            call wait_release
            pop hl
            ld (wf_n), hl
            ld hl, (blanks)
            ld (wf_t), hl
wc_loop:
            call wf_left
            jp c, wc_over
            call vblank
            call anim_tick
            call skip_down
            ret nz
            jp wc_loop
wc_over:
            xor a                   ; (Z: not pressed)
            ret

; carry when wf_n blanks have passed since wf_t
wf_left:
            ld hl, (blanks)
            ld de, (wf_t)
            or a
            sbc hl, de
            ld de, (wf_n)
            or a
            sbc hl, de
            ccf
            ret

; the time now noted (a screen just shown): pace_until counts from it
pace_mark:
            ld hl, (blanks)
            ld (pace_t), hl
            ret

; until HL blanks after pace_mark, less the one present waits for (at once if
; they have passed): the time the ST took to draw what comes next, which the
; Next takes much less of
pace_until:
            ld a, h
            or l
            jp z, pu_now
            dec hl
pu_now:
            ex de, hl
pu_wait:
            ld hl, (blanks)
            ld bc, (pace_t)
            or a
            sbc hl, bc
            sbc hl, de
            ret nc
            push de
            call idle
            pop de
            jp pu_wait

; until the Next's raster is below the picture and Layer 2 (lines 228-275, before
; the next frame's top): drawing on the screen shown then (the pointer) is never
; seen half done, whether the picture is stretched (V) or not. The ST's blanks
; come from the CTC, not the display, so they drift across it.
raster_clear:
            call raster_line
            ld de, 228
            or a
            sbc hl, de
            jp c, raster_clear
            ld de, 276 - 228
            or a
            sbc hl, de
            jp nc, raster_clear
            ret

; the next time the raster comes below the picture and Layer 2 (once a frame
; of the display's: the pointer moved and drawn there, never seen half done)
raster_next:
            call raster_line
            ld de, 228
            or a
            sbc hl, de
            jp c, raster_clear
            ld de, 276 - 228
            or a
            sbc hl, de
            jp c, raster_next       ; (in the gap still: the next one)
            jp raster_clear

; HL = the raster's line (NextRegs 1Eh, 1Fh; interrupts off between the port's
; select and read, as the interrupt routine uses the Next registers too)
raster_line:
            ld bc, REG_SELECT
            di
            ld a, $1E
            out (c), a
            inc b
            in a, (c)
            and $01
            ld h, a
            dec b
            ld a, $1F
            out (c), a
            inc b
            in l, (c)
            ei
            ret

; the next vertical blank
vblank:
            ld hl, (ticks)
vb_wait:
            push hl
            call idle
            pop hl
            ld de, (ticks)
            ld a, e
            cp l
            jp z, vb_wait
            ret

; ------------------------------------------------------------------ files

; esxDOS (RST 08h) needs the 48K BASIC ROM at 0000h (slots 0 and 1 are), and the
; standard memory for its own use: slots 2-4 as at the start (banks 5 and 2)
files_on:
            ld a, $FF               ; (the ROM; spr_map's note of slot 0 kept true)
            ld (spr_page), a
            nextreg $50, a
            nextreg $51, a
            nextreg $52, 10
            nextreg $53, 11
            nextreg $54, 4
            ret

files_off:
            ld a, (ovl_cur)         ; (the overlay back in slot 1)
            nextreg $51, a
            nextreg $52, DS_PAGE
            nextreg $53, DS_PAGE + 1
            nextreg $54, DS_PAGE + 2
            ret

; the file named at IX (from the current folder) into B pages from page A,
; 8K each through slot 7 (the last may be short); carry if it can't be read
; (and a red border). Interrupts are off meanwhile; they are on after.
load_file:
            ld (lp_pg), a
            di
            call files_on
            push bc
            ld a, '*'               ; the current drive; the name relative to the current folder
            ld b, $01               ; read, the file must exist
            rst $08
            db F_OPEN
            pop bc
            jp c, lp_failed
            ld (file_handle), a
lp_page:
            push bc
            ld a, (lp_pg)
            nextreg $57, a          ; slot 7 (E000h) onto the page
            ld a, (file_handle)
            ld ix, WINDOW
            ld bc, $2000
            rst $08
            db F_READ
            pop de
            jp c, lp_close
            ld hl, lp_pg
            inc (hl)
            ld b, d
            djnz lp_page
            ld a, (file_handle)
            rst $08
            db F_CLOSE
            call files_off
            ld a, (win_page)        ; the window as it was
            nextreg $57, a
            ei
            or a
            ret
lp_close:
            ld a, (file_handle)
            rst $08
            db F_CLOSE
lp_failed:
            call files_off
            ld a, (win_page)
            nextreg $57, a
            ld a, 2                 ; red border
            out ($FE), a
            ei
            scf
            ret

; TERR.DAT, beside DOTC-ATARI.NEX (../Territory_Editor/TERREDIT.BAS edits it):
; each territory's gold a month and vassals, into DOC.TOS's table of
; territories (+6 the gold, +4 the vassals: the garrison's soldiers at the
; start), as the IBM PC port's. Its 16-byte records: "DOTC TERRITORIES", then
; territories 1-18: the name (12 letters), 1 for a castle, the gold, the
; vassals, 0; after a +3DOS header if it has one. Without the file the table
; stays as it is, and a value over 127 is left out.
terr_load:
            ld ix, terr_file
            ld a, PIC_PAGE
            ld b, 1
            call load_file
            jp nc, tl_read
            xor a                   ; (no red border: it needn't be there)
            out ($FE), a
            ret
tl_read:
            ld a, PIC_PAGE
            call win_map
            ld hl, WINDOW
            ld a, (hl)
            cp 'P'                  ; "PLUS3DOS": the header first
            jp nz, tl_head
            ld de, 128
            add hl, de
tl_head:
            ld a, (hl)
            cp 'D'
            ret nz
            inc hl
            ld a, (hl)
            cp 'O'
            ret nz
            ld de, 16 + 13 - 1      ; territory 1's gold
            add hl, de
            ld ix, TERRS + 46       ; territory 1's record
            ld b, 18
tl_terr:
            ld a, (hl)              ; the gold: +6 (high byte first)
            cp 128
            jp nc, tl_vassals
            ld (ix + 6), 0
            ld (ix + 7), a
tl_vassals:
            inc hl
            ld a, (hl)              ; the vassals: +4
            cp 128
            jp nc, tl_next
            ld (ix + 4), 0
            ld (ix + 5), a
tl_next:
            ld de, 15               ; the next record's gold
            add hl, de
            ld de, 46               ; the next territory
            add ix, de
            djnz tl_terr
            ret

; A = picture 0-42 (tools/convert.py PICTURES): DOTC_GFX/<its name>.PIC into
; PIC_PAGE's 4 pages; carry if it can't be read
load_picture:
            ld c, PIC_PAGE
; picture A to 4 pages from C
load_pic_at:
            ld l, a                 ; its name: 8 letters (0s after a shorter one)
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            ld de, pic_names
            add hl, de
            ld de, pic_name + 9     ; after "DOTC_GFX/"
            ld b, 8
lpi_letter:
            ld a, (hl)
            or a
            jp z, lpi_ext
            ld (de), a
            inc hl
            inc de
            djnz lpi_letter
lpi_ext:
            ex de, hl
            ld (hl), '.'
            inc hl
            ld (hl), 'P'
            inc hl
            ld (hl), 'I'
            inc hl
            ld (hl), 'C'
            inc hl
            ld (hl), 0
            ld ix, pic_name
            ld a, c
            ld b, 4
            jp load_file
