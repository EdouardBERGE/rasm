; lzt_decrunch4 : décompresseur LZT format 4 (lzt -f 4)
; entrée : HL = flux compressé, DE = destination
; sortie : DE = fin des données, HL = après le jeton de fin
; détruit : AF, BC, HL, DE
;
; flux : [littérale][jeton] ...
;   littérale : 1 octet longueur (1..255) puis les octets
;   jeton #80..#FF : clef proche, offset -128..-1, puis 1 octet = 2*longueur+bit (longueur 3..127)
;                    bit à 1 : suit 1 octet littéral, puis directement un jeton
;   jeton #05..#7F : clef distante, longueur 5..127, puis offset 16 bits négatif
;   jeton #01      : une autre littérale suit (littérales de plus de 255 octets)
;   jeton #00      : fin
; disposition B : clef proche avec bit en ligne, celle sans bit retombe sur .literal

lzt_decrunch4fast
	ld b,0                       ; longueurs 8 bits : B reste à 0 après chaque ldir
	jr .literal

.shortNormal
	ldi : ldi : ldir             ; au moins 3 octets
	pop hl                       ; et on enchaîne directement sur la littérale
.literal
	ld c,(hl) : inc hl           ; longueur de la littérale
	ldir
	ld a,(hl) : inc hl           ; jeton
	or a
	jp m,.shortOffset
.longOffset
	ret z                        ; #00 : fin
	cp 5 : jr c,.literal         ; #01 : littérale chaînée
	ld c,a                       ; longueur 5..127
	ld a,(hl) : inc hl
	push hl
	ld h,(hl)
	ld l,a                       ; HL = offset négatif sur 16 bits
	add hl,de
	ldi : ldi : ldi : ldi : ldir ; au moins 5 octets
	pop hl : inc hl              ; saute le poids fort de l'offset

; direct literal block to avoid unconditionnal JR
	ld c,(hl) : inc hl           ; longueur de la littérale
	ldir
	ld a,(hl) : inc hl           ; jeton
	or a
	jp p,.longOffset

.shortOffset
	; clef proche : A = offset négatif sur 8 bits
	ld c,(hl) : inc hl           ; 2*longueur+bit
	push hl
	ld l,a : ld h,#FF
	add hl,de
	srl c                        ; C = longueur 3..127, retenue = littérale d'un octet derrière
	jr nc,.shortNormal
	ldi : ldi : ldir
	pop hl
	inc c : ldi                  ; littérale d'un octet sans entête, BC revient à 0
	ld a,(hl) : inc hl           ; copie du test de jeton : pas de saut vers .literal
	or a
	jp m,.shortOffset
	jp .longOffset

