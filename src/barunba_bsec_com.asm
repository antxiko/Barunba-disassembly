; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - bsec_com
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS sin identificar  0xc000..0xc01e  (30 bytes)

; ----------------------------------------------------------------------
; BSEC.COM: un sector de arranque (256 bytes, va en 0xC000) que NO es el del disco. Mismos datos del disco (BPB), pero el arranque es otro, mas sencillo: carga BOOT.COM en 0x0100 por FCB y salta alli. El sector 0 de verdad lee antes el sector 0x59E (el cargador) y desde alli carga BOOT.COM. MBSEC.COM es la herramienta que escribia este fichero en el sector 0: version anterior del arranque olvidada en el disco
; ----------------------------------------------------------------------
DATA_C000:
	defb 0ebh,000h,000h,042h,041h,052h,055h,04eh,042h,041h,000h,000h,002h,002h,001h,000h	; c000  ...BARUNBA......
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc036  (24 bytes)
; ======================================================================


arranque:		; La ROM lo llama con acarreo para arrancar (sin el, vuelve). Pila en 0xAA00, BOOT.COM en 0x0100 y a el; si no esta, se cuelga
	ret nc			;c01e   ; la primera llamada: vuelve
	nop			;c01f
	nop			;c020
	ld sp,0aa00h		;c021   ; la pila
	di			;c024   ; sin interrupciones
	ld hl,00100h		;c025   ; destino 0x0100
	ld de,0c036h		;c028   ; "BOOT.COM"
	call carga_fcb		;c02b   ; lo carga
	or a			;c02e   ; bien
	jr z,a_boot		;c02f
colgado:		; Error: se queda aqui
	jr colgado		;c031
a_boot:		; Salta a BOOT.COM
	jp 00100h		;c033

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc036..0xc03f  (9 bytes)

; ----------------------------------------------------------------------
; "BOOT.COM"
; ----------------------------------------------------------------------
DATA_C036:
	defb 042h,04fh,04fh,054h,02eh,043h,04fh,04dh,000h	; c036  BOOT.COM.

; ======================================================================
; CODIGO 0xc03f..0xc0e8  (169 bytes)
; ======================================================================


carga_fcb:		; Carga el fichero DE en HL por FCB (en 0x9000): A = 0 bien, 1 nombre malo, 2 no esta. El mismo codigo que BOOT 0x0392 y SYS
	ld (00080h),hl		;c03f   ; el destino
	push de			;c042   ; guarda el nombre
	call limpia_fcb		;c043   ; FCB a cero
	pop de			;c046   ; el nombre
	call nombre_fcb		;c047   ; el nombre al FCB
	jp c,mal_nombre		;c04a   ; mal nombre
	call abre		;c04d   ; abrirlo
	jp c,no_esta		;c050   ; no esta
	call lee		;c053   ; leerlo entero
	xor a			;c056   ; bien
	ret			;c057
mal_nombre:		; A = 1
	ld a,001h		;c058
	ret			;c05a
no_esta:		; A = 2
	ld a,002h		;c05b
	ret			;c05d
limpia_fcb:		; FCB a cero y el nombre a espacios
	xor a			;c05e
	ld hl,09000h		;c05f   ; el FCB en 0x9000
	ld de,09001h		;c062
	ld bc,00023h		;c065   ; 36 bytes
	ld (hl),a			;c068   ; a cero
	ldir		;c069
	ld a,020h		;c06b   ; espacios
	ld hl,09001h		;c06d
	ld de,09002h		;c070
	ld bc,0000ah		;c073   ; nombre y extension
	ld (hl),a			;c076
	ldir		;c077
	ret			;c079
nombre_fcb:		; "A:NOMBRE.EXT" al FCB
	ld hl,09000h		;c07a
	call unidad		;c07d   ; unidad
	ld hl,09001h		;c080
	call nombre		;c083   ; nombre
	ld hl,09009h		;c086
	call extension		;c089   ; extension
	ret			;c08c
unidad:		; Si hay "X:", la unidad
	inc de			;c08d   ; mira el segundo
	ld a,(de)			;c08e
	cp 03ah		;c08f   ; ":"
	jr z,pon_unidad		;c091
	dec de			;c093   ; no hay
	ret			;c094
pon_unidad:		; Letra - 0x40 = numero de unidad
	dec de			;c095   ; la letra
	ld a,(de)			;c096
	sub 040h		;c097   ; A = 1
	ld (hl),a			;c099   ; al FCB
	inc de			;c09a   ; tras los dos puntos
	inc de			;c09b
	ret			;c09c
nombre:		; Hasta 8 letras o el punto
	ld b,008h		;c09d
letra:
	ld a,(de)			;c09f
	cp 02eh		;c0a0   ; el punto
	jr z,punto		;c0a2
	ld (hl),a			;c0a4   ; copia
	inc de			;c0a5
	inc hl			;c0a6
	djnz letra		;c0a7   ; hasta 8
	ret			;c0a9
punto:		; Salta el punto
	inc de			;c0aa
	ret			;c0ab
extension:		; Hasta 3 letras; para en 0 o retorno
	ld b,003h		;c0ac
letra_ext:
	ld a,(de)			;c0ae
	or a			;c0af   ; el 0 del final
	ret z			;c0b0
	cp 00dh		;c0b1   ; retorno
	ret z			;c0b3
	ld (hl),a			;c0b4   ; copia
	inc de			;c0b5
	inc hl			;c0b6
	djnz letra_ext		;c0b7   ; hasta 3
	ret			;c0b9
abre:		; BDOS 0x0F (abrir FCB); acarreo si falla
	ld de,09000h		;c0ba
	ld c,00fh		;c0bd   ; abrir
	call 0f37dh		;c0bf   ; el BDOS de la ROM
	or a			;c0c2
	ret z			;c0c3   ; bien
	scf			;c0c4   ; error
	ret			;c0c5
lee:		; BDOS 0x1A (donde leer) y 0x14 (lectura secuencial), de 128 en 128 hasta el final
	ld de,(00080h)		;c0c6
	ld c,01ah		;c0ca   ; DMA
	call 0f37dh		;c0cc
	ld de,09000h		;c0cf   ; el FCB
	ld c,014h		;c0d2   ; lectura secuencial
	call 0f37dh		;c0d4
	or a			;c0d7
	jr nz,fin		;c0d8   ; final del fichero
	ld hl,(00080h)		;c0da   ; donde iba
	ld de,00080h		;c0dd   ; 128 mas alla
	add hl,de			;c0e0
	ld (00080h),hl		;c0e1   ; siguiente
	jr lee		;c0e4
fin:		; A = 0
	xor a			;c0e6
	ret			;c0e7

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc0e8..0xc100  (24 bytes)

; ----------------------------------------------------------------------
; Relleno 0xFF hasta los 256 bytes
; ----------------------------------------------------------------------
DATA_C0E8:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0f8  ........
