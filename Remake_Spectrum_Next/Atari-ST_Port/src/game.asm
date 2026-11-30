; Defender of the Crown (1987) - Spectrum Next remake, from the Atari ST version
; Nov 2026 using Claude Opus 5.5
; "Guided" by Brett Hallen
; Original game by Cinemaware (Kellyn Beeck, Jim Sachs, ...)
;
; game.asm: the game's own logic, as DOC.TOS has it (its addresses in the
; comments), on DOC.TOS's own tables: they are where the original keeps them
; (A4 + offset, in slots 2-4), their words high byte first, as the 68000's,
; so that they can be compared byte for byte with the ST's (test/st_ref.py).
;
; The tables (each a record a number, from 0; offsets from A4):
;   territories  -1CD8h + 46t: +0 the owner (a lord, -1 none), +2, +4 the vassals, +6 the income, ...
;   lords        -1972h + 40l: +0 the name (a long), +4 the ward, +6 home, +8, +12h income, +26h the portrait, ...
;   characters   -17E2h + 30c (Saxons 1-4), -185Ah + 30c (Normans 0-4): the lords' profiles
;   ladies       -1532h + 34w: +0 the guardian, +2 where, +4
;   armies       -52h + 10l (lords 1-6): +0 where, +2 its base, +4 soldiers, +6 knights, +8 catapults
;   garrisons    -110h + 10t (territories 1-18): the same
;   hate         -149Ah + 14l + 2m: lord l's hate for lord m

; (the tables' places: defs.asm)

; ------------------------------------------------------------------ TOS's random numbers

; XBIOS 17 (Random), as TOS: the seed * 3141592621 + 1; HL:A its bits 8-31 (A
; the top byte, HL the rest). A seed of 0 is first made from the clock, as
; TOS makes it from its 200 Hz counter.
st_random:
            ld hl, (rnd_seed)
            ld de, (rnd_seed + 2)
            ld a, h
            or l
            or d
            or e
            jp nz, sr_have
            ld hl, (ticks)          ; (ticks * 4: a 200 Hz count) twice, as TOS's hz_200 << 16 | hz_200
            add hl, hl
            add hl, hl
            ld d, h
            ld e, l
sr_have:
            ld (sr_a), hl           ; the seed, by 3141592621 (BB40E62Dh), low 32 bits
            ld (sr_a + 2), de
            ld hl, 0
            ld (sr_p), hl
            ld (sr_p + 2), hl
            ld hl, $E62D
            ld (sr_b), hl
            ld hl, $BB40
            ld (sr_b + 2), hl
            ld b, 32
sr_bit:
            ld a, (sr_b + 3)        ; the multiplier's low bit (sr_b shifted right): the multiplicand added
            srl a
            ld (sr_b + 3), a
            ld a, (sr_b + 2)
            rra
            ld (sr_b + 2), a
            ld a, (sr_b + 1)
            rra
            ld (sr_b + 1), a
            ld a, (sr_b)
            rra
            ld (sr_b), a
            jp nc, sr_shift
            ld hl, (sr_p)
            ld de, (sr_a)
            add hl, de
            ld (sr_p), hl
            ld hl, (sr_p + 2)
            ld de, (sr_a + 2)
            adc hl, de
            ld (sr_p + 2), hl
sr_shift:
            ld hl, (sr_a)           ; the multiplicand doubled
            add hl, hl
            ld (sr_a), hl
            ld hl, (sr_a + 2)
            adc hl, hl
            ld (sr_a + 2), hl
            djnz sr_bit
            ld hl, (sr_p)           ; + 1
            ld de, 1
            add hl, de
            ld (rnd_seed), hl
            ld hl, (sr_p + 2)
            ld de, 0
            adc hl, de
            ld (rnd_seed + 2), hl
            ld a, (rnd_seed + 3)    ; bits 8-31: A the top byte, HL the middle and low
            ld hl, (rnd_seed + 1)
            ret

; $5C44: HL = Random() mod DE (DE 1-32767): TOS's 24 bits (positive), divided ($6D84)
random:
            push de
            call st_random          ; A:HL the 24 bits
            pop de
            ld c, a                 ; C:HL the dividend, its remainder by DE
            ld b, 24
            ld (rd_n), de
            ld de, 0                ; DE: the remainder so far
rd_bit:
            add hl, hl              ; the dividend's top bit into the remainder
            rl c
            rl e
            rl d
            push hl
            ld hl, (rd_n)
            ex de, hl
            or a
            sbc hl, de
            jp c, rd_less
            ex de, hl               ; (the remainder less the divisor)
            pop hl
            djnz rd_bit
            ex de, hl
            ret
rd_less:
            add hl, de
            ex de, hl
            pop hl
            djnz rd_bit
            ex de, hl
            ret

; $5C6C: HL = B + Random() mod (C - B)
rand_range:
            push bc
            ld a, c
            sub b
            ld e, a
            ld d, 0
            call random
            pop bc
            ld e, b
            ld d, 0
            add hl, de
            ret

; $4542: shuffle[0..A-1] = 0..A-1, then each swapped with one at random (A of them)
shuffle:
            ld (sh_n), a
            ld b, a
            ld hl, shuffled
            xor a
sf_fill:
            ld (hl), a
            inc hl
            inc a
            djnz sf_fill
            xor a
            ld (sh_i), a
sf_swap:
            ld a, (sh_n)
            ld e, a
            ld d, 0
            call random             ; j
            ld de, shuffled
            add hl, de
            ex de, hl               ; DE: shuffled[j]
            ld a, (sh_i)
            ld l, a
            ld h, 0
            ld bc, shuffled
            add hl, bc              ; HL: shuffled[i]
            ld a, (de)
            ld c, (hl)
            ld (hl), a
            ld a, c
            ld (de), a
            ld hl, sh_i
            inc (hl)
            ld a, (sh_n)
            cp (hl)
            jp nz, sf_swap
            ret

; ------------------------------------------------------------------ the tables: helpers

; HL = A4 table base HL + record A * size DE (A 0-255)
st_record:
            push bc
            ld b, a
            inc b
            jp st_rec_go
st_rec_add:
            add hl, de
st_rec_go:
            djnz st_rec_add
            pop bc
            ret

; the word at HL (high byte first) = DE; HL past it
st_put:
            ld (hl), d
            inc hl
            ld (hl), e
            inc hl
            ret

; DE = the word at HL (high byte first); HL past it
st_get:
            ld d, (hl)
            inc hl
            ld e, (hl)
            inc hl
            ret

; HL = lord A's record (LORDS + 40A), terr: territory A's (TERRS + 46A)
lord_rec:
            ld hl, LORDS
            ld de, 40
            jp st_record
terr_rec:
            ld hl, TERRS
            ld de, 46
            jp st_record

; $59E8: the character's profile at HL to the lord's record at DE (its name and abilities)
copy_profile:
            ld (cp_src), hl
            ld (cp_dst), de
            ld ix, cp_map
cp_word:
            ld a, (ix + 0)
            cp $FF
            ret z
            ld hl, (cp_src)
            ld e, a
            ld d, 0
            add hl, de
            ld e, (hl)              ; (two bytes, as they are)
            inc hl
            ld d, (hl)
            ld hl, (cp_dst)
            ld c, (ix + 1)
            ld b, 0
            add hl, bc
            ld (hl), e
            inc hl
            ld (hl), d
            inc ix
            inc ix
            jp cp_word
; the profile's words (from) and the lord's (to)
cp_map:     db 0, 0, 2, 2, 4, $0E, 6, $0C, 8, $10, $0A, $0A, $0C, $14, $0E, $16
            db $10, $18, $12, $1A, $14, $1C, $16, $1E, $18, $20, $1A, $22, $1C, $24, $FF

; ------------------------------------------------------------------ before the choice

; $542A: each lord's hate for each other: a Saxon's (1-3) -2 for a Saxon, 5 for
; a Norman (4-6); a Norman's the other way round
hate_init:
            ld a, 1
hi_lord:
            ld (hi_l), a
            ld hl, HATE
            ld de, 14
            call st_record
            inc hl                  ; (from lord 1: +2)
            inc hl
            ld a, (hi_l)
            cp 4
            ld bc, $FFFE            ; B C: for 1-3, then for 4-6
            ld de, 5
            jp c, hi_have
            ld bc, 5
            ld de, $FFFE
hi_have:
            push de
            ld d, b
            ld e, c
            call st_put
            call st_put
            call st_put
            pop de
            call st_put
            call st_put
            call st_put
            ld a, (hi_l)
            inc a
            cp 7
            jp nz, hi_lord
            ret

; $1004C (after the click): the player's home at random (a Saxon lord, 1-3), his
; character's profile there, his portrait
player_home:
            ld de, 3
            call random
            inc l
            ld a, l
            ld (player), a
            ld d, 0
            ld e, a
            ld hl, V_PLAYER
            call st_put
            ld a, (character)
            ld hl, SAXON_CHARS
            ld de, 30
            call st_record
            push hl
            ld a, (player)
            call lord_rec
            ex de, hl
            pop hl
            call copy_profile
            ld a, (player)
            call lord_rec
            ld de, $26
            add hl, de
            ld a, (character)
            add a, 3
            ld e, a
            ld d, 0
            jp st_put

; ------------------------------------------------------------------ $3228: a new game

new_game:
            call terr_init          ; $E2C6
            call lords_init         ; $5802
            call wards_init         ; $568C
            call armies_init        ; $3FA
            call garrisons_init     ; $48A
            ld hl, A4 - $1C8        ; $D524
            ld de, 0
            call st_put
            ld hl, A4 - $1CA
            call st_put
            call turns_init         ; $D6CE
            jp lord_numbers         ; $1013E

; $E2C6: the territories all without a lord, the six castles each its lord's
terr_init:
            ld hl, A4 - $1CEE
            ld de, $FFFF
            call st_put
            ld hl, A4 - $1CEC
            ld de, 0
            call st_put
            ld a, 1
ti_none:
            push af
            call terr_rec
            ld de, $FFFF
            call st_put
            pop af
            inc a
            cp 19
            jp nz, ti_none
            ld ix, ti_homes
ti_home:
            ld a, (ix + 0)
            cp $FF
            jp z, ti_vassals
            call terr_rec
            ld e, (ix + 1)
            ld d, 0
            call st_put
            inc ix
            inc ix
            jp ti_home
ti_vassals:
            ld a, 1                 ; a territory without a lord: +2 is 0
ti_v:
            push af
            call terr_rec
            ld a, (hl)
            inc hl
            and (hl)
            inc a
            jp nz, ti_v_next
            inc hl
            ld de, 0
            call st_put
ti_v_next:
            pop af
            inc a
            cp 19
            jp nz, ti_v
            ret
ti_homes:   db 0, 15, 1, 1, 5, 2, 8, 3, 11, 4, 13, 5, 15, 6, $FF

; $5802: the lords: their homes; the other Saxons' and the Normans' characters
; (shuffled), their portraits; each one's place and income from its castle
lords_init:
            ld ix, li_homes         ; lord l's home (+6)
            ld a, 1
li_home:
            push af
            call lord_rec
            ld de, 6
            add hl, de
            ld e, (ix + 0)
            ld d, 0
            call st_put
            inc ix
            pop af
            inc a
            cp 7
            jp nz, li_home
            ld a, 4                 ; the other Saxons: the four characters shuffled, the player's left out
            call shuffle
            ld a, 1
            ld (li_k), a
            xor a
            ld (li_j), a
li_saxon:
            ld a, (li_k)
            cp 4
            jp nc, li_normans
            ld hl, player
            cp (hl)
            jp nz, li_s_char
            ld hl, li_k
            inc (hl)
            jp li_saxon
li_s_char:
            call li_shuffled        ; HL: the profile (Saxon character shuffled[j] + 1)
            ld de, SAXON_CHARS + 30
            ld a, c
            ex de, hl
            ld de, 30
            call st_record
            push hl
            ld a, (player)          ; (the player's character: skipped)
            call lord_rec
            pop de
            push de
            ld b, 4
li_cmp:
            ld a, (de)
            cp (hl)
            jp nz, li_differ
            inc hl
            inc de
            djnz li_cmp
            pop hl
            ld hl, li_j
            inc (hl)
            jp li_saxon
li_differ:
            pop hl
            push hl
            ld a, (li_k)
            call lord_rec
            ex de, hl
            pop hl
            call copy_profile
            call li_shuffled        ; its portrait: the character + 4
            ld a, (li_k)
            call lord_rec
            ld de, $26
            add hl, de
            ld a, c
            add a, 4
            ld e, a
            ld d, 0
            call st_put
            ld hl, li_k
            inc (hl)
            ld hl, li_j
            inc (hl)
            jp li_saxon
li_normans:
            ld a, 5                 ; the Normans: three of the five characters, shuffled
            call shuffle
            xor a
            ld (li_j), a
li_norman:
            call li_shuffled
            ld a, c
            ld hl, NORMAN_CHARS
            ld de, 30
            call st_record
            push hl
            ld a, (li_j)
            add a, 4
            call lord_rec
            ex de, hl
            pop hl
            call copy_profile
            call li_shuffled
            ld a, (li_j)
            add a, 4
            call lord_rec
            ld de, $26
            add hl, de
            ld a, c
            add a, 8
            ld e, a
            ld d, 0
            call st_put
            ld hl, li_j
            inc (hl)
            ld a, (hl)
            cp 3
            jp nz, li_norman
            ld a, 1                 ; each: no ward (+4 -1), its place its home (+8), its income (+12h)
li_each:
            ld (li_k), a
            call lord_rec
            push hl
            ld de, 4
            add hl, de
            ld de, $FFFF
            call st_put             ; +4
            call st_get             ; +6: home
            push de
            call st_put             ; +8
            pop de
            ld a, e
            call terr_rec           ; the home's +6
            ld de, 6
            add hl, de
            call st_get
            pop hl
            push de
            ld de, $12
            add hl, de
            pop de
            call st_put
            ld a, (li_k)
            inc a
            cp 7
            jp nz, li_each
            ret
; C = shuffled[li_j]
li_shuffled:
            ld a, (li_j)
            ld l, a
            ld h, 0
            ld de, shuffled
            add hl, de
            ld c, (hl)
            ret
li_homes:   db 1, 5, 8, 11, 13, 15

; $568C: the other Saxons each given a lady as a ward (the four shuffled)
wards_init:
            ld hl, A4 - $178
            ld de, $FFFF
            call st_put
            ld a, 4
            call shuffle
            ld a, 1
wi_lord:
            ld (li_k), a
            ld hl, player
            cp (hl)
            jp z, wi_next
            ld e, a                 ; the lady: shuffled[lord - 1]
            dec e
            ld d, 0
            ld hl, shuffled
            add hl, de
            ld a, (hl)
            ld c, 1
            ld b, a
            ld a, (li_k)
            call ward_to
wi_next:
            ld a, (li_k)
            inc a
            cp 4
            jp nz, wi_lord
            ret

; $56F6: lady B the ward of lord A (her flag C): her guardian before her lost
ward_to:
            ld (wt_lord), a
            ld a, c
            ld (wt_flag), a
            ld a, b
            ld (wt_lady), a
            ld hl, LADIES
            ld de, 34
            call st_record
            push hl
            call st_get             ; her guardian before
            ld a, d
            and e
            inc a
            jp z, wt_none
            ld a, e
            call lord_rec
            inc hl
            inc hl
            inc hl
            inc hl
            ld de, $FFFF
            call st_put
wt_none:
            ld a, (wt_lord)         ; the lord's ward: she
            call lord_rec
            ld de, 4
            add hl, de
            ld a, (wt_lady)
            ld e, a
            ld d, 0
            call st_put
            call st_get             ; (his home: +6)
            pop hl
            push de
            ld a, (wt_lord)
            ld e, a
            ld d, 0
            call st_put             ; her +0: the lord
            pop de
            call st_put             ; +2: his home
            ld a, (wt_flag)
            ld e, a
            ld d, 0
            jp st_put               ; +4

; $3FA: each lord's army at home, none in it
armies_init:
            ld a, 1
ai_lord:
            push af
            call lord_rec
            ld de, 6
            add hl, de
            call st_get
            pop af
            push af
            push de
            ld hl, ARMIES
            ld de, 10
            call st_record
            pop de
            call st_put
            call st_put
            ld de, 0
            call st_put
            call st_put
            call st_put
            pop af
            inc a
            cp 7
            jp nz, ai_lord
            ret

; $48A: each territory's garrison: in it, its vassals, none in it
garrisons_init:
            ld a, 1
gi_terr:
            push af
            call terr_rec
            ld de, 4
            add hl, de
            call st_get             ; its +4
            pop af
            push af
            push de
            ld hl, GARRISONS
            ld de, 10
            call st_record
            pop bc
            pop af
            push af
            ld e, a
            ld d, 0
            call st_put
            call st_put
            ld d, b
            ld e, c
            call st_put
            ld de, 0
            call st_put
            call st_put
            pop af
            inc a
            cp 19
            jp nz, gi_terr
            ret

; $D6CE: the month's turns: none yet; the first side at random (1-6)
turns_init:
            ld hl, V_TURNS
            ld b, 7
            ld de, $FFFF
tu_word:
            call st_put
            djnz tu_word
            ld de, 6
            call random
            inc hl
            ex de, hl
            ld hl, V_FIRST
            jp st_put

; $1013E: a number 10-19 for each lord
lord_numbers:
            ld a, 1
ln_lord:
            push af
            ld bc, 10 * 256 + 20
            call rand_range
            pop af
            push af
            ex de, hl
            ld hl, V_LORD_N
            add a, a
            ld c, a
            ld b, 0
            add hl, bc
            call st_put
            pop af
            inc a
            cp 7
            jp nz, ln_lord
            ret

; ------------------------------------------------------------------ its variables

rnd_seed:   ds 4                ; TOS's random seed (0: from the clock at the first use)
sr_a:       ds 4
sr_b:       ds 4
sr_p:       ds 4
rd_n:       dw 0
sh_n:       db 0
sh_i:       db 0
shuffled:   ds 8
cp_src:     dw 0
cp_dst:     dw 0
hi_l:       db 0
player:     db 0                ; the player's lord (1-3)
li_k:       db 0
li_j:       db 0
wt_lord:    db 0
wt_flag:    db 0
wt_lady:    db 0
