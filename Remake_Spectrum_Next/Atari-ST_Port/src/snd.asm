; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Dec 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; snd.asm: the digitised sounds. The ST's music driver (MUSIC.DAT) plays twelve
; samples, signed bytes at 7,680, 9,600 or 19,819 Hz (its MFP's Timer A), through
; the YM's volumes; two of them (7, 8) again from their start until stopped. Here
; they're unsigned bytes in pages 102 on (tools/convert.py: sounds.bin and
; sounds_tab.asm), sent to the Next's DAC (port DFh: Specdrum, DACs A and D) by
; CTC channel 2's interrupt at the sample's rate, slot 0 lent to it meanwhile.
; The game's three calls: $10536 snd_start, $10598 snd_end, $10512 snd_play.
; (A sample also ends by time, its length at its rate: the test's model of the
; Next has no channel 2.)

CTC2        EQU $1A3B

; $10536: sample A started (one playing stopped first); snd_started set ($1D26)
snd_start:
            push bc
            push de
            push hl
            push af
            call snd_stop
            pop af
            ld l, a                 ; its entry: 9 bytes
            ld h, 0
            ld d, h
            ld e, l
            add hl, hl
            add hl, hl
            add hl, hl
            add hl, de
            ld de, snd_table
            add hl, de
            ld de, snd_first        ; page, address, length (its first, again for a loop)
            ld bc, 5
            ldir
            ld a, (hl)              ; the time constant
            ld (snd_tc), a
            inc hl
            ld a, (hl)
            ld (snd_loop), a
            inc hl
            ld e, (hl)
            inc hl
            ld d, (hl)
            ld (snd_dur), de
            di
            call snd_from_first
            ld hl, (blanks)
            ld (snd_t0), hl
            ld a, 1
            ld (snd_on), a
            ld (snd_started), a
            nextreg $C5, $05        ; CTC channels 0 and 2
            ld bc, CTC2
            ld a, $87               ; interrupt, timer, prescaler 16, the time constant next, reset
            out (c), a
            ld a, (snd_tc)
            out (c), a
            ei
            pop hl
            pop de
            pop bc
            ret

; $10598(A): A 0: the sample's end awaited (a loop's: none), then stopped; else stopped
snd_end:
            or a
            jp nz, snd_stop
se_wait:
            call snd_busy
            jp z, snd_stop
            call idle
            jp se_wait

; $10512(A): sample A, to its end
snd_play:
            call snd_start
            xor a
            jp snd_end

; NZ while a sample plays (the driver's +135h): a loop's until stopped; another's
; until its data or its time is up
snd_busy:
            ld a, (snd_on)
            or a
            ret z
            ld a, (snd_loop)
            or a
            ret nz
            push de
            push hl
            ld hl, (blanks)
            ld de, (snd_t0)
            or a
            sbc hl, de
            ld de, (snd_dur)
            or a
            sbc hl, de
            pop hl
            pop de
            jp c, sb_yes
            call snd_stop
            xor a
            ret
sb_yes:
            or 1
            ret

; the sample stopped, the DAC at its middle, snd_started cleared
snd_stop:
            push bc
            di
            ld bc, CTC2
            ld a, $03               ; reset, no interrupt
            out (c), a
            nextreg $C5, $01
            xor a
            ld (snd_on), a
            ld (snd_started), a
            ld a, $80
            out ($DF), a
            ei
            pop bc
            ret

; the sample's place and length from its first (interrupts off)
snd_from_first:
            ld a, (snd_first)
            ld (snd_page), a
            ld hl, (snd_first + 1)
            ld (snd_addr), hl
            ld hl, (snd_first + 3)
            ld (snd_left), hl
            ret

; CTC channel 2: the next byte to the DAC
snd_isr:
            push af
            push hl
            ld a, (snd_page)
            nextreg $50, a
            ld hl, (snd_addr)
            ld a, (hl)
            out ($DF), a
            inc hl
            ld a, h
            cp $20
            jp c, si_page
            ld h, 0
            ld a, (snd_page)
            inc a
            ld (snd_page), a
si_page:
            ld (snd_addr), hl
            ld hl, (snd_left)
            dec hl
            ld (snd_left), hl
            ld a, h
            or l
            jp nz, si_done
            ld a, (snd_loop)        ; its end: again, or stopped
            or a
            jp z, si_end
            call snd_from_first
            jp si_done
si_end:
            push bc
            ld bc, CTC2
            ld a, $03
            out (c), a
            pop bc
            nextreg $C5, $01
            xor a
            ld (snd_on), a
si_done:
            ld a, (spr_page)        ; slot 0 as it was
            nextreg $50, a
            nextreg $C9, $04        ; acknowledged
            pop hl
            pop af
            ei
            reti

#include "../build/sounds_tab.asm"
snd_first:  ds 5
snd_tc:     db 0
snd_loop:   db 0
snd_dur:    dw 0
snd_t0:     dw 0
snd_page:   db 0
snd_addr:   dw 0
snd_left:   dw 0
snd_on:     db 0
snd_started: db 0
