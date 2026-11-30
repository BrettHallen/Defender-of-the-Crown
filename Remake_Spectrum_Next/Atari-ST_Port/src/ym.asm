; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...); music by Jim Cuomo
;
; ym.asm: the Atari ST's music driver (MUSIC.DAT, decrypted), ported from its
; 68000 code routine by routine; the offsets in the comments are the driver's.
; The ST's sound chip, a YM2149, is the AY-3-8910's twin, so the driver keeps
; the YM's registers 0-10 (ym_regs, the driver's $0FD0) exactly as the ST's
; does, and ym_output writes them to AY 0, only the tone and noise periods
; scaled for the AY's clock (the ST's 2 MHz, the Next's a 16th of its own).
;
; The music data (tools/convert.py: build/music.bin) is the driver's $0FD0 to
; $1BF3 as it is: the 68000's words big-endian, its offsets from the driver's
; start (MB here). ym_frame runs at each of the ST's vertical blanks ($0BB6),
; 50 a second, as a European ST's (at 60 Hz the driver left out every sixth, so
; the tunes kept the same speed: ym_60hz).
;
; A voice (the driver's $2A bytes at $0B30, $0B5A, $0B84; here V_SIZE):
V_FLAGS     EQU 0       ; $00  bit 0 every other frame, 1 drum, 2 portamento, 3 slide, 7 slide up
V_PAT       EQU 1       ; $02  the pattern's next byte (address)
V_LIST      EQU 3       ; $06  the voice's list of patterns (address)
V_IDX       EQU 5       ; $08  the next in the list (byte offset, a word)
V_PORTA     EQU 7       ; $0A  the portamento so far (word)
V_ARP0      EQU 9       ; $0C  the arpeggio table (address)
V_ARP       EQU 11      ; $10  its next byte
V_PSTEP     EQU 13      ; $14  portamento: the step (signed)
V_PDELAY    EQU 14      ; $15  ... frames before it starts
V_ENVSPD    EQU 15      ; $16  the volume envelope's frames a step
V_DUR       EQU 16      ; $17  ticks left of the note
V_LEN       EQU 17      ; $18  the notes' length (ticks)
V_NOTE      EQU 18      ; $19  the note
V_VOL       EQU 19      ; $1A  the volume (the envelope's)
V_ENVCNT    EQU 20      ; $1B  frames to the envelope's next step
V_ENV       EQU 21      ; $1C  the envelope's next byte (address)
V_ENV0      EQU 23      ; $20  the envelope (address)
V_VDEPTH    EQU 25      ; $24  vibrato: depth
V_VSPEED    EQU 26      ; $25  ... speed
V_VPOS      EQU 27      ; $26  ... where it is
V_VFLAGS    EQU 28      ; $27  ... bit 6 on, 7 every other frame, 5 going up
V_MASK      EQU 29      ; $28  the voice's bits in the mixer (tone and noise)
V_SIZE      EQU 30

MB          EQU mus_data - $0FD0        ; the driver's start, as the data's offsets count
SONGS       EQU MB + $117E              ; 8 bytes a tune: 0, the speed, each voice's list (offsets)
ARPS        EQU MB + $109C              ; the arpeggio tables (offsets)
ENVS        EQU MB + $10EC              ; the envelopes (offsets; each one's speed the byte before it)
PERIODS     EQU MB + $0FDC              ; the notes' periods (words)

; ------------------------------------------------------------------ $0AC6: start tune A

ym_start:
            di
            ld (ys_tune), a
            xor a                       ; (the driver's own order: not playing while it sets up)
            ld (ym_playing), a
            ld (ym_transpose), a
            ld a, (ys_tune)
            ld l, a
            ld h, 0
            add hl, hl
            add hl, hl
            add hl, hl
            ld de, SONGS
            add hl, de
            inc hl
            ld a, (hl)                  ; its speed
            ld (ym_speed), a
            inc hl
            ld ix, voices
            ld b, 3
ys_voice:
            ld (ix + V_DUR), 1
            ld (ix + V_FLAGS), 0
            ld (ix + V_VFLAGS), 0
            ld d, (hl)                  ; the voice's list (an offset)
            inc hl
            ld e, (hl)
            inc hl
            push hl
            ld hl, MB
            add hl, de
            ld (ix + V_LIST), l
            ld (ix + V_LIST + 1), h
            ld (ix + V_IDX), 2
            ld (ix + V_IDX + 1), 0
            ld d, (hl)                  ; its first pattern
            inc hl
            ld e, (hl)
            ld hl, MB
            add hl, de
            ld (ix + V_PAT), l
            ld (ix + V_PAT + 1), h
            ld de, V_SIZE
            add ix, de
            pop hl
            djnz ys_voice
            ld a, 1
            ld (ym_tick), a
            ld (ym_playing), a
            ei
            ret

; ------------------------------------------------------------------ $0CC0: stop

; from the program (the interrupt writes the AY too)
music_stop:
            di
            call ym_stop
            ei
            ret

; the tune stopped, the AY silent (the driver's registers 0-10 at 0, the mixer
; all off; its own copy, ym_regs, left as it is)
ym_stop:
            xor a
            ld (ym_playing), a
ym_silence:
            ld a, $FF                   ; AY 0
            ld bc, AY_SELECT
            out (c), a
            ld e, 10
ysl_reg:
            ld bc, AY_SELECT
            out (c), e
            ld b, AY_DATA >> 8
            xor a
            out (c), a
            dec e
            jp p, ysl_reg
            ld bc, AY_SELECT
            ld a, 7
            out (c), a
            ld b, AY_DATA >> 8
            ld a, $3F
            out (c), a
            ret

; ------------------------------------------------------------------ $0BB6: the frame (50 a second)

; In the interrupt: IX, IY and the other registers may change (the caller keeps them)
ym_frame:
            ld a, (ym_playing)
            or a
            ret z
            ld a, (ym_60hz)             ; (at 60 Hz, as an ST on a US monitor: every sixth frame
            or a                        ; left out, so the tunes keep their 50 Hz speed; at 50 Hz,
            jp z, yf_run                ; as here, every frame)
            ld hl, ym_skip
            dec (hl)
            jp nz, yf_run
            ld (hl), 6
            ret
yf_run:
            ld (yf_sp), sp              ; (command 8Eh stops the tune: back to the caller from there)
            ld a, (ym_noise)
            ld (ym_noise_out), a
            ld hl, ym_tick
            dec (hl)
            jp nz, yf_voices
            ld ix, voices
            call ym_tick_voice
            ld ix, voices + V_SIZE
            call ym_tick_voice
            ld ix, voices + 2 * V_SIZE
            call ym_tick_voice
            ld a, (ym_speed)
            ld (ym_tick), a
yf_voices:
            ld ix, voices
            ld iy, ym_regs
            ld hl, ym_regs + 8
            ld (yf_vol), hl
            ld b, 3
yf_voice:
            push bc
            call ym_calc                ; HL the period, A the volume
            ld (iy + 0), l
            ld (iy + 1), h
            sub 1                       ; less 1, at least 0
            jp nc, yf_vol_ok
            xor a
yf_vol_ok:
            ld hl, (yf_vol)
            ld (hl), a
            inc hl
            ld (yf_vol), hl
            inc iy
            inc iy
            ld de, V_SIZE
            add ix, de
            pop bc
            djnz yf_voice
            ld a, (ym_noise_out)
            ld (ym_regs + 6), a
            ; (on into ym_output)

; ym_regs to AY 0: the periods scaled for the AY's clock (ym_scale)
ym_output:
            ld a, $FF                   ; AY 0
            ld bc, AY_SELECT
            out (c), a
            ld hl, ym_regs
            ld e, 0
yo_tone:
            push hl
            push de
            ld c, (hl)
            inc hl
            ld a, (hl)
            and $0F
            ld b, a
            call ym_scaled              ; DE = BC scaled
            pop hl                      ; (L: the register)
            push hl
            ld a, l
            ld bc, AY_SELECT
            out (c), a
            ld b, AY_DATA >> 8
            out (c), e
            inc a
            ld b, AY_SELECT >> 8
            out (c), a
            ld b, AY_DATA >> 8
            out (c), d
            pop de
            pop hl
            inc hl
            inc hl
            inc e
            inc e
            ld a, e
            cp 6
            jp nz, yo_tone
            ld a, (ym_regs + 6)         ; the noise
            and $1F
            ld c, a
            ld b, 0
            call ym_scaled
            ld a, d
            or a
            jp nz, yo_noise_max
            ld a, e
            cp 32
            jp c, yo_noise
yo_noise_max:
            ld a, 31
yo_noise:
            ld e, 6
            call yo_reg
            ld a, (ym_regs + 7)
            and $3F
            ld e, 7
            call yo_reg
            ld a, (ym_regs + 8)
            and $1F
            ld e, 8
            call yo_reg
            ld a, (ym_regs + 9)
            and $1F
            ld e, 9
            call yo_reg
            ld a, (ym_regs + 10)
            and $1F
            ld e, 10
yo_reg:
            ld bc, AY_SELECT
            out (c), e
            ld b, AY_DATA >> 8
            out (c), a
            ret

; DE = (BC * ym_scale + 4000h) >> 15: a period for the ST's 2 MHz, for the AY's clock
ym_scaled:
            ld de, (ym_scale)
            ld hl, 0
            ld a, 16
ysc_bit:
            add hl, hl
            rl e
            rl d
            jp nc, ysc_next
            add hl, bc
            jp nc, ysc_next
            inc de
ysc_next:
            dec a
            jp nz, ysc_bit
            ld bc, $4000
            add hl, bc
            jp nc, ysc_round
            inc de
ysc_round:
            add hl, hl
            rl e
            rl d
            ret

; ------------------------------------------------------------------ $0DF8: a voice's tick

ym_tick_voice:
            dec (ix + V_DUR)
            jp z, tv_next
            bit 3, (ix + V_FLAGS)       ; $0E2E: sliding, a note a tick
            ret z
            bit 7, (ix + V_FLAGS)
            jp z, tv_down
            inc (ix + V_NOTE)
            ret
tv_down:
            dec (ix + V_NOTE)
            ret
tv_next:
            ld (ix + V_FLAGS), 0
            ld l, (ix + V_PAT)
            ld h, (ix + V_PAT + 1)
tv_parse:
            ld a, (hl)
            inc hl
            or a
            jp m, tv_command
            ld (ix + V_NOTE), a         ; a note: the envelope from its start
            ld e, (ix + V_ENV0)
            ld d, (ix + V_ENV0 + 1)
            ld (ix + V_ENV), e
            ld (ix + V_ENV + 1), d
            ld a, (de)
            ld (ix + V_VOL), a
            ld a, (ix + V_ENVSPD)
            ld (ix + V_ENVCNT), a
tv_hold:                                ; $0E22
            ld a, (ix + V_LEN)
            ld (ix + V_DUR), a
            ld (ix + V_PAT), l
            ld (ix + V_PAT + 1), h
            ret
tv_command:
            cp $A0
            jp c, tv_special
            cp $E0
            jp c, tv_not_len
            sub $DF                     ; E0h-FFh: the notes' length, 1-32
            ld (ix + V_LEN), a
            jp tv_parse
tv_not_len:
            cp $D0
            jp c, tv_not_env
            sub $D0                     ; D0h-DFh: the envelope
            add a, a
            ld e, a
            ld d, 0
            push hl
            ld hl, ENVS
            add hl, de
            ld d, (hl)
            inc hl
            ld e, (hl)
            ld hl, MB
            add hl, de
            ld (ix + V_ENV0), l
            ld (ix + V_ENV0 + 1), h
            dec hl
            ld a, (hl)
            ld (ix + V_ENVSPD), a
            pop hl
            jp tv_parse
tv_not_env:
            cp $B0
            jp c, tv_speed
            sub $B0                     ; B0h-CFh: the arpeggio
            add a, a
            ld e, a
            ld d, 0
            push hl
            ld hl, ARPS
            add hl, de
            ld d, (hl)
            inc hl
            ld e, (hl)
            ld hl, MB
            add hl, de
            ld (ix + V_ARP), l
            ld (ix + V_ARP + 1), h
            ld (ix + V_ARP0), l
            ld (ix + V_ARP0 + 1), h
            pop hl
            jp tv_parse
tv_speed:
            sub $9F                     ; A0h-AFh: the tune's speed, 1-16 frames a tick
            ld (ym_speed), a
            jp tv_parse
tv_special:                             ; 80h-8Fh ($0D08's table)
            and $7F
            add a, a
            ld e, a
            ld d, 0
            push hl
            ld hl, tv_table
            add hl, de
            ld a, (hl)
            inc hl
            ld h, (hl)
            ld l, a
            ex (sp), hl
            ret
tv_table:
            dw tc_rest, tc_vib_off, tc_vib_on, tc_vib_alt, tc_porta, tc_slide_down, tc_slide_up, tc_next
            dw tc_vib_set, tc_transpose, tc_tone, tc_noise, tc_both, tc_drum, tc_stop, tv_hold
tc_rest:                                ; 80h ($0DF2): silent
            ld (ix + V_VOL), 0
            jp tv_hold
tc_vib_off:                             ; 81h
            ld (ix + V_VFLAGS), 0
            jp tv_parse
tc_vib_on:                              ; 82h
            ld (ix + V_VFLAGS), $40
            jp tv_parse
tc_vib_alt:                             ; 83h: every other frame
            ld (ix + V_VFLAGS), $C0
            jp tv_parse
tc_porta:                               ; 84h: the step, the delay
            ld (ix + V_PORTA), 0
            ld (ix + V_PORTA + 1), 0
            set 2, (ix + V_FLAGS)
            ld a, (hl)
            ld (ix + V_PSTEP), a
            inc hl
            ld a, (hl)
            ld (ix + V_PDELAY), a
            inc hl
            jp tv_parse
tc_slide_up:                            ; 86h
            set 7, (ix + V_FLAGS)
tc_slide_down:                          ; 85h
            set 3, (ix + V_FLAGS)
            jp tv_parse
tc_next:                                ; 87h ($0D2E): the list's next pattern (0: from its first again)
            ld e, (ix + V_IDX)
            ld d, (ix + V_IDX + 1)
            ld l, (ix + V_LIST)
            ld h, (ix + V_LIST + 1)
            add hl, de
            inc de
            inc de
            ld a, (hl)
            inc hl
            or (hl)
            dec hl
            jp nz, tcn_have
            ld l, (ix + V_LIST)
            ld h, (ix + V_LIST + 1)
            ld de, 2
tcn_have:
            ld (ix + V_IDX), e
            ld (ix + V_IDX + 1), d
            ld d, (hl)
            inc hl
            ld e, (hl)
            ld hl, MB
            add hl, de
            jp tv_parse
tc_vib_set:                             ; 88h: speed, depth
            ld a, (hl)
            ld (ix + V_VSPEED), a
            inc hl
            ld a, (hl)
            ld (ix + V_VDEPTH), a
            ld (ix + V_VPOS), a
            inc hl
            jp tv_parse
tc_transpose:                           ; 89h
            ld a, (hl)
            ld (ym_transpose), a
            inc hl
            jp tv_parse
tc_tone:                                ; 8Ah: the voice's tone on, its noise off
            ld a, (ix + V_MASK)
            and $38
            jp tc_mix
tc_noise:                               ; 8Bh: its noise on, its tone off
            ld a, (ix + V_MASK)
            and $07
tc_mix:
            ld c, a
            ld a, (ym_mix)
            ld b, a
            xor c
            and (ix + V_MASK)
            xor b
            ld (ym_mix), a
            jp tv_parse
tc_both:                                ; 8Ch: both on
            ld a, (ix + V_MASK)
            cpl
            ld c, a
            ld a, (ym_mix)
            and c
            ld (ym_mix), a
            jp tv_parse
tc_drum:                                ; 8Dh: noise every other frame
            set 1, (ix + V_FLAGS)
            jp tv_parse
tc_stop:                                ; 8Eh ($0D28): the tune ends, this frame too
            call ym_stop
            ld sp, (yf_sp)
            ret

; ------------------------------------------------------------------ $0EB8: a voice's period and volume

; HL = the period, A = the volume
ym_calc:
            ld a, (ix + V_ENVCNT)       ; the envelope's next step, when due
            sub 1
            ld (ix + V_ENVCNT), a
            jp nc, yc_pitch
            ld a, (ix + V_ENVSPD)
            ld (ix + V_ENVCNT), a
            ld l, (ix + V_ENV)
            ld h, (ix + V_ENV + 1)
            ld a, (hl)
            or a
            jp m, yc_pitch              ; (negative: held)
            ld (ix + V_VOL), a
            inc hl
            ld (ix + V_ENV), l
            ld (ix + V_ENV + 1), h
yc_pitch:
            ld a, (ym_transpose)        ; the note, transposed, with the arpeggio's
            add a, (ix + V_NOTE)
            ld c, a
            ld l, (ix + V_ARP)
            ld h, (ix + V_ARP + 1)
            ld a, (hl)
            inc hl
            or a
            jp p, yc_arp
            ld l, (ix + V_ARP0)         ; (negative: the table again, this the last)
            ld h, (ix + V_ARP0 + 1)
            and $7F
yc_arp:
            ld (ix + V_ARP), l
            ld (ix + V_ARP + 1), h
            add a, c
            add a, a
            ld (yc_index), a
            ld e, a
            ld d, 0
            ld hl, PERIODS
            add hl, de
            ld d, (hl)
            inc hl
            ld e, (hl)                  ; DE: the period
            ld a, (ix + V_VFLAGS)
            bit 6, a
            jp z, yc_no_vib
            ld c, a                     ; C: the vibrato's flags
            ld a, (ix + V_VDEPTH)
            add a, a
            ld b, a                     ; B: twice the depth
            ld a, (ix + V_VPOS)
            bit 7, c
            jp z, yc_vib_move
            bit 0, (ix + V_FLAGS)
            jp nz, yc_vib_apply
yc_vib_move:
            bit 5, c
            jp nz, yc_vib_up
            sub (ix + V_VSPEED)
            jp nc, yc_vib_store
            set 5, (ix + V_VFLAGS)
            xor a
            jp yc_vib_store
yc_vib_up:
            add a, (ix + V_VSPEED)
            cp b
            jp c, yc_vib_store
            res 5, (ix + V_VFLAGS)
            ld a, b
yc_vib_store:
            ld (ix + V_VPOS), a
yc_vib_apply:
            srl b                       ; the position less the depth, a word
            ld h, 0
            sub b
            jp nc, yc_vib_word
            dec h
yc_vib_word:
            ld l, a
            ld a, (yc_index)            ; doubled for each octave down from 60h
yc_vib_oct:
            add a, $A0
            jp c, yc_vib_add
yc_vib_dbl:
            add hl, hl
            add a, $18
            jp nc, yc_vib_dbl
yc_vib_add:
            add hl, de
            ex de, hl
yc_no_vib:
            ld a, (ix + V_FLAGS)        ; every other frame
            xor 1
            ld (ix + V_FLAGS), a
            ld c, a
            bit 2, a                    ; portamento
            jp z, yc_mixer
            ld a, (ix + V_PDELAY)
            dec a
            jp z, yc_porta
            ld (ix + V_PDELAY), a
            jp yc_mixer
yc_porta:
            ld a, (ix + V_PSTEP)
            ld l, a
            rla
            sbc a, a
            ld h, a
            ld a, (ix + V_PORTA)
            add a, l
            ld l, a
            ld a, (ix + V_PORTA + 1)
            adc a, h
            ld h, a
            ld (ix + V_PORTA), l
            ld (ix + V_PORTA + 1), h
            add hl, de
            ex de, hl
yc_mixer:
            ld a, (ym_mix)              ; the voice's mixer bits; a drum's frame: noise only
            ld b, a
            ld a, c
            cpl
            and 3
            jp nz, yc_mix
            ld a, (ym_noise)
            xor 8
            ld (ym_noise_out), a
            ld b, 7
yc_mix:
            ld a, (ym_regs + 7)
            ld c, a
            ld a, b
            xor c
            and (ix + V_MASK)
            xor c
            ld (ym_regs + 7), a
            ex de, hl                   ; HL the period
            ld a, (ix + V_VOL)
            ret

; ------------------------------------------------------------------ its state

; as the driver's own when MUSIC.DAT is loaded: the voices all 0 but their
; mixer bits, the mixer (ym_mix) FFh, the registers' copy as at $0FD0
voices:
            ds V_MASK
            db $09
            ds V_SIZE - V_MASK - 1
            ds V_MASK
            db $12
            ds V_SIZE - V_MASK - 1
            ds V_MASK
            db $24
            ds V_SIZE - V_MASK - 1
ym_playing:   db 0                      ; $117A
ym_transpose: db 0                      ; $117B
ym_tick:      db 0                      ; $0BAE: frames to the next tick
ym_speed:     db 0                      ; $0BAF
ym_noise:     db 0                      ; $0BB0: the noise period
ym_noise_out: db 0                      ; $0BB1: ... this frame's
ym_mix:       db $FF                    ; $0BB2: the voices' mixer bits
ym_skip:      db 6                      ; $0BB3: frames to the next left out (at 60 Hz)
ym_60hz:      db 0                      ; ($FF820A bit 1 clear: 60 Hz; here 50)
ym_scale:     dw 28672                  ; the AY's clock / the ST's 2 MHz, * 32768 (sys.asm sets it)
ys_tune:      db 0
yf_sp:        dw 0
yf_vol:       dw 0
yc_index:     db 0
mus_data:   incbin "../build/music.bin"         ; $0FD0-$1BF3: ym_regs, the periods, the tunes
ym_regs     EQU mus_data                        ; $0FD0: the YM's registers 0-10, as the driver keeps them
