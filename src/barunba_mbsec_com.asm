; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - mbsec_com
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ======================================================================
; CODIGO 0x0100..0x0115  (21 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; MBSEC.COM: herramienta de los programadores, se ejecuta desde MSX-DOS. Carga BSEC.COM en 0x8000 y lo escribe en el sector 0 de la unidad A (BDOS 0x30, escritura de sectores). Asi ponian el arranque en el disco. El juego no la usa
; ----------------------------------------------------------------------
mbsec:		; BSEC.COM en 0x8000 y al sector 0; si no esta, se cuelga
	di			;0100   ; sin interrupciones
	ld hl,08000h		;0101   ; destino 0x8000
	ld de,00115h		;0104   ; "BSEC.COM"
	call carga_fcb		;0107   ; lo carga
	or a			;010a   ; bien
	jr z,escribe		;010b
colgado:		; Error: se queda aqui
	jr colgado		;010d
escribe:		; BDOS 0x30: escribir sectores
	ld c,030h		;010f   ; escribir sectores
	call sectores		;0111   ; sector 0
	ret			;0114

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0115..0x011e  (9 bytes)

; ----------------------------------------------------------------------
; "BSEC.COM"
; ----------------------------------------------------------------------
DATA_0115:
	defb 042h,053h,045h,043h,02eh,043h,04fh,04dh,000h	; 0115  BSEC.COM.

; ======================================================================
; CODIGO 0x011e..0x01dc  (190 bytes)
; ======================================================================


sectores:		; DMA en 0x8000 y la funcion C del BDOS: sector 0, uno, unidad A
	push bc			;011e   ; guarda la funcion
	ld de,08000h		;011f   ; desde 0x8000
	ld c,01ah		;0122   ; DMA
	call 0f37dh		;0124
	ld de,00000h		;0127   ; sector 0
	ld h,001h		;012a   ; un sector
	ld l,000h		;012c   ; unidad A
	pop bc			;012e   ; la funcion
	call 0f37dh		;012f   ; escribe
	ret			;0132
carga_fcb:		; Carga el fichero DE en HL por FCB (en 0x01DC): A = 0 bien, 1 nombre malo, 2 no esta
	ld (00080h),hl		;0133   ; el destino
	push de			;0136   ; guarda el nombre
	call limpia_fcb		;0137   ; FCB a cero
	pop de			;013a   ; el nombre
	call nombre_fcb		;013b   ; el nombre al FCB
	jp c,mal_nombre		;013e   ; mal nombre
	call abre		;0141   ; abrirlo
	jp c,no_esta		;0144   ; no esta
	call lee		;0147   ; leerlo entero
	xor a			;014a
	ret			;014b
mal_nombre:		; A = 1
	ld a,001h		;014c
	ret			;014e
no_esta:		; A = 2
	ld a,002h		;014f
	ret			;0151
limpia_fcb:		; FCB a cero y el nombre a espacios
	xor a			;0152
	ld hl,001dch		;0153   ; el FCB
	ld de,001ddh		;0156
	ld bc,00023h		;0159
	ld (hl),a			;015c   ; a cero
	ldir		;015d
	ld a,020h		;015f   ; espacios
	ld hl,001ddh		;0161
	ld de,001deh		;0164
	ld bc,0000ah		;0167
	ld (hl),a			;016a
	ldir		;016b
	ret			;016d
nombre_fcb:		; "A:NOMBRE.EXT" al FCB
	ld hl,001dch		;016e
	call unidad		;0171   ; unidad
	ld hl,001ddh		;0174
	call nombre		;0177   ; nombre
	ld hl,001e5h		;017a
	call extension		;017d   ; extension
	ret			;0180
unidad:		; Si hay "X:", la unidad
	inc de			;0181   ; mira el segundo
	ld a,(de)			;0182
	cp 03ah		;0183   ; ":"
	jr z,pon_unidad		;0185
	dec de			;0187   ; no hay
	ret			;0188
pon_unidad:		; Letra - 0x40
	dec de			;0189   ; la letra
	ld a,(de)			;018a
	sub 040h		;018b   ; A = 1
	ld (hl),a			;018d   ; al FCB
	inc de			;018e   ; tras los dos puntos
	inc de			;018f
	ret			;0190
nombre:		; Hasta 8 letras o el punto
	ld b,008h		;0191
letra:
	ld a,(de)			;0193
	cp 02eh		;0194   ; el punto
	jr z,punto		;0196
	ld (hl),a			;0198   ; copia
	inc de			;0199
	inc hl			;019a
	djnz letra		;019b   ; hasta 8
	ret			;019d
punto:		; Salta el punto
	inc de			;019e
	ret			;019f
extension:		; Hasta 3 letras
	ld b,003h		;01a0
letra_ext:
	ld a,(de)			;01a2
	or a			;01a3   ; el 0 del final
	ret z			;01a4
	cp 00dh		;01a5   ; retorno
	ret z			;01a7
	ld (hl),a			;01a8   ; copia
	inc de			;01a9
	inc hl			;01aa
	djnz letra_ext		;01ab   ; hasta 3
	ret			;01ad
abre:		; BDOS 0x0F; acarreo si falla
	ld de,001dch		;01ae
	ld c,00fh		;01b1   ; abrir
	call 0f37dh		;01b3   ; el BDOS
	or a			;01b6
	ret z			;01b7   ; bien
	scf			;01b8   ; error
	ret			;01b9
lee:		; BDOS 0x1A y 0x14 de 128 en 128
	ld de,(00080h)		;01ba
	ld c,01ah		;01be   ; DMA
	call 0f37dh		;01c0
	ld de,001dch		;01c3   ; el FCB
	ld c,014h		;01c6   ; lectura secuencial
	call 0f37dh		;01c8
	or a			;01cb
	jr nz,fin		;01cc   ; final
	ld hl,(00080h)		;01ce   ; donde iba
	ld de,00080h		;01d1   ; 128 mas alla
	add hl,de			;01d4
	ld (00080h),hl		;01d5
	jr lee		;01d8   ; siguiente
fin:		; A = 0
	xor a			;01da
	ret			;01db

; ----------------------------------------------------------------------
; DATOS sin identificar  0x01dc..0x0200  (36 bytes)

; ----------------------------------------------------------------------
; El FCB (36 bytes)
; ----------------------------------------------------------------------
DATA_01DC:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01ec  ................
	defb 000h,000h,000h,000h	; 01fc
