	nolist

COMPILDISK1	equ 1
COMPILDISK2	equ 1

;; disc 0
;;	read "MAIN.ASM"
;;	read "INTRO.ASM"
;;	read "VICTOIRE.ASM"
;CROWNING.DEF
;1FINAL   .MUS
;1END     .SPR
;;	read "DEFAITE.ASM"
;1SCASTLE .DEF
;1ROBIN   .MUS
;1FIRE    .SPR

;; disc 1
	IF COMPILDISK1

;;	read "new_loader.asm"
;;;;;;;;	read "INTRO.ASM"
;;;;;;;	read "VICTOIRE.ASM"
;;;;;;;	read "DEFAITE.ASM"
;;	read "RAID.ASM"

	ENDIF

;; disc 2
	IF COMPILDISK2

;;	read "EVENT.ASM"
;;;;;;;;	read "JOUTE.ASM"
;;	read "ROBIN.ASM"
;;	read "SIEGE.ASM"

	ENDIF

;; disc 3
;;	read "JOUTE.ASM"


; Changes
; ASM	replace 
;; : 		-> -
;; SELECT 	-> read
;; PAUSE	-> WAIT_PAUSE (ASM reserved word)
;; DIRECT	-> DIRECT_READ (ASM reserved word)
;; MOD		-> MODULO (ASM reserved word)
;; TITLE	-> TITLE_FILE (ASM reserved word)
;; END		-> END_FILE (ASM reserved word)
;; MACRO Syntax
;; FREE, DBXON, DBXOFF and ! (MUSINT.ASM)

; GKNIGHT.SPR, GALLERY.DEF -> taken from the CACH version