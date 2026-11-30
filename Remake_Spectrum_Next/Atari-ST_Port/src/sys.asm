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
; one of the ST's vertical blanks (50 a second, as a European ST's colour
; monitor), when the music driver runs (ym_frame) and the keys are latched.
; ticks counts them. CTC channel 1 counts channel 0's periods, so those of an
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
            ld de, (ctc_step)
            ld hl, (frame_acc)      ; the ST's vertical blanks, 50 a second
            add hl, de
            ld (frame_acc), hl
            jp nc, ci_next
            ld hl, (ticks)
            inc hl
            ld (ticks), hl
            call key_latch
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

; A = picture 0-42 (tools/convert.py PICTURES): DOTC_GFX/<its name>.PIC into
; PIC_PAGE's 4 pages; carry if it can't be read
load_picture:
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
            ld a, PIC_PAGE
            ld b, 4
            jp load_file
