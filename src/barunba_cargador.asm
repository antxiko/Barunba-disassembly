; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c200


; ======================================================================
; CODIGO 0xc200..0xc20e  (14 bytes)
; ======================================================================


L_C200:
	ld hl,0c21fh		;c200
	ld de,0c01fh		;c203
	ld bc,000e0h		;c206
	ldir		;c209
	jp 0c01fh		;c20b

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc20e..0xc21f  (17 bytes)
DATA_C20E:
	defb 001h,000h,002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c20e  ...p............
	defb 0d0h	; c21e

; ======================================================================
; CODIGO 0xc21f..0xc236  (23 bytes)
; ======================================================================


L_C21F:
	nop			;c21f
	nop			;c220
	ld sp,0aa00h		;c221
	di			;c224
	ld hl,00100h		;c225
	ld de,0c036h		;c228
	call 0c03fh		;c22b
	or a			;c22e
	jr z,L_C233		;c22f
L_C231:
	jr L_C231		;c231
L_C233:
	jp 00100h		;c233

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc236..0xc23f  (9 bytes)
DATA_C236:
	defb 042h,04fh,04fh,054h,02eh,043h,04fh,04dh,000h	; c236  BOOT.COM.

; ======================================================================
; CODIGO 0xc23f..0xc2e8  (169 bytes)
; ======================================================================


L_C23F:
	ld (00080h),hl		;c23f
	push de			;c242
	call 0c05eh		;c243
	pop de			;c246
	call 0c07ah		;c247
	jp c,0c058h		;c24a
	call 0c0bah		;c24d
	jp c,0c05bh		;c250
	call 0c0c6h		;c253
	xor a			;c256
	ret			;c257
L_C258:
	ld a,001h		;c258
	ret			;c25a
L_C25B:
	ld a,002h		;c25b
	ret			;c25d
L_C25E:
	xor a			;c25e
	ld hl,09000h		;c25f
	ld de,09001h		;c262
	ld bc,00023h		;c265
	ld (hl),a			;c268
	ldir		;c269
	ld a,020h		;c26b
	ld hl,09001h		;c26d
	ld de,09002h		;c270
	ld bc,0000ah		;c273
	ld (hl),a			;c276
	ldir		;c277
	ret			;c279
L_C27A:
	ld hl,09000h		;c27a
	call 0c08dh		;c27d
	ld hl,09001h		;c280
	call 0c09dh		;c283
	ld hl,09009h		;c286
	call 0c0ach		;c289
	ret			;c28c
L_C28D:
	inc de			;c28d
	ld a,(de)			;c28e
	cp 03ah		;c28f
	jr z,L_C295		;c291
	dec de			;c293
	ret			;c294
L_C295:
	dec de			;c295
	ld a,(de)			;c296
	sub 040h		;c297
	ld (hl),a			;c299
	inc de			;c29a
	inc de			;c29b
	ret			;c29c
L_C29D:
	ld b,008h		;c29d
L_C29F:
	ld a,(de)			;c29f
	cp 02eh		;c2a0
	jr z,L_C2AA		;c2a2
	ld (hl),a			;c2a4
	inc de			;c2a5
	inc hl			;c2a6
	djnz L_C29F		;c2a7
	ret			;c2a9
L_C2AA:
	inc de			;c2aa
	ret			;c2ab
L_C2AC:
	ld b,003h		;c2ac
L_C2AE:
	ld a,(de)			;c2ae
	or a			;c2af
	ret z			;c2b0
	cp 00dh		;c2b1
	ret z			;c2b3
	ld (hl),a			;c2b4
	inc de			;c2b5
	inc hl			;c2b6
	djnz L_C2AE		;c2b7
	ret			;c2b9
L_C2BA:
	ld de,09000h		;c2ba
	ld c,00fh		;c2bd
	call 0f37dh		;c2bf
	or a			;c2c2
	ret z			;c2c3
	scf			;c2c4
	ret			;c2c5
L_C2C6:
	ld de,(00080h)		;c2c6
	ld c,01ah		;c2ca
	call 0f37dh		;c2cc
	ld de,09000h		;c2cf
	ld c,014h		;c2d2
	call 0f37dh		;c2d4
	or a			;c2d7
	jr nz,L_C2E6		;c2d8
	ld hl,(00080h)		;c2da
	ld de,00080h		;c2dd
	add hl,de			;c2e0
	ld (00080h),hl		;c2e1
	jr L_C2C6		;c2e4
L_C2E6:
	xor a			;c2e6
	ret			;c2e7

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc2e8..0xc400  (280 bytes)
DATA_C2E8:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c2e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c2f8  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c308  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c318  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c328  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c338  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c348  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c358  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c368  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c378  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c388  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c398  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c3a8  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c3b8  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c3c8  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c3d8  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c3e8  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c3f8  ........
