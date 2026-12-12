; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - boot_com
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ======================================================================
; CODIGO 0x0100..0x018b  (139 bytes)
; ======================================================================


L_0100:
	di			;0100
	ld sp,0d600h		;0101
	call L_0124		;0104
	call L_0368		;0107
	call L_0372		;010a
	call L_028E		;010d
	call 0c006h		;0110
	di			;0113
	call L_02B7		;0114
	ld a,000h		;0117
	ld (0d009h),a		;0119
	ld a,001h		;011c
	ld (0d00ah),a		;011e
	jp 0d04ah		;0121
L_0124:
	ld a,(0fcc1h)		;0124
	ld (0028ah),a		;0127
	ld a,(0fcc1h)		;012a
	ld hl,0002dh		;012d
	call 0000ch		;0130   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0fb08h),a		;0133
	or a			;0136
	jr z,L_013D		;0137
	ld a,004h		;0139
	jr L_013F		;013b
L_013D:
	ld a,002h		;013d
L_013F:
	ld (0fcafh),a		;013f
	ld a,(0fcafh)		;0142
	ld hl,0005fh		;0145
	ld (0028bh),hl		;0148
	call L_0289		;014b
	ld hl,00069h		;014e
	ld (0028bh),hl		;0151
	call L_0289		;0154
	ld a,001h		;0157
	ld (0f3e9h),a		;0159
	ld (0f3eah),a		;015c
	ld (0f3ebh),a		;015f
	ld a,(0fcafh)		;0162
	ld hl,00062h		;0165
	ld (0028bh),hl		;0168
	call L_0289		;016b
	di			;016e
	ld a,(0f342h)		;016f
	ld hl,04000h		;0172
	call 00024h		;0175   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0f343h)		;0178
	ld hl,08000h		;017b
	call 00024h		;017e   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,00041h		;0181
	ld (0028bh),hl		;0184
	call L_0289		;0187
	ret			;018a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x018b..0x0289  (254 bytes)
DATA_018B:
	defb 021h,0c6h,000h,022h,08bh,002h,021h,007h,008h,0cdh,089h,002h,021h,0e9h,001h,0cdh	; 018b  !.."..!.....!...
	defb 0d8h,001h,021h,0c6h,000h,022h,08bh,002h,021h,00fh,008h,0cdh,089h,002h,021h,0f9h	; 019b  ..!.."..!.....!.
	defb 001h,0cdh,0d8h,001h,03eh,001h,0f5h,032h,0e9h,0f3h,03eh,001h,032h,0eah,0f3h,032h	; 01ab  ....>..2..>.2..2
	defb 0ebh,0f3h,03ah,0afh,0fch,021h,062h,000h,022h,08bh,002h,0cdh,089h,002h,021h,000h	; 01bb  ..:..!b.".....!.
	defb 020h,02bh,07ch,0b5h,020h,0fbh,0f1h,03ch,0feh,010h,020h,0dah,0c9h,07eh,0b7h,0c8h	; 01cb   +|. ..<.. ..~..
	defb 023h,0e5h,021h,0a2h,000h,022h,08bh,002h,0cdh,089h,002h,0e1h,018h,0efh,05ah,061h	; 01db  #.!.."........Za
	defb 070h,020h,063h,06fh,072h,070h,06fh,072h,061h,074h,069h,06fh,06eh,000h,020h,020h	; 01eb  p corporation.
	defb 020h,020h,020h,04eh,061h,06dh,063h,06fh,074h,020h,020h,020h,020h,000h,0f3h,03ah	; 01fb     Namcot    ..:
	defb 001h,0fbh,021h,000h,040h,0cdh,024h,000h,0c9h,03eh,002h,00eh,000h,006h,010h,0f5h	; 020b  ..!.@.$..>......
	defb 0e5h,079h,0cdh,07fh,002h,0feh,04fh,020h,01bh,079h,023h,0cdh,07fh,002h,0feh,050h	; 021b  .y....O .y#....P
	defb 020h,012h,079h,023h,0cdh,07fh,002h,0feh,04ch,020h,009h,079h,023h,0cdh,07fh,002h	; 022b   .y#....L .y#...
	defb 0feh,04ch,028h,00dh,0e1h,00ch,010h,0d8h,0f1h,00eh,080h,03dh,020h,0cfh,03eh,0ffh	; 023b  .L(........= .>.
	defb 0c9h,0e1h,0f1h,079h,0c9h,03eh,002h,00eh,000h,006h,010h,0f5h,079h,01eh,076h,0cdh	; 024b  ...y.>......y.v.
	defb 073h,002h,0cdh,07fh,002h,0feh,076h,028h,00ch,00ch,010h,0f0h,0f1h,00eh,080h,03dh	; 025b  s.....v(.......=
	defb 020h,0e7h,03eh,0ffh,0c9h,0f1h,079h,0c9h,0e5h,0d5h,0c5h,0f5h,0cdh,014h,000h,0f1h	; 026b   .>...y.........
	defb 0c1h,0d1h,0e1h,0c9h,0e5h,0d5h,0c5h,0cdh,00ch,000h,0c1h,0d1h,0e1h,0c9h	; 027b  ..............

; ======================================================================
; CODIGO 0x0289..0x02d6  (77 bytes)
; ======================================================================


L_0289:
	rst 30h			;0289
	nop			;028a
	nop			;028b
	nop			;028c
	ret			;028d
L_028E:
	ld a,(0fcc1h)		;028e
	ld hl,00006h		;0291
	call 0000ch		;0294   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0d039h),a		;0297
	inc a			;029a
	ld (0d03ah),a		;029b
	ld a,(0fcc1h)		;029e
	ld hl,00007h		;02a1
	call 0000ch		;02a4   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0d034h),a		;02a7
	inc a			;02aa
	ld (0d035h),a		;02ab
	inc a			;02ae
	ld (0d036h),a		;02af
	inc a			;02b2
	ld (0d038h),a		;02b3
	ret			;02b6
L_02B7:
	di			;02b7
	call L_02E2		;02b8
	call L_02C4		;02bb
	ld hl,0fd9ah		;02be
	ld (hl),0c9h		;02c1
	ret			;02c3
L_02C4:
	ld hl,0c000h		;02c4
	ld (00039h),hl		;02c7
	ld a,0c3h		;02ca
	ld (0fd9fh),a		;02cc
	ld hl,0c003h		;02cf
	ld (0fda0h),hl		;02d2
	ret			;02d5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02d6..0x02e2  (12 bytes)
DATA_02D6:
	defb 021h,0f9h,002h,011h,038h,000h,001h,003h,000h,0edh,0b0h,0c9h	; 02d6  !...8.......

; ======================================================================
; CODIGO 0x02e2..0x02f9  (23 bytes)
; ======================================================================


L_02E2:
	ld hl,00038h		;02e2
	ld de,002f9h		;02e5
	ld bc,00003h		;02e8
	ldir		;02eb
	ld hl,0fd9fh		;02ed
	ld de,0c02ah		;02f0
	ld bc,00005h		;02f3
	ldir		;02f6
	ret			;02f8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02f9..0x0312  (25 bytes)
DATA_02F9:
	defb 000h,000h,000h,0c9h,0c5h,011h,000h,080h,00eh,01ah,0cdh,07dh,0f3h,011h,00dh,000h	; 02f9  ...........}....
	defb 026h,001h,02eh,000h,0c1h,0cdh,07dh,0f3h,0c9h	; 0309  &.....}..

; ======================================================================
; CODIGO 0x0312..0x0351  (63 bytes)
; ======================================================================


L_0312:
	di			;0312
	push hl			;0313
	push de			;0314
	push hl			;0315
	push de			;0316
	ld hl,00356h		;0317
	ld (hl),000h		;031a
	ld d,h			;031c
	ld e,l			;031d
	inc de			;031e
	ld bc,0000ch		;031f
	ldir		;0322
	pop hl			;0324
	ld de,00356h		;0325
	ld bc,00009h		;0328
	ldir		;032b
	ld hl,00356h		;032d
	xor a			;0330
	ld bc,00008h		;0331
	cpir		;0334
	dec hl			;0336
	ex de,hl			;0337
	ld hl,00351h		;0338
	ld bc,00005h		;033b
	ldir		;033e
	pop hl			;0340
	ld de,00356h		;0341
	call L_0392		;0344
	or a			;0347
	jr z,L_034E		;0348
	cp 003h		;034a
	jr c,$+23		;034c
L_034E:
	pop de			;034e
	pop hl			;034f
	ret			;0350

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0351..0x0363  (18 bytes)
DATA_0351:
	defb 02eh,043h,04fh,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0351  .COM............
	defb 000h,000h	; 0361

; ======================================================================
; CODIGO 0x0363..0x0367  (4 bytes)
; ======================================================================


L_0363:
	pop de			;0363
	pop hl			;0364
L_0365:
	jr L_0365		;0365

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0367..0x0368  (1 bytes)
DATA_0367:
	defb 0c9h	; 0367

; ======================================================================
; CODIGO 0x0368..0x037c  (20 bytes)
; ======================================================================


L_0368:
	ld hl,0c000h		;0368
	ld de,00386h		;036b
	call L_0312		;036e
	ret			;0371
L_0372:
	ld hl,0d000h		;0372
	ld de,0038ah		;0375
	call L_0312		;0378
	ret			;037b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x037c..0x0392  (22 bytes)
DATA_037C:
	defb 021h,000h,0b0h,011h,08eh,003h,0cdh,012h,003h,0c9h,050h,053h,047h,000h,053h,059h	; 037c  !.........PSG.SY
	defb 053h,000h,042h,047h,04dh,031h	; 038c

; ======================================================================
; CODIGO 0x0392..0x043b  (169 bytes)
; ======================================================================


L_0392:
	ld (00080h),hl		;0392
	push de			;0395
	call L_03B1		;0396
	pop de			;0399
	call L_03CD		;039a
	jp c,L_03AB		;039d
	call L_040D		;03a0
	jp c,L_03AE		;03a3
	call L_0419		;03a6
	xor a			;03a9
	ret			;03aa
L_03AB:
	ld a,001h		;03ab
	ret			;03ad
L_03AE:
	ld a,002h		;03ae
	ret			;03b0
L_03B1:
	xor a			;03b1
	ld hl,0043bh		;03b2
	ld de,0043ch		;03b5
	ld bc,00023h		;03b8
	ld (hl),a			;03bb
	ldir		;03bc
	ld a,020h		;03be
	ld hl,0043ch		;03c0
	ld de,0043dh		;03c3
	ld bc,0000ah		;03c6
	ld (hl),a			;03c9
	ldir		;03ca
	ret			;03cc
L_03CD:
	ld hl,0043bh		;03cd
	call L_03E0		;03d0
	ld hl,0043ch		;03d3
	call L_03F0		;03d6
	ld hl,00444h		;03d9
	call L_03FF		;03dc
	ret			;03df
L_03E0:
	inc de			;03e0
	ld a,(de)			;03e1
	cp 03ah		;03e2
	jr z,L_03E8		;03e4
	dec de			;03e6
	ret			;03e7
L_03E8:
	dec de			;03e8
	ld a,(de)			;03e9
	sub 040h		;03ea
	ld (hl),a			;03ec
	inc de			;03ed
	inc de			;03ee
	ret			;03ef
L_03F0:
	ld b,008h		;03f0
L_03F2:
	ld a,(de)			;03f2
	cp 02eh		;03f3
	jr z,L_03FD		;03f5
	ld (hl),a			;03f7
	inc de			;03f8
	inc hl			;03f9
	djnz L_03F2		;03fa
	ret			;03fc
L_03FD:
	inc de			;03fd
	ret			;03fe
L_03FF:
	ld b,003h		;03ff
L_0401:
	ld a,(de)			;0401
	or a			;0402
	ret z			;0403
	cp 00dh		;0404
	ret z			;0406
	ld (hl),a			;0407
	inc de			;0408
	inc hl			;0409
	djnz L_0401		;040a
	ret			;040c
L_040D:
	ld de,0043bh		;040d
	ld c,00fh		;0410
	call 0f37dh		;0412
	or a			;0415
	ret z			;0416
	scf			;0417
	ret			;0418
L_0419:
	ld de,(00080h)		;0419
	ld c,01ah		;041d
	call 0f37dh		;041f
	ld de,0043bh		;0422
	ld c,014h		;0425
	call 0f37dh		;0427
	or a			;042a
	jr nz,L_0439		;042b
	ld hl,(00080h)		;042d
	ld de,00080h		;0430
	add hl,de			;0433
	ld (00080h),hl		;0434
	jr L_0419		;0437
L_0439:
	xor a			;0439
	ret			;043a
