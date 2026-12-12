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


L_0100:
	di			;0100
	ld hl,08000h		;0101
	ld de,00115h		;0104
	call L_0133		;0107
	or a			;010a
	jr z,L_010F		;010b
L_010D:
	jr L_010D		;010d
L_010F:
	ld c,030h		;010f
	call L_011E		;0111
	ret			;0114

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0115..0x011e  (9 bytes)
DATA_0115:
	defb 042h,053h,045h,043h,02eh,043h,04fh,04dh,000h	; 0115  BSEC.COM.

; ======================================================================
; CODIGO 0x011e..0x01dc  (190 bytes)
; ======================================================================


L_011E:
	push bc			;011e
	ld de,08000h		;011f
	ld c,01ah		;0122
	call 0f37dh		;0124
	ld de,00000h		;0127
	ld h,001h		;012a
	ld l,000h		;012c
	pop bc			;012e
	call 0f37dh		;012f
	ret			;0132
L_0133:
	ld (00080h),hl		;0133
	push de			;0136
	call L_0152		;0137
	pop de			;013a
	call L_016E		;013b
	jp c,L_014C		;013e
	call L_01AE		;0141
	jp c,L_014F		;0144
	call L_01BA		;0147
	xor a			;014a
	ret			;014b
L_014C:
	ld a,001h		;014c
	ret			;014e
L_014F:
	ld a,002h		;014f
	ret			;0151
L_0152:
	xor a			;0152
	ld hl,001dch		;0153
	ld de,001ddh		;0156
	ld bc,00023h		;0159
	ld (hl),a			;015c
	ldir		;015d
	ld a,020h		;015f
	ld hl,001ddh		;0161
	ld de,001deh		;0164
	ld bc,0000ah		;0167
	ld (hl),a			;016a
	ldir		;016b
	ret			;016d
L_016E:
	ld hl,001dch		;016e
	call L_0181		;0171
	ld hl,001ddh		;0174
	call L_0191		;0177
	ld hl,001e5h		;017a
	call L_01A0		;017d
	ret			;0180
L_0181:
	inc de			;0181
	ld a,(de)			;0182
	cp 03ah		;0183
	jr z,L_0189		;0185
	dec de			;0187
	ret			;0188
L_0189:
	dec de			;0189
	ld a,(de)			;018a
	sub 040h		;018b
	ld (hl),a			;018d
	inc de			;018e
	inc de			;018f
	ret			;0190
L_0191:
	ld b,008h		;0191
L_0193:
	ld a,(de)			;0193
	cp 02eh		;0194
	jr z,L_019E		;0196
	ld (hl),a			;0198
	inc de			;0199
	inc hl			;019a
	djnz L_0193		;019b
	ret			;019d
L_019E:
	inc de			;019e
	ret			;019f
L_01A0:
	ld b,003h		;01a0
L_01A2:
	ld a,(de)			;01a2
	or a			;01a3
	ret z			;01a4
	cp 00dh		;01a5
	ret z			;01a7
	ld (hl),a			;01a8
	inc de			;01a9
	inc hl			;01aa
	djnz L_01A2		;01ab
	ret			;01ad
L_01AE:
	ld de,001dch		;01ae
	ld c,00fh		;01b1
	call 0f37dh		;01b3
	or a			;01b6
	ret z			;01b7
	scf			;01b8
	ret			;01b9
L_01BA:
	ld de,(00080h)		;01ba
	ld c,01ah		;01be
	call 0f37dh		;01c0
	ld de,001dch		;01c3
	ld c,014h		;01c6
	call 0f37dh		;01c8
	or a			;01cb
	jr nz,L_01DA		;01cc
	ld hl,(00080h)		;01ce
	ld de,00080h		;01d1
	add hl,de			;01d4
	ld (00080h),hl		;01d5
	jr L_01BA		;01d8
L_01DA:
	xor a			;01da
	ret			;01db

; ----------------------------------------------------------------------
; DATOS sin identificar  0x01dc..0x0200  (36 bytes)
DATA_01DC:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01ec  ................
	defb 000h,000h,000h,000h	; 01fc
