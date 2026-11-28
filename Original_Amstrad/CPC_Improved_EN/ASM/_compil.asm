	nolist

COMPILDISK1	equ 1
COMPILDISK2	equ 1

;	nocode

;; disc 0
;;	read "new_loader.asm"
;;	read "MAIN.ASM"
;;	read "INTRO.ASM"
;;	read "VICTOIRE.ASM"
;;	read "DEFAITE.ASM"
;;	read "SON.ASM"	; generate DEFENDER.SON
;;	read "RAID.ASM"
;;	read "EVENT.ASM"
;;	read "ROBIN.ASM"
;;	read "SIEGE.ASM"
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
; DISC.BIN
;	switched to file loading (system vectors)
;	added handling of drives a and b


; moved the text out of the code
; MAIN.ASM, ROBIN.ASM, VICTOIRE.ASM, RAID.ASM, DEFAITE.ASM, JOUTE.ASM, INTRO.ASM
; SIEGE.ASM

; bad idea !!! call + ret -> jp because the stack is used!

