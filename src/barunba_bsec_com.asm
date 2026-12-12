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
DATA_C000:
	defb 0ebh,000h,000h,042h,041h,052h,055h,04eh,042h,041h,000h,000h,002h,002h,001h,000h	; c000  ...BARUNBA......
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc036  (24 bytes)
; ======================================================================


L_C01E:
	ret nc			;c01e
	nop			;c01f
	nop			;c020
	ld sp,0aa00h		;c021
	di			;c024
	ld hl,00100h		;c025
	ld de,0c036h		;c028
	call L_C03F		;c02b
	or a			;c02e
	jr z,L_C033		;c02f
L_C031:
	jr L_C031		;c031
L_C033:
	jp 00100h		;c033

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc036..0xc03f  (9 bytes)
DATA_C036:
	defb 042h,04fh,04fh,054h,02eh,043h,04fh,04dh,000h	; c036  BOOT.COM.

; ======================================================================
; CODIGO 0xc03f..0xc0e8  (169 bytes)
; ======================================================================


L_C03F:
	ld (00080h),hl		;c03f
	push de			;c042
	call L_C05E		;c043
	pop de			;c046
	call L_C07A		;c047
	jp c,L_C058		;c04a
	call L_C0BA		;c04d
	jp c,L_C05B		;c050
	call L_C0C6		;c053
	xor a			;c056
	ret			;c057
L_C058:
	ld a,001h		;c058
	ret			;c05a
L_C05B:
	ld a,002h		;c05b
	ret			;c05d
L_C05E:
	xor a			;c05e
	ld hl,09000h		;c05f
	ld de,09001h		;c062
	ld bc,00023h		;c065
	ld (hl),a			;c068
	ldir		;c069
	ld a,020h		;c06b
	ld hl,09001h		;c06d
	ld de,09002h		;c070
	ld bc,0000ah		;c073
	ld (hl),a			;c076
	ldir		;c077
	ret			;c079
L_C07A:
	ld hl,09000h		;c07a
	call L_C08D		;c07d
	ld hl,09001h		;c080
	call L_C09D		;c083
	ld hl,09009h		;c086
	call L_C0AC		;c089
	ret			;c08c
L_C08D:
	inc de			;c08d
	ld a,(de)			;c08e
	cp 03ah		;c08f
	jr z,L_C095		;c091
	dec de			;c093
	ret			;c094
L_C095:
	dec de			;c095
	ld a,(de)			;c096
	sub 040h		;c097
	ld (hl),a			;c099
	inc de			;c09a
	inc de			;c09b
	ret			;c09c
L_C09D:
	ld b,008h		;c09d
L_C09F:
	ld a,(de)			;c09f
	cp 02eh		;c0a0
	jr z,L_C0AA		;c0a2
	ld (hl),a			;c0a4
	inc de			;c0a5
	inc hl			;c0a6
	djnz L_C09F		;c0a7
	ret			;c0a9
L_C0AA:
	inc de			;c0aa
	ret			;c0ab
L_C0AC:
	ld b,003h		;c0ac
L_C0AE:
	ld a,(de)			;c0ae
	or a			;c0af
	ret z			;c0b0
	cp 00dh		;c0b1
	ret z			;c0b3
	ld (hl),a			;c0b4
	inc de			;c0b5
	inc hl			;c0b6
	djnz L_C0AE		;c0b7
	ret			;c0b9
L_C0BA:
	ld de,09000h		;c0ba
	ld c,00fh		;c0bd
	call 0f37dh		;c0bf
	or a			;c0c2
	ret z			;c0c3
	scf			;c0c4
	ret			;c0c5
L_C0C6:
	ld de,(00080h)		;c0c6
	ld c,01ah		;c0ca
	call 0f37dh		;c0cc
	ld de,09000h		;c0cf
	ld c,014h		;c0d2
	call 0f37dh		;c0d4
	or a			;c0d7
	jr nz,L_C0E6		;c0d8
	ld hl,(00080h)		;c0da
	ld de,00080h		;c0dd
	add hl,de			;c0e0
	ld (00080h),hl		;c0e1
	jr L_C0C6		;c0e4
L_C0E6:
	xor a			;c0e6
	ret			;c0e7

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc0e8..0xc100  (24 bytes)
DATA_C0E8:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0f8  ........
