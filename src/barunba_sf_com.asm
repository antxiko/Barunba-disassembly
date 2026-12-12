; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - sf_com
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_2D33:	equ 0x02d33

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l1c00h:	equ 0x01c00
l3ad4h:	equ 0x03ad4
l3da4h:	equ 0x03da4

; ======================================================================
; CODIGO 0x0100..0x013f  (63 bytes)
; ======================================================================


L_0100:
	jp L_0145		;0100
L_0103:
	jp L_016F		;0103
L_0106:
	jp L_02B2		;0106
L_0109:
	jp L_0145		;0109
L_010C:
	jp L_2C7C		;010c
L_010F:
	jp L_2E06		;010f
L_0112:
	jp L_2E48		;0112
L_0115:
	jp L_014D		;0115
L_0118:
	jp L_2EF1		;0118
L_011B:
	jp L_59BE		;011b
L_011E:
	jp L_56A4		;011e
L_0121:
	jp L_55E9		;0121
L_0124:
	jp L_2C66		;0124
L_0127:
	jp L_0144		;0127
L_012A:
	jp L_0144		;012a
L_012D:
	jp L_0144		;012d
L_0130:
	jp L_0144		;0130
L_0133:
	jp L_0144		;0133
L_0136:
	jp L_0144		;0136
L_0139:
	jp L_43D1		;0139
L_013C:
	jp L_4437		;013c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x013f..0x0144  (5 bytes)
DATA_013F:
	defb 000h,000h,000h,000h,000h	; 013f

; ======================================================================
; CODIGO 0x0144..0x0283  (319 bytes)
; ======================================================================


L_0144:
	ld a,a			;0144
L_0145:
	call L_016F		;0145
	call L_019F		;0148
	ei			;014b
	ret			;014c
L_014D:
	di			;014d
	ld sp,0da00h		;014e
	ld a,(06362h)		;0151
	or a			;0154
	jr z,L_015D		;0155
	ld a,(0c03ch)		;0157
	or a			;015a
	jr z,L_0169		;015b
L_015D:
	ld a,(0c03ch)		;015d
	cp 006h		;0160
	jr c,L_0166		;0162
	ld a,001h		;0164
L_0166:
	ld (06362h),a		;0166
L_0169:
	call L_0145		;0169
	jp L_02B2		;016c
L_016F:
	di			;016f
	ld a,(0fcc1h)		;0170
	ld (02de4h),a		;0173
	ld a,001h		;0176
	ld (0c03dh),a		;0178
	ld a,0ffh		;017b
	ld (0c043h),a		;017d
	xor a			;0180
	ld (0c03eh),a		;0181
	ld hl,06544h		;0184
	ld e,017h		;0187
	ld d,000h		;0189
	add hl,de			;018b
	ld (0c023h),hl		;018c
	ld a,022h		;018f
	ld (0c03fh),a		;0191
	ld a,028h		;0194
	ld (0c027h),a		;0196
	ld a,001h		;0199
	ld (0c041h),a		;019b
	ret			;019e
L_019F:
	di			;019f
	ld a,001h		;01a0
	ld (021c1h),a		;01a2
	ld a,(0fb08h)		;01a5
	or a			;01a8
	jr z,L_01AF		;01a9
	ld a,004h		;01ab
	jr L_01B1		;01ad
L_01AF:
	ld a,002h		;01af
L_01B1:
	call L_214D		;01b1
	di			;01b4
	push bc			;01b5
	ld b,000h		;01b6
	ld a,(0d035h)		;01b8
	ld c,a			;01bb
	out (c),b		;01bc
	ld a,080h		;01be
	or 007h		;01c0
	out (c),a		;01c2
	pop bc			;01c4
	push bc			;01c5
	ld b,000h		;01c6
	ld a,(0d035h)		;01c8
	ld c,a			;01cb
	out (c),b		;01cc
	ld a,080h		;01ce
	or 02dh		;01d0
	out (c),a		;01d2
	pop bc			;01d4
	push bc			;01d5
	ld b,006h		;01d6
	ld a,(0d035h)		;01d8
	ld c,a			;01db
	out (c),b		;01dc
	ld a,080h		;01de
	or 002h		;01e0
	out (c),a		;01e2
	pop bc			;01e4
	push bc			;01e5
	ld b,003h		;01e6
	ld a,(0d035h)		;01e8
	ld c,a			;01eb
	out (c),b		;01ec
	ld a,080h		;01ee
	or 004h		;01f0
	out (c),a		;01f2
	pop bc			;01f4
	push bc			;01f5
	ld b,0ffh		;01f6
	ld a,(0d035h)		;01f8
	ld c,a			;01fb
	out (c),b		;01fc
	ld a,080h		;01fe
	or 003h		;0200
	out (c),a		;0202
	pop bc			;0204
	push bc			;0205
	ld b,000h		;0206
	ld a,(0d035h)		;0208
	ld c,a			;020b
	out (c),b		;020c
	ld a,080h		;020e
	or 00ah		;0210
	out (c),a		;0212
	pop bc			;0214
	push bc			;0215
	ld b,007h		;0216
	ld a,(0d035h)		;0218
	ld c,a			;021b
	out (c),b		;021c
	ld a,080h		;021e
	or 006h		;0220
	out (c),a		;0222
	pop bc			;0224
	push bc			;0225
	ld b,03fh		;0226
	ld a,(0d035h)		;0228
	ld c,a			;022b
	out (c),b		;022c
	ld a,080h		;022e
	or 005h		;0230
	out (c),a		;0232
	pop bc			;0234
	push bc			;0235
	ld b,000h		;0236
	ld a,(0d035h)		;0238
	ld c,a			;023b
	out (c),b		;023c
	ld a,080h		;023e
	or 00bh		;0240
	out (c),a		;0242
	pop bc			;0244
	push bc			;0245
	ld b,00ah		;0246
	ld a,(0d035h)		;0248
	ld c,a			;024b
	out (c),b		;024c
	ld a,080h		;024e
	or 008h		;0250
	out (c),a		;0252
	pop bc			;0254
	call L_21C5		;0255
	ret			;0258
L_0259:
	push ix		;0259
	add a,a			;025b
	ld e,a			;025c
	ld d,000h		;025d
	ld hl,0b000h		;025f
	add hl,de			;0262
	ld e,(hl)			;0263
	inc hl			;0264
	ld d,(hl)			;0265
	ex de,hl			;0266
	di			;0267
	call 0c009h		;0268
	pop ix		;026b
	ret			;026d
L_026E:
	push ix		;026e
	add a,a			;0270
	ld e,a			;0271
	ld d,000h		;0272
	ld hl,0b080h		;0274
	add hl,de			;0277
	ld e,(hl)			;0278
	inc hl			;0279
	ld d,(hl)			;027a
	ex de,hl			;027b
	di			;027c
	call 0c00fh		;027d
	pop ix		;0280
	ret			;0282

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0283..0x0289  (6 bytes)
DATA_0283:
	defb 0f3h,022h,01eh,0c0h,0fbh,0c9h	; 0283

; ======================================================================
; CODIGO 0x0289..0x02ac  (35 bytes)
; ======================================================================


L_0289:
	push bc			;0289
	push af			;028a
	di			;028b
	call 0c006h		;028c
	ld hl,0f900h		;028f
	ld (0c020h),hl		;0292
	pop af			;0295
	pop bc			;0296
	ld (0c01eh),bc		;0297
	add a,a			;029b
	ld e,a			;029c
	ld d,000h		;029d
	ld hl,0b000h		;029f
	add hl,de			;02a2
	ld e,(hl)			;02a3
	inc hl			;02a4
	ld d,(hl)			;02a5
	ex de,hl			;02a6
	call 0c009h		;02a7
	ei			;02aa
	ret			;02ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02ac..0x02b2  (6 bytes)
DATA_02AC:
	defb 0cdh,01bh,0c0h,0c0h,018h,0fah	; 02ac

; ======================================================================
; CODIGO 0x02b2..0x02c5  (19 bytes)
; ======================================================================


L_02B2:
	call L_121B		;02b2
L_02B5:
	call L_17B6		;02b5
L_02B8:
	call L_02EB		;02b8
	call L_02DA		;02bb
	call L_0429		;02be
	ei			;02c1
	jp L_02B8		;02c2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02c5..0x02da  (21 bytes)
DATA_02C5:
	defb 0cdh,0ebh,002h,0cdh,0dah,002h,0cdh,029h,004h,0c9h,003h,000h,001h,00fh,003h,001h	; 02c5  .......)........
	defb 001h,001h,019h,003h,003h	; 02d5

; ======================================================================
; CODIGO 0x02da..0x0335  (91 bytes)
; ======================================================================


L_02DA:
	ei			;02da
	ld a,(0cff5h)		;02db
	ld hl,002d8h		;02de
	cp (hl)			;02e1
	ret c			;02e2
	xor a			;02e3
	ld (0cff5h),a		;02e4
	call L_4A08		;02e7
	ret			;02ea
L_02EB:
	ei			;02eb
	ld a,(064e7h)		;02ec
	or a			;02ef
	jr z,L_030B		;02f0
	cp 0ffh		;02f2
	ret z			;02f4
	ld a,(0cff7h)		;02f5
	ld hl,002d7h		;02f8
	cp (hl)			;02fb
	jr c,L_030B		;02fc
	xor a			;02fe
	ld (0cff7h),a		;02ff
	ld (0cff9h),a		;0302
	ld a,001h		;0305
	call L_51B0		;0307
	ret			;030a
L_030B:
	ld a,(0cff9h)		;030b
	ld hl,002d3h		;030e
	cp (hl)			;0311
	ret c			;0312
	xor a			;0313
	ld (0cff9h),a		;0314
	call L_51B0		;0317
	ret			;031a
L_031B:
	ld a,(064dah)		;031b
	ld b,a			;031e
	inc a			;031f
	cp 004h		;0320
	jr nz,L_0326		;0322
	ld a,000h		;0324
L_0326:
	jr L_0328		;0326
L_0328:
	ld (064dah),a		;0328
	ld a,039h		;032b
	call L_026E		;032d
	ei			;0330
	call L_0358		;0331
	ret			;0334

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0335..0x033a  (5 bytes)
DATA_0335:
	defb 0cdh,03ah,003h,0c9h,000h	; 0335

; ======================================================================
; CODIGO 0x033a..0x0356  (28 bytes)
; ======================================================================


L_033A:
	call L_033E		;033a
	ret			;033d
L_033E:
	ld a,(0699ah)		;033e
	add a,a			;0341
	ld l,a			;0342
	ld h,000h		;0343
	ld de,(00356h)		;0345
	add hl,de			;0349
	ld e,(hl)			;034a
	inc hl			;034b
	ld d,(hl)			;034c
	ld b,004h		;034d
	ld hl,00028h		;034f
	call L_0372		;0352
	ret			;0355

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0356..0x0358  (2 bytes)
DATA_0356:
	defb 000h,000h	; 0356

; ======================================================================
; CODIGO 0x0358..0x03d3  (123 bytes)
; ======================================================================


L_0358:
	ld a,(064dah)		;0358
	add a,a			;035b
	ld e,a			;035c
	ld d,000h		;035d
	ld hl,00fe0h		;035f
	add hl,de			;0362
	ld e,(hl)			;0363
	inc hl			;0364
	ld d,(hl)			;0365
	ld hl,01008h		;0366
	ld b,004h		;0369
	call L_03D5		;036b
	call L_0586		;036e
	ret			;0371
L_0372:
	ld (003d3h),hl		;0372
	ex de,hl			;0375
L_0376:
	push hl			;0376
	push bc			;0377
	ld e,(hl)			;0378
	ld d,000h		;0379
	ex de,hl			;037b
	add hl,hl			;037c
	add hl,hl			;037d
	add hl,hl			;037e
	ld de,0078bh		;037f
	add hl,de			;0382
	push hl			;0383
	ld de,(003d3h)		;0384
	ld b,003h		;0388
L_038A:
	push hl			;038a
	push de			;038b
	push bc			;038c
	ld bc,00008h		;038d
	xor a			;0390
	call L_225E		;0391
	ei			;0394
	pop bc			;0395
	pop de			;0396
	ld hl,00800h		;0397
	add hl,de			;039a
	ex de,hl			;039b
	pop hl			;039c
	djnz L_038A		;039d
	ld hl,(003d3h)		;039f
	ld de,02000h		;03a2
	add hl,de			;03a5
	ex de,hl			;03a6
	pop hl			;03a7
	ld bc,00428h		;03a8
	add hl,bc			;03ab
	ld b,003h		;03ac
L_03AE:
	push hl			;03ae
	push de			;03af
	push bc			;03b0
	ld bc,00008h		;03b1
	xor a			;03b4
	call L_225E		;03b5
	ei			;03b8
	pop bc			;03b9
	pop de			;03ba
	ld hl,00800h		;03bb
	add hl,de			;03be
	ex de,hl			;03bf
	pop hl			;03c0
	djnz L_03AE		;03c1
	ld hl,(003d3h)		;03c3
	ld de,00008h		;03c6
	add hl,de			;03c9
	ld (003d3h),hl		;03ca
	pop bc			;03cd
	pop hl			;03ce
	inc hl			;03cf
	djnz L_0376		;03d0
	ret			;03d2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03d3..0x03d5  (2 bytes)
DATA_03D3:
	defb 000h,000h	; 03d3

; ======================================================================
; CODIGO 0x03d5..0x0418  (67 bytes)
; ======================================================================


L_03D5:
	ld (00418h),hl		;03d5
	ex de,hl			;03d8
L_03D9:
	push hl			;03d9
	push bc			;03da
	ld e,(hl)			;03db
	ld d,000h		;03dc
	ex de,hl			;03de
	add hl,hl			;03df
	add hl,hl			;03e0
	add hl,hl			;03e1
	ld de,0078bh		;03e2
	add hl,de			;03e5
	push hl			;03e6
	ld de,(00418h)		;03e7
	ld bc,00008h		;03eb
	xor a			;03ee
	call L_225E		;03ef
	ei			;03f2
	ld hl,(00418h)		;03f3
	ld de,02000h		;03f6
	add hl,de			;03f9
	ex de,hl			;03fa
	pop hl			;03fb
	ld bc,00428h		;03fc
	add hl,bc			;03ff
	ld bc,00008h		;0400
	xor a			;0403
	call L_225E		;0404
	ei			;0407
	ld hl,(00418h)		;0408
	ld de,00008h		;040b
	add hl,de			;040e
	ld (00418h),hl		;040f
	pop bc			;0412
	pop hl			;0413
	inc hl			;0414
	djnz L_03D9		;0415
	ret			;0417

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0418..0x041a  (2 bytes)
DATA_0418:
	defb 000h,000h	; 0418

; ======================================================================
; CODIGO 0x041a..0x04ec  (210 bytes)
; ======================================================================


L_041A:
	ld hl,06409h		;041a
	ld de,(06360h)		;041d
	ld bc,00080h		;0421
	xor a			;0424
	call L_225E		;0425
	ret			;0428
L_0429:
	ei			;0429
	call L_04ED		;042a
	call L_0501		;042d
	call L_0478		;0430
	call L_06ED		;0433
	call L_0703		;0436
	call L_04AF		;0439
	call L_0456		;043c
	call L_0750		;043f
	call L_0719		;0442
	call L_053B		;0445
	call L_0548		;0448
	call L_052E		;044b
	call L_0573		;044e
	xor a			;0451
	ld (006dfh),a		;0452
	ret			;0455
L_0456:
	ld hl,0cff0h		;0456
	ld a,(hl)			;0459
	cp 03ch		;045a
	call nc,L_046B		;045c
	ret			;045f
L_0460:
	ld hl,06539h		;0460
	dec (hl)			;0463
	ret nz			;0464
	ld (hl),0ffh		;0465
	call L_068A		;0467
	ret			;046a
L_046B:
	ld (hl),000h		;046b
	ld hl,0653ah		;046d
	dec (hl)			;0470
	ret nz			;0471
	ld (hl),05ah		;0472
	call L_067B		;0474
	ret			;0477
L_0478:
	ld a,(0653fh)		;0478
	or a			;047b
	jp nz,L_0487		;047c
	ld a,(06540h)		;047f
	or a			;0482
	jp nz,L_049B		;0483
	ret			;0486
L_0487:
	di			;0487
	xor a			;0488
	ld (0653fh),a		;0489
	ld a,(06362h)		;048c
	ld (01779h),a		;048f
	ld sp,0da00h		;0492
	call L_1236		;0495
	jp L_02B5		;0498
L_049B:
	xor a			;049b
	ld (06540h),a		;049c
	ld a,001h		;049f
	ld (06362h),a		;04a1
	ld a,005h		;04a4
	ld (064dch),a		;04a6
	call L_12AB		;04a9
	jp L_014D		;04ac
L_04AF:
	ld a,(004ech)		;04af
	or a			;04b2
	jp nz,L_04E0		;04b3
	ld a,(06541h)		;04b6
	or a			;04b9
	ret z			;04ba
	ld a,(0cffbh)		;04bb
	cp 03ch		;04be
	ret c			;04c0
	xor a			;04c1
	ld (0cffbh),a		;04c2
	ld a,(064d3h)		;04c5
	dec a			;04c8
	ld (064d3h),a		;04c9
	ret nz			;04cc
	xor a			;04cd
	ld (06541h),a		;04ce
	di			;04d1
	ld a,005h		;04d2
	ld hl,06b75h		;04d4
	call L_2C66		;04d7
	ld a,001h		;04da
	ld (004ech),a		;04dc
	ret			;04df
L_04E0:
	ld a,(0c03eh)		;04e0
	or a			;04e3
	ret nz			;04e4
	xor a			;04e5
	ld (004ech),a		;04e6
	jp L_13B9		;04e9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x04ec..0x04ed  (1 bytes)
DATA_04EC:
	defb 000h	; 04ec

; ======================================================================
; CODIGO 0x04ed..0x059c  (175 bytes)
; ======================================================================


L_04ED:
	ld a,(064e8h)		;04ed
	or a			;04f0
	ret z			;04f1
	ld a,(064e9h)		;04f2
	call L_1D03		;04f5
	ei			;04f8
	xor a			;04f9
	ld (064e8h),a		;04fa
	ld (0c06bh),a		;04fd
	ret			;0500
L_0501:
	ld a,(064eah)		;0501
	or a			;0504
	ret z			;0505
	cp 003h		;0506
	jr z,L_051C		;0508
	ld a,(064ebh)		;050a
	ld hl,(064ech)		;050d
	call L_1D50		;0510
	ei			;0513
	xor a			;0514
	ld (064eah),a		;0515
	ld (0c06bh),a		;0518
	ret			;051b
L_051C:
	ld a,(064ebh)		;051c
	ld hl,(064ech)		;051f
	call L_1DB1		;0522
	ei			;0525
	xor a			;0526
	ld (064eah),a		;0527
	ld (0c06bh),a		;052a
	ret			;052d
L_052E:
	ld a,(0653bh)		;052e
	or a			;0531
	ret z			;0532
	call L_05B4		;0533
	xor a			;0536
	ld (0653bh),a		;0537
	ret			;053a
L_053B:
	ld a,(0653dh)		;053b
	or a			;053e
	ret z			;053f
	call L_05E9		;0540
	xor a			;0543
	ld (0653dh),a		;0544
	ret			;0547
L_0548:
	ld a,(0653ch)		;0548
	or a			;054b
	ret z			;054c
	call L_0558		;054d
	call L_0608		;0550
	xor a			;0553
	ld (0653ch),a		;0554
	ret			;0557
L_0558:
	ld a,(064dch)		;0558
	dec a			;055b
	ld e,a			;055c
	add a,a			;055d
	add a,e			;055e
	ld e,a			;055f
	ld d,000h		;0560
	ld hl,06aa8h		;0562
	add hl,de			;0565
	ld a,(hl)			;0566
	ld (06985h),a		;0567
	inc hl			;056a
	ld e,(hl)			;056b
	inc hl			;056c
	ld d,(hl)			;056d
	ld (064ddh),de		;056e
	ret			;0572
L_0573:
	ld a,(0653eh)		;0573
	or a			;0576
	ret z			;0577
	call L_0627		;0578
	call L_033E		;057b
	call L_0586		;057e
	xor a			;0581
	ld (0653eh),a		;0582
	ret			;0585
L_0586:
	ld a,(0699ah)		;0586
	add a,a			;0589
	add a,a			;058a
	ld b,a			;058b
	ld a,(064dah)		;058c
	add a,b			;058f
	ld e,a			;0590
	ld d,000h		;0591
	ld hl,0059ch		;0593
	add hl,de			;0596
	ld a,(hl)			;0597
	ld (064d4h),a		;0598
	ret			;059b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x059c..0x05b4  (24 bytes)
DATA_059C:
	defb 002h,002h,004h,004h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h,004h	; 059c  ................
	defb 002h,002h,004h,004h,002h,002h,004h,004h	; 05ac  ........

; ======================================================================
; CODIGO 0x05b4..0x063c  (136 bytes)
; ======================================================================


L_05B4:
	ld d,003h		;05b4
	ld e,016h		;05b6
	call L_57E3		;05b8
	ld a,(06538h)		;05bb
	ld b,a			;05be
	ld a,006h		;05bf
	sub b			;05c1
	add a,a			;05c2
	ld b,a			;05c3
	add a,a			;05c4
	add a,a			;05c5
	add a,b			;05c6
	ld c,a			;05c7
	ld b,000h		;05c8
	ld hl,01070h		;05ca
	add hl,bc			;05cd
	push hl			;05ce
	push de			;05cf
	ld bc,00005h		;05d0
	xor a			;05d3
	call L_225E		;05d4
	ei			;05d7
	pop hl			;05d8
	ld de,00020h		;05d9
	add hl,de			;05dc
	ex de,hl			;05dd
	pop hl			;05de
	ld bc,00005h		;05df
	add hl,bc			;05e2
	xor a			;05e3
	call L_225E		;05e4
	ei			;05e7
	ret			;05e8
L_05E9:
	ld d,00dh		;05e9
	ld e,016h		;05eb
	call L_57E3		;05ed
	ld a,(06989h)		;05f0
	add a,a			;05f3
	ld b,a			;05f4
	add a,a			;05f5
	add a,a			;05f6
	add a,b			;05f7
	ld c,a			;05f8
	ld b,000h		;05f9
	ld hl,010f7h		;05fb
	add hl,bc			;05fe
	ld bc,00005h		;05ff
	xor a			;0602
	call L_225E		;0603
	ei			;0606
	ret			;0607
L_0608:
	ld d,018h		;0608
	ld e,016h		;060a
	call L_57E3		;060c
	ld a,(064dch)		;060f
	dec a			;0612
	ld b,a			;0613
	add a,a			;0614
	add a,a			;0615
	add a,b			;0616
	ld c,a			;0617
	ld b,000h		;0618
	ld hl,010deh		;061a
	add hl,bc			;061d
	ld bc,00005h		;061e
	xor a			;0621
	call L_225E		;0622
	ei			;0625
	ret			;0626
L_0627:
	ld a,(0699ah)		;0627
	add a,a			;062a
	ld e,a			;062b
	ld d,000h		;062c
	ld hl,01064h		;062e
	add hl,de			;0631
	ex de,hl			;0632
	ld hl,01088h		;0633
	ld b,002h		;0636
	call L_03D5		;0638
	ret			;063b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x063c..0x067b  (63 bytes)
DATA_063C:
	defb 03ah,043h,0c0h,021h,06bh,006h,0beh,077h,0c8h,0cbh,067h,0cch,06ch,006h,03ah,043h	; 063c  :C.!k..w..g.l.:C
	defb 0c0h,0cbh,047h,0cch,07bh,006h,03ah,043h,0c0h,0cbh,04fh,0cch,08ah,006h,03ah,043h	; 064c  ..G.{.:C..O...:C
	defb 0c0h,0cbh,077h,0cch,0b3h,006h,03ah,043h,0c0h,0cbh,057h,0cch,0e0h,006h,0c9h,000h	; 065c  ..w...:C..W.....
	defb 021h,0dch,064h,07eh,03dh,0feh,001h,0d8h,077h,03eh,001h,032h,03ch,065h,0c9h	; 066c  !.d~=...w>.2<e.

; ======================================================================
; CODIGO 0x067b..0x06b3  (56 bytes)
; ======================================================================


L_067B:
	ld hl,064dch		;067b
	ld a,(hl)			;067e
	inc a			;067f
	cp 006h		;0680
	ret nc			;0682
	ld (hl),a			;0683
	ld a,001h		;0684
	ld (0653ch),a		;0686
	ret			;0689
L_068A:
	ld a,(006dfh)		;068a
	dec a			;068d
	ret z			;068e
	ld hl,0699ah		;068f
	ld a,(hl)			;0692
	dec a			;0693
	cp 0ffh		;0694
	ret z			;0696
	ld (hl),a			;0697
	ld a,001h		;0698
	ld (0653eh),a		;069a
	ld a,(hl)			;069d
	cp 002h		;069e
	jr z,L_06A7		;06a0
	cp 003h		;06a2
	jr z,L_06AD		;06a4
	ret			;06a6
L_06A7:
	ld a,001h		;06a7
	ld (064e1h),a		;06a9
	ret			;06ac
L_06AD:
	ld a,001h		;06ad
	ld (064e2h),a		;06af
	ret			;06b2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x06b3..0x06ed  (58 bytes)
DATA_06B3:
	defb 03ah,0dfh,006h,03dh,0c8h,021h,09ah,069h,07eh,0feh,004h,0c8h,03ch,077h,03eh,001h	; 06b3  :..=.!.i~...<w>.
	defb 032h,03eh,065h,03eh,001h,032h,0dfh,006h,07eh,0feh,004h,028h,009h,0feh,003h,0c0h	; 06c3  2>e>.2..~..(....
	defb 03eh,001h,032h,0dfh,064h,0c9h,03eh,001h,032h,0e0h,064h,0c9h,001h,021h,089h,069h	; 06d3  >.2.d.>.2.d..!.i
	defb 07eh,03ch,0c8h,077h,03eh,001h,032h,03dh,065h,0c9h	; 06e3  ~<.w>.2=e.

; ======================================================================
; CODIGO 0x06ed..0x0729  (60 bytes)
; ======================================================================


L_06ED:
	ld a,(064dfh)		;06ed
	or a			;06f0
	jr z,L_06F8		;06f1
	di			;06f3
	call L_37A6		;06f4
	ei			;06f7
L_06F8:
	ld a,(064e0h)		;06f8
	or a			;06fb
	ret z			;06fc
	di			;06fd
	call L_37DB		;06fe
	ei			;0701
	ret			;0702
L_0703:
	ld a,(0c042h)		;0703
	cpl			;0706
	and 040h		;0707
	ld a,(0c042h)		;0709
	ld hl,0072ah		;070c
	cp (hl)			;070f
	ld (hl),a			;0710
	ret z			;0711
	cpl			;0712
	and 001h		;0713
	call nz,L_072E		;0715
	ret			;0718
L_0719:
	ld a,(0c03ch)		;0719
	and 080h		;071c
	ld hl,00729h		;071e
	cp (hl)			;0721
	ld (hl),a			;0722
	ret z			;0723
	or a			;0724
	ret z			;0725
	jp L_031B		;0726

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0729..0x072e  (5 bytes)
DATA_0729:
	defb 000h,000h,000h,000h,000h	; 0729

; ======================================================================
; CODIGO 0x072e..0x078a  (92 bytes)
; ======================================================================


L_072E:
	di			;072e
	call L_1797		;072f
	call 0c015h		;0732
	ei			;0735
L_0736:
	ld a,(0c042h)		;0736
	cpl			;0739
	and 001h		;073a
	jr nz,L_0736		;073c
L_073E:
	ld a,(0c042h)		;073e
	cpl			;0741
	and 001h		;0742
	jr nz,L_0748		;0744
	jr L_073E		;0746
L_0748:
	call 0c018h		;0748
	call L_17B6		;074b
	ei			;074e
	ret			;074f
L_0750:
	ld a,(0c042h)		;0750
	cpl			;0753
	and 002h		;0754
	jr nz,L_0769		;0756
	ld a,(0c042h)		;0758
	cpl			;075b
	and 004h		;075c
	jr nz,L_0775		;075e
	ld a,(0c042h)		;0760
	cpl			;0763
	and 008h		;0764
	jr nz,L_0784		;0766
	ret			;0768
L_0769:
	ld hl,0078ah		;0769
	dec (hl)			;076c
	ret nz			;076d
	ld (hl),005h		;076e
	ld hl,002d7h		;0770
	inc (hl)			;0773
	ret			;0774
L_0775:
	ld hl,0078ah		;0775
	dec (hl)			;0778
	ret nz			;0779
	ld (hl),005h		;077a
	ld hl,002d7h		;077c
	dec (hl)			;077f
	ret nz			;0780
	ld (hl),001h		;0781
	ret			;0783
L_0784:
	ld a,019h		;0784
	ld (002d7h),a		;0786
	ret			;0789

; ----------------------------------------------------------------------
; DATOS sin identificar  0x078a..0x121b  (2705 bytes)
DATA_078A:
	defb 005h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,01ch,03ch,03ch,03ch,01ch	; 078a  ............<<<.
	defb 01ch,01ch,01ch,01ch,01ch,01ch,03eh,0ffh,0ffh,0ffh,0ffh,07eh,066h,0e7h,0c3h,0c3h	; 079a  ......>....~f...
	defb 0c7h,066h,00eh,01ch,038h,070h,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,067h,0c3h,0c3h,067h	; 07aa  .f..8p.....~g..g
	defb 00eh,00eh,067h,0c3h,0c3h,067h,07eh,0ffh,0ffh,0ffh,0ffh,00eh,016h,016h,026h,026h	; 07ba  ..g..g~.......&&
	defb 046h,046h,086h,0ffh,0ffh,006h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,0dch,0feh	; 07ca  FF..............
	defb 0e7h,003h,063h,0c3h,0c3h,0e7h,07eh,0ffh,0ffh,0ffh,0ffh,07eh,066h,0ech,0c0h,0dch	; 07da  ..c...~....~f...
	defb 0feh,0e7h,0c3h,0c3h,0c3h,0e7h,07eh,0ffh,0ffh,001h,012h,005h,02eh,04bh,02eh,055h	; 07ea  ......~......K.U
	defb 0aeh,000h,0c8h,0a0h,074h,0d2h,0ach,0a8h,075h,0aeh,015h,035h,04bh,02eh,085h,013h	; 07fa  ....t...u..5K...
	defb 000h,075h,0aah,0ach,0d2h,074h,0a0h,048h,080h,012h,040h,040h,021h,080h,050h,081h	; 080a  .u...t.H..@@!.P.
	defb 017h,088h,010h,084h,000h,001h,008h,082h,0e8h,017h,041h,010h,080h,000h,021h,008h	; 081a  ..........A...!.
	defb 011h,0e8h,081h,00ah,001h,084h,002h,002h,048h,001h,0edh,005h,0d1h,04bh,02eh,055h	; 082a  ........H....K.U
	defb 0aeh,0ffh,037h,0a0h,08bh,0d2h,0ach,0a8h,075h,0aeh,015h,035h,04bh,0d1h,085h,0ech	; 083a  ..7.....u..5K...
	defb 0ffh,075h,0aah,0ach,0d2h,074h,05fh,048h,07fh,012h,0bfh,040h,0deh,080h,0afh,081h	; 084a  .u...t_H...@....
	defb 017h,088h,0efh,084h,0ffh,001h,0f7h,082h,0e8h,017h,041h,0efh,080h,0ffh,021h,0f7h	; 085a  ..........A...!.
	defb 011h,0e8h,081h,0f5h,001h,07bh,002h,0fdh,048h,00fh,0e0h,0c0h,080h,078h,0f0h,0f3h	; 086a  .....{..H....x..
	defb 0f8h,0f0h,007h,003h,001h,01eh,01fh,0ffh,07fh,0feh,0ffh,0f8h,078h,080h,0c0h,0e0h	; 087a  ............x...
	defb 00fh,01fh,0cfh,00fh,01eh,001h,003h,007h,0f0h,00fh,0e0h,0c0h,080h,079h,0f9h,0f9h	; 088a  .............y..
	defb 0f9h,0f0h,007h,003h,001h,0feh,0ffh,0ffh,0ffh,0f9h,0f9h,0f8h,078h,080h,0c0h,0e0h	; 089a  ............x...
	defb 00fh,0ffh,0ffh,00fh,00eh,001h,003h,007h,0f0h,00fh,0e0h,0c0h,080h,078h,0f8h,0f9h	; 08aa  .............x..
	defb 0f8h,0f0h,007h,003h,001h,01eh,00fh,0cfh,00fh,0f8h,0f9h,0f9h,079h,080h,0c0h,0e0h	; 08ba  ............y...
	defb 00fh,01fh,0ffh,0ffh,0feh,001h,003h,007h,0f0h,0fch,01fh,080h,03fh,073h,0f1h,0f8h	; 08ca  ............?s..
	defb 0fch,03fh,0f8h,001h,0fch,0ceh,08fh,01fh,03fh,0fch,0f8h,0f1h,073h,03fh,080h,01fh	; 08da  .?......?...s?..
	defb 0fch,03fh,01fh,08fh,0ceh,0fch,001h,0f8h,03fh,001h,006h,0c0h,0c0h,08fh,00fh,0ffh	; 08ea  .?......?.......
	defb 001h,080h,060h,003h,003h,0f1h,0f0h,0e0h,0c0h,003h,007h,00fh,08fh,0c0h,0c0h,006h	; 08fa  ..`.............
	defb 001h,080h,0ffh,0f0h,0f1h,003h,003h,060h,080h,0ffh,0ffh,000h,000h,000h,003h,00fh	; 090a  .......`........
	defb 03fh,03fh,00fh,003h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,00ch,03ch,0fch,0fch,0fch	; 091a  ??..........<...
	defb 0fch,0fch,0fch,0fch,0fch,03ch,00ch,0ffh,0ffh,0ffh,0ffh,030h,03ch,03fh,03fh,03fh	; 092a  .....<.....0<???
	defb 03fh,03fh,03fh,03fh,03fh,03ch,030h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0c0h,0f0h	; 093a  ?????<0.........
	defb 0fch,0fch,0f0h,0c0h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,001h,007h,01fh,07fh,001h	; 094a  ................
	defb 001h,001h,001h,07fh,01fh,007h,001h,0ffh,0ffh,0ffh,0ffh,080h,0e0h,0f8h,0feh,080h	; 095a  ................
	defb 080h,080h,080h,0feh,0f8h,0e0h,080h,0ffh,0ffh,0ffh,0ffh,03ch,038h,038h,024h,002h	; 096a  ...........<88$.
	defb 001h,001h,002h,024h,038h,038h,03ch,0ffh,0ffh,0ffh,0ffh,03ch,01ch,01ch,024h,040h	; 097a  ...$88<....<..$@
	defb 080h,080h,040h,024h,01ch,01ch,03ch,0ffh,0ffh,00fh,01fh,03fh,07fh,078h,0f0h,0f3h	; 098a  ..@$..<....?.x..
	defb 0f8h,0f0h,0f8h,0fch,0feh,01eh,01fh,0ffh,07fh,0feh,0ffh,0f8h,078h,07fh,03fh,01fh	; 099a  ............x.?.
	defb 00fh,01fh,0cfh,00fh,01eh,0feh,0fch,0f8h,0f0h,060h,09fh,060h,09fh,060h,09fh,060h	; 09aa  .........`.`.`.`
	defb 09fh,006h,0f9h,006h,0f9h,006h,0f9h,006h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,0aah	; 09ba  ................
	defb 0ffh,0ffh,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,06fh,060h,060h,06fh,0ffh,0ffh,0ffh	; 09ca  .........o``o...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,06fh,060h,060h,06fh,0f6h,006h,006h,0f6h,0ffh,0ffh,0ffh	; 09da  .....o``o.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,006h,006h,0f6h,00fh,01fh,03fh,07fh,079h,0f9h,0f9h	; 09ea  ...........?.y..
	defb 0f9h,0f0h,0f8h,0fch,0feh,0feh,0ffh,0ffh,0ffh,0f9h,0f9h,0f8h,078h,07fh,03fh,01fh	; 09fa  ............x.?.
	defb 00fh,0ffh,0ffh,00fh,00eh,0feh,0fch,0f8h,0f0h,00fh,01fh,03fh,07fh,078h,0f8h,0f9h	; 0a0a  ...........?.x..
	defb 0f8h,0f0h,0f8h,0fch,0feh,01eh,00fh,0cfh,00fh,030h,020h,060h,040h,030h,020h,060h	; 0a1a  .........0 `@0 `
	defb 040h,006h,004h,00ch,008h,006h,004h,00ch,008h,0ffh,0ffh,0ffh,0ffh,088h,055h,044h	; 0a2a  @.............UD
	defb 0ffh,088h,055h,044h,0ffh,0ffh,0ffh,0ffh,0ffh,020h,08fh,0e0h,0bfh,020h,08fh,0e0h	; 0a3a  ..UD..... ... ..
	defb 0bfh,002h,0f8h,00eh,0fbh,002h,0f8h,00eh,0fbh,0ffh,0ffh,0ffh,0ffh,044h,011h,077h	; 0a4a  .............D.w
	defb 0ddh,044h,011h,077h,0ddh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,09fh,0ffh,0ffh,0ffh,0ffh	; 0a5a  .D.w......`.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,09fh,0ffh,0ffh,006h,0f9h,0ffh,0ffh,0ffh,0ffh	; 0a6a  ......`.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,006h,0f9h,0ffh,060h,06fh,04fh,060h,0ffh,0ffh,0ffh	; 0a7a  .........`oO`...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,060h,06fh,04fh,060h,006h,0f6h,0f4h,006h,0ffh,0ffh,0ffh	; 0a8a  .....`oO`.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,006h,0f6h,0f4h,006h,000h,060h,060h,000h,000h,000h,000h	; 0a9a  ..........``....
	defb 000h,000h,000h,000h,000h,000h,060h,060h,000h,000h,006h,006h,000h,000h,000h,000h	; 0aaa  ......``........
	defb 000h,000h,000h,000h,000h,000h,006h,006h,000h,090h,060h,060h,090h,000h,000h,000h	; 0aba  ..........``....
	defb 000h,000h,000h,000h,000h,090h,060h,060h,090h,009h,006h,006h,009h,000h,000h,000h	; 0aca  ......``........
	defb 000h,000h,000h,000h,000h,009h,006h,006h,009h,060h,0d0h,0b0h,060h,000h,000h,000h	; 0ada  .........`..`...
	defb 000h,000h,000h,000h,000h,060h,0d0h,0b0h,060h,006h,00dh,00bh,006h,000h,000h,000h	; 0aea  .....`..`.......
	defb 000h,000h,000h,000h,000h,006h,00dh,00bh,006h,060h,060h,060h,060h,060h,060h,060h	; 0afa  .........```````
	defb 060h,006h,006h,006h,006h,006h,006h,006h,006h,000h,000h,000h,000h,000h,0aah,0aah	; 0b0a  `...............
	defb 000h,000h,0aah,0aah,000h,000h,000h,000h,000h,030h,020h,060h,040h,030h,020h,060h	; 0b1a  .........0 `@0 `
	defb 040h,006h,004h,00ch,008h,006h,004h,00ch,008h,000h,000h,000h,000h,088h,055h,044h	; 0b2a  @.............UD
	defb 000h,088h,055h,044h,000h,000h,000h,000h,000h,020h,070h,0e0h,040h,020h,070h,0e0h	; 0b3a  ..UD..... p.@ p.
	defb 040h,002h,007h,00eh,004h,002h,007h,00eh,004h,000h,000h,000h,000h,044h,0eeh,077h	; 0b4a  @............D.w
	defb 022h,044h,0eeh,077h,022h,000h,000h,000h,000h,0f8h,0f9h,0f9h,079h,07fh,03fh,01fh	; 0b5a  "D.w".......y.?.
	defb 00fh,01fh,0ffh,0ffh,0feh,0feh,0fch,0f8h,0f0h,003h,01fh,07fh,03fh,073h,0f1h,0f8h	; 0b6a  ............?s..
	defb 0fch,0c0h,0f8h,0feh,0fch,0ceh,08fh,01fh,03fh,0fch,0f8h,0f1h,073h,03fh,07fh,01fh	; 0b7a  ........?...s?..
	defb 003h,03fh,01fh,08fh,0ceh,0fch,0feh,0f8h,0c0h,001h,006h,03fh,0c0h,08fh,00fh,0ffh	; 0b8a  .?.........?....
	defb 001h,080h,060h,0fch,003h,0f1h,0f0h,0e0h,0c0h,003h,007h,00fh,08fh,0c0h,03fh,006h	; 0b9a  ..`...........?.
	defb 001h,080h,0ffh,0f0h,0f1h,003h,0fch,060h,080h,010h,010h,010h,010h,010h,010h,010h	; 0baa  .......`........
	defb 010h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0e1h,0f0h	; 0bba  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0e0h,0f0h	; 0bca  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0e1h,0f0h	; 0bda  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f0h,0f0h,0f1h,0e1h,0f0h	; 0bea  ................
	defb 0e0h,0f0h,0e0h,0e0h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0e1h,0f0h	; 0bfa  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0e1h,0f0h	; 0c0a  ................
	defb 0e0h,081h,061h,081h,061h,0a1h,081h,0b1h,0f1h,010h,061h,081h,061h,081h,0a1h,0b8h	; 0c1a  ..a.a.....a.a...
	defb 0f1h,0f1h,0b8h,0a1h,081h,061h,081h,061h,010h,0f1h,0b1h,081h,0a1h,081h,061h,081h	; 0c2a  .....a.a......a.
	defb 061h,081h,061h,081h,061h,081h,061h,081h,0a1h,081h,061h,081h,010h,081h,061h,081h	; 0c3a  a.a.a.a...a...a.
	defb 0a1h,0a1h,081h,061h,081h,010h,081h,061h,081h,0a1h,081h,061h,081h,061h,081h,061h	; 0c4a  ...a...a...a.a.a
	defb 081h,087h,076h,087h,076h,0a7h,087h,0b7h,0f7h,070h,076h,087h,076h,087h,0a7h,0b8h	; 0c5a  ..v.v....pv.v...
	defb 0f7h,0f7h,0b8h,0a7h,087h,076h,087h,076h,070h,0f7h,0b7h,087h,0a7h,087h,076h,087h	; 0c6a  .....v.vp.....v.
	defb 076h,087h,076h,087h,076h,087h,076h,087h,0a7h,087h,076h,087h,070h,087h,076h,087h	; 0c7a  v.v.v.v...v.p.v.
	defb 0a7h,0a7h,087h,076h,087h,070h,087h,076h,087h,0a7h,087h,076h,087h,076h,087h,076h	; 0c8a  ...v.p.v...v.v.v
	defb 087h,0f7h,075h,074h,071h,0a5h,0a5h,0a5h,0a5h,0f7h,075h,074h,071h,0a5h,0a5h,0a0h	; 0c9a  ..utq.....utq...
	defb 0a5h,0a5h,0a0h,0a5h,0a4h,071h,074h,075h,0f7h,0a5h,0a5h,0a5h,0a4h,071h,074h,075h	; 0caa  .....qtu.....qtu
	defb 0f7h,0f7h,075h,074h,071h,0a5h,0a5h,0a5h,0a5h,0f7h,075h,074h,071h,0a5h,0a0h,0a0h	; 0cba  ..utq.....utq...
	defb 0a0h,0a5h,0a5h,0a5h,0a4h,071h,074h,075h,0f7h,0a0h,0a0h,0a5h,0a4h,071h,074h,075h	; 0cca  .....qtu.....qtu
	defb 0f7h,0f7h,075h,074h,071h,0a5h,0a5h,0a5h,0a5h,0f7h,075h,074h,071h,0a5h,0a5h,0a5h	; 0cda  ..utq.....utq...
	defb 0a5h,0a5h,0a5h,0a5h,0a4h,071h,074h,075h,0f7h,0a5h,0a0h,0a0h,0a4h,071h,074h,075h	; 0cea  .....qtu.....qtu
	defb 0f7h,075h,0a7h,074h,0e5h,0e8h,0e8h,0e8h,0e8h,075h,0a7h,074h,0e5h,0e8h,0e8h,0e8h	; 0cfa  .u.t.....u.t....
	defb 0e8h,0e8h,0e8h,0e8h,0e6h,0e5h,074h,0a7h,075h,0e8h,0e8h,0e8h,0e6h,0e5h,074h,0a7h	; 0d0a  ......t.u.....t.
	defb 075h,0c7h,0c7h,076h,065h,0b8h,0b8h,080h,0b8h,0c7h,0c7h,076h,065h,0b8h,0b8h,0b8h	; 0d1a  u..ve......ve...
	defb 0b8h,0b8h,0b8h,0b8h,0a8h,065h,076h,0c7h,0c7h,0b8h,080h,0b8h,0a8h,065h,076h,0c7h	; 0d2a  .....ev......ev.
	defb 0c7h,0f0h,0e0h,010h,010h,010h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,010h,010h,010h,0f0h	; 0d3a  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f0h	; 0d4a  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f0h	; 0d5a  ................
	defb 0e0h,0f0h,0e0h,010h,010h,010h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,010h,010h,010h,0f0h	; 0d6a  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f0h	; 0d7a  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f0h	; 0d8a  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f0h	; 0d9a  ................
	defb 0e0h,0f0h,0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f0h	; 0daa  ................
	defb 0e0h,0f1h,071h,051h,041h,0a5h,0a5h,0a5h,0a5h,0f1h,071h,051h,041h,0a5h,0a5h,0a0h	; 0dba  ..qQA.....qQA...
	defb 0a5h,0a5h,0a0h,0a5h,0a4h,041h,051h,071h,0f1h,0a5h,0a5h,0a5h,0a4h,041h,051h,071h	; 0dca  .....AQq.....AQq
	defb 0f1h,087h,075h,087h,075h,087h,075h,087h,075h,087h,075h,087h,075h,087h,075h,087h	; 0dda  ..u.u.u.u.u.u.u.
	defb 075h,070h,070h,070h,070h,070h,085h,085h,070h,070h,085h,085h,070h,070h,070h,070h	; 0dea  uppppp..pp..pppp
	defb 070h,074h,0b7h,0a7h,074h,070h,070h,070h,070h,070h,070h,070h,070h,074h,0b7h,0a7h	; 0dfa  pt..tppppppppt..
	defb 074h,074h,0b7h,0a7h,074h,070h,070h,070h,070h,070h,070h,070h,070h,074h,0b7h,0a7h	; 0e0a  tt..tppppppppt..
	defb 074h,0f1h,071h,051h,041h,0a5h,0a5h,0a5h,0a5h,0f1h,071h,051h,041h,0a5h,0a0h,0a0h	; 0e1a  t.qQA.....qQA...
	defb 0a0h,0a5h,0a5h,0a5h,0a4h,041h,051h,071h,0f1h,0a0h,0a0h,0a5h,0a4h,041h,051h,071h	; 0e2a  .....AQq.....AQq
	defb 0f1h,0f1h,071h,051h,041h,0a5h,0a5h,0a5h,0a5h,0f1h,071h,051h,041h,0a5h,0a5h,0a5h	; 0e3a  ..qQA.....qQA...
	defb 0a5h,0a7h,087h,0a7h,087h,0a7h,087h,0a7h,087h,0a7h,087h,0a7h,087h,0a7h,087h,0a7h	; 0e4a  ................
	defb 087h,070h,070h,070h,070h,0a7h,0a8h,087h,070h,0a7h,0a8h,087h,070h,070h,070h,070h	; 0e5a  .pppp...p...pppp
	defb 070h,0b7h,075h,0a7h,074h,0b7h,075h,0a7h,074h,0b7h,075h,0a7h,074h,0b7h,075h,0a7h	; 0e6a  p.u.t.u.t.u.t.u.
	defb 074h,070h,070h,070h,070h,0b7h,075h,0a7h,074h,0b7h,075h,0a7h,074h,070h,070h,070h	; 0e7a  tpppp.u.t.u.tppp
	defb 070h,070h,087h,075h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,087h,075h	; 0e8a  pp.upppppppppp.u
	defb 070h,070h,087h,075h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,087h,075h	; 0e9a  pp.upppppppppp.u
	defb 070h,0a7h,075h,074h,0a7h,070h,070h,070h,070h,070h,070h,070h,070h,0a7h,075h,074h	; 0eaa  p.ut.pppppppp.ut
	defb 0a7h,0a7h,075h,074h,0a7h,070h,070h,070h,070h,070h,070h,070h,070h,0a7h,075h,074h	; 0eba  ..ut.pppppppp.ut
	defb 0a7h,010h,081h,051h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,081h,051h	; 0eca  ...Q...........Q
	defb 010h,010h,081h,051h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,081h,051h	; 0eda  ...Q...........Q
	defb 010h,041h,0b1h,0a1h,041h,010h,010h,010h,010h,010h,010h,010h,010h,041h,0b1h,0a1h	; 0eea  .A..A........A..
	defb 041h,041h,0b1h,0a1h,041h,010h,010h,010h,010h,010h,010h,010h,010h,041h,0b1h,0a1h	; 0efa  AA..A........A..
	defb 041h,0a1h,051h,041h,0a1h,010h,010h,010h,010h,010h,010h,010h,010h,0a1h,051h,041h	; 0f0a  A.QA..........QA
	defb 0a1h,0a1h,051h,041h,0a1h,010h,010h,010h,010h,010h,010h,010h,010h,0a1h,051h,041h	; 0f1a  ..QA..........QA
	defb 0a1h,081h,051h,081h,051h,081h,051h,081h,051h,081h,051h,081h,051h,081h,051h,081h	; 0f2a  ..Q.Q.Q.Q.Q.Q.Q.
	defb 051h,010h,010h,010h,010h,010h,085h,085h,010h,010h,085h,085h,010h,010h,010h,010h	; 0f3a  Q...............
	defb 010h,0a1h,081h,0a1h,081h,0a1h,081h,0a1h,081h,0a1h,081h,0a1h,081h,0a1h,081h,0a1h	; 0f4a  ................
	defb 081h,010h,010h,010h,010h,0a1h,0a8h,081h,010h,0a1h,0a8h,081h,010h,010h,010h,010h	; 0f5a  ................
	defb 010h,0b1h,051h,0a1h,041h,0b1h,051h,0a1h,041h,0b1h,051h,0a1h,041h,0b1h,051h,0a1h	; 0f6a  ..Q.A.Q.A.Q.A.Q.
	defb 041h,010h,010h,010h,010h,0b1h,051h,0a1h,041h,0b1h,051h,0a1h,041h,010h,010h,010h	; 0f7a  A.....Q.A.Q.A...
	defb 010h,0a5h,0a5h,0a5h,0a4h,041h,051h,071h,0f1h,0a5h,0a0h,0a0h,0a4h,041h,051h,071h	; 0f8a  .....AQq.....AQq
	defb 0f1h,051h,0a1h,041h,0e5h,0e8h,0e8h,0e8h,0e8h,051h,0a1h,041h,0e5h,0e8h,0e8h,0e8h	; 0f9a  .Q.A.....Q.A....
	defb 0e8h,0e8h,0e8h,0e8h,0e6h,0e5h,041h,0a1h,051h,0e8h,0e8h,0e8h,0e6h,0e5h,041h,0a1h	; 0faa  ......A.Q.....A.
	defb 051h,0c1h,0c1h,061h,065h,0b8h,0b8h,080h,0b8h,0c1h,0c1h,061h,065h,0b8h,0b8h,0b8h	; 0fba  Q..ae......ae...
	defb 0b8h,0b8h,0b8h,0b8h,0a8h,065h,061h,0c1h,0c1h,0b8h,080h,0b8h,0a8h,065h,061h,0c1h	; 0fca  .....ea......ea.
	defb 0c1h,0a4h,0b6h,0a9h,0ddh,0b9h,033h,011h,037h,011h,03bh,011h,03fh,011h,043h,011h	; 0fda  ......3.7...?.C.
	defb 04bh,011h,04bh,011h,04bh,011h,04bh,011h,0fch,00fh,006h,010h,006h,010h,006h,010h	; 0fea  K.K.K.K.........
	defb 006h,010h,053h,011h,057h,011h,05bh,011h,05fh,011h,063h,011h,067h,011h,06bh,011h	; 0ffa  ..S.W.[._.c.g.k.
	defb 06fh,011h,073h,011h,077h,011h,00bh,012h,013h,012h,013h,012h,013h,012h,013h,012h	; 100a  o.s.w...........
	defb 07bh,011h,093h,011h,093h,011h,093h,011h,093h,011h,017h,021h,021h,00fh,00fh,00fh	; 101a  {..........!!...
	defb 00fh,00fh,021h,021h,011h,021h,021h,00eh,00eh,00eh,00eh,00eh,021h,021h,001h,002h	; 102a  ..!!.!!.....!!..
	defb 021h,021h,028h,028h,028h,028h,028h,021h,021h,01fh,01eh,022h,022h,010h,010h,010h	; 103a  !!(((((!!..""...
	defb 010h,010h,022h,022h,012h,022h,022h,022h,022h,022h,022h,022h,022h,022h,003h,004h	; 104a  ..""."""""""""..
	defb 022h,022h,022h,022h,022h,022h,022h,022h,022h,020h,001h,002h,003h,004h,005h,006h	; 105a  """"""""" ......
	defb 007h,008h,009h,00ah,00bh,00ch,021h,021h,021h,021h,021h,022h,022h,022h,022h,022h	; 106a  ......!!!!!"""""
	defb 018h,021h,021h,021h,021h,019h,022h,022h,022h,022h,00fh,021h,021h,021h,021h,010h	; 107a  .!!!!."""".!!!!.
	defb 022h,022h,022h,022h,018h,018h,021h,021h,021h,019h,019h,022h,022h,022h,00fh,00fh	; 108a  """"..!!!.."""..
	defb 021h,021h,021h,010h,010h,022h,022h,022h,018h,018h,018h,021h,021h,019h,019h,019h	; 109a  !!!.."""...!!...
	defb 022h,022h,00fh,00fh,00fh,021h,021h,010h,010h,010h,022h,022h,018h,018h,018h,018h	; 10aa  ""...!!...""....
	defb 021h,019h,019h,019h,019h,022h,00fh,00fh,00fh,00fh,021h,010h,010h,010h,010h,022h	; 10ba  !...."....!...."
	defb 018h,018h,018h,018h,018h,019h,019h,019h,019h,019h,00fh,00fh,00fh,00fh,00fh,010h	; 10ca  ................
	defb 010h,010h,010h,010h,028h,028h,028h,028h,028h,028h,028h,028h,028h,029h,028h,028h	; 10da  ....((((((((()((
	defb 028h,029h,029h,028h,028h,029h,029h,029h,028h,029h,029h,029h,029h,00dh,00dh,00dh	; 10ea  ())(()))())))...
	defb 00dh,00dh,022h,022h,022h,022h,022h,00eh,00dh,00dh,00dh,00dh,022h,022h,022h,022h	; 10fa  ..""""".....""""
	defb 022h,00eh,00eh,00dh,00dh,00dh,022h,022h,022h,022h,022h,00eh,00eh,00eh,00dh,00dh	; 110a  ".....""""".....
	defb 022h,022h,022h,022h,022h,00eh,00eh,00eh,00eh,00dh,022h,022h,022h,022h,022h,00eh	; 111a  """"".....""""".
	defb 00eh,00eh,00eh,00eh,022h,022h,022h,022h,022h,035h,037h,036h,038h,031h,033h,032h	; 112a  ...."""""5768132
	defb 034h,039h,03bh,03ah,03ch,03dh,03fh,03eh,040h,015h,016h,017h,018h,019h,01ah,01bh	; 113a  49.:<=?>@.......
	defb 01ch,00dh,00eh,00fh,010h,011h,012h,013h,014h,01dh,01eh,01fh,020h,021h,022h,023h	; 114a  ............ !"#
	defb 024h,025h,026h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh,02fh,030h,041h,042h,043h	; 115a  $%&'()*+,-./0ABC
	defb 044h,04dh,04eh,04fh,050h,051h,052h,07bh,07ch,07dh,07eh,07fh,080h,081h,082h,083h	; 116a  DMNOPQR{|}~.....
	defb 084h,0abh,011h,0afh,011h,0b3h,011h,0c3h,011h,0c7h,011h,0cbh,011h,0b7h,011h,0bbh	; 117a  ................
	defb 011h,0bfh,011h,0cfh,011h,0d3h,011h,0d7h,011h,0dbh,011h,0dfh,011h,0e3h,011h,0f3h	; 118a  ................
	defb 011h,0f7h,011h,0fbh,011h,0e7h,011h,0ebh,011h,0efh,011h,0ffh,011h,003h,012h,007h	; 119a  ................
	defb 012h,05bh,05ch,05dh,05eh,049h,04ah,04bh,04ch,05fh,060h,061h,062h,04dh,042h,043h	; 11aa  .[\]^IJKL_`abMBC
	defb 044h,050h,042h,043h,044h,041h,042h,043h,044h,057h,058h,059h,05ah,045h,046h,047h	; 11ba  DPBCDABCDWXYZEFG
	defb 048h,053h,054h,055h,056h,063h,064h,065h,066h,06bh,06ch,06dh,06eh,067h,068h,069h	; 11ca  HSTUVcdefklmnghi
	defb 06ah,063h,064h,065h,066h,067h,068h,069h,06ah,06bh,06ch,06dh,06eh,04dh,042h,043h	; 11da  jcdefghijklmnMBC
	defb 044h,050h,042h,043h,044h,041h,042h,043h,044h,077h,078h,079h,07ah,06fh,070h,071h	; 11ea  DPBCDABCDwxyzopq
	defb 072h,073h,074h,075h,076h,063h,064h,065h,066h,06bh,06ch,06dh,06eh,067h,068h,069h	; 11fa  rstuvcdefklmnghi
	defb 06ah,007h,007h,007h,007h,007h,007h,007h,007h,000h,000h,000h,000h,000h,000h,000h	; 120a  j...............
	defb 000h	; 121a

; ======================================================================
; CODIGO 0x121b..0x153d  (802 bytes)
; ======================================================================


L_121B:
	call L_177A		;121b
	call L_1757		;121e
	ld a,(01894h)		;1221
	cp 002h		;1224
	call nz,L_1AA7		;1226
	call L_1C74		;1229
	call L_1473		;122c
	call L_3018		;122f
	call L_123F		;1232
	ret			;1235
L_1236:
	ld a,001h		;1236
	ld (01778h),a		;1238
	call L_123F		;123b
	ret			;123e
L_123F:
	call L_177A		;123f
	ld a,001h		;1242
	ld (01778h),a		;1244
	xor a			;1247
	ld (0fb18h),a		;1248
	xor a			;124b
	call L_2BC9		;124c
	call L_221E		;124f
	call L_21E0		;1252
	call L_3093		;1255
	call L_3828		;1258
	call L_386C		;125b
	call L_4922		;125e
	call L_2C0C		;1261
	call L_1573		;1264
	call L_1360		;1267
	call L_3072		;126a
	call L_1AA7		;126d
	call L_1AE0		;1270
	call L_596C		;1273
	ld a,(01778h)		;1276
	cp 002h		;1279
	jr z,L_1283		;127b
	ld a,(06362h)		;127d
	call L_1803		;1280
L_1283:
	call L_59BE		;1283
	call L_1B96		;1286
	call L_1C74		;1289
	ld hl,06b55h		;128c
	call L_2D08		;128f
	call L_2C0C		;1292
	call L_1E50		;1295
	call L_55E9		;1298
	call L_1AC3		;129b
	call L_0358		;129e
	call L_033A		;12a1
	call L_21FC		;12a4
	call L_21C5		;12a7
	ret			;12aa
L_12AB:
	ld a,008h		;12ab
	ld (06363h),a		;12ad
	call L_177A		;12b0
	xor a			;12b3
	ld (0fb18h),a		;12b4
	xor a			;12b7
	call L_2BC9		;12b8
	call L_221E		;12bb
	call L_21E0		;12be
	ld a,008h		;12c1
	call L_1AB0		;12c3
	call L_3093		;12c6
	call L_3828		;12c9
	call L_386C		;12cc
	call L_4922		;12cf
	call L_2C0C		;12d2
	call L_1AE0		;12d5
	call L_596C		;12d8
	call L_59BE		;12db
	call L_1993		;12de
	call L_55E9		;12e1
	xor a			;12e4
	call L_51B0		;12e5
	call L_21FC		;12e8
	call L_21C5		;12eb
	xor a			;12ee
	call L_1B3F		;12ef
	ld a,0c3h		;12f2
	ld (0c038h),a		;12f4
	ld hl,0041ah		;12f7
	ld (0c039h),hl		;12fa
	ld (0c04fh),a		;12fd
	ld hl,03087h		;1300
	ld (0c050h),hl		;1303
	ld (0c057h),a		;1306
	ld hl,025fbh		;1309
	ld (0c058h),hl		;130c
	ei			;130f
	ld a,001h		;1310
	ld (064e7h),a		;1312
	ld a,00ah		;1315
	ld (002d7h),a		;1317
	ld a,002h		;131a
	ld (002d3h),a		;131c
	xor a			;131f
	ld (0697ch),a		;1320
	ld a,014h		;1323
	call L_026E		;1325
	ei			;1328
	ld a,078h		;1329
	ld (0cff4h),a		;132b
	ld a,001h		;132e
	ld (01572h),a		;1330
	ld a,0a5h		;1333
	ld (01737h),a		;1335
	xor a			;1338
	ld (0c06bh),a		;1339
L_133C:
	ei			;133c
	call L_02EB		;133d
	call L_0429		;1340
	call L_1738		;1343
	jr nc,L_133C		;1346
	ld a,019h		;1348
	ld (002d7h),a		;134a
	di			;134d
	ld a,0c9h		;134e
	ld (0c038h),a		;1350
	ld (0c04fh),a		;1353
	call 0c006h		;1356
	call L_221E		;1359
	call L_21E0		;135c
	ret			;135f
L_1360:
	ld a,009h		;1360
	ld (06363h),a		;1362
	call L_3093		;1365
	call L_3828		;1368
	call L_386C		;136b
	call L_4922		;136e
	call L_2C0C		;1371
	call L_1B54		;1374
	call L_596C		;1377
	call L_59BE		;137a
	call L_1914		;137d
	call L_55E9		;1380
	xor a			;1383
	call L_51B0		;1384
	call L_21FC		;1387
	call L_21E0		;138a
	xor a			;138d
	call L_2BC9		;138e
	di			;1391
	call L_041A		;1392
	ld a,0c3h		;1395
	ld (0c04fh),a		;1397
	ld hl,03087h		;139a
	ld (0c050h),hl		;139d
	ei			;13a0
	ei			;13a1
L_13A2:
	call L_02EB		;13a2
	ld a,(0fb19h)		;13a5
	or a			;13a8
	jr z,L_13A2		;13a9
	xor a			;13ab
	ld (0fb19h),a		;13ac
	di			;13af
	ld a,0c9h		;13b0
	ld (0c04fh),a		;13b2
	call L_3093		;13b5
	ret			;13b8
L_13B9:
	call L_1B4C		;13b9
	call L_221E		;13bc
	call L_59BE		;13bf
	di			;13c2
	ld hl,06b55h		;13c3
	call L_2C49		;13c6
	call L_177A		;13c9
	ld a,006h		;13cc
	ld (06363h),a		;13ce
	call L_21E0		;13d1
	call L_1816		;13d4
	call L_1641		;13d7
	call L_21FC		;13da
	xor a			;13dd
	call L_2BC9		;13de
	di			;13e1
	call L_041A		;13e2
	call L_21E0		;13e5
L_13E8:
	di			;13e8
	ld a,006h		;13e9
	call L_2DFB		;13eb
	ei			;13ee
	bit 5,a		;13ef
	jr z,L_141A		;13f1
	bit 6,a		;13f3
	jr z,L_1421		;13f5
	bit 7,a		;13f7
	jr z,L_142F		;13f9
	di			;13fb
	ld a,007h		;13fc
	call L_2DFB		;13fe
	ei			;1401
	bit 0,a		;1402
	jr z,L_143D		;1404
	bit 1,a		;1406
	jr z,L_144B		;1408
	call L_1738		;140a
	jr nc,L_13E8		;140d
	ld a,001h		;140f
	ld (06362h),a		;1411
	call 0c006h		;1414
	jp L_014D		;1417
L_141A:
	ld a,001h		;141a
	ld (06362h),a		;141c
	jr L_1459		;141f
L_1421:
	ld a,(06362h)		;1421
	sub 002h		;1424
	jr c,L_13E8		;1426
	ld a,002h		;1428
	ld (06362h),a		;142a
	jr L_1459		;142d
L_142F:
	ld a,(06362h)		;142f
	sub 003h		;1432
	jr c,L_13E8		;1434
	ld a,003h		;1436
	ld (06362h),a		;1438
	jr L_1459		;143b
L_143D:
	ld a,(06362h)		;143d
	sub 004h		;1440
	jr c,L_13E8		;1442
	ld a,004h		;1444
	ld (06362h),a		;1446
	jr L_1459		;1449
L_144B:
	ld a,(06362h)		;144b
	sub 005h		;144e
	jr c,L_13E8		;1450
	ld a,005h		;1452
	ld (06362h),a		;1454
	jr L_1459		;1457
L_1459:
	ld hl,06c00h		;1459
	ld de,01c00h		;145c
	ld bc,00040h		;145f
	xor a			;1462
	call L_225E		;1463
	ei			;1466
	call L_3018		;1467
	call L_123F		;146a
	ld sp,0da00h		;146d
	jp L_02B5		;1470
L_1473:
	ld a,007h		;1473
	ld (06363h),a		;1475
	call L_3093		;1478
	call L_3828		;147b
	call L_386C		;147e
	call L_4922		;1481
	call L_2C0C		;1484
	call L_1B54		;1487
	call L_596C		;148a
	call L_59BE		;148d
	call L_1895		;1490
	call L_55E9		;1493
	call 0c006h		;1496
	xor a			;1499
	call L_51B0		;149a
	call L_21FC		;149d
	call L_21C5		;14a0
	ld a,0c3h		;14a3
	ld (0c038h),a		;14a5
	ld hl,0041ah		;14a8
	ld (0c039h),hl		;14ab
	ld (0c04fh),a		;14ae
	ld hl,03087h		;14b1
	ld (0c050h),hl		;14b4
	ei			;14b7
	ld a,001h		;14b8
	ld (064e7h),a		;14ba
	ld a,001h		;14bd
	ld (002d7h),a		;14bf
	xor a			;14c2
	ld (0697ch),a		;14c3
	ld a,014h		;14c6
	call L_026E		;14c8
	ei			;14cb
	xor a			;14cc
	ld (0cff4h),a		;14cd
	ld a,001h		;14d0
	ld (01572h),a		;14d2
	ld a,0a5h		;14d5
	ld (01737h),a		;14d7
	ld hl,07b40h		;14da
	ld e,(hl)			;14dd
	inc hl			;14de
	ld d,(hl)			;14df
	inc hl			;14e0
	inc hl			;14e1
	call L_1717		;14e2
	ld hl,07b60h		;14e5
	ld e,(hl)			;14e8
	inc hl			;14e9
	ld d,(hl)			;14ea
	inc hl			;14eb
	inc hl			;14ec
	call L_1717		;14ed
	xor a			;14f0
	ld (0153dh),a		;14f1
	ld a,0ffh		;14f4
	ld (0153eh),a		;14f6
L_14F9:
	ei			;14f9
	call L_02EB		;14fa
	call L_1540		;14fd
	ld a,(01572h)		;1500
	cp 003h		;1503
	jr nz,L_14F9		;1505
L_1507:
	ld hl,0153dh		;1507
	dec (hl)			;150a
	jr nz,L_1514		;150b
	ld hl,0153eh		;150d
	dec (hl)			;1510
	jp z,L_1473		;1511
L_1514:
	call L_1534		;1514
	call L_1738		;1517
	jr nc,L_1507		;151a
	ld a,019h		;151c
	ld (002d7h),a		;151e
	di			;1521
	ld a,0c9h		;1522
	ld (0c038h),a		;1524
	ld (0c04fh),a		;1527
	call 0c006h		;152a
	call L_221E		;152d
	call L_21E0		;1530
	ret			;1533
L_1534:
	ld hl,00030h		;1534
L_1537:
	dec hl			;1537
	ld a,h			;1538
	or l			;1539
	jr nz,L_1537		;153a
	ret			;153c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x153d..0x1540  (3 bytes)
DATA_153D:
	defb 000h,000h,000h	; 153d

; ======================================================================
; CODIGO 0x1540..0x1572  (50 bytes)
; ======================================================================


L_1540:
	ld a,(0cff4h)		;1540
	cp 0f0h		;1543
	ret c			;1545
	ld a,(01572h)		;1546
	cp 003h		;1549
	ret z			;154b
	ld hl,07b00h		;154c
	ld e,(hl)			;154f
	inc hl			;1550
	ld d,(hl)			;1551
	inc hl			;1552
	inc hl			;1553
	call L_1717		;1554
	ld hl,07b00h		;1557
	ld e,(hl)			;155a
	inc e			;155b
	inc hl			;155c
	ld d,(hl)			;155d
	inc hl			;155e
	inc hl			;155f
	call L_1717		;1560
	ld a,(01572h)		;1563
	call L_16FA		;1566
	ld hl,01572h		;1569
	inc (hl)			;156c
	xor a			;156d
	ld (0cff4h),a		;156e
	ret			;1571

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1572..0x1573  (1 bytes)
DATA_1572:
	defb 000h	; 1572

; ======================================================================
; CODIGO 0x1573..0x160e  (155 bytes)
; ======================================================================


L_1573:
	ld a,006h		;1573
	ld (06363h),a		;1575
	call L_1AE0		;1578
	call L_596C		;157b
	call L_59BE		;157e
	call L_1816		;1581
	call L_55E9		;1584
	ld a,004h		;1587
	call L_0259		;1589
	ei			;158c
	xor a			;158d
	call L_51B0		;158e
	call L_1618		;1591
	call L_15DD		;1594
	call L_21FC		;1597
	call L_21C5		;159a
	xor a			;159d
	ld (06996h),a		;159e
	inc a			;15a1
	ld (06a5eh),a		;15a2
	ld (06a86h),a		;15a5
	di			;15a8
	ld a,0c3h		;15a9
	ld (0c038h),a		;15ab
	ld hl,0041ah		;15ae
	ld (0c039h),hl		;15b1
	ld (0c034h),a		;15b4
	ld hl,02ef1h		;15b7
	ld (0c035h),hl		;15ba
	ei			;15bd
L_15BE:
	call L_1738		;15be
	jr nc,L_15BE		;15c1
	di			;15c3
	ld a,0c9h		;15c4
	ld (0c038h),a		;15c6
	ld (0c034h),a		;15c9
	xor a			;15cc
	ld (06a5eh),a		;15cd
	ld (06a86h),a		;15d0
	call 0c006h		;15d3
	call L_221E		;15d6
	call L_21E0		;15d9
	ret			;15dc
L_15DD:
	ld a,(06362h)		;15dd
	dec a			;15e0
	add a,a			;15e1
	ld e,a			;15e2
	ld d,000h		;15e3
	ld hl,0160eh		;15e5
	add hl,de			;15e8
	ld e,(hl)			;15e9
	inc hl			;15ea
	ld d,(hl)			;15eb
	ld hl,06411h		;15ec
	ld (hl),e			;15ef
	inc hl			;15f0
	ld (hl),d			;15f1
	inc hl			;15f2
	inc hl			;15f3
	inc hl			;15f4
	ld (hl),e			;15f5
	inc hl			;15f6
	ld (hl),d			;15f7
	di			;15f8
	ld (0697fh),de		;15f9
	ld (06981h),de		;15fd
	ld hl,06992h		;1601
	set 4,(hl)		;1604
	ld hl,05c8dh		;1606
	ld (0697dh),hl		;1609
	ei			;160c
	ret			;160d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x160e..0x1618  (10 bytes)
DATA_160E:
	defb 06ch,060h,032h,034h,020h,078h,032h,0bah,010h,0a0h	; 160e  l`24 x2...

; ======================================================================
; CODIGO 0x1618..0x1637  (31 bytes)
; ======================================================================


L_1618:
	ld a,0a0h		;1618
	ld (01737h),a		;161a
	ld a,(06362h)		;161d
	dec a			;1620
	add a,a			;1621
	ld e,a			;1622
	ld d,000h		;1623
	ld hl,01637h		;1625
	add hl,de			;1628
	ld e,(hl)			;1629
	inc hl			;162a
	ld d,(hl)			;162b
	ex de,hl			;162c
	ld e,(hl)			;162d
	inc hl			;162e
	ld d,(hl)			;162f
	inc hl			;1630
	ld a,(hl)			;1631
	inc hl			;1632
	call L_1717		;1633
	ret			;1636

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1637..0x1641  (10 bytes)
DATA_1637:
	defb 000h,072h,020h,072h,040h,072h,060h,072h,080h,072h	; 1637  .r r@r`r.r

; ======================================================================
; CODIGO 0x1641..0x1658  (23 bytes)
; ======================================================================


L_1641:
	ld hl,072a0h		;1641
	call L_1662		;1644
	ld hl,072c0h		;1647
	call L_1662		;164a
	ld a,(06362h)		;164d
	dec a			;1650
	ld de,01658h		;1651
	call L_2DD4		;1654
	ret			;1657

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1658..0x1662  (10 bytes)
DATA_1658:
	defb 06ch,016h,076h,016h,089h,016h,0a5h,016h,0cch,016h	; 1658  l.v.......

; ======================================================================
; CODIGO 0x1662..0x1676  (20 bytes)
; ======================================================================


L_1662:
	ld e,(hl)			;1662
	inc hl			;1663
	ld d,(hl)			;1664
	inc hl			;1665
	ld a,(hl)			;1666
	inc hl			;1667
	call L_1717		;1668
	ret			;166b
	ld de,0080fh		;166c
	ld hl,072e3h		;166f
	call L_1717		;1672
	ret			;1675

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1676..0x16fa  (132 bytes)
DATA_1676:
	defb 011h,00eh,008h,021h,0e3h,072h,0cdh,017h,017h,011h,010h,008h,021h,003h,073h,0cdh	; 1676  ...!.r......!.s.
	defb 017h,017h,0c9h,011h,00dh,008h,021h,0e3h,072h,0cdh,017h,017h,011h,00fh,008h,021h	; 1686  ......!.r......!
	defb 003h,073h,0cdh,017h,017h,011h,011h,008h,021h,023h,073h,0cdh,017h,017h,0c9h,016h	; 1696  .s......!#s.....
	defb 008h,01eh,00ch,021h,0e3h,072h,0cdh,017h,017h,016h,008h,01eh,00eh,021h,003h,073h	; 16a6  ...!.r.......!.s
	defb 0cdh,017h,017h,011h,010h,008h,021h,023h,073h,0cdh,017h,017h,011h,012h,008h,021h	; 16b6  ......!#s......!
	defb 043h,073h,0cdh,017h,017h,0c9h,011h,00bh,008h,021h,0e3h,072h,0cdh,017h,017h,011h	; 16c6  Cs.......!.r....
	defb 00dh,008h,021h,003h,073h,0cdh,017h,017h,011h,00fh,008h,021h,023h,073h,0cdh,017h	; 16d6  ..!.s......!#s..
	defb 017h,011h,011h,008h,021h,043h,073h,0cdh,017h,017h,011h,013h,008h,021h,063h,073h	; 16e6  ....!Cs......!cs
	defb 0cdh,017h,017h,0c9h	; 16f6

; ======================================================================
; CODIGO 0x16fa..0x1710  (22 bytes)
; ======================================================================


L_16FA:
	add a,a			;16fa
	ld e,a			;16fb
	ld d,000h		;16fc
	ld hl,01710h		;16fe
	add hl,de			;1701
	ld e,(hl)			;1702
	inc hl			;1703
	ld d,(hl)			;1704
	ex de,hl			;1705
	ld e,(hl)			;1706
	inc hl			;1707
	ld d,(hl)			;1708
	inc hl			;1709
	ld a,(hl)			;170a
	inc hl			;170b
	call L_1717		;170c
	ret			;170f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1710..0x1717  (7 bytes)
DATA_1710:
	defb 000h,07bh,080h,07bh,0e0h,07bh,0c9h	; 1710

; ======================================================================
; CODIGO 0x1717..0x1736  (31 bytes)
; ======================================================================


L_1717:
	call L_57E3		;1717
L_171A:
	push hl			;171a
	push de			;171b
	ld b,(hl)			;171c
	ld a,(01737h)		;171d
	add a,b			;1720
	ld hl,01736h		;1721
	ld (hl),a			;1724
	xor a			;1725
	ld bc,00001h		;1726
	call L_225E		;1729
	ei			;172c
	pop de			;172d
	pop hl			;172e
	inc hl			;172f
	inc de			;1730
	ld a,(hl)			;1731
	or a			;1732
	jr nz,L_171A		;1733
	ret			;1735

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1736..0x1738  (2 bytes)
DATA_1736:
	defb 000h,000h	; 1736

; ======================================================================
; CODIGO 0x1738..0x1778  (64 bytes)
; ======================================================================


L_1738:
	ld a,008h		;1738
	di			;173a
	call L_2DFB		;173b
	ei			;173e
	and 001h		;173f
	jr z,L_1753		;1741
	ei			;1743
	ld a,(0c03ch)		;1744
	and 080h		;1747
	ld hl,00729h		;1749
	cp (hl)			;174c
	ld (hl),a			;174d
	jr z,L_1755		;174e
	or a			;1750
	jr z,L_1755		;1751
L_1753:
	scf			;1753
	ret			;1754
L_1755:
	or a			;1755
	ret			;1756
L_1757:
	ld a,(01779h)		;1757
	ld d,a			;175a
	ld a,(06362h)		;175b
	cp d			;175e
	jr z,L_176A		;175f
	ld (01779h),a		;1761
L_1764:
	ld a,001h		;1764
	ld (01778h),a		;1766
	ret			;1769
L_176A:
	ld a,(0c042h)		;176a
	cpl			;176d
	and 080h		;176e
	jr nz,L_1764		;1770
	ld a,002h		;1772
	ld (01778h),a		;1774
	ret			;1777

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1778..0x177a  (2 bytes)
DATA_1778:
	defb 000h,000h	; 1778

; ======================================================================
; CODIGO 0x177a..0x1894  (282 bytes)
; ======================================================================


L_177A:
	di			;177a
	call 0c006h		;177b
	ei			;177e
	call L_1797		;177f
	xor a			;1782
	call L_25B2		;1783
	ld a,001h		;1786
	call L_25B2		;1788
	ld a,002h		;178b
	call L_25B2		;178d
	ld a,003h		;1790
	call L_25B2		;1792
	ei			;1795
	ret			;1796
L_1797:
	di			;1797
	ld a,0c9h		;1798
	ld (0c030h),a		;179a
	ld (0c034h),a		;179d
	ld (0c038h),a		;17a0
	ld (0c047h),a		;17a3
	ld (0c04bh),a		;17a6
	ld (0c04fh),a		;17a9
	ld (0c053h),a		;17ac
	ld (0c057h),a		;17af
	ld (0c05bh),a		;17b2
	ret			;17b5
L_17B6:
	di			;17b6
	ld a,0c3h		;17b7
	ld (0c030h),a		;17b9
	ld hl,03198h		;17bc
	ld (0c031h),hl		;17bf
	ld (0c034h),a		;17c2
	ld hl,02ef1h		;17c5
	ld (0c035h),hl		;17c8
	ld (0c038h),a		;17cb
	ld hl,0041ah		;17ce
	ld (0c039h),hl		;17d1
	ld (0c047h),a		;17d4
	ld hl,03180h		;17d7
	ld (0c048h),hl		;17da
	ld (0c04bh),a		;17dd
	ld hl,0318ch		;17e0
	ld (0c04ch),hl		;17e3
	ld (0c04fh),a		;17e6
	ld hl,03087h		;17e9
	ld (0c050h),hl		;17ec
	ld (0c053h),a		;17ef
	ld hl,04759h		;17f2
	ld (0c054h),hl		;17f5
	ld (0c057h),a		;17f8
	ld hl,025fbh		;17fb
	ld (0c058h),hl		;17fe
	ei			;1801
	ret			;1802
L_1803:
	dec a			;1803
	add a,a			;1804
	ld e,a			;1805
	ld d,000h		;1806
	ld hl,01ed3h		;1808
	add hl,de			;180b
	ld e,(hl)			;180c
	inc hl			;180d
	ld d,(hl)			;180e
	ld hl,07000h		;180f
	call 0d041h		;1812
	ret			;1815
L_1816:
	ld a,(0fafch)		;1816
	and 004h		;1819
	jr z,L_1829		;181b
	ld a,(01894h)		;181d
	cp 002h		;1820
	jr z,L_1866		;1822
	ld a,002h		;1824
	ld (01894h),a		;1826
L_1829:
	ld a,(06363h)		;1829
	call L_1803		;182c
	ld hl,07000h		;182f
	ld de,04000h		;1832
	ld bc,02000h		;1835
	xor a			;1838
	call L_2240		;1839
	ld a,(06363h)		;183c
	call L_1B83		;183f
	ld hl,09000h		;1842
	ld de,06000h		;1845
	ld bc,01000h		;1848
	xor a			;184b
	call L_2240		;184c
	ld a,(06363h)		;184f
	call L_1CC5		;1852
	ld hl,0a000h		;1855
	ld de,07000h		;1858
	ld bc,01000h		;185b
	xor a			;185e
	call L_2240		;185f
	call L_1CD8		;1862
	ret			;1865
L_1866:
	ld hl,07000h		;1866
	ld de,04000h		;1869
	ld bc,02000h		;186c
	ex de,hl			;186f
	xor a			;1870
	call L_224F		;1871
	ld hl,09000h		;1874
	ld de,06000h		;1877
	ld bc,01000h		;187a
	ex de,hl			;187d
	xor a			;187e
	call L_224F		;187f
	ld hl,0a000h		;1882
	ld de,07000h		;1885
	ld bc,01000h		;1888
	ex de,hl			;188b
	xor a			;188c
	call L_224F		;188d
	call L_1CD8		;1890
	ret			;1893

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1894..0x1895  (1 bytes)
DATA_1894:
	defb 000h	; 1894

; ======================================================================
; CODIGO 0x1895..0x1913  (126 bytes)
; ======================================================================


L_1895:
	ld a,(0fafch)		;1895
	and 004h		;1898
	jr z,L_18A8		;189a
	ld a,(01913h)		;189c
	cp 002h		;189f
	jr z,L_18E5		;18a1
	ld a,002h		;18a3
	ld (01913h),a		;18a5
L_18A8:
	ld a,(06363h)		;18a8
	call L_1803		;18ab
	ld hl,07000h		;18ae
	ld de,08000h		;18b1
	ld bc,02000h		;18b4
	xor a			;18b7
	call L_2240		;18b8
	ld a,(06363h)		;18bb
	call L_1B83		;18be
	ld hl,09000h		;18c1
	ld de,0a000h		;18c4
	ld bc,01000h		;18c7
	xor a			;18ca
	call L_2240		;18cb
	ld a,(06363h)		;18ce
	call L_1CC5		;18d1
	ld hl,0a000h		;18d4
	ld de,0b000h		;18d7
	ld bc,01000h		;18da
	xor a			;18dd
	call L_2240		;18de
	call L_1CD8		;18e1
	ret			;18e4
L_18E5:
	ld hl,07000h		;18e5
	ld de,08000h		;18e8
	ld bc,02000h		;18eb
	ex de,hl			;18ee
	xor a			;18ef
	call L_224F		;18f0
	ld hl,09000h		;18f3
	ld de,0a000h		;18f6
	ld bc,01000h		;18f9
	ex de,hl			;18fc
	xor a			;18fd
	call L_224F		;18fe
	ld hl,0a000h		;1901
	ld de,0b000h		;1904
	ld bc,01000h		;1907
	ex de,hl			;190a
	xor a			;190b
	call L_224F		;190c
	call L_1CD8		;190f
	ret			;1912

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1913..0x1914  (1 bytes)
DATA_1913:
	defb 000h	; 1913

; ======================================================================
; CODIGO 0x1914..0x1992  (126 bytes)
; ======================================================================


L_1914:
	ld a,(0fafch)		;1914
	and 004h		;1917
	jr z,L_1927		;1919
	ld a,(01992h)		;191b
	cp 002h		;191e
	jr z,L_1964		;1920
	ld a,002h		;1922
	ld (01992h),a		;1924
L_1927:
	ld a,(06363h)		;1927
	call L_1803		;192a
	ld hl,07000h		;192d
	ld de,0c000h		;1930
	ld bc,02000h		;1933
	xor a			;1936
	call L_2240		;1937
	ld a,(06363h)		;193a
	call L_1B83		;193d
	ld hl,09000h		;1940
	ld de,0e000h		;1943
	ld bc,01000h		;1946
	xor a			;1949
	call L_2240		;194a
	ld a,(06363h)		;194d
	call L_1CC5		;1950
	ld hl,0a000h		;1953
	ld de,0f000h		;1956
	ld bc,01000h		;1959
	xor a			;195c
	call L_2240		;195d
	call L_1CD8		;1960
	ret			;1963
L_1964:
	ld hl,07000h		;1964
	ld de,0c000h		;1967
	ld bc,02000h		;196a
	ex de,hl			;196d
	xor a			;196e
	call L_224F		;196f
	ld hl,09000h		;1972
	ld de,0e000h		;1975
	ld bc,01000h		;1978
	ex de,hl			;197b
	xor a			;197c
	call L_224F		;197d
	ld hl,0a000h		;1980
	ld de,0f000h		;1983
	ld bc,01000h		;1986
	ex de,hl			;1989
	xor a			;198a
	call L_224F		;198b
	call L_1CD8		;198e
	ret			;1991

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1992..0x1993  (1 bytes)
DATA_1992:
	defb 000h	; 1992

; ======================================================================
; CODIGO 0x1993..0x1aa6  (275 bytes)
; ======================================================================


L_1993:
	ld a,(0fafch)		;1993
	and 004h		;1996
	jr z,L_199A		;1998
L_199A:
	ld a,(06363h)		;199a
	call L_1803		;199d
	ld hl,0a800h		;19a0
	ld de,02057h		;19a3
	call 0d041h		;19a6
	ld hl,0a800h		;19a9
	ld de,01000h		;19ac
	ld bc,00800h		;19af
	ld a,001h		;19b2
	call L_2240		;19b4
	ld hl,0a800h		;19b7
	ld de,0205dh		;19ba
	call 0d041h		;19bd
	ld hl,0a800h		;19c0
	ld de,01800h		;19c3
	ld bc,00800h		;19c6
	ld a,001h		;19c9
	call L_2240		;19cb
	ld hl,0a800h		;19ce
	ld de,02063h		;19d1
	call 0d041h		;19d4
	ld hl,0a800h		;19d7
	ld de,02000h		;19da
	ld bc,00800h		;19dd
	ld a,001h		;19e0
	call L_2240		;19e2
	ld hl,0a800h		;19e5
	ld de,02069h		;19e8
	call 0d041h		;19eb
	ld hl,0a800h		;19ee
	ld de,02800h		;19f1
	ld bc,00800h		;19f4
	ld a,001h		;19f7
	call L_2240		;19f9
	ld hl,0a800h		;19fc
	ld de,0206fh		;19ff
	call 0d041h		;1a02
	ld hl,0a800h		;1a05
	ld de,03000h		;1a08
	ld bc,00800h		;1a0b
	ld a,001h		;1a0e
	call L_2240		;1a10
	ld hl,0a800h		;1a13
	ld de,02075h		;1a16
	call 0d041h		;1a19
	ld hl,0a800h		;1a1c
	ld de,03800h		;1a1f
	ld bc,00800h		;1a22
	ld a,001h		;1a25
	call L_2240		;1a27
	ld hl,0a800h		;1a2a
	ld de,0207bh		;1a2d
	call 0d041h		;1a30
	ld hl,0a800h		;1a33
	ld de,04000h		;1a36
	ld bc,00800h		;1a39
	ld a,001h		;1a3c
	call L_2240		;1a3e
	ld hl,0a800h		;1a41
	ld de,02081h		;1a44
	call 0d041h		;1a47
	ld hl,0a800h		;1a4a
	ld de,04800h		;1a4d
	ld bc,00800h		;1a50
	ld a,001h		;1a53
	call L_2240		;1a55
	ld hl,0a800h		;1a58
	ld de,0204bh		;1a5b
	call 0d041h		;1a5e
	ld hl,0a800h		;1a61
	ld de,00000h		;1a64
	ld bc,00800h		;1a67
	ld a,001h		;1a6a
	call L_2240		;1a6c
	ld hl,0a800h		;1a6f
	ld de,02051h		;1a72
	call 0d041h		;1a75
	ld hl,0a800h		;1a78
	ld de,00800h		;1a7b
	ld bc,00800h		;1a7e
	ld a,001h		;1a81
	call L_2240		;1a83
	ld hl,09000h		;1a86
	ld de,0a000h		;1a89
	ld bc,01000h		;1a8c
	ex de,hl			;1a8f
	xor a			;1a90
	call L_224F		;1a91
	ld hl,0a000h		;1a94
	ld de,0b000h		;1a97
	ld bc,01000h		;1a9a
	ex de,hl			;1a9d
	xor a			;1a9e
	call L_224F		;1a9f
	call L_1CD8		;1aa2
	ret			;1aa5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1aa6..0x1aa7  (1 bytes)
DATA_1AA6:
	defb 000h	; 1aa6

; ======================================================================
; CODIGO 0x1aa7..0x1ad0  (41 bytes)
; ======================================================================


L_1AA7:
	ld a,(01778h)		;1aa7
	cp 002h		;1aaa
	ret z			;1aac
	ld a,(06362h)		;1aad
L_1AB0:
	dec a			;1ab0
	add a,a			;1ab1
	ld e,a			;1ab2
	ld d,000h		;1ab3
	ld hl,01ad0h		;1ab5
	add hl,de			;1ab8
	ld e,(hl)			;1ab9
	inc hl			;1aba
	ld d,(hl)			;1abb
	ld hl,0b000h		;1abc
	call 0d041h		;1abf
	ret			;1ac2
L_1AC3:
	ld a,(01778h)		;1ac3
	cp 002h		;1ac6
	jr z,L_1ACA		;1ac8
L_1ACA:
	xor a			;1aca
	call L_0259		;1acb
	ei			;1ace
	ret			;1acf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ad0..0x1ae0  (16 bytes)
DATA_1AD0:
	defb 053h,01fh,058h,01fh,05dh,01fh,062h,01fh,067h,01fh,06ch,01fh,06ch,01fh,06ch,01fh	; 1ad0  S.X.].b.g.l.l.l.

; ======================================================================
; CODIGO 0x1ae0..0x1e13  (819 bytes)
; ======================================================================


L_1AE0:
	ld a,020h		;1ae0
	ld (0636ch),a		;1ae2
	ld a,016h		;1ae5
	ld (0636bh),a		;1ae7
	ld hl,002c0h		;1aea
	ld (0636dh),hl		;1aed
	ld hl,0a000h		;1af0
	ld (06373h),hl		;1af3
	ld hl,0a400h		;1af6
	ld (06375h),hl		;1af9
	ld a,(0fcafh)		;1afc
	cp 004h		;1aff
	jr z,L_1B08		;1b01
	ld hl,01b00h		;1b03
	jr L_1B0B		;1b06
L_1B08:
	ld hl,01e00h		;1b08
L_1B0B:
	ld (06360h),hl		;1b0b
	ld a,(06362h)		;1b0e
	dec a			;1b11
	add a,a			;1b12
	ld e,a			;1b13
	ld d,000h		;1b14
	ld hl,0101ah		;1b16
	add hl,de			;1b19
	ld e,(hl)			;1b1a
	inc hl			;1b1b
	ld d,(hl)			;1b1c
	ld (00356h),de		;1b1d
	ld a,(06362h)		;1b21
	dec a			;1b24
	ld e,a			;1b25
	ld d,000h		;1b26
	ld hl,00fdbh		;1b28
	add hl,de			;1b2b
	ld a,(hl)			;1b2c
	ld (0fb10h),a		;1b2d
	ld a,(0059ch)		;1b30
	ld (064d4h),a		;1b33
	ld a,001h		;1b36
	call L_1B3F		;1b38
	call L_1B4C		;1b3b
	ret			;1b3e
L_1B3F:
	ld (0653dh),a		;1b3f
	ld (0653eh),a		;1b42
	ld (0653bh),a		;1b45
	ld (0653ch),a		;1b48
	ret			;1b4b
L_1B4C:
	xor a			;1b4c
	ld (06541h),a		;1b4d
	ld (004ech),a		;1b50
	ret			;1b53
L_1B54:
	ld a,020h		;1b54
	ld (0636ch),a		;1b56
	ld a,016h		;1b59
	ld (0636bh),a		;1b5b
	ld hl,002c0h		;1b5e
	ld (0636dh),hl		;1b61
	ld hl,0a000h		;1b64
	ld (06373h),hl		;1b67
	ld hl,0a400h		;1b6a
	ld (06375h),hl		;1b6d
	ld a,(0fcafh)		;1b70
	cp 004h		;1b73
	jr z,L_1B7C		;1b75
	ld hl,01b00h		;1b77
	jr L_1B7F		;1b7a
L_1B7C:
	ld hl,01e00h		;1b7c
L_1B7F:
	ld (06360h),hl		;1b7f
	ret			;1b82
L_1B83:
	dec a			;1b83
	add a,a			;1b84
	ld l,a			;1b85
	ld h,000h		;1b86
	ld de,01e75h		;1b88
	add hl,de			;1b8b
	ld e,(hl)			;1b8c
	inc hl			;1b8d
	ld d,(hl)			;1b8e
	ld hl,09000h		;1b8f
	call 0d041h		;1b92
	ret			;1b95
L_1B96:
	ld a,(01778h)		;1b96
	cp 002h		;1b99
	ret z			;1b9b
	ld a,(06362h)		;1b9c
	call L_1B83		;1b9f
	ld a,(06362h)		;1ba2
	call L_1CC5		;1ba5
	call L_1CD8		;1ba8
	ld hl,0a000h		;1bab
	ld de,01efbh		;1bae
	call 0d041h		;1bb1
	ld hl,0a000h		;1bb4
	ld (0c069h),hl		;1bb7
	ld hl,001d0h		;1bba
	ld (0c05fh),hl		;1bbd
	ld hl,00000h		;1bc0
	ld (0c061h),hl		;1bc3
	call L_2450		;1bc6
	ld hl,0a1d0h		;1bc9
	ld (0c069h),hl		;1bcc
	ld hl,001d0h		;1bcf
	ld (0c05fh),hl		;1bd2
	ld hl,02000h		;1bd5
	ld (0c061h),hl		;1bd8
	call L_2450		;1bdb
	ld a,(06362h)		;1bde
	dec a			;1be1
	add a,a			;1be2
	ld e,a			;1be3
	ld d,000h		;1be4
	ld hl,01010h		;1be6
	add hl,de			;1be9
	ld e,(hl)			;1bea
	inc hl			;1beb
	ld d,(hl)			;1bec
	ld (0c069h),de		;1bed
	ld hl,02000h		;1bf1
	ld (0c061h),hl		;1bf4
	ld hl,00008h		;1bf7
	ld (0c05fh),hl		;1bfa
	call L_2450		;1bfd
L_1C00:
	ld a,(06362h)		;1c00
	dec a			;1c03
	add a,a			;1c04
	ld e,a			;1c05
	ld d,000h		;1c06
	ld hl,00fe8h		;1c08
	add hl,de			;1c0b
	ld e,(hl)			;1c0c
	inc hl			;1c0d
	ld d,(hl)			;1c0e
	ld hl,00190h		;1c0f
	ld b,008h		;1c12
	call L_0372		;1c14
	ld a,(06362h)		;1c17
	dec a			;1c1a
	add a,a			;1c1b
	ld e,a			;1c1c
	ld d,000h		;1c1d
	ld hl,00ff2h		;1c1f
	add hl,de			;1c22
	ld e,(hl)			;1c23
	inc hl			;1c24
	ld d,(hl)			;1c25
	ex de,hl			;1c26
	ld e,(hl)			;1c27
	inc hl			;1c28
	ld d,(hl)			;1c29
	inc hl			;1c2a
	push hl			;1c2b
	ld hl,00048h		;1c2c
	ld b,004h		;1c2f
	call L_0372		;1c31
	pop hl			;1c34
	ld e,(hl)			;1c35
	inc hl			;1c36
	ld d,(hl)			;1c37
	inc hl			;1c38
	push hl			;1c39
	ld hl,000d0h		;1c3a
	ld b,004h		;1c3d
	call L_0372		;1c3f
	pop hl			;1c42
	ld e,(hl)			;1c43
	inc hl			;1c44
	ld d,(hl)			;1c45
	inc hl			;1c46
	push hl			;1c47
	ld hl,00120h		;1c48
	ld b,004h		;1c4b
	call L_0372		;1c4d
	pop hl			;1c50
	ld e,(hl)			;1c51
	inc hl			;1c52
	ld d,(hl)			;1c53
	inc hl			;1c54
	push hl			;1c55
	ld hl,00150h		;1c56
	ld b,004h		;1c59
	call L_0372		;1c5b
	pop hl			;1c5e
	ld e,(hl)			;1c5f
	inc hl			;1c60
	ld d,(hl)			;1c61
	inc hl			;1c62
	ld hl,00170h		;1c63
	ld b,004h		;1c66
	call L_0372		;1c68
	ld a,(06362h)		;1c6b
	dec a			;1c6e
	call L_1D03		;1c6f
	ei			;1c72
	ret			;1c73
L_1C74:
	ld a,(01778h)		;1c74
	cp 002h		;1c77
	jr z,L_1CB6		;1c79
	call L_2C3B		;1c7b
	ld a,(06362h)		;1c7e
	dec a			;1c81
	add a,a			;1c82
	ld e,a			;1c83
	ld d,000h		;1c84
	ld hl,01ee7h		;1c86
	add hl,de			;1c89
	ld e,(hl)			;1c8a
	inc hl			;1c8b
	ld d,(hl)			;1c8c
	ld hl,0a800h		;1c8d
	call 0d041h		;1c90
	ld a,(06362h)		;1c93
	dec a			;1c96
	add a,a			;1c97
	ld e,a			;1c98
	ld d,000h		;1c99
	ld hl,01ef1h		;1c9b
	add hl,de			;1c9e
	ld e,(hl)			;1c9f
	inc hl			;1ca0
	ld d,(hl)			;1ca1
	ld hl,06bc0h		;1ca2
	call 0d041h		;1ca5
	ld hl,0a800h		;1ca8
	ld de,03800h		;1cab
	ld bc,00800h		;1cae
	xor a			;1cb1
	call L_225E		;1cb2
	ei			;1cb5
L_1CB6:
	ld hl,06c00h		;1cb6
	ld de,l1c00h		;1cb9
	ld bc,00200h		;1cbc
	xor a			;1cbf
	call L_225E		;1cc0
	ei			;1cc3
	ret			;1cc4
L_1CC5:
	dec a			;1cc5
	add a,a			;1cc6
	ld l,a			;1cc7
	ld h,000h		;1cc8
	ld de,01e63h		;1cca
	add hl,de			;1ccd
	ld e,(hl)			;1cce
	inc hl			;1ccf
	ld d,(hl)			;1cd0
	ld hl,0a000h		;1cd1
	call 0d041h		;1cd4
	ret			;1cd7
L_1CD8:
	ld hl,0a000h		;1cd8
	ld (0c069h),hl		;1cdb
	ld hl,00800h		;1cde
	ld (0c05fh),hl		;1ce1
	ld hl,00000h		;1ce4
	ld (0c061h),hl		;1ce7
	call L_2450		;1cea
	ld hl,0a800h		;1ced
	ld (0c069h),hl		;1cf0
	ld hl,00800h		;1cf3
	ld (0c05fh),hl		;1cf6
	ld hl,02000h		;1cf9
	ld (0c061h),hl		;1cfc
	call L_2450		;1cff
	ret			;1d02
L_1D03:
	ld hl,01e87h		;1d03
	add a,a			;1d06
	add a,a			;1d07
	ld e,a			;1d08
	ld d,000h		;1d09
	add hl,de			;1d0b
	ld e,(hl)			;1d0c
	inc hl			;1d0d
	ld d,(hl)			;1d0e
	inc hl			;1d0f
	push hl			;1d10
	ld hl,0a800h		;1d11
	call 0d041h		;1d14
	ld hl,0a9d0h		;1d17
	ld (0c069h),hl		;1d1a
	ld hl,001d0h		;1d1d
	ld (0c061h),hl		;1d20
	ld a,(06362h)		;1d23
	dec a			;1d26
	ld e,a			;1d27
	ld d,000h		;1d28
	ld a,(0fb10h)		;1d2a
	ld b,03ah		;1d2d
	sub b			;1d2f
	ld l,a			;1d30
	ld h,000h		;1d31
	add hl,hl			;1d33
	add hl,hl			;1d34
	add hl,hl			;1d35
	ld (0c05fh),hl		;1d36
	call L_248B		;1d39
	pop hl			;1d3c
	ld e,(hl)			;1d3d
	inc hl			;1d3e
	ld d,(hl)			;1d3f
	ld hl,0a800h		;1d40
	call 0d041h		;1d43
	ld hl,021d0h		;1d46
	ld (0c061h),hl		;1d49
	call L_248B		;1d4c
	ret			;1d4f
L_1D50:
	push hl			;1d50
	push af			;1d51
	ld de,0a800h		;1d52
	ld bc,00800h		;1d55
	call L_224F		;1d58
	call L_1E06		;1d5b
	ld hl,0a800h		;1d5e
	ld (0c069h),hl		;1d61
	ld hl,00000h		;1d64
	ld (0c061h),hl		;1d67
	ld hl,00800h		;1d6a
	ld (0c05fh),hl		;1d6d
	call L_24C3		;1d70
	call L_1E06		;1d73
	call L_24D4		;1d76
	call L_1E06		;1d79
	pop af			;1d7c
	pop hl			;1d7d
	ld de,00800h		;1d7e
	add hl,de			;1d81
	ld de,0a800h		;1d82
	ld bc,00800h		;1d85
	call L_224F		;1d88
	call L_1E06		;1d8b
	ld hl,0a800h		;1d8e
	ld (0c069h),hl		;1d91
	ld hl,02000h		;1d94
	ld (0c061h),hl		;1d97
	ld hl,00800h		;1d9a
	ld (0c05fh),hl		;1d9d
	call L_24C3		;1da0
	call L_1E06		;1da3
	call L_24D4		;1da6
	call L_1E06		;1da9
	xor a			;1dac
	ld (0c06bh),a		;1dad
	ret			;1db0
L_1DB1:
	push hl			;1db1
	push af			;1db2
	ld de,0a800h		;1db3
	ld bc,00800h		;1db6
	call L_224F		;1db9
	call L_1E06		;1dbc
	ld hl,0a800h		;1dbf
	ld (0c069h),hl		;1dc2
	ld hl,00000h		;1dc5
	ld (0c061h),hl		;1dc8
	ld hl,00800h		;1dcb
	ld (0c05fh),hl		;1dce
	call L_24EA		;1dd1
	call L_1E06		;1dd4
	pop af			;1dd7
	pop hl			;1dd8
	ld de,00800h		;1dd9
	add hl,de			;1ddc
	ld de,0a800h		;1ddd
	ld bc,00800h		;1de0
	call L_224F		;1de3
	call L_1E06		;1de6
	ld hl,0a800h		;1de9
	ld (0c069h),hl		;1dec
	ld hl,02000h		;1def
	ld (0c061h),hl		;1df2
	ld hl,00800h		;1df5
	ld (0c05fh),hl		;1df8
	call L_24EA		;1dfb
	call L_1E06		;1dfe
	xor a			;1e01
	ld (0c06bh),a		;1e02
	ret			;1e05
L_1E06:
	ei			;1e06
	ld bc,00200h		;1e07
L_1E0A:
	nop			;1e0a
	nop			;1e0b
	nop			;1e0c
	dec bc			;1e0d
	ld a,b			;1e0e
	or c			;1e0f
	jr nz,L_1E0A		;1e10
	ret			;1e12

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1e13..0x1e50  (61 bytes)
DATA_1E13:
	defb 0afh,021h,000h,0a8h,077h,023h,03ch,020h,0fbh,0afh,021h,000h,0a8h,011h,000h,018h	; 1e13  .!..w#< ..!.....
	defb 001h,000h,001h,0cdh,05eh,022h,0fbh,0afh,021h,000h,0a8h,011h,000h,019h,001h,000h	; 1e23  ....^"..!.......
	defb 001h,0cdh,05eh,022h,0fbh,0afh,021h,000h,0a8h,011h,000h,01ah,001h,000h,001h,0cdh	; 1e33  ..^"..!.........
	defb 05eh,022h,0fbh,03ah,042h,0c0h,02fh,0e6h,040h,0c2h,046h,01eh,0c9h	; 1e43  ^".:B./.@.F..

; ======================================================================
; CODIGO 0x1e50..0x1e63  (19 bytes)
; ======================================================================


L_1E50:
	ld d,000h		;1e50
	ld e,016h		;1e52
	call L_57E3		;1e54
	ld hl,01024h		;1e57
	ld bc,00040h		;1e5a
	xor a			;1e5d
	call L_225E		;1e5e
	ei			;1e61
	ret			;1e62

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1e63..0x20e3  (640 bytes)
DATA_1E63:
	defb 0feh,01eh,003h,01fh,008h,01fh,00dh,01fh,012h,01fh,017h,01fh,01ch,01fh,01ch,01fh	; 1e63  ................
	defb 021h,01fh,026h,01fh,02bh,01fh,030h,01fh,035h,01fh,03ah,01fh,03fh,01fh,044h,01fh	; 1e73  !.&.+.0.5.:.?.D.
	defb 044h,01fh,04eh,01fh,0a3h,01fh,0a9h,01fh,0c7h,01fh,0cdh,01fh,0ebh,01fh,0f1h,01fh	; 1e83  D.N.............
	defb 00fh,020h,015h,020h,033h,020h,039h,020h,0afh,01fh,0b5h,01fh,0bbh,01fh,0c1h,01fh	; 1e93  . . 3 9 ........
	defb 0d3h,01fh,0d9h,01fh,0dfh,01fh,0e5h,01fh,0f7h,01fh,0fdh,01fh,003h,020h,009h,020h	; 1ea3  ............. .
	defb 01bh,020h,021h,020h,027h,020h,02dh,020h,03fh,020h,03fh,020h,03fh,020h,045h,020h	; 1eb3  . ! ' - ? ? ? E
	defb 04bh,020h,051h,020h,057h,020h,05dh,020h,063h,020h,069h,020h,06fh,020h,075h,020h	; 1ec3  K Q W ] c i o u
	defb 071h,01fh,076h,01fh,07bh,01fh,080h,01fh,085h,01fh,08ah,01fh,08fh,01fh,094h,01fh	; 1ed3  q.v.{...........
	defb 099h,01fh,09eh,01fh,087h,020h,08ch,020h,091h,020h,096h,020h,09bh,020h,0a0h,020h	; 1ee3  ..... . . . . .
	defb 0a5h,020h,0aah,020h,0afh,020h,0b4h,020h,049h,04eh,000h,050h,041h,054h,031h,000h	; 1ef3  . . . . IN.PAT1.
	defb 050h,041h,054h,032h,000h,050h,041h,054h,033h,000h,050h,041h,054h,034h,000h,050h	; 1f03  PAT2.PAT3.PAT4.P
	defb 041h,054h,035h,000h,050h,041h,054h,036h,000h,050h,041h,054h,037h,000h,050h,041h	; 1f13  AT5.PAT6.PAT7.PA
	defb 054h,039h,000h,04dh,041h,050h,031h,000h,04dh,041h,050h,032h,000h,04dh,041h,050h	; 1f23  T9.MAP1.MAP2.MAP
	defb 033h,000h,04dh,041h,050h,034h,000h,04dh,041h,050h,035h,000h,04dh,041h,050h,036h	; 1f33  3.MAP4.MAP5.MAP6
	defb 000h,04dh,041h,050h,037h,000h,04dh,041h,050h,038h,000h,04dh,041h,050h,039h,000h	; 1f43  .MAP7.MAP8.MAP9.
	defb 042h,047h,04dh,031h,000h,042h,047h,04dh,032h,000h,042h,047h,04dh,033h,000h,042h	; 1f53  BGM1.BGM2.BGM3.B
	defb 047h,04dh,034h,000h,042h,047h,04dh,035h,000h,042h,047h,04dh,038h,000h,053h,054h	; 1f63  GM4.BGM5.BGM8.ST
	defb 047h,031h,000h,053h,054h,047h,032h,000h,053h,054h,047h,033h,000h,053h,054h,047h	; 1f73  G1.STG2.STG3.STG
	defb 034h,000h,053h,054h,047h,035h,000h,053h,054h,047h,036h,000h,053h,054h,047h,037h	; 1f83  4.STG5.STG6.STG7
	defb 000h,053h,054h,047h,038h,000h,053h,054h,047h,039h,000h,053h,054h,047h,041h,000h	; 1f93  .STG8.STG9.STGA.
	defb 045h,04eh,031h,041h,050h,000h,045h,04eh,031h,041h,043h,000h,045h,04eh,031h,042h	; 1fa3  EN1AP.EN1AC.EN1B
	defb 050h,000h,045h,04eh,031h,042h,043h,000h,045h,04eh,031h,043h,050h,000h,045h,04eh	; 1fb3  P.EN1BC.EN1CP.EN
	defb 031h,043h,043h,000h,045h,04eh,032h,041h,050h,000h,045h,04eh,032h,041h,043h,000h	; 1fc3  1CC.EN2AP.EN2AC.
	defb 045h,04eh,032h,042h,050h,000h,045h,04eh,032h,042h,043h,000h,045h,04eh,032h,043h	; 1fd3  EN2BP.EN2BC.EN2C
	defb 050h,000h,045h,04eh,032h,043h,043h,000h,045h,04eh,033h,041h,050h,000h,045h,04eh	; 1fe3  P.EN2CC.EN3AP.EN
	defb 033h,041h,043h,000h,045h,04eh,033h,042h,050h,000h,045h,04eh,033h,042h,043h,000h	; 1ff3  3AC.EN3BP.EN3BC.
	defb 045h,04eh,033h,043h,050h,000h,045h,04eh,033h,043h,043h,000h,045h,04eh,034h,041h	; 2003  EN3CP.EN3CC.EN4A
	defb 050h,000h,045h,04eh,034h,041h,043h,000h,045h,04eh,034h,042h,050h,000h,045h,04eh	; 2013  P.EN4AC.EN4BP.EN
	defb 034h,042h,043h,000h,045h,04eh,034h,043h,050h,000h,045h,04eh,034h,043h,043h,000h	; 2023  4BC.EN4CP.EN4CC.
	defb 045h,04eh,035h,041h,050h,000h,045h,04eh,035h,041h,043h,000h,045h,04eh,035h,043h	; 2033  EN5AP.EN5AC.EN5C
	defb 050h,000h,045h,04eh,035h,043h,043h,000h,045h,04eh,038h,041h,050h,000h,045h,04eh	; 2043  P.EN5CC.EN8AP.EN
	defb 038h,041h,043h,000h,045h,04eh,038h,042h,050h,000h,045h,04eh,038h,042h,043h,000h	; 2053  8AC.EN8BP.EN8BC.
	defb 045h,04eh,038h,043h,050h,000h,045h,04eh,038h,043h,043h,000h,045h,04eh,038h,044h	; 2063  EN8CP.EN8CC.EN8D
	defb 050h,000h,045h,04eh,038h,044h,043h,000h,045h,04eh,038h,045h,050h,000h,045h,04eh	; 2073  P.EN8DC.EN8EP.EN
	defb 038h,045h,043h,000h,053h,050h,050h,031h,000h,053h,050h,050h,032h,000h,053h,050h	; 2083  8EC.SPP1.SPP2.SP
	defb 050h,033h,000h,053h,050h,050h,034h,000h,053h,050h,050h,035h,000h,053h,050h,043h	; 2093  P3.SPP4.SPP5.SPC
	defb 031h,000h,053h,050h,043h,032h,000h,053h,050h,043h,033h,000h,053h,050h,043h,034h	; 20a3  1.SPC2.SPC3.SPC4
	defb 000h,053h,050h,043h,035h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20b3  .SPC5...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d5h,0c5h,0f5h,058h	; 20c3  ...............X
	defb 057h,03ah,035h,0d0h,04fh,0edh,051h,07bh,0f6h,080h,0edh,079h,0f1h,0c1h,0d1h,0c9h	; 20d3  W:5.O.Q{...y....

; ======================================================================
; CODIGO 0x20e3..0x2107  (36 bytes)
; ======================================================================


L_20E3:
	push af			;20e3
L_20E4:
	ld a,002h		;20e4
	di			;20e6
	call L_20F7		;20e7
	ei			;20ea
	and 001h		;20eb
	jr nz,L_20E4		;20ed
	xor a			;20ef
	di			;20f0
	call L_20F7		;20f1
	ei			;20f4
	pop af			;20f5
	ret			;20f6
L_20F7:
	push bc			;20f7
	ld b,a			;20f8
	ld a,(0d035h)		;20f9
	ld c,a			;20fc
	out (c),b		;20fd
	ld a,08fh		;20ff
	out (c),a		;2101
	in a,(c)		;2103
	pop bc			;2105
	ret			;2106

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2107..0x214d  (70 bytes)
DATA_2107:
	defb 0c5h,006h,000h,03ah,035h,0d0h,04fh,0edh,041h,03eh,080h,0f6h,02eh,0edh,079h,0c1h	; 2107  ...:5.O.A>....y.
	defb 0c9h,0c5h,0f5h,0cdh,0e3h,020h,0b7h,028h,00dh,0feh,001h,028h,00dh,0feh,002h,028h	; 2117  ..... .(...(...(
	defb 00dh,0feh,003h,028h,00dh,0c9h,03eh,01fh,018h,00ch,03eh,03fh,018h,008h,03eh,05fh	; 2127  ...(..>...>?..>_
	defb 018h,004h,03eh,07fh,018h,000h,0f3h,047h,03ah,035h,0d0h,04fh,0edh,041h,03eh,082h	; 2137  ..>....G:5.O.A>.
	defb 0edh,079h,0fbh,0f1h,0c1h,0c9h	; 2147

; ======================================================================
; CODIGO 0x214d..0x21a1  (84 bytes)
; ======================================================================


L_214D:
	push hl			;214d
	push de			;214e
	push af			;214f
	ld (0fcafh),a		;2150
	dec a			;2153
	add a,a			;2154
	ld e,a			;2155
	ld d,000h		;2156
	ld hl,021a1h		;2158
	add hl,de			;215b
	ld e,(hl)			;215c
	inc hl			;215d
	di			;215e
	push bc			;215f
	ld b,e			;2160
	ld a,(0d035h)		;2161
	ld c,a			;2164
	out (c),b		;2165
	ld a,080h		;2167
	or 000h		;2169
	out (c),a		;216b
	pop bc			;216d
	ei			;216e
	ld e,(hl)			;216f
	ld a,(021c1h)		;2170
	dec a			;2173
	jr nz,L_2178		;2174
	set 6,e		;2176
L_2178:
	ld a,(021c2h)		;2178
	dec a			;217b
	jr nz,L_2180		;217c
	set 1,e		;217e
L_2180:
	ld a,(021c3h)		;2180
	dec a			;2183
	jr nz,L_2188		;2184
	set 0,e		;2186
L_2188:
	ld a,e			;2188
	ld (021c4h),a		;2189
	di			;218c
	push bc			;218d
	ld b,e			;218e
	ld a,(0d035h)		;218f
	ld c,a			;2192
	out (c),b		;2193
	ld a,080h		;2195
	or 001h		;2197
	out (c),a		;2199
	pop bc			;219b
	ei			;219c
	pop af			;219d
	pop de			;219e
	pop hl			;219f
	ret			;21a0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21a1..0x21c5  (36 bytes)
DATA_21A1:
	defb 000h,020h,002h,020h,000h,028h,004h,020h,006h,020h,008h,020h,00ah,020h,00eh,020h	; 21a1  . . .(. . . . .
	defb 000h,020h,002h,020h,000h,028h,004h,020h,006h,020h,008h,020h,00ah,020h,00eh,020h	; 21b1  . . .(. . . . .
	defb 001h,001h,000h,000h	; 21c1

; ======================================================================
; CODIGO 0x21c5..0x21e1  (28 bytes)
; ======================================================================


L_21C5:
	push bc			;21c5
	push af			;21c6
	call L_20E3		;21c7
	ld b,028h		;21ca
	di			;21cc
	push bc			;21cd
	ld b,b			;21ce
	ld a,(0d035h)		;21cf
	ld c,a			;21d2
	out (c),b		;21d3
	ld a,080h		;21d5
	or 008h		;21d7
	out (c),a		;21d9
	pop bc			;21db
	ei			;21dc
	pop af			;21dd
	pop bc			;21de
	ret			;21df
L_21E0:
	ret			;21e0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21e1..0x21fc  (27 bytes)
DATA_21E1:
	defb 0c5h,0f5h,0cdh,0e3h,020h,006h,02ah,0f3h,0c5h,040h,03ah,035h,0d0h,04fh,0edh,041h	; 21e1  .... .*..@:5.O.A
	defb 03eh,080h,0f6h,008h,0edh,079h,0c1h,0fbh,0f1h,0c1h,0c9h	; 21f1  >....y.....

; ======================================================================
; CODIGO 0x21fc..0x22ba  (190 bytes)
; ======================================================================


L_21FC:
	push bc			;21fc
	push af			;21fd
	call L_20E3		;21fe
	ld a,(021c4h)		;2201
	set 6,a		;2204
	ld (021c4h),a		;2206
	ld b,a			;2209
	di			;220a
	push bc			;220b
	ld b,b			;220c
	ld a,(0d035h)		;220d
	ld c,a			;2210
	out (c),b		;2211
	ld a,080h		;2213
	or 001h		;2215
	out (c),a		;2217
	pop bc			;2219
	ei			;221a
	pop af			;221b
	pop bc			;221c
	ret			;221d
L_221E:
	push bc			;221e
	push af			;221f
	call L_20E3		;2220
	ld a,(021c4h)		;2223
	res 6,a		;2226
	ld (021c4h),a		;2228
	ld b,a			;222b
	di			;222c
	push bc			;222d
	ld b,b			;222e
	ld a,(0d035h)		;222f
	ld c,a			;2232
	out (c),b		;2233
	ld a,080h		;2235
	or 001h		;2237
	out (c),a		;2239
	pop bc			;223b
	ei			;223c
	pop af			;223d
	pop bc			;223e
	ret			;223f
L_2240:
	push af			;2240
	ld a,(0fafch)		;2241
	and 004h		;2244
	jr z,L_224C		;2246
	pop af			;2248
	jp L_225E		;2249
L_224C:
	pop af			;224c
	scf			;224d
	ret			;224e
L_224F:
	push af			;224f
	ld a,(0fafch)		;2250
	and 004h		;2253
	jr z,L_225B		;2255
	pop af			;2257
	jp L_2265		;2258
L_225B:
	pop af			;225b
	scf			;225c
	ret			;225d
L_225E:
	call L_228D		;225e
	call L_226F		;2261
	ret			;2264
L_2265:
	ex de,hl			;2265
	or 080h		;2266
	call L_228D		;2268
	call L_227E		;226b
	ret			;226e
L_226F:
	ld d,b			;226f
	ld e,c			;2270
	ld a,(0d034h)		;2271
	ld c,a			;2274
	di			;2275
L_2276:
	outi		;2276
	dec de			;2278
	ld a,d			;2279
	or e			;227a
	jr nz,L_2276		;227b
	ret			;227d
L_227E:
	ld d,b			;227e
	ld e,c			;227f
	ld a,(0d034h)		;2280
	ld c,a			;2283
	di			;2284
L_2285:
	ini		;2285
	dec de			;2287
	ld a,d			;2288
	or e			;2289
	jr nz,L_2285		;228a
	ret			;228c
L_228D:
	push de			;228d
	push bc			;228e
	push af			;228f
	push af			;2290
	ld b,d			;2291
	sla d		;2292
	rla			;2294
	sla d		;2295
	rla			;2297
	di			;2298
	push af			;2299
	ld a,(0d035h)		;229a
	ld c,a			;229d
	pop af			;229e
	out (c),a		;229f
	ld a,08eh		;22a1
	out (c),a		;22a3
	out (c),e		;22a5
	res 7,b		;22a7
	pop af			;22a9
	bit 7,a		;22aa
	jr nz,L_22B2		;22ac
	set 6,b		;22ae
	jr L_22B4		;22b0
L_22B2:
	res 6,b		;22b2
L_22B4:
	out (c),b		;22b4
	pop af			;22b6
	pop bc			;22b7
	pop de			;22b8
	ret			;22b9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x22ba..0x2450  (406 bytes)
DATA_22BA:
	defb 0edh,053h,0eeh,022h,022h,0f0h,022h,02ah,0f0h,022h,07eh,0feh,0ffh,0c8h,0edh,05bh	; 22ba  .S.""."*."~....[
	defb 0eeh,022h,0cdh,0e3h,057h,02ah,0f0h,022h,001h,001h,000h,0afh,0cdh,05eh,022h,0fbh	; 22ca  ."..W*.".....^".
	defb 02ah,0f0h,022h,023h,022h,0f0h,022h,0cdh,03ch,023h,018h,0dbh,011h,0f2h,022h,0cdh	; 22da  *."#".".<#....".
	defb 0d4h,02dh,018h,0d3h,000h,000h,000h,000h,032h,023h,032h,023h,032h,023h,032h,023h	; 22ea  .-......2#2#2#2#
	defb 032h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h	; 22fa  2#2#2#2#2#2#2#2#
	defb 032h,023h,033h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h	; 230a  2#3#2#2#2#2#2#2#
	defb 032h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h,032h,023h	; 231a  2#2#2#2#2#2#2#2#
	defb 03ch,023h,050h,023h,065h,023h,06ah,023h,0c9h,0afh,032h,0efh,022h,021h,0eeh,022h	; 232a  <#P#e#j#..2."!."
	defb 034h,0c9h,03ah,0efh,022h,03ch,0feh,020h,020h,008h,03ah,0eeh,022h,03ch,032h,0eeh	; 233a  4.:."<.  .:."<2.
	defb 022h,0afh,032h,0efh,022h,0c9h,03ah,0efh,022h,03dh,0feh,0ffh,020h,009h,03ah,0eeh	; 234a  ".2.".:."=.. .:.
	defb 022h,03dh,032h,0eeh,022h,03eh,01fh,032h,0efh,022h,0c9h,021h,0eeh,022h,035h,0c9h	; 235a  "=2.">.2.".!."5.
	defb 021h,0eeh,022h,034h,0c9h,021h,0c8h,023h,05fh,016h,000h,019h,056h,0f3h,0c5h,042h	; 236a  !."4.!.#_...V..B
	defb 03ah,035h,0d0h,04fh,0edh,041h,03eh,080h,0f6h,004h,0edh,079h,0c1h,0fbh,0c9h,021h	; 237a  :5.O.A>....y...!
	defb 0d8h,023h,087h,05fh,016h,000h,019h,05eh,023h,056h,0f3h,0c5h,043h,03ah,035h,0d0h	; 238a  .#._...^#V..C:5.
	defb 04fh,0edh,041h,03eh,080h,0f6h,003h,0edh,079h,0c1h,0c5h,042h,03ah,035h,0d0h,04fh	; 239a  O.A>....y..B:5.O
	defb 0edh,041h,03eh,080h,0f6h,00ah,0edh,079h,0c1h,0fbh,0c9h,0f3h,057h,0c5h,042h,03ah	; 23aa  .A>....y....W.B:
	defb 035h,0d0h,04fh,0edh,041h,03eh,080h,0f6h,002h,0edh,079h,0c1h,0fbh,0c9h,003h,007h	; 23ba  5.O.A>....y.....
	defb 00bh,00fh,013h,017h,01bh,01fh,023h,027h,02bh,02fh,033h,037h,03bh,03fh,07fh,000h	; 23ca  ......#'+/37.?..
	defb 07fh,001h,07fh,002h,07fh,003h,07fh,004h,07fh,005h,07fh,006h,07fh,007h,0ffh,000h	; 23da  ................
	defb 0ffh,001h,0ffh,002h,0ffh,003h,0ffh,004h,0ffh,005h,0ffh,006h,0ffh,007h,0afh,02ah	; 23ea  ...............*
	defb 069h,0c0h,011h,000h,000h,001h,000h,008h,0cdh,05eh,022h,0fbh,0afh,02ah,069h,0c0h	; 23fa  i........^"..*i.
	defb 011h,000h,008h,001h,000h,008h,0cdh,05eh,022h,0fbh,0afh,02ah,069h,0c0h,011h,000h	; 240a  .......^"..*i...
	defb 010h,001h,000h,008h,0cdh,05eh,022h,0fbh,0c9h,0afh,02ah,069h,0c0h,011h,000h,000h	; 241a  .....^"...*i....
	defb 001h,000h,008h,0cdh,05eh,022h,0fbh,0c9h,0afh,02ah,069h,0c0h,011h,000h,008h,001h	; 242a  ....^"...*i.....
	defb 000h,008h,0cdh,05eh,022h,0fbh,0c9h,0afh,02ah,069h,0c0h,011h,000h,010h,001h,000h	; 243a  ...^"...*i......
	defb 008h,0cdh,05eh,022h,0fbh,0c9h	; 244a

; ======================================================================
; CODIGO 0x2450..0x25db  (395 bytes)
; ======================================================================


L_2450:
	xor a			;2450
	ld de,(0c061h)		;2451
	ld hl,(0c069h)		;2455
	ld bc,(0c05fh)		;2458
	call L_225E		;245c
	ei			;245f
	xor a			;2460
	ld de,(0c061h)		;2461
	ld hl,00800h		;2465
	add hl,de			;2468
	ex de,hl			;2469
	ld hl,(0c069h)		;246a
	ld bc,(0c05fh)		;246d
	call L_225E		;2471
	ei			;2474
	xor a			;2475
	ld de,(0c061h)		;2476
	ld hl,01000h		;247a
	add hl,de			;247d
	ex de,hl			;247e
	ld hl,(0c069h)		;247f
	ld bc,(0c05fh)		;2482
	call L_225E		;2486
	ei			;2489
	ret			;248a
L_248B:
	xor a			;248b
	ld de,(0c061h)		;248c
	ld hl,(0c069h)		;2490
	ld bc,(0c05fh)		;2493
	call L_225E		;2497
	xor a			;249a
	ld de,(0c061h)		;249b
	ld hl,00800h		;249f
	add hl,de			;24a2
	ex de,hl			;24a3
	ld hl,(0c069h)		;24a4
	ld bc,(0c05fh)		;24a7
	call L_225E		;24ab
	xor a			;24ae
	ld de,(0c061h)		;24af
	ld hl,01000h		;24b3
	add hl,de			;24b6
	ex de,hl			;24b7
	ld hl,(0c069h)		;24b8
	ld bc,(0c05fh)		;24bb
	call L_225E		;24bf
	ret			;24c2
L_24C3:
	xor a			;24c3
	ld de,(0c061h)		;24c4
	ld hl,(0c069h)		;24c8
	ld bc,(0c05fh)		;24cb
	call L_225E		;24cf
	ei			;24d2
	ret			;24d3
L_24D4:
	xor a			;24d4
	ld de,(0c061h)		;24d5
	ld hl,00800h		;24d9
	add hl,de			;24dc
	ex de,hl			;24dd
	ld hl,(0c069h)		;24de
	ld bc,(0c05fh)		;24e1
	call L_225E		;24e5
	ei			;24e8
	ret			;24e9
L_24EA:
	xor a			;24ea
	ld de,(0c061h)		;24eb
	ld hl,01000h		;24ef
	add hl,de			;24f2
	ex de,hl			;24f3
	ld hl,(0c069h)		;24f4
	ld bc,(0c05fh)		;24f7
	call L_225E		;24fb
	ei			;24fe
	ret			;24ff
L_2500:
	ld a,(hl)			;2500
	inc hl			;2501
	or a			;2502
	jr z,L_2512		;2503
	cp 001h		;2505
	jr z,L_253A		;2507
	cp 002h		;2509
	jr z,L_2562		;250b
	cp 003h		;250d
	jr z,L_258A		;250f
	ret			;2511
L_2512:
	di			;2512
	ld a,(hl)			;2513
	ld (025dbh),a		;2514
	ld (025e2h),a		;2517
	inc hl			;251a
	ld a,(hl)			;251b
	ld (025dch),a		;251c
	inc hl			;251f
	ld a,(hl)			;2520
	push hl			;2521
	ld l,a			;2522
	ld h,000h		;2523
	add hl,hl			;2525
	add hl,hl			;2526
	add hl,hl			;2527
	ld (025ddh),hl		;2528
	pop hl			;252b
	inc hl			;252c
	ld e,(hl)			;252d
	inc hl			;252e
	ld d,(hl)			;252f
	ld (025dfh),de		;2530
	xor a			;2534
	ld (025e1h),a		;2535
	ei			;2538
	ret			;2539
L_253A:
	di			;253a
	ld a,(hl)			;253b
	ld (025e3h),a		;253c
	ld (025eah),a		;253f
	inc hl			;2542
	ld a,(hl)			;2543
	ld (025e4h),a		;2544
	inc hl			;2547
	ld a,(hl)			;2548
	push hl			;2549
	ld l,a			;254a
	ld h,000h		;254b
	add hl,hl			;254d
	add hl,hl			;254e
	add hl,hl			;254f
	ld (025e5h),hl		;2550
	pop hl			;2553
	inc hl			;2554
	ld e,(hl)			;2555
	inc hl			;2556
	ld d,(hl)			;2557
	ld (025e7h),de		;2558
	xor a			;255c
	ld (025e9h),a		;255d
	ei			;2560
	ret			;2561
L_2562:
	di			;2562
	ld a,(hl)			;2563
	ld (025ebh),a		;2564
	ld (025f2h),a		;2567
	inc hl			;256a
	ld a,(hl)			;256b
	ld (025ech),a		;256c
	inc hl			;256f
	ld a,(hl)			;2570
	push hl			;2571
	ld l,a			;2572
	ld h,000h		;2573
	add hl,hl			;2575
	add hl,hl			;2576
	add hl,hl			;2577
	ld (025edh),hl		;2578
	pop hl			;257b
	inc hl			;257c
	ld e,(hl)			;257d
	inc hl			;257e
	ld d,(hl)			;257f
	ld (025efh),de		;2580
	xor a			;2584
	ld (025f1h),a		;2585
	ei			;2588
	ret			;2589
L_258A:
	di			;258a
	ld a,(hl)			;258b
	ld (025f3h),a		;258c
	ld (025fah),a		;258f
	inc hl			;2592
	ld a,(hl)			;2593
	ld (025f4h),a		;2594
	inc hl			;2597
	ld a,(hl)			;2598
	push hl			;2599
	ld l,a			;259a
	ld h,000h		;259b
	add hl,hl			;259d
	add hl,hl			;259e
	add hl,hl			;259f
	ld (025f5h),hl		;25a0
	pop hl			;25a3
	inc hl			;25a4
	ld e,(hl)			;25a5
	inc hl			;25a6
	ld d,(hl)			;25a7
	ld (025f7h),de		;25a8
	xor a			;25ac
	ld (025f9h),a		;25ad
	ei			;25b0
	ret			;25b1
L_25B2:
	or a			;25b2
	or a			;25b3
	jr z,L_25C3		;25b4
	cp 001h		;25b6
	jr z,L_25C9		;25b8
	cp 002h		;25ba
	jr z,L_25CF		;25bc
	cp 003h		;25be
	jr z,L_25D5		;25c0
	ret			;25c2
L_25C3:
	ld a,0ffh		;25c3
	ld (025dbh),a		;25c5
	ret			;25c8
L_25C9:
	ld a,0ffh		;25c9
	ld (025e3h),a		;25cb
	ret			;25ce
L_25CF:
	ld a,0ffh		;25cf
	ld (025ebh),a		;25d1
	ret			;25d4
L_25D5:
	ld a,0ffh		;25d5
	ld (025f3h),a		;25d7
	ret			;25da

; ----------------------------------------------------------------------
; DATOS sin identificar  0x25db..0x25fb  (32 bytes)
DATA_25DB:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; 25db  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; 25eb  ................

; ======================================================================
; CODIGO 0x25fb..0x2764  (361 bytes)
; ======================================================================


	ld a,(025dbh)		;25fb
	inc a			;25fe
	jr z,L_2655		;25ff
	ld hl,025e2h		;2601
	dec (hl)			;2604
	jr nz,L_2655		;2605
	dec a			;2607
	ld (hl),a			;2608
	ld a,(025e1h)		;2609
	add a,a			;260c
	add a,a			;260d
	add a,a			;260e
	add a,a			;260f
	ld e,a			;2610
	ld d,000h		;2611
	ld hl,(025dfh)		;2613
	add hl,de			;2616
	ld de,(025ddh)		;2617
	push hl			;261b
	ld bc,00008h		;261c
	xor a			;261f
	call L_225E		;2620
	ld de,(025ddh)		;2623
	ld hl,00800h		;2627
	add hl,de			;262a
	ex de,hl			;262b
	pop hl			;262c
	push hl			;262d
	ld bc,00008h		;262e
	xor a			;2631
	call L_225E		;2632
	ld de,(025ddh)		;2635
	ld hl,01000h		;2639
	add hl,de			;263c
	ex de,hl			;263d
	pop hl			;263e
	ld bc,00008h		;263f
	xor a			;2642
	call L_225E		;2643
	ld a,(025dch)		;2646
	ld b,a			;2649
	ld a,(025e1h)		;264a
	inc a			;264d
	cp b			;264e
	jr nz,L_2652		;264f
	xor a			;2651
L_2652:
	ld (025e1h),a		;2652
L_2655:
	ld a,(025e3h)		;2655
	inc a			;2658
	jr z,L_26AF		;2659
	ld hl,025eah		;265b
	dec (hl)			;265e
	jr nz,L_26AF		;265f
	dec a			;2661
	ld (hl),a			;2662
	ld a,(025e9h)		;2663
	add a,a			;2666
	add a,a			;2667
	add a,a			;2668
	add a,a			;2669
	ld e,a			;266a
	ld d,000h		;266b
	ld hl,(025e7h)		;266d
	add hl,de			;2670
	ld de,(025e5h)		;2671
	push hl			;2675
	ld bc,00008h		;2676
	xor a			;2679
	call L_225E		;267a
	ld de,(025e5h)		;267d
	ld hl,00800h		;2681
	add hl,de			;2684
	ex de,hl			;2685
	pop hl			;2686
	push hl			;2687
	ld bc,00008h		;2688
	xor a			;268b
	call L_225E		;268c
	ld de,(025e5h)		;268f
	ld hl,01000h		;2693
	add hl,de			;2696
	ex de,hl			;2697
	pop hl			;2698
	ld bc,00008h		;2699
	xor a			;269c
	call L_225E		;269d
	ld a,(025e4h)		;26a0
	ld b,a			;26a3
	ld a,(025e9h)		;26a4
	inc a			;26a7
	cp b			;26a8
	jr nz,L_26AC		;26a9
	xor a			;26ab
L_26AC:
	ld (025e9h),a		;26ac
L_26AF:
	ld a,(025ebh)		;26af
	inc a			;26b2
	jr z,L_2709		;26b3
	ld hl,025f2h		;26b5
	dec (hl)			;26b8
	jr nz,L_2709		;26b9
	dec a			;26bb
	ld (hl),a			;26bc
	ld a,(025f1h)		;26bd
	add a,a			;26c0
	add a,a			;26c1
	add a,a			;26c2
	add a,a			;26c3
	ld e,a			;26c4
	ld d,000h		;26c5
	ld hl,(025efh)		;26c7
	add hl,de			;26ca
	ld de,(025edh)		;26cb
	push hl			;26cf
	ld bc,00008h		;26d0
	xor a			;26d3
	call L_225E		;26d4
	ld de,(025edh)		;26d7
	ld hl,00800h		;26db
	add hl,de			;26de
	ex de,hl			;26df
	pop hl			;26e0
	push hl			;26e1
	ld bc,00008h		;26e2
	xor a			;26e5
	call L_225E		;26e6
	ld de,(025edh)		;26e9
	ld hl,01000h		;26ed
	add hl,de			;26f0
	ex de,hl			;26f1
	pop hl			;26f2
	ld bc,00008h		;26f3
	xor a			;26f6
	call L_225E		;26f7
	ld a,(025ech)		;26fa
	ld b,a			;26fd
	ld a,(025f1h)		;26fe
	inc a			;2701
	cp b			;2702
	jr nz,L_2706		;2703
	xor a			;2705
L_2706:
	ld (025f1h),a		;2706
L_2709:
	ld a,(025f3h)		;2709
	inc a			;270c
	jr z,L_2763		;270d
	ld hl,025fah		;270f
	dec (hl)			;2712
	jr nz,L_2763		;2713
	dec a			;2715
	ld (hl),a			;2716
	ld a,(025f9h)		;2717
	add a,a			;271a
	add a,a			;271b
	add a,a			;271c
	add a,a			;271d
	ld e,a			;271e
	ld d,000h		;271f
	ld hl,(025f7h)		;2721
	add hl,de			;2724
	ld de,(025f5h)		;2725
	push hl			;2729
	ld bc,00008h		;272a
	xor a			;272d
	call L_225E		;272e
	ld de,(025f5h)		;2731
	ld hl,00800h		;2735
	add hl,de			;2738
	ex de,hl			;2739
	pop hl			;273a
	push hl			;273b
	ld bc,00008h		;273c
	xor a			;273f
	call L_225E		;2740
	ld de,(025f5h)		;2743
	ld hl,01000h		;2747
	add hl,de			;274a
	ex de,hl			;274b
	pop hl			;274c
	ld bc,00008h		;274d
	xor a			;2750
	call L_225E		;2751
	ld a,(025f4h)		;2754
	ld b,a			;2757
	ld a,(025f9h)		;2758
	inc a			;275b
	cp b			;275c
	jr nz,L_2760		;275d
	xor a			;275f
L_2760:
	ld (025f9h),a		;2760
L_2763:
	ret			;2763

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2764..0x2b9b  (1079 bytes)
DATA_2764:
	defb 000h,0ffh,0ffh,080h,028h,000h,000h,00ah,000h,001h,000h,000h,000h,000h,000h,000h	; 2764  ....(...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2774  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2784  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2794  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2804  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2814  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2824  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2834  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2844  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2854  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2864  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2874  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2884  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2894  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2904  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2914  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2924  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2934  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2944  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2954  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2964  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2984  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2994  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2aa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ab4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ac4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ad4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ae4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2af4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b84  ................
	defb 000h,000h,000h,0bbh,000h,000h,000h	; 2b94

; ======================================================================
; CODIGO 0x2b9b..0x2bfd  (98 bytes)
; ======================================================================


L_2B9B:
	push hl			;2b9b
	ld l,b			;2b9c
	ld h,000h		;2b9d
	add hl,hl			;2b9f
	add hl,hl			;2ba0
	add hl,hl			;2ba1
	add hl,hl			;2ba2
	ld bc,01c00h		;2ba3
	add hl,bc			;2ba6
	ex de,hl			;2ba7
	pop hl			;2ba8
	ld bc,00010h		;2ba9
	xor a			;2bac
	call L_225E		;2bad
	ret			;2bb0
L_2BB1:
	ld b,004h		;2bb1
	ld hl,06409h		;2bb3
	ld de,00012h		;2bb6
	add hl,de			;2bb9
	ld de,00004h		;2bba
L_2BBD:
	ld a,(hl)			;2bbd
	inc a			;2bbe
	ret z			;2bbf
	inc b			;2bc0
	add hl,de			;2bc1
	ld a,020h		;2bc2
	cp b			;2bc4
	jr nz,L_2BBD		;2bc5
	scf			;2bc7
	ret			;2bc8
L_2BC9:
	push af			;2bc9
	call L_2BD4		;2bca
	pop af			;2bcd
	inc a			;2bce
	cp 020h		;2bcf
	jr nz,L_2BC9		;2bd1
	ret			;2bd3
L_2BD4:
	call L_2BE3		;2bd4
	ld a,0d9h		;2bd7
	ld (hl),a			;2bd9
	inc hl			;2bda
	ld (hl),a			;2bdb
	inc hl			;2bdc
	ld (hl),0ffh		;2bdd
	inc hl			;2bdf
	ld (hl),000h		;2be0
	ret			;2be2
L_2BE3:
	push de			;2be3
	ld l,a			;2be4
	ld h,000h		;2be5
	add hl,hl			;2be7
	add hl,hl			;2be8
	ld de,06409h		;2be9
	add hl,de			;2bec
	pop de			;2bed
	ret			;2bee
L_2BEF:
	push de			;2bef
	add a,a			;2bf0
	add a,a			;2bf1
	add a,003h		;2bf2
	ld l,a			;2bf4
	ld h,000h		;2bf5
	ld de,06409h		;2bf7
	add hl,de			;2bfa
	pop de			;2bfb
	ret			;2bfc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2bfd..0x2c0c  (15 bytes)
DATA_2BFD:
	defb 0e5h,021h,009h,064h,019h,0ebh,0e1h,0edh,0b0h,0c9h,0afh,0cdh,05eh,022h,0c9h	; 2bfd  .!.d........^".

; ======================================================================
; CODIGO 0x2c0c..0x2c7a  (110 bytes)
; ======================================================================


L_2C0C:
	ld hl,06409h		;2c0c
	ld de,0640ah		;2c0f
	ld (hl),0d9h		;2c12
	ld bc,0007fh		;2c14
	ldir		;2c17
	ld hl,0640bh		;2c19
	ld de,00004h		;2c1c
	ld b,020h		;2c1f
L_2C21:
	ld (hl),0ffh		;2c21
	add hl,de			;2c23
	djnz L_2C21		;2c24
	ld a,008h		;2c26
	ld (06413h),a		;2c28
	ld a,001h		;2c2b
	ld (06414h),a		;2c2d
	ld a,00ch		;2c30
	ld (06417h),a		;2c32
	ld a,00eh		;2c35
	ld (06418h),a		;2c37
	ret			;2c3a
L_2C3B:
	ld hl,06bc0h		;2c3b
	ld (hl),000h		;2c3e
	ld d,h			;2c40
	ld e,l			;2c41
	inc de			;2c42
	ld bc,0043eh		;2c43
	ldir		;2c46
	ret			;2c48
L_2C49:
	push bc			;2c49
	ld b,000h		;2c4a
	ld a,(0d035h)		;2c4c
	ld c,a			;2c4f
	out (c),b		;2c50
	ld a,080h		;2c52
	or 010h		;2c54
	out (c),a		;2c56
	pop bc			;2c58
	ld b,020h		;2c59
	ld a,(0d036h)		;2c5b
	ld c,a			;2c5e
L_2C5F:
	outi		;2c5f
	nop			;2c61
	nop			;2c62
	jr nz,L_2C5F		;2c63
	ret			;2c65
L_2C66:
	ld (02c7ah),a		;2c66
	ld (02c7bh),a		;2c69
	ld de,0648dh		;2c6c
	ld bc,00020h		;2c6f
	ldir		;2c72
	ld a,001h		;2c74
	ld (0c03eh),a		;2c76
	ret			;2c79

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2c7a..0x2c7c  (2 bytes)
DATA_2C7A:
	defb 000h,000h	; 2c7a

; ======================================================================
; CODIGO 0x2c7c..0x2d39  (189 bytes)
; ======================================================================


L_2C7C:
	ld a,(02c7ah)		;2c7c
	or a			;2c7f
	jr z,L_2CF2		;2c80
	ld hl,02c7bh		;2c82
	dec (hl)			;2c85
	ret nz			;2c86
	ld (hl),a			;2c87
	call L_2C99		;2c88
	ld hl,064adh		;2c8b
	call L_2C49		;2c8e
	ld a,i		;2c91
	ret z			;2c93
	xor a			;2c94
	ld (0c03eh),a		;2c95
	ret			;2c98
L_2C99:
	ld a,001h		;2c99
	ld i,a		;2c9b
	ld hl,064adh		;2c9d
	ld de,0648dh		;2ca0
	ld b,010h		;2ca3
L_2CA5:
	ld a,(de)			;2ca5
	cp (hl)			;2ca6
	jr z,L_2CDC		;2ca7
	and 070h		;2ca9
	ld c,a			;2cab
	ld a,(hl)			;2cac
	and 070h		;2cad
	cp c			;2caf
	jr z,L_2CC3		;2cb0
	jr c,L_2CB8		;2cb2
	sub 010h		;2cb4
	jr L_2CBA		;2cb6
L_2CB8:
	add a,010h		;2cb8
L_2CBA:
	ld c,a			;2cba
	ld a,007h		;2cbb
	and (hl)			;2cbd
	or c			;2cbe
	ld (hl),a			;2cbf
	xor a			;2cc0
	ld i,a		;2cc1
L_2CC3:
	ld a,(de)			;2cc3
	and 007h		;2cc4
	ld c,a			;2cc6
	ld a,(hl)			;2cc7
	and 007h		;2cc8
	cp c			;2cca
	jr z,L_2CDC		;2ccb
	jr c,L_2CD2		;2ccd
	dec a			;2ccf
	jr L_2CD3		;2cd0
L_2CD2:
	inc a			;2cd2
L_2CD3:
	ld c,a			;2cd3
	ld a,070h		;2cd4
	and (hl)			;2cd6
	or c			;2cd7
	ld (hl),a			;2cd8
	xor a			;2cd9
	ld i,a		;2cda
L_2CDC:
	inc hl			;2cdc
	inc de			;2cdd
	ld a,(de)			;2cde
	cp (hl)			;2cdf
	jr z,L_2CED		;2ce0
	jr nc,L_2CE7		;2ce2
	dec (hl)			;2ce4
	jr L_2CEA		;2ce5
L_2CE7:
	inc (hl)			;2ce7
	jr L_2CEA		;2ce8
L_2CEA:
	xor a			;2cea
	ld i,a		;2ceb
L_2CED:
	inc hl			;2ced
	inc de			;2cee
	djnz L_2CA5		;2cef
	ret			;2cf1
L_2CF2:
	ld hl,0648dh		;2cf2
	call L_2C49		;2cf5
	ld hl,0648dh		;2cf8
	ld de,064adh		;2cfb
	ld bc,00020h		;2cfe
	ldir		;2d01
	xor a			;2d03
	ld (0c03eh),a		;2d04
	ret			;2d07
L_2D08:
	xor a			;2d08
	call L_2C66		;2d09
	ret			;2d0c
L_2D0D:
	push bc			;2d0d
	push de			;2d0e
	ld e,a			;2d0f
	ld a,r		;2d10
	ld d,a			;2d12
	ld a,(02d3bh)		;2d13
	add a,d			;2d16
	ld d,a			;2d17
	ld bc,(02d39h)		;2d18
	inc bc			;2d1c
	ld (02d39h),bc		;2d1d
	ld a,(bc)			;2d21
	add a,d			;2d22
	ld d,a			;2d23
	ld (02d3bh),a		;2d24
	xor a			;2d27
	ld b,008h		;2d28
L_2D2A:
	sla d		;2d2a
	adc a,a			;2d2c
	sub e			;2d2d
	jp c,L_2D33		;2d2e
	inc d			;2d31
	cp 083h		;2d32
	djnz L_2D2A		;2d34
	pop de			;2d36
	pop bc			;2d37
	ret			;2d38

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2d39..0x2d3c  (3 bytes)
DATA_2D39:
	defb 0d2h,004h,047h	; 2d39

; ======================================================================
; CODIGO 0x2d3c..0x2d5b  (31 bytes)
; ======================================================================


L_2D3C:
	push af			;2d3c
	push bc			;2d3d
	push de			;2d3e
	ld l,000h		;2d3f
	ld h,000h		;2d41
	ld c,e			;2d43
	ld b,000h		;2d44
L_2D46:
	srl d		;2d46
	call c,L_2D55		;2d48
	sla c		;2d4b
	rl b		;2d4d
	ld a,d			;2d4f
	or a			;2d50
	jr z,L_2D57		;2d51
	jr L_2D46		;2d53
L_2D55:
	add hl,bc			;2d55
	ret			;2d56
L_2D57:
	pop de			;2d57
	pop bc			;2d58
	pop af			;2d59
	ret			;2d5a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2d5b..0x2d68  (13 bytes)
DATA_2D5B:
	defb 0afh,00ch,00dh,0c8h,0cbh,039h,030h,001h,080h,0cbh,020h,018h,0f4h	; 2d5b  .....90... ..

; ======================================================================
; CODIGO 0x2d68..0x2d7b  (19 bytes)
; ======================================================================


L_2D68:
	ld hl,00000h		;2d68
L_2D6B:
	ld a,c			;2d6b
	or b			;2d6c
	ret z			;2d6d
	srl b		;2d6e
	rr c		;2d70
	jr nc,L_2D75		;2d72
	add hl,de			;2d74
L_2D75:
	sla e		;2d75
	rl d		;2d77
	jr L_2D6B		;2d79

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2d7b..0x2d89  (14 bytes)
DATA_2D7B:
	defb 026h,000h,006h,008h,029h,07ch,091h,038h,002h,02ch,067h,010h,0f7h,0c9h	; 2d7b  &...)|.8.,g...

; ======================================================================
; CODIGO 0x2d89..0x2da0  (23 bytes)
; ======================================================================


L_2D89:
	ld hl,00000h		;2d89
	ld a,010h		;2d8c
L_2D8E:
	sla e		;2d8e
	rl d		;2d90
	adc hl,hl		;2d92
	sbc hl,bc		;2d94
	jr c,L_2D9B		;2d96
	inc e			;2d98
	jr L_2D9C		;2d99
L_2D9B:
	add hl,bc			;2d9b
L_2D9C:
	dec a			;2d9c
	jr nz,L_2D8E		;2d9d
	ret			;2d9f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2da0..0x2dd4  (52 bytes)
DATA_2DA0:
	defb 0c9h,0e5h,0d5h,0f5h,021h,0ffh,0cfh,05fh,016h,000h,0b7h,0edh,052h,07eh,0b8h,038h	; 2da0  ....!.._....R~.8
	defb 0fch,0afh,077h,0f1h,0d1h,0e1h,0c9h,0f3h,021h,044h,0c0h,022h,039h,000h,0fbh,0c9h	; 2db0  ..w.....!D."9...
	defb 0f3h,021h,000h,0c0h,022h,039h,000h,0fbh,0c9h,0fbh,0afh,021h,0ffh,0cfh,077h,07eh	; 2dc0  .!.."9.....!..w~
	defb 0b7h,028h,0fch,0c9h	; 2dd0

; ======================================================================
; CODIGO 0x2dd4..0x2dde  (10 bytes)
; ======================================================================


L_2DD4:
	ld h,000h		;2dd4
	ld l,a			;2dd6
	add hl,hl			;2dd7
	add hl,de			;2dd8
	ld e,(hl)			;2dd9
	inc hl			;2dda
	ld d,(hl)			;2ddb
	ex de,hl			;2ddc
	jp (hl)			;2ddd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2dde..0x2de3  (5 bytes)
DATA_2DDE:
	defb 0fbh,0cdh,0a1h,02dh,0f3h	; 2dde

; ======================================================================
; CODIGO 0x2de3..0x2de8  (5 bytes)
; ======================================================================


L_2DE3:
	rst 30h			;2de3
	nop			;2de4
	nop			;2de5
	nop			;2de6
	ret			;2de7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2de8..0x2dfb  (19 bytes)
DATA_2DE8:
	defb 0c3h,0e8h,02dh,0e5h,0d5h,0c5h,021h,041h,001h,022h,0e5h,02dh,0cdh,0e3h,02dh,0c1h	; 2de8  ..-...!A.".-..-.
	defb 0d1h,0e1h,0c9h	; 2df8

; ======================================================================
; CODIGO 0x2dfb..0x2e2f  (52 bytes)
; ======================================================================


L_2DFB:
	ld c,a			;2dfb
	in a,(0aah)		;2dfc
	and 0f0h		;2dfe
	or c			;2e00
	out (0aah),a		;2e01
	in a,(0a9h)		;2e03
	ret			;2e05
L_2E06:
	push hl			;2e06
	ld hl,02e2fh		;2e07
	ld (hl),000h		;2e0a
	ld a,001h		;2e0c
	call L_2E30		;2e0e
	or (hl)			;2e11
	ld (hl),a			;2e12
	ld a,001h		;2e13
	call L_2E3C		;2e15
	cp 0ffh		;2e18
	jr nz,L_2E1E		;2e1a
	set 7,(hl)		;2e1c
L_2E1E:
	ld a,003h		;2e1e
	call L_2E3C		;2e20
	cp 0ffh		;2e23
	jr nz,L_2E29		;2e25
	set 6,(hl)		;2e27
L_2E29:
	ld a,(hl)			;2e29
	pop hl			;2e2a
	or a			;2e2b
	ret z			;2e2c
	scf			;2e2d
	ret			;2e2e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2e2f..0x2e30  (1 bytes)
DATA_2E2F:
	defb 000h	; 2e2f

; ======================================================================
; CODIGO 0x2e30..0x2eac  (124 bytes)
; ======================================================================


L_2E30:
	push hl			;2e30
	ld hl,000d5h		;2e31
	ld (02de5h),hl		;2e34
	call L_2DE3		;2e37
	pop hl			;2e3a
	ret			;2e3b
L_2E3C:
	push hl			;2e3c
	ld hl,000d8h		;2e3d
	ld (02de5h),hl		;2e40
	call L_2DE3		;2e43
	pop hl			;2e46
	ret			;2e47
L_2E48:
	xor a			;2e48
	call L_2DFB		;2e49
	ld (02eadh),a		;2e4c
	ld a,005h		;2e4f
	call L_2DFB		;2e51
	ld (02eaeh),a		;2e54
	ld b,000h		;2e57
	bit 7,a		;2e59
	jr nz,L_2E5F		;2e5b
	ld b,080h		;2e5d
L_2E5F:
	ld a,006h		;2e5f
	call L_2DFB		;2e61
	ld (02eb0h),a		;2e64
	bit 0,a		;2e67
	jr nz,L_2E6D		;2e69
	set 6,b		;2e6b
L_2E6D:
	ld a,008h		;2e6d
	call L_2DFB		;2e6f
	ld (02each),a		;2e72
	ld a,(02each)		;2e75
	and 0f0h		;2e78
	jr z,L_2EA4		;2e7a
	cp 0e0h		;2e7c
	jp z,L_2EB1		;2e7e
	cp 0d0h		;2e81
	jp z,L_2EB9		;2e83
	cp 0b0h		;2e86
	jp z,L_2EC1		;2e88
	cp 070h		;2e8b
	jp z,L_2EC9		;2e8d
	cp 030h		;2e90
	jp z,L_2ED1		;2e92
	cp 050h		;2e95
	jp z,L_2ED9		;2e97
	cp 0c0h		;2e9a
	jp z,L_2EE1		;2e9c
	cp 0a0h		;2e9f
	jp z,L_2EE9		;2ea1
L_2EA4:
	xor a			;2ea4
	or b			;2ea5
	scf			;2ea6
	ld bc,(02eadh)		;2ea7
	ret			;2eab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2eac..0x2eb1  (5 bytes)
DATA_2EAC:
	defb 000h,000h,000h,000h,000h	; 2eac

; ======================================================================
; CODIGO 0x2eb1..0x2f44  (147 bytes)
; ======================================================================


L_2EB1:
	ld a,007h		;2eb1
	or b			;2eb3
	ld bc,(02eadh)		;2eb4
	ret			;2eb8
L_2EB9:
	ld a,001h		;2eb9
	or b			;2ebb
	ld bc,(02eadh)		;2ebc
	ret			;2ec0
L_2EC1:
	ld a,005h		;2ec1
	or b			;2ec3
	ld bc,(02eadh)		;2ec4
	ret			;2ec8
L_2EC9:
	ld a,003h		;2ec9
	or b			;2ecb
	ld bc,(02eadh)		;2ecc
	ret			;2ed0
L_2ED1:
	ld a,004h		;2ed1
	or b			;2ed3
	ld bc,(02eadh)		;2ed4
	ret			;2ed8
L_2ED9:
	ld a,002h		;2ed9
	or b			;2edb
	ld bc,(02eadh)		;2edc
	ret			;2ee0
L_2EE1:
	ld a,008h		;2ee1
	or b			;2ee3
	ld bc,(02eadh)		;2ee4
	ret			;2ee8
L_2EE9:
	ld a,006h		;2ee9
	or b			;2eeb
	ld bc,(02eadh)		;2eec
	ret			;2ef0
L_2EF1:
	ld ix,06a44h		;2ef1
	ld a,002h		;2ef5
	ld de,00028h		;2ef7
	call L_3936		;2efa
	ld ix,0697ch		;2efd
	ld a,(06992h)		;2f01
	and 010h		;2f04
	jr z,L_2F10		;2f06
	ld a,001h		;2f08
	ld de,00028h		;2f0a
	jp L_3936		;2f0d
L_2F10:
	ld iy,06409h		;2f10
	ld a,(ix+017h)		;2f14
	cp (ix+009h)		;2f17
	ret c			;2f1a
	ld (ix+017h),000h		;2f1b
	call L_2F23		;2f1f
	ret			;2f22
L_2F23:
	call L_2F68		;2f23
	call L_44F5		;2f26
	or a			;2f29
	jr nz,L_2F33		;2f2a
	call L_4E0D		;2f2c
	call L_2F9A		;2f2f
	ret			;2f32
L_2F33:
	call L_2F3D		;2f33
	call L_4E0D		;2f36
	call L_2F9A		;2f39
	ret			;2f3c
L_2F3D:
	ld de,02f44h		;2f3d
	call L_2DD4		;2f40
	ret			;2f43

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2f44..0x2f54  (16 bytes)
DATA_2F44:
	defb 04ch,02fh,04dh,02fh,054h,02fh,05bh,02fh,0c9h,0ddh,07eh,006h,0ddh,077h,004h,0c9h	; 2f44  L/M/T/[/..~..w..

; ======================================================================
; CODIGO 0x2f54..0x2f5b  (7 bytes)
; ======================================================================


	ld a,(ix+005h)		;2f54
	ld (ix+003h),a		;2f57
	ret			;2f5a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2f5b..0x2f68  (13 bytes)
DATA_2F5B:
	defb 0ddh,07eh,006h,0ddh,077h,004h,0ddh,07eh,005h,0ddh,077h,003h,0c9h	; 2f5b  .~..w..~..w..

; ======================================================================
; CODIGO 0x2f68..0x2fea  (130 bytes)
; ======================================================================


L_2F68:
	ld a,(0c03ch)		;2f68
	and 00fh		;2f6b
	cp 009h		;2f6d
	jr c,L_2F72		;2f6f
	xor a			;2f71
L_2F72:
	ld (064dbh),a		;2f72
	add a,a			;2f75
	ld e,a			;2f76
	ld d,000h		;2f77
	ld hl,(064ddh)		;2f79
	add hl,de			;2f7c
	ld d,(hl)			;2f7d
	inc hl			;2f7e
	ld e,(hl)			;2f7f
	sla d		;2f80
	sla e		;2f82
	ld a,(ix+004h)		;2f84
	ld (ix+006h),a		;2f87
	add a,d			;2f8a
	ld (ix+004h),a		;2f8b
	add a,a			;2f8e
	ld a,(ix+003h)		;2f8f
	ld (ix+005h),a		;2f92
	add a,e			;2f95
	ld (ix+003h),a		;2f96
	ret			;2f99
L_2F9A:
	bit 5,(ix+000h)		;2f9a
	jr z,L_2FB5		;2f9e
	ld a,(02feah)		;2fa0
	inc a			;2fa3
	ld (02feah),a		;2fa4
	and 001h		;2fa7
	jr z,L_2FB5		;2fa9
	ld a,0c8h		;2fab
	ld (iy+008h),a		;2fad
	ld (iy+00ch),a		;2fb0
	jr L_2FC9		;2fb3
L_2FB5:
	ld hl,(06983h)		;2fb5
	ld de,00006h		;2fb8
	add hl,de			;2fbb
	ld e,(hl)			;2fbc
	inc hl			;2fbd
	ld d,(hl)			;2fbe
	ld a,(ix+003h)		;2fbf
	add a,e			;2fc2
	ld (iy+008h),a		;2fc3
	ld (iy+00ch),a		;2fc6
L_2FC9:
	ld a,(ix+004h)		;2fc9
	add a,d			;2fcc
	ld (iy+009h),a		;2fcd
	ld (iy+00dh),a		;2fd0
	ld a,(0c03ch)		;2fd3
	and 00fh		;2fd6
	add a,a			;2fd8
	ld e,a			;2fd9
	ld d,000h		;2fda
	ld hl,02febh		;2fdc
	add hl,de			;2fdf
	ld a,(hl)			;2fe0
	ld (iy+00ah),a		;2fe1
	inc hl			;2fe4
	ld a,(hl)			;2fe5
	ld (iy+00eh),a		;2fe6
	ret			;2fe9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2fea..0x3018  (46 bytes)
DATA_2FEA:
	defb 000h,000h,004h,010h,014h,010h,014h,000h,004h,008h,00ch,008h,00ch,008h,00ch,000h	; 2fea  ................
	defb 004h,010h,014h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0fdh,02fh,0feh,02fh	; 2ffa  ............././
	defb 0ffh,02fh,000h,030h,001h,030h,002h,030h,003h,030h,004h,030h,005h,030h	; 300a  ./.0.0.0.0.0.0

; ======================================================================
; CODIGO 0x3018..0x3125  (269 bytes)
; ======================================================================


L_3018:
	ld hl,059fdh		;3018
	ld de,0697ch		;301b
	ld bc,00011h		;301e
	ldir		;3021
	ld a,002h		;3023
	ld (06995h),a		;3025
	ld a,002h		;3028
	ld (0699bh),a		;302a
	ld a,003h		;302d
	ld (0699ch),a		;302f
	xor a			;3032
	ld (0699ah),a		;3033
	ld (064d8h),a		;3036
	ld (064d9h),a		;3039
	ld (064dah),a		;303c
	ld (06992h),a		;303f
	ld (06996h),a		;3042
	ld a,008h		;3045
	ld (06999h),a		;3047
	ld a,005h		;304a
	ld (064dch),a		;304c
	ld hl,06ab7h		;304f
	ld (064ddh),hl		;3052
	ld a,003h		;3055
	ld (06537h),a		;3057
	ld a,006h		;305a
	ld (06538h),a		;305c
	ld a,003h		;305f
	ld (06536h),a		;3061
	ld a,0ffh		;3064
	ld (06539h),a		;3066
	ld a,05ah		;3069
	ld (0653ah),a		;306b
	call L_3847		;306e
	ret			;3071
L_3072:
	xor a			;3072
	ld (06992h),a		;3073
	ld (06991h),a		;3076
	ld (06996h),a		;3079
	ld h,078h		;307c
	ld l,064h		;307e
	ld (0697fh),hl		;3080
	ld (06981h),hl		;3083
	ret			;3086
	ld ix,066d4h		;3087
	ld a,00ah		;308b
	ld de,00028h		;308d
	jp L_3936		;3090
L_3093:
	ld bc,0000ah		;3093
	ld de,00028h		;3096
	call L_2D68		;3099
	dec hl			;309c
	dec hl			;309d
	ld b,h			;309e
	ld c,l			;309f
	ld hl,066d4h		;30a0
	ld de,066d5h		;30a3
	ld (hl),000h		;30a6
	ldir		;30a8
	ret			;30aa
L_30AB:
	di			;30ab
	ld hl,(06542h)		;30ac
	ld e,(hl)			;30af
	inc hl			;30b0
	ld d,(hl)			;30b1
	inc hl			;30b2
	ld c,(hl)			;30b3
	inc hl			;30b4
	ld b,(hl)			;30b5
	inc hl			;30b6
	ld (03125h),hl		;30b7
	ld hl,0ffffh		;30ba
	or a			;30bd
	sbc hl,de		;30be
	ret z			;30c0
	ld hl,(0fb1ch)		;30c1
	or a			;30c4
	sbc hl,de		;30c5
	ret nz			;30c7
	ld hl,(0fb1ah)		;30c8
	or a			;30cb
	sbc hl,bc		;30cc
	ret nz			;30ce
	ld hl,(03125h)		;30cf
	ld a,(hl)			;30d2
	inc hl			;30d3
	push hl			;30d4
	ld l,a			;30d5
	ld h,000h		;30d6
	add hl,hl			;30d8
	ld de,07080h		;30d9
	add hl,de			;30dc
	ld e,(hl)			;30dd
	inc hl			;30de
	ld d,(hl)			;30df
	pop hl			;30e0
	ld a,(hl)			;30e1
	inc hl			;30e2
	inc a			;30e3
	jr nz,L_30FE		;30e4
	ld c,(hl)			;30e6
	inc hl			;30e7
	ld b,(hl)			;30e8
	inc hl			;30e9
	ld (06542h),hl		;30ea
	ex de,hl			;30ed
	call L_3128		;30ee
	ei			;30f1
	ld b,000h		;30f2
L_30F4:
	nop			;30f4
	nop			;30f5
	nop			;30f6
	nop			;30f7
	nop			;30f8
	djnz L_30F4		;30f9
	nop			;30fb
	jr L_30AB		;30fc
L_30FE:
	push de			;30fe
	push hl			;30ff
	dec a			;3100
	call L_3972		;3101
	pop hl			;3104
	ld c,(hl)			;3105
	inc hl			;3106
	ld b,(hl)			;3107
	inc hl			;3108
	ld (06542h),hl		;3109
	pop hl			;310c
	ld a,(de)			;310d
	and 003h		;310e
	cp 002h		;3110
	jr nz,L_3120		;3112
	push hl			;3114
	push de			;3115
	push bc			;3116
	push de			;3117
	pop ix		;3118
	call L_45ED		;311a
	pop bc			;311d
	pop de			;311e
	pop hl			;311f
L_3120:
	call L_3132		;3120
	jr L_30AB		;3123

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3125..0x3128  (3 bytes)
DATA_3125:
	defb 000h,000h,0c9h	; 3125

; ======================================================================
; CODIGO 0x3128..0x31c7  (159 bytes)
; ======================================================================


L_3128:
	push hl			;3128
	push bc			;3129
	call L_3170		;312a
	jr c,L_316C		;312d
	ex de,hl			;312f
	pop bc			;3130
	pop hl			;3131
L_3132:
	push ix		;3132
	push de			;3134
	pop ix		;3135
	push bc			;3137
	ld bc,00011h		;3138
	ldir		;313b
	pop bc			;313d
	ld (ix+004h),b		;313e
	ld (ix+003h),c		;3141
	ld (ix+015h),000h		;3144
	ld (ix+010h),000h		;3148
	ld (ix+017h),000h		;314c
	ld (ix+016h),000h		;3150
	ld (ix+01ah),000h		;3154
	ld (ix+01dh),080h		;3158
	ld a,(ix+000h)		;315c
	and 002h		;315f
	call nz,L_4621		;3161
	push ix		;3164
	pop iy		;3166
	pop ix		;3168
	or a			;316a
	ret			;316b
L_316C:
	pop bc			;316c
	pop hl			;316d
	scf			;316e
	ret			;316f
L_3170:
	ld hl,066d4h		;3170
	ld de,00028h		;3173
	ld b,00ah		;3176
L_3178:
	ld a,(hl)			;3178
	or a			;3179
	ret z			;317a
	add hl,de			;317b
	djnz L_3178		;317c
	scf			;317e
	ret			;317f
	ld ix,069a4h		;3180
	ld a,004h		;3184
	ld de,00028h		;3186
	jp L_3936		;3189
	ld ix,06544h		;318c
	ld a,00ah		;3190
	ld de,00028h		;3192
	jp L_3936		;3195
	ld a,(0cff8h)		;3198
	ld hl,064d4h		;319b
	cp (hl)			;319e
	ret c			;319f
	xor a			;31a0
	ld (0cff8h),a		;31a1
	ld hl,0324fh		;31a4
	ld a,(0699ah)		;31a7
	or a			;31aa
	jp z,L_31C8		;31ab
	cp 001h		;31ae
	jp z,L_31C8		;31b0
	cp 002h		;31b3
	jp z,L_31C8		;31b5
	ld (hl),002h		;31b8
	cp 003h		;31ba
	jp z,L_340E		;31bc
	ld (hl),002h		;31bf
	cp 004h		;31c1
	jp z,L_340E		;31c3
	ret			;31c6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x31c7..0x31c8  (1 bytes)
DATA_31C7:
	defb 000h	; 31c7

; ======================================================================
; CODIGO 0x31c8..0x324f  (135 bytes)
; ======================================================================


L_31C8:
	ld a,(0c03ch)		;31c8
	and 040h		;31cb
	ld hl,031c7h		;31cd
	cp (hl)			;31d0
	ret z			;31d1
	ld (031c7h),a		;31d2
	cp 040h		;31d5
	ret nz			;31d7
	ld bc,(0697fh)		;31d8
	srl b		;31dc
	srl b		;31de
	srl b		;31e0
	srl c		;31e2
	srl c		;31e4
	srl c		;31e6
	ld (06489h),bc		;31e8
	ld a,(0699ah)		;31ec
	or a			;31ef
	jr z,L_31FB		;31f0
	cp 001h		;31f2
	jr z,L_3217		;31f4
	cp 002h		;31f6
	jr z,L_3233		;31f8
	ret			;31fa
L_31FB:
	ld a,001h		;31fb
	ld (0324fh),a		;31fd
	ld a,(064dah)		;3200
	or a			;3203
	jp z,L_3250		;3204
	cp 001h		;3207
	jp z,L_3267		;3209
	cp 002h		;320c
	jp z,L_327E		;320e
	cp 003h		;3211
	jp z,L_32A2		;3213
	ret			;3216
L_3217:
	ld a,001h		;3217
	ld (0324fh),a		;3219
	ld a,(064dah)		;321c
	or a			;321f
	jp z,L_32EE		;3220
	cp 001h		;3223
	jp z,L_3320		;3225
	cp 002h		;3228
	jp z,L_3352		;322a
	cp 003h		;322d
	jp z,L_339E		;322f
	ret			;3232
L_3233:
	ld a,002h		;3233
	ld (0324fh),a		;3235
	ld a,(064dah)		;3238
	or a			;323b
	jp z,L_32EE		;323c
	cp 001h		;323f
	jp z,L_3320		;3241
	cp 002h		;3244
	jp z,L_3352		;3246
	cp 003h		;3249
	jp z,L_339E		;324b
	ret			;324e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x324f..0x3250  (1 bytes)
DATA_324F:
	defb 000h	; 324f

; ======================================================================
; CODIGO 0x3250..0x349e  (590 bytes)
; ======================================================================


L_3250:
	ld hl,05a1dh		;3250
	ld a,000h		;3253
	call L_371B		;3255
	jr nc,L_3261		;3258
	ld a,001h		;325a
	call L_371B		;325c
	jr c,L_3266		;325f
L_3261:
	ld a,002h		;3261
	call L_33EA		;3263
L_3266:
	ret			;3266
L_3267:
	ld hl,05a1dh		;3267
	ld a,000h		;326a
	call L_371B		;326c
	jr nc,L_3278		;326f
	ld a,001h		;3271
	call L_371B		;3273
	jr c,L_327D		;3276
L_3278:
	ld a,006h		;3278
	call L_33EA		;327a
L_327D:
	ret			;327d
L_327E:
	ld hl,05a1dh		;327e
	dec c			;3281
	ld a,001h		;3282
	call L_371B		;3284
	jr c,L_328E		;3287
	ld a,000h		;3289
	call L_33EA		;328b
L_328E:
	ld hl,05a1dh		;328e
	ld bc,(06489h)		;3291
	inc c			;3295
	ld a,003h		;3296
	call L_371B		;3298
	ret c			;329b
	ld a,004h		;329c
	call L_33EA		;329e
	ret			;32a1
L_32A2:
	ld hl,05a1dh		;32a2
	ld a,000h		;32a5
	call L_371B		;32a7
	jr c,L_32B1		;32aa
	ld a,007h		;32ac
	call L_33EA		;32ae
L_32B1:
	ld hl,05a1dh		;32b1
	ld bc,(06489h)		;32b4
	inc b			;32b8
	ld a,001h		;32b9
	call L_371B		;32bb
	jr c,L_32C5		;32be
	ld a,001h		;32c0
	call L_33EA		;32c2
L_32C5:
	ld hl,05a1dh		;32c5
	ld bc,(06489h)		;32c8
	inc b			;32cc
	inc c			;32cd
	ld a,002h		;32ce
	call L_371B		;32d0
	jr c,L_32DA		;32d3
	ld a,003h		;32d5
	call L_33EA		;32d7
L_32DA:
	ld hl,05a1dh		;32da
	ld bc,(06489h)		;32dd
	inc c			;32e1
	ld a,003h		;32e2
	call L_371B		;32e4
	ret c			;32e7
	ld a,005h		;32e8
	call L_33EA		;32ea
	ret			;32ed
L_32EE:
	ld hl,05a1dh		;32ee
	dec c			;32f1
	ld a,000h		;32f2
	call L_371B		;32f4
	jr nc,L_3300		;32f7
	ld a,001h		;32f9
	call L_371B		;32fb
	jr c,L_3305		;32fe
L_3300:
	ld a,002h		;3300
	call L_33EA		;3302
L_3305:
	ld hl,05a1dh		;3305
	ld bc,(06489h)		;3308
	inc c			;330c
	ld a,002h		;330d
	call L_371B		;330f
	jr nc,L_331A		;3312
	ld a,003h		;3314
	call L_371B		;3316
	ret c			;3319
L_331A:
	ld a,002h		;331a
	call L_33EA		;331c
	ret			;331f
L_3320:
	ld hl,05a1dh		;3320
	dec c			;3323
	ld a,000h		;3324
	call L_371B		;3326
	jr nc,L_3332		;3329
	ld a,001h		;332b
	call L_371B		;332d
	jr c,L_3337		;3330
L_3332:
	ld a,006h		;3332
	call L_33EA		;3334
L_3337:
	ld hl,05a1dh		;3337
	ld bc,(06489h)		;333a
	inc c			;333e
	ld a,002h		;333f
	call L_371B		;3341
	jr nc,L_334C		;3344
	ld a,003h		;3346
	call L_371B		;3348
	ret c			;334b
L_334C:
	ld a,006h		;334c
	call L_33EA		;334e
	ret			;3351
L_3352:
	ld hl,05a1dh		;3352
	ld a,000h		;3355
	call L_371B		;3357
	jr c,L_3361		;335a
	ld a,000h		;335c
	call L_33EA		;335e
L_3361:
	ld hl,05a1dh		;3361
	ld bc,(06489h)		;3364
	inc b			;3368
	ld a,001h		;3369
	call L_371B		;336b
	jr c,L_3375		;336e
	ld a,000h		;3370
	call L_33EA		;3372
L_3375:
	ld hl,05a1dh		;3375
	ld bc,(06489h)		;3378
	inc b			;337c
	inc c			;337d
	ld a,002h		;337e
	call L_371B		;3380
	jr c,L_338A		;3383
	ld a,004h		;3385
	call L_33EA		;3387
L_338A:
	ld hl,05a1dh		;338a
	ld bc,(06489h)		;338d
	inc c			;3391
	ld a,003h		;3392
	call L_371B		;3394
	ret c			;3397
	ld a,004h		;3398
	call L_33EA		;339a
	ret			;339d
L_339E:
	ld hl,05a1dh		;339e
	ld a,000h		;33a1
	call L_371B		;33a3
	jr c,L_33AD		;33a6
	ld a,007h		;33a8
	call L_33EA		;33aa
L_33AD:
	ld hl,05a1dh		;33ad
	ld bc,(06489h)		;33b0
	inc b			;33b4
	ld a,001h		;33b5
	call L_371B		;33b7
	jr c,L_33C1		;33ba
	ld a,001h		;33bc
	call L_33EA		;33be
L_33C1:
	ld hl,05a1dh		;33c1
	ld bc,(06489h)		;33c4
	inc b			;33c8
	inc c			;33c9
	ld a,002h		;33ca
	call L_371B		;33cc
	jr c,L_33D6		;33cf
	ld a,003h		;33d1
	call L_33EA		;33d3
L_33D6:
	ld hl,05a1dh		;33d6
	ld bc,(06489h)		;33d9
	inc c			;33dd
	ld a,003h		;33de
	call L_371B		;33e0
	ret c			;33e3
	ld a,005h		;33e4
	call L_33EA		;33e6
	ret			;33e9
L_33EA:
	ld l,a			;33ea
	ld h,000h		;33eb
	add hl,hl			;33ed
	ld de,05bb2h		;33ee
	add hl,de			;33f1
	ld e,(hl)			;33f2
	inc hl			;33f3
	ld d,(hl)			;33f4
	ld (iy+001h),e		;33f5
	ld (iy+002h),d		;33f8
	ld (iy+01dh),000h		;33fb
	ld a,(0324fh)		;33ff
	ld (iy+00eh),a		;3402
	ld a,00ch		;3405
	call L_026E		;3407
	call L_0460		;340a
	ret			;340d
L_340E:
	ld a,(064d5h)		;340e
	or a			;3411
	ret nz			;3412
	ld a,(0c03ch)		;3413
	and 040h		;3416
	cp 040h		;3418
	ret nz			;341a
	xor a			;341b
	ld (064d5h),a		;341c
	ld hl,(0697fh)		;341f
	srl h		;3422
	srl h		;3424
	srl h		;3426
	srl l		;3428
	srl l		;342a
	srl l		;342c
	ld (03688h),hl		;342e
	ld (0368ah),hl		;3431
	ld a,(064dah)		;3434
	cp 001h		;3437
	jp z,L_345C		;3439
	cp 002h		;343c
	jp z,L_3472		;343e
	cp 003h		;3441
	jp z,L_3488		;3443
	ld a,002h		;3446
	call L_34A0		;3448
	ld a,002h		;344b
	call L_34BB		;344d
	ld a,(0699ah)		;3450
	cp 003h		;3453
	ret z			;3455
	ld a,002h		;3456
	call L_34D7		;3458
	ret			;345b
L_345C:
	ld a,006h		;345c
	call L_34A0		;345e
	ld a,006h		;3461
	call L_34BB		;3463
	ld a,(0699ah)		;3466
	cp 003h		;3469
	ret z			;346b
	ld a,006h		;346c
	call L_34D7		;346e
	ret			;3471
L_3472:
	ld a,006h		;3472
	call L_34A0		;3474
	ld a,002h		;3477
	call L_34BB		;3479
	ld a,(0699ah)		;347c
	cp 003h		;347f
	ret z			;3481
	ld a,002h		;3482
	call L_34D7		;3484
	ret			;3487
L_3488:
	ld a,002h		;3488
	call L_34A0		;348a
	ld a,006h		;348d
	call L_34BB		;348f
	ld a,(0699ah)		;3492
	cp 003h		;3495
	ret z			;3497
	ld a,006h		;3498
	call L_34D7		;349a
	ret			;349d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x349e..0x34a0  (2 bytes)
DATA_349E:
	defb 000h,000h	; 349e

; ======================================================================
; CODIGO 0x34a0..0x35cc  (300 bytes)
; ======================================================================


L_34A0:
	ld (0349eh),a		;34a0
	xor a			;34a3
	ld (0349fh),a		;34a4
	ld hl,05a2dh		;34a7
	ld bc,(0697fh)		;34aa
	call L_34F3		;34ae
	ld hl,0697fh		;34b1
	ld (iy+026h),l		;34b4
	ld (iy+027h),h		;34b7
	ret			;34ba
L_34BB:
	ld (0349eh),a		;34bb
	ld a,001h		;34be
	ld (0349fh),a		;34c0
	ld hl,05a2dh		;34c3
	ld bc,(06a47h)		;34c6
	call L_34F3		;34ca
	ld hl,06a47h		;34cd
	ld (iy+026h),l		;34d0
	ld (iy+027h),h		;34d3
	ret			;34d6
L_34D7:
	ld (0349eh),a		;34d7
	ld a,002h		;34da
	ld (0349fh),a		;34dc
	ld hl,05a2dh		;34df
	ld bc,(06a6fh)		;34e2
	call L_34F3		;34e6
	ld hl,06a6fh		;34e9
	ld (iy+026h),l		;34ec
	ld (iy+027h),h		;34ef
	ret			;34f2
L_34F3:
	srl b		;34f3
	srl b		;34f5
	srl b		;34f7
	srl c		;34f9
	srl c		;34fb
	srl c		;34fd
	dec b			;34ff
	dec c			;3500
	ld (06489h),bc		;3501
	ld a,(0349fh)		;3505
	call L_371B		;3508
	ret c			;350b
	ld hl,(06489h)		;350c
	ld (iy+00bh),l		;350f
	ld (iy+00ch),h		;3512
	ld de,05c3ah		;3515
	ld a,(0349eh)		;3518
	ld (iy+023h),a		;351b
	add a,a			;351e
	ld l,a			;351f
	ld h,000h		;3520
	add hl,de			;3522
	ld e,(hl)			;3523
	inc hl			;3524
	ld d,(hl)			;3525
	ld (iy+001h),e		;3526
	ld (iy+002h),d		;3529
	ld a,(0349fh)		;352c
	ld b,a			;352f
	ld a,007h		;3530
	call L_354C		;3532
	ld (iy+01dh),001h		;3535
	ld a,(0324fh)		;3539
	ld (iy+00eh),a		;353c
	ld a,005h		;353f
	call L_026E		;3541
	call L_0460		;3544
	ld hl,064d5h		;3547
	inc (hl)			;354a
	ret			;354b
L_354C:
	inc b			;354c
	dec b			;354d
	jr z,L_3557		;354e
	dec b			;3550
	jr z,L_357E		;3551
	dec b			;3553
	jr z,L_35A5		;3554
	ret			;3556
L_3557:
	ld bc,0000fh		;3557
	ld hl,064f3h		;355a
	ld de,064f4h		;355d
	ld (hl),a			;3560
	ldir		;3561
	ld hl,064eeh		;3563
	ld a,001h		;3566
	ld (hl),a			;3568
	inc hl			;3569
	ld (hl),a			;356a
	inc hl			;356b
	xor a			;356c
	ld (hl),a			;356d
	inc hl			;356e
	ld (hl),a			;356f
	inc hl			;3570
	ld a,070h		;3571
	ld (hl),a			;3573
	ld hl,064eeh		;3574
	ld (iy+007h),l		;3577
	ld (iy+008h),h		;357a
	ret			;357d
L_357E:
	ld bc,0000fh		;357e
	ld hl,0650bh		;3581
	ld de,0650ch		;3584
	ld (hl),a			;3587
	ldir		;3588
	ld hl,06506h		;358a
	ld a,001h		;358d
	ld (hl),a			;358f
	inc hl			;3590
	ld (hl),a			;3591
	inc hl			;3592
	xor a			;3593
	ld (hl),a			;3594
	inc hl			;3595
	ld (hl),a			;3596
	inc hl			;3597
	ld a,070h		;3598
	ld (hl),a			;359a
	ld hl,06506h		;359b
	ld (iy+007h),l		;359e
	ld (iy+008h),h		;35a1
	ret			;35a4
L_35A5:
	ld bc,0000fh		;35a5
	ld hl,06523h		;35a8
	ld de,06524h		;35ab
	ld (hl),a			;35ae
	ldir		;35af
	ld hl,0651eh		;35b1
	ld a,001h		;35b4
	ld (hl),a			;35b6
	inc hl			;35b7
	ld (hl),a			;35b8
	inc hl			;35b9
	xor a			;35ba
	ld (hl),a			;35bb
	inc hl			;35bc
	ld (hl),a			;35bd
	inc hl			;35be
	ld a,070h		;35bf
	ld (hl),a			;35c1
	ld hl,0651eh		;35c2
	ld (iy+007h),l		;35c5
	ld (iy+008h),h		;35c8
	ret			;35cb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x35cc..0x36aa  (222 bytes)
DATA_35CC:
	defb 0ddh,06eh,007h,0ddh,066h,008h,023h,07eh,03ch,03ch,0feh,011h,0d2h,08ch,036h,077h	; 35cc  .n..f.#~<<....6w
	defb 023h,023h,023h,034h,034h,018h,010h,021h,0eeh,064h,07eh,03ch,03ch,0feh,011h,0d2h	; 35dc  ###44..!.d~<<...
	defb 08ch,036h,077h,021h,006h,065h,077h,0ddh,06eh,026h,0ddh,066h,027h,05eh,023h,056h	; 35ec  .6w!.ew.n&.f'^#V
	defb 0ebh,0cbh,03ch,0cbh,03ch,0cbh,03ch,0cbh,03dh,0cbh,03dh,0cbh,03dh,025h,02dh,0e5h	; 35fc  ..<.<.<.=.=.=%-.
	defb 0ebh,07ah,0ddh,056h,00ch,092h,057h,07bh,0ddh,05eh,00bh,093h,05fh,0e1h,0ddh,075h	; 360c  .z.V..W{.^.._..u
	defb 00bh,0ddh,074h,00ch,07ah,0ddh,086h,004h,0ddh,077h,004h,07bh,0ddh,086h,003h,0ddh	; 361c  ..t.z....w.{....
	defb 077h,003h,0c9h,03ah,0dah,064h,0feh,002h,028h,012h,021h,0efh,064h,07eh,03ch,03ch	; 362c  w..:.d..(.!.d~<<
	defb 0feh,011h,0d2h,08ch,036h,077h,021h,007h,065h,077h,018h,010h,021h,0eeh,064h,07eh	; 363c  ....6w!.ew..!.d~
	defb 03ch,03ch,0feh,011h,0d2h,08ch,036h,077h,021h,006h,065h,077h,02ah,07fh,069h,0cbh	; 364c  <<....6w!.ew*.i.
	defb 03ch,0cbh,03ch,0cbh,03ch,0cbh,03dh,0cbh,03dh,0cbh,03dh,0e5h,0ebh,021h,08bh,036h	; 365c  <.<.<.=.=.=..!.6
	defb 07ah,096h,057h,021h,08ah,036h,07bh,096h,05fh,0e1h,022h,08ah,036h,07ah,0ddh,086h	; 366c  z.W!.6{._.".6z..
	defb 004h,0ddh,077h,004h,07bh,0ddh,086h,003h,0ddh,077h,003h,0c9h,000h,000h,000h,000h	; 367c  ..w.{....w......
	defb 0ddh,07eh,023h,05fh,016h,000h,021h,04ah,05ch,019h,05eh,023h,056h,0ddh,073h,001h	; 368c  .~#_..!J\.^#V.s.
	defb 0ddh,072h,002h,0c9h,0c9h,000h,0afh,032h,0d5h,064h,0ddh,077h,000h,0c9h	; 369c  .r.....2.d.w..

; ======================================================================
; CODIGO 0x36aa..0x381a  (368 bytes)
; ======================================================================


L_36AA:
	push de			;36aa
	push ix		;36ab
	pop de			;36ad
	ld bc,00011h		;36ae
	ldir		;36b1
	pop de			;36b3
	ld (ix+003h),e		;36b4
	ld (ix+004h),d		;36b7
	ld (ix+005h),e		;36ba
	ld (ix+006h),d		;36bd
	call L_4621		;36c0
	ret			;36c3
L_36C4:
	push bc			;36c4
	push de			;36c5
	pop ix		;36c6
	ld bc,00011h		;36c8
	ldir		;36cb
	pop bc			;36cd
	ld (ix+004h),b		;36ce
	ld (ix+003h),c		;36d1
	ld (ix+006h),b		;36d4
	ld (ix+005h),c		;36d7
	ld (ix+01ah),000h		;36da
	ld (ix+01dh),040h		;36de
	ld a,(ix+000h)		;36e2
	and 002h		;36e5
	call nz,L_4621		;36e7
	ld a,(064e6h)		;36ea
	cp 0ffh		;36ed
	jr z,L_3700		;36ef
	ld (ix+009h),a		;36f1
	ld a,(ix+000h)		;36f4
	and 002h		;36f7
	jr nz,L_3700		;36f9
	ld hl,05f36h		;36fb
	jr L_3703		;36fe
L_3700:
	ld hl,05bdah		;3700
L_3703:
	ld a,(064e5h)		;3703
	cp 0ffh		;3706
	ret z			;3708
	ld (ix+023h),a		;3709
	add a,a			;370c
	ld e,a			;370d
	ld d,000h		;370e
	add hl,de			;3710
	ld e,(hl)			;3711
	inc hl			;3712
	ld d,(hl)			;3713
	ld (ix+001h),e		;3714
	ld (ix+002h),d		;3717
	ret			;371a
L_371B:
	ex de,hl			;371b
	call L_374F		;371c
	ret c			;371f
	ex de,hl			;3720
	push ix		;3721
	push de			;3723
	pop ix		;3724
	push bc			;3726
	ld bc,00011h		;3727
	ldir		;372a
	pop bc			;372c
	ld hl,02020h		;372d
	add hl,bc			;3730
	ld (ix+004h),h		;3731
	ld (ix+003h),l		;3734
	ld (ix+015h),000h		;3737
	ld (ix+010h),000h		;373b
	ld (ix+017h),000h		;373f
	ld (ix+016h),000h		;3743
	push ix		;3747
	pop iy		;3749
	pop ix		;374b
	or a			;374d
	ret			;374e
L_374F:
	or a			;374f
	jr z,L_3760		;3750
	cp 001h		;3752
	jr z,L_3765		;3754
	cp 002h		;3756
	jr z,L_376A		;3758
	cp 003h		;375a
	jr z,L_376F		;375c
	scf			;375e
	ret			;375f
L_3760:
	ld hl,069a4h		;3760
	jr L_3772		;3763
L_3765:
	ld hl,069cch		;3765
	jr L_3772		;3768
L_376A:
	ld hl,069f4h		;376a
	jr L_3772		;376d
L_376F:
	ld hl,06a1ch		;376f
L_3772:
	ld a,(hl)			;3772
	or a			;3773
	ret z			;3774
	scf			;3775
	ret			;3776
L_3777:
	or a			;3777
	jr z,L_3784		;3778
	cp 001h		;377a
	jr z,L_3789		;377c
	cp 002h		;377e
	jr z,L_378E		;3780
	scf			;3782
	ret			;3783
L_3784:
	ld hl,06a44h		;3784
	jr L_3791		;3787
L_3789:
	ld hl,06a6ch		;3789
	jr L_3791		;378c
L_378E:
	ld hl,06a94h		;378e
L_3791:
	ld a,(hl)			;3791
	or a			;3792
	ret z			;3793
	scf			;3794
	ret			;3795
L_3796:
	ld hl,06544h		;3796
	ld de,00028h		;3799
	ld b,00ah		;379c
L_379E:
	ld a,(hl)			;379e
	or a			;379f
	ret z			;37a0
	add hl,de			;37a1
	djnz L_379E		;37a2
	scf			;37a4
	ret			;37a5
L_37A6:
	ld a,(064e1h)		;37a6
	or a			;37a9
	ret nz			;37aa
	xor a			;37ab
	call L_3777		;37ac
	ret c			;37af
	push hl			;37b0
	pop ix		;37b1
	ld hl,05d8dh		;37b3
	ld (05a3eh),hl		;37b6
	ld hl,05a3dh		;37b9
	ld de,(0697fh)		;37bc
	call L_36AA		;37c0
	set 2,(ix+016h)		;37c3
	ld (ix+01dh),004h		;37c7
	ld (ix+01ah),000h		;37cb
	ld hl,064e3h		;37cf
	inc (hl)			;37d2
	xor a			;37d3
	ld (064e1h),a		;37d4
	ld (064dfh),a		;37d7
	ret			;37da
L_37DB:
	ld a,(064e2h)		;37db
	or a			;37de
	ret nz			;37df
	ld a,001h		;37e0
	call L_3777		;37e2
	ret c			;37e5
	push hl			;37e6
	pop ix		;37e7
	ld hl,05d5ah		;37e9
	ld (05a3eh),hl		;37ec
	ld hl,05a3dh		;37ef
	ld de,(0697fh)		;37f2
	call L_36AA		;37f6
	ld hl,05ba3h		;37f9
	ld (ix+007h),l		;37fc
	ld (ix+008h),h		;37ff
	set 2,(ix+016h)		;3802
	ld (ix+01dh),004h		;3806
	ld (ix+01ah),000h		;380a
	ld hl,064e3h		;380e
	inc (hl)			;3811
	xor a			;3812
	ld (064e2h),a		;3813
	ld (064e0h),a		;3816
	ret			;3819

; ----------------------------------------------------------------------
; DATOS sin identificar  0x381a..0x3828  (14 bytes)
DATA_381A:
	defb 0afh,021h,044h,06ah,011h,028h,000h,006h,002h,077h,019h,010h,0fch,0c9h	; 381a  .!Dj.(...w....

; ======================================================================
; CODIGO 0x3828..0x3884  (92 bytes)
; ======================================================================


L_3828:
	ld bc,00004h		;3828
	ld de,00028h		;382b
	call L_2D68		;382e
	dec hl			;3831
	dec hl			;3832
	ld b,h			;3833
	ld c,l			;3834
	ld hl,069a4h		;3835
	ld de,069a5h		;3838
	ld (hl),000h		;383b
	ldir		;383d
	xor a			;383f
	ld (064d5h),a		;3840
	ld (064e3h),a		;3843
	ret			;3846
L_3847:
	ld bc,00002h		;3847
	ld de,00028h		;384a
	call L_2D68		;384d
	dec hl			;3850
	dec hl			;3851
	ld b,h			;3852
	ld c,l			;3853
	ld hl,06a44h		;3854
	ld de,06a45h		;3857
	ld (hl),000h		;385a
	ldir		;385c
	xor a			;385e
	ld (064dfh),a		;385f
	ld (064e0h),a		;3862
	ld (064e1h),a		;3865
	ld (064e2h),a		;3868
	ret			;386b
L_386C:
	ld bc,0000ah		;386c
	ld de,00028h		;386f
	call L_2D68		;3872
	dec hl			;3875
	dec hl			;3876
	ld b,h			;3877
	ld c,l			;3878
	ld hl,06544h		;3879
	ld de,06545h		;387c
	ld (hl),000h		;387f
	ldir		;3881
	ret			;3883

; ----------------------------------------------------------------------
; DATOS tabla_ordenes: Las 89 rutinas del lenguaje de guiones, por codigo
;   (0x00 CC ... 0x58 CNG_CHR2)
;   0x3884..0x3936  (178 bytes)
DATA_tabla_ordenes:
	defw 03eefh,03f29h,03f29h,03f29h,03f29h,03f29h,03f29h,03f29h	; 3884
	defw 03f29h,0397eh,03987h,039a0h,039a5h,03d17h,03d97h,03db5h	; 3894
	defw 03db5h,03db5h,03db5h,03d5bh,03db6h,03dc2h,03dd4h,03e1ah	; 38a4
	defw 03dfbh,03e1bh,03d4bh,03e53h,03eabh,03f7dh,03fdbh,04067h	; 38b4
	defw 03d66h,0433ah,0433ah,0433ah,0433ah,03ac0h,03a2dh,03a54h	; 38c4
	defw 039afh,0422eh,03ae1h,03ae1h,03aedh,03aedh,03aedh,03aedh	; 38d4
	defw 03aedh,03af5h,03bffh,03c1fh,03c1fh,03c1fh,03c1fh,03c1fh	; 38e4
	defw 03c35h,03c38h,03c55h,03c7ah,03c99h,03ca8h,03e71h,03e7bh	; 38f4
	defw 03e85h,03e98h,0426eh,0433ah,04344h,03fdbh,03a7dh,03a85h	; 3904
	defw 03d16h,03d0ch,03cb4h,03cddh,03f56h,04350h,03e3ch,03e33h	; 3914
	defw 03be6h,0435eh,03b66h,039b9h,039f1h,03a0eh,04006h,03d29h	; 3924
	defw 03d83h	; 3934  -> orden_cng_chr2

; ======================================================================
; CODIGO 0x3936..0x3a8d  (343 bytes)
; ======================================================================


L_3936:
	ld (0c063h),a		;3936
	ld (0c067h),de		;3939
L_393D:
	ld a,(ix+000h)		;393d
	or a			;3940
	jr z,L_3959		;3941
	ld a,(ix+015h)		;3943
	or a			;3946
	call nz,orden_rep		;3947
	exx			;394a
	ld l,(ix+001h)		;394b
	ld h,(ix+002h)		;394e
	ld a,(hl)			;3951
	exx			;3952
L_3953:
	ld de,03884h		;3953
	call L_2DD4		;3956
L_3959:
	ld de,(0c067h)		;3959
	add ix,de		;395d
	ld hl,0c063h		;395f
	dec (hl)			;3962
	jr nz,L_393D		;3963
	ret			;3965
L_3966:
	ld a,(hl)			;3966
	ld (ix+001h),l		;3967
	ld (ix+002h),h		;396a
	exx			;396d
	pop hl			;396e
	jp L_3953		;396f
L_3972:
	add a,a			;3972
	ld e,a			;3973
	ld d,000h		;3974
	ld hl,06a94h		;3976
	add hl,de			;3979
	ld e,(hl)			;397a
	inc hl			;397b
	ld d,(hl)			;397c
	ret			;397d
orden_goto:		; Orden del guion: GOTO (codigo 0x09; nombres de EM.EXT)
	exx			;397e
	inc hl			;397f
	ld e,(hl)			;3980
	inc hl			;3981
	ld d,(hl)			;3982
	ex de,hl			;3983
	jp L_3966		;3984
orden_gosub:		; Orden del guion: GOSUB (codigo 0x0A; nombres de EM.EXT)
	exx			;3987
	inc hl			;3988
	ld e,(hl)			;3989
	inc hl			;398a
	ld d,(hl)			;398b
	inc hl			;398c
	ld (ix+001h),e		;398d
	ld (ix+002h),d		;3990
	ld a,(de)			;3993
	ld (ix+011h),l		;3994
	ld (ix+012h),h		;3997
	ex de,hl			;399a
	exx			;399b
	pop hl			;399c
	jp L_3953		;399d
orden_clr:		; Orden del guion: CLR (codigo 0x0B; nombres de EM.EXT)
	ld (ix+000h),000h		;39a0
	ret			;39a4
orden_return:		; Orden del guion: RETURN (codigo 0x0C; nombres de EM.EXT)
	exx			;39a5
	ld l,(ix+011h)		;39a6
	ld h,(ix+012h)		;39a9
	jp L_3966		;39ac
orden_non:		; Orden del guion: NON (codigo 0x28; nombres de EM.EXT)
	exx			;39af
	inc hl			;39b0
	ld (ix+001h),l		;39b1
	ld (ix+002h),h		;39b4
	exx			;39b7
	ret			;39b8
orden_ifixi:		; Orden del guion: IFIXI (codigo 0x53; nombres de EM.EXT)
	exx			;39b9
	inc hl			;39ba
	ld d,(hl)			;39bb
	inc hl			;39bc
	ld c,(hl)			;39bd
	inc hl			;39be
	ld a,(hl)			;39bf
	inc hl			;39c0
	push ix		;39c1
	bit 7,c		;39c3
	jr nz,L_39DB		;39c5
	inc d			;39c7
	call nz,L_3A47		;39c8
	ld b,000h		;39cb
	add ix,bc		;39cd
	ld b,(ix+000h)		;39cf
	pop ix		;39d2
	cp b			;39d4
	jp z,L_3C0F		;39d5
	jp L_3C16		;39d8
L_39DB:
	res 7,c		;39db
	inc d			;39dd
	call nz,L_3A47		;39de
	ld b,000h		;39e1
	add ix,bc		;39e3
	ld b,(ix+000h)		;39e5
	pop ix		;39e8
	cp b			;39ea
	jp nc,L_3C0F		;39eb
	jp L_3C16		;39ee
orden_add_ixb:		; Orden del guion: ADD_IXB (codigo 0x54; nombres de EM.EXT)
	exx			;39f1
	inc hl			;39f2
	ld d,(hl)			;39f3
	inc hl			;39f4
	ld c,(hl)			;39f5
	inc hl			;39f6
	ld a,(hl)			;39f7
	inc hl			;39f8
	push ix		;39f9
	inc d			;39fb
	call nz,L_3A47		;39fc
	ld b,000h		;39ff
	add ix,bc		;3a01
	add a,(ix+000h)		;3a03
	ld (ix+000h),a		;3a06
	pop ix		;3a09
	jp L_3966		;3a0b
orden_sub_ixb:		; Orden del guion: SUB_IXB (codigo 0x55; nombres de EM.EXT)
	exx			;3a0e
	inc hl			;3a0f
	ld d,(hl)			;3a10
	inc hl			;3a11
	ld c,(hl)			;3a12
	inc hl			;3a13
	ld a,(hl)			;3a14
	inc hl			;3a15
	push ix		;3a16
	inc d			;3a18
	call nz,L_3A47		;3a19
	ld b,000h		;3a1c
	add ix,bc		;3a1e
	ld b,a			;3a20
	ld a,(ix+000h)		;3a21
	sub b			;3a24
	ld (ix+000h),a		;3a25
	pop ix		;3a28
	jp L_3966		;3a2a
orden_ld_ixb:		; Orden del guion: LD_IXB (codigo 0x26; nombres de EM.EXT)
	exx			;3a2d
	inc hl			;3a2e
	ld d,(hl)			;3a2f
	inc hl			;3a30
	ld c,(hl)			;3a31
	inc hl			;3a32
	ld a,(hl)			;3a33
	inc hl			;3a34
	push ix		;3a35
	inc d			;3a37
	call nz,L_3A47		;3a38
	ld b,000h		;3a3b
	add ix,bc		;3a3d
	ld (ix+000h),a		;3a3f
	pop ix		;3a42
	jp L_3966		;3a44
L_3A47:
	ex af,af'			;3a47
	push hl			;3a48
	ld a,d			;3a49
	dec a			;3a4a
	call L_3972		;3a4b
	push de			;3a4e
	pop ix		;3a4f
	pop hl			;3a51
	ex af,af'			;3a52
	ret			;3a53
orden_ld_ixw:		; Orden del guion: LD_IXW (codigo 0x27; nombres de EM.EXT)
	exx			;3a54
	inc hl			;3a55
	ld a,(hl)			;3a56
	inc hl			;3a57
	ld e,(hl)			;3a58
	inc hl			;3a59
	ld c,(hl)			;3a5a
	inc hl			;3a5b
	ld b,(hl)			;3a5c
	inc hl			;3a5d
	push ix		;3a5e
	inc a			;3a60
	jr nz,L_3A72		;3a61
L_3A63:
	ld d,000h		;3a63
	add ix,de		;3a65
	ld (ix+000h),c		;3a67
	ld (ix+001h),b		;3a6a
	pop ix		;3a6d
	jp L_3966		;3a6f
L_3A72:
	exx			;3a72
	dec a			;3a73
	call L_3972		;3a74
	push de			;3a77
	pop ix		;3a78
	exx			;3a7a
	jr L_3A63		;3a7b
orden_set_ixb:		; Orden del guion: SET_IXB (codigo 0x46; nombres de EM.EXT)
	ld hl,03b16h		;3a7d
	ld (03a8dh),hl		;3a80
	jr $+12		;3a83
orden_res_ixb:		; Orden del guion: RES_IXB (codigo 0x47; nombres de EM.EXT)
	ld hl,03b3eh		;3a85
	ld (03a8dh),hl		;3a88
	jr $+4		;3a8b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3a8d..0x3a8f  (2 bytes)
DATA_3A8D:
	defb 000h,000h	; 3a8d

; ======================================================================
; CODIGO 0x3a8f..0x3b16  (135 bytes)
; ======================================================================


L_3A8F:
	exx			;3a8f
	inc hl			;3a90
	ld d,(hl)			;3a91
	inc hl			;3a92
	ld e,(hl)			;3a93
	inc hl			;3a94
	ld a,(hl)			;3a95
	inc hl			;3a96
	push hl			;3a97
	inc d			;3a98
	jr nz,L_3AB0		;3a99
	push ix		;3a9b
	pop hl			;3a9d
L_3A9E:
	ld d,000h		;3a9e
	add hl,de			;3aa0
	ld b,(hl)			;3aa1
	push hl			;3aa2
	ld de,(03a8dh)		;3aa3
	call L_2DD4		;3aa7
	pop hl			;3aaa
	ld (hl),b			;3aab
	pop hl			;3aac
	jp L_3966		;3aad
L_3AB0:
	dec d			;3ab0
	ld l,d			;3ab1
	ld h,000h		;3ab2
	add hl,hl			;3ab4
	ld bc,06a94h		;3ab5
	add hl,bc			;3ab8
	ld c,(hl)			;3ab9
	inc hl			;3aba
	ld b,(hl)			;3abb
	ld h,b			;3abc
	ld l,c			;3abd
	jr L_3A9E		;3abe
orden_jump:		; Orden del guion: JUMP (codigo 0x25; nombres de EM.EXT)
	ld hl,l3ad4h		;3ac0
	push hl			;3ac3
	exx			;3ac4
	inc hl			;3ac5
	ld e,(hl)			;3ac6
	inc hl			;3ac7
	ld d,(hl)			;3ac8
	inc hl			;3ac9
	ld (ix+001h),l		;3aca
	ld (ix+002h),h		;3acd
	push de			;3ad0
	exx			;3ad1
	pop hl			;3ad2
	jp (hl)			;3ad3
L_3AD4:
	exx			;3ad4
	ld l,(ix+001h)		;3ad5
	ld h,(ix+002h)		;3ad8
	ld a,(hl)			;3adb
	exx			;3adc
	pop hl			;3add
	jp L_3953		;3ade
orden_incw_decw:		; Ordenes del guion: INCW, DECW (codigos 0x2A, 0x2B; nombres de EM.EXT)
	exx			;3ae1
	inc hl			;3ae2
	ld e,(hl)			;3ae3
	inc hl			;3ae4
	ld d,(hl)			;3ae5
	inc hl			;3ae6
	ex de,hl			;3ae7
	dec (hl)			;3ae8
	ex de,hl			;3ae9
	jp L_3966		;3aea
orden_addww_addwi_subww_etc:		; Ordenes del guion: ADDWW, ADDWI, SUBWW, SUBWI, SETW (codigos 0x2C, 0x2D, 0x2E, 0x2F, 0x30; nombres de EM.EXT)
	ld hl,03b16h		;3aed
	ld (03a8dh),hl		;3af0
	jr L_3AFD		;3af3
orden_resw:		; Orden del guion: RESW (codigo 0x31; nombres de EM.EXT)
	ld hl,03b3eh		;3af5
	ld (03a8dh),hl		;3af8
	jr L_3AFD		;3afb
L_3AFD:
	exx			;3afd
	inc hl			;3afe
	ld a,(hl)			;3aff
	inc hl			;3b00
	ld e,(hl)			;3b01
	inc hl			;3b02
	ld d,(hl)			;3b03
	inc hl			;3b04
	push hl			;3b05
	ex de,hl			;3b06
	ld b,(hl)			;3b07
	push hl			;3b08
	ld de,(03a8dh)		;3b09
	call L_2DD4		;3b0d
	pop hl			;3b10
	ld (hl),b			;3b11
	pop hl			;3b12
	jp L_3966		;3b13

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3b16..0x3b2f  (25 bytes)
DATA_3B16:
	defb 026h,03bh,029h,03bh,02ch,03bh,02fh,03bh,032h,03bh,035h,03bh,038h,03bh,03bh,03bh	; 3b16  &.).,./.2.5.8...
	defb 0cbh,0c0h,0c9h,0cbh,0c8h,0c9h,0cbh,0d0h,0c9h	; 3b26  .........

; ======================================================================
; CODIGO 0x3b2f..0x3b32  (3 bytes)
; ======================================================================


	set 3,b		;3b2f
	ret			;3b31

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3b32..0x3b38  (6 bytes)
DATA_3B32:
	defb 0cbh,0e0h,0c9h,0cbh,0e8h,0c9h	; 3b32

; ======================================================================
; CODIGO 0x3b38..0x3b3e  (6 bytes)
; ======================================================================


	set 6,b		;3b38
	ret			;3b3a
	set 7,b		;3b3b
	ret			;3b3d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3b3e..0x3b5a  (28 bytes)
DATA_3B3E:
	defb 04eh,03bh,051h,03bh,054h,03bh,057h,03bh,05ah,03bh,05dh,03bh,060h,03bh,063h,03bh	; 3b3e  N.Q.T.W.Z.].`.c.
	defb 0cbh,080h,0c9h,0cbh,088h,0c9h,0cbh,090h,0c9h,0cbh,098h,0c9h	; 3b4e  ............

; ======================================================================
; CODIGO 0x3b5a..0x3c1b  (193 bytes)
; ======================================================================


	res 4,b		;3b5a
	ret			;3b5c
	res 5,b		;3b5d
	ret			;3b5f
	res 6,b		;3b60
	ret			;3b62
	res 7,b		;3b63
	ret			;3b65
orden_if_hrds:		; Orden del guion: IF_HRDS (codigo 0x52; nombres de EM.EXT)
	exx			;3b66
	inc hl			;3b67
	ld a,(hl)			;3b68
	inc hl			;3b69
	ld c,(hl)			;3b6a
	inc hl			;3b6b
	ld b,(hl)			;3b6c
	inc hl			;3b6d
	ex af,af'			;3b6e
	ld a,(hl)			;3b6f
	ex af,af'			;3b70
	inc hl			;3b71
	ld e,(hl)			;3b72
	inc hl			;3b73
	ld d,(hl)			;3b74
	inc hl			;3b75
	exx			;3b76
	cp 0ffh		;3b77
	jr nz,L_3B86		;3b79
	ld a,(ix+000h)		;3b7b
	ld b,(ix+004h)		;3b7e
	ld c,(ix+003h)		;3b81
	jr L_3B91		;3b84
L_3B86:
	call L_3972		;3b86
	ld a,(hl)			;3b89
	ld hl,00003h		;3b8a
	add hl,de			;3b8d
	ld c,(hl)			;3b8e
	inc hl			;3b8f
	ld b,(hl)			;3b90
L_3B91:
	ld hl,(0697fh)		;3b91
	srl h		;3b94
	srl h		;3b96
	srl h		;3b98
	srl l		;3b9a
	srl l		;3b9c
	srl l		;3b9e
	and 003h		;3ba0
	cp 001h		;3ba2
	jr z,L_3BB4		;3ba4
	srl b		;3ba6
	srl b		;3ba8
	srl b		;3baa
	srl c		;3bac
	srl c		;3bae
	srl c		;3bb0
	jr L_3BC0		;3bb2
L_3BB4:
	ld a,b			;3bb4
	sub 020h		;3bb5
	jr c,L_3BE2		;3bb7
	ld b,a			;3bb9
	ld a,c			;3bba
	sub 020h		;3bbb
	jr c,L_3BE2		;3bbd
	ld c,a			;3bbf
L_3BC0:
	ld a,b			;3bc0
	exx			;3bc1
	add a,b			;3bc2
	exx			;3bc3
	sub h			;3bc4
	jr nc,L_3BC9		;3bc5
	neg		;3bc7
L_3BC9:
	ld d,a			;3bc9
	ld a,c			;3bca
	exx			;3bcb
	add a,c			;3bcc
	exx			;3bcd
	sub l			;3bce
	jr nc,L_3BD3		;3bcf
	neg		;3bd1
L_3BD3:
	add a,d			;3bd3
	exx			;3bd4
	ex af,af'			;3bd5
	ld b,a			;3bd6
	ex af,af'			;3bd7
	cp b			;3bd8
	jr c,L_3BDE		;3bd9
	jp L_3966		;3bdb
L_3BDE:
	ex de,hl			;3bde
	jp L_3966		;3bdf
L_3BE2:
	exx			;3be2
	jp L_3966		;3be3
orden_if_bufnc:		; Orden del guion: IF_BUFNC (codigo 0x50; nombres de EM.EXT)
	exx			;3be6
	inc hl			;3be7
	ld a,(hl)			;3be8
	inc hl			;3be9
	ld e,(hl)			;3bea
	inc hl			;3beb
	ld d,(hl)			;3bec
	inc hl			;3bed
	exx			;3bee
	call L_3972		;3bef
	ld a,(de)			;3bf2
	or a			;3bf3
	jr nz,L_3BFA		;3bf4
	exx			;3bf6
	jp L_3966		;3bf7
L_3BFA:
	exx			;3bfa
	ex de,hl			;3bfb
	jp L_3966		;3bfc
orden_ifwi:		; Orden del guion: IFWI (codigo 0x32; nombres de EM.EXT)
	exx			;3bff
	inc hl			;3c00
	ld e,(hl)			;3c01
	inc hl			;3c02
	ld d,(hl)			;3c03
	ld a,(de)			;3c04
	inc hl			;3c05
	ld b,(hl)			;3c06
	inc hl			;3c07
	cp b			;3c08
	jp z,L_3C0F		;3c09
	jp L_3C16		;3c0c
L_3C0F:
	ld e,(hl)			;3c0f
	inc hl			;3c10
	ld d,(hl)			;3c11
	ex de,hl			;3c12
	jp L_3966		;3c13
L_3C16:
	inc hl			;3c16
	inc hl			;3c17
	jp L_3966		;3c18

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3c1b..0x3c1f  (4 bytes)
DATA_3C1B:
	defb 000h,000h,000h,000h	; 3c1b

; ======================================================================
; CODIGO 0x3c1f..0x3c62  (67 bytes)
; ======================================================================


orden_ifci_ifcw_ifww_etc:		; Ordenes del guion: IFCI, IFCW, IFWW, IFCC, ON_JMPW (codigos 0x33, 0x34, 0x35, 0x36, 0x37; nombres de EM.EXT)
	exx			;3c1f
	inc hl			;3c20
	ld e,(hl)			;3c21
	inc hl			;3c22
	ld d,(hl)			;3c23
	ld a,(de)			;3c24
	inc hl			;3c25
	ld e,(hl)			;3c26
	inc hl			;3c27
	ld d,(hl)			;3c28
	ld l,a			;3c29
	ld h,000h		;3c2a
	add hl,hl			;3c2c
	add hl,de			;3c2d
	ld e,(hl)			;3c2e
	inc hl			;3c2f
	ld d,(hl)			;3c30
	ex de,hl			;3c31
	jp L_3966		;3c32
orden_on_jmpc:		; Orden del guion: ON_JMPC (codigo 0x38; nombres de EM.EXT)
	jp orden_fetch		;3c35
orden_on_calw:		; Orden del guion: ON_CALW (codigo 0x39; nombres de EM.EXT)
	exx			;3c38
	inc hl			;3c39
	ld e,(hl)			;3c3a
	inc hl			;3c3b
	ld d,(hl)			;3c3c
	ld a,(de)			;3c3d
	inc hl			;3c3e
	ld e,(hl)			;3c3f
	inc hl			;3c40
	ld d,(hl)			;3c41
	inc hl			;3c42
	ld (ix+011h),l		;3c43
	ld (ix+012h),h		;3c46
	ld l,a			;3c49
	ld h,000h		;3c4a
	add hl,hl			;3c4c
	add hl,de			;3c4d
	ld e,(hl)			;3c4e
	inc hl			;3c4f
	ld d,(hl)			;3c50
	ex de,hl			;3c51
	jp L_3966		;3c52
orden_on_calc:		; Orden del guion: ON_CALC (codigo 0x3A; nombres de EM.EXT)
	ld hl,03c62h		;3c55
	push hl			;3c58
	exx			;3c59
	inc hl			;3c5a
	ld e,(hl)			;3c5b
	inc hl			;3c5c
	ld d,(hl)			;3c5d
	push de			;3c5e
	exx			;3c5f
	pop hl			;3c60
	jp (hl)			;3c61

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3c62..0x3c7a  (24 bytes)
DATA_3C62:
	defb 0d9h,023h,05eh,023h,056h,023h,0ddh,075h,011h,0ddh,074h,012h,06fh,026h,000h,029h	; 3c62  .#^#V#.u..t.o&.)
	defb 019h,05eh,023h,056h,0ebh,0c3h,066h,039h	; 3c72  .^#V..f9

; ======================================================================
; CODIGO 0x3c7a..0x3c90  (22 bytes)
; ======================================================================


orden_ldwc:		; Orden del guion: LDWC (codigo 0x3B; nombres de EM.EXT)
	ld hl,03c90h		;3c7a
	push hl			;3c7d
	exx			;3c7e
	inc hl			;3c7f
	ld e,(hl)			;3c80
	inc hl			;3c81
	ld d,(hl)			;3c82
	ld (03c1dh),de		;3c83
	inc hl			;3c87
	ld e,(hl)			;3c88
	inc hl			;3c89
	ld d,(hl)			;3c8a
	inc hl			;3c8b
	push de			;3c8c
	exx			;3c8d
	pop hl			;3c8e
	jp (hl)			;3c8f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3c90..0x3c99  (9 bytes)
DATA_3C90:
	defb 0d9h,0edh,05bh,01dh,03ch,012h,0c3h,066h,039h	; 3c90  ..[.<..f9

; ======================================================================
; CODIGO 0x3c99..0x3e4e  (437 bytes)
; ======================================================================


orden_ldww:		; Orden del guion: LDWW (codigo 0x3C; nombres de EM.EXT)
	exx			;3c99
	inc hl			;3c9a
	ld c,(hl)			;3c9b
	inc hl			;3c9c
	ld b,(hl)			;3c9d
	inc hl			;3c9e
	ld e,(hl)			;3c9f
	inc hl			;3ca0
	ld d,(hl)			;3ca1
	ld a,(de)			;3ca2
	ld (bc),a			;3ca3
	inc hl			;3ca4
	jp L_3966		;3ca5
orden_ldwi:		; Orden del guion: LDWI (codigo 0x3D; nombres de EM.EXT)
	exx			;3ca8
	inc hl			;3ca9
	ld e,(hl)			;3caa
	inc hl			;3cab
	ld d,(hl)			;3cac
	inc hl			;3cad
	ld a,(hl)			;3cae
	ld (de),a			;3caf
	inc hl			;3cb0
	jp L_3966		;3cb1
orden_bg2spr:		; Orden del guion: BG2SPR (codigo 0x4A; nombres de EM.EXT)
	exx			;3cb4
	inc hl			;3cb5
	set 1,(ix+000h)		;3cb6
	res 0,(ix+000h)		;3cba
	ld a,(ix+004h)		;3cbe
	sub 020h		;3cc1
	add a,a			;3cc3
	add a,a			;3cc4
	add a,a			;3cc5
	ld (ix+004h),a		;3cc6
	ld (ix+006h),a		;3cc9
	ld a,(ix+003h)		;3ccc
	sub 020h		;3ccf
	add a,a			;3cd1
	add a,a			;3cd2
	add a,a			;3cd3
	ld (ix+003h),a		;3cd4
	ld (ix+005h),a		;3cd7
	jp L_3966		;3cda
orden_spr2bg:		; Orden del guion: SPR2BG (codigo 0x4B; nombres de EM.EXT)
	exx			;3cdd
	inc hl			;3cde
	res 1,(ix+000h)		;3cdf
	set 0,(ix+000h)		;3ce3
	ld a,(ix+004h)		;3ce7
	srl a		;3cea
	srl a		;3cec
	srl a		;3cee
	add a,020h		;3cf0
	ld (ix+004h),a		;3cf2
	ld (ix+006h),a		;3cf5
	ld a,(ix+003h)		;3cf8
	srl a		;3cfb
	srl a		;3cfd
	srl a		;3cff
	add a,020h		;3d01
	ld (ix+003h),a		;3d03
	ld (ix+005h),a		;3d06
	jp L_3966		;3d09
orden_dl_spr:		; Orden del guion: DL_SPR (codigo 0x49; nombres de EM.EXT)
	exx			;3d0c
	inc hl			;3d0d
	exx			;3d0e
	call L_45ED		;3d0f
	exx			;3d12
	jp L_3966		;3d13
orden_st_spr:		; Orden del guion: ST_SPR (codigo 0x48; nombres de EM.EXT)
	ret			;3d16
orden_cgtrsf:		; Orden del guion: CGTRSF (codigo 0x0D; nombres de EM.EXT)
	exx			;3d17
	inc hl			;3d18
	ld a,(hl)			;3d19
	ld (064e9h),a		;3d1a
	inc hl			;3d1d
	ld a,001h		;3d1e
	ld (064e8h),a		;3d20
	ld (0c06bh),a		;3d23
	jp L_3966		;3d26
orden_cgtrsfv:		; Orden del guion: CGTRSFV (codigo 0x57; nombres de EM.EXT)
	exx			;3d29
	inc hl			;3d2a
	ld a,(hl)			;3d2b
	or a			;3d2c
	jr z,L_3D31		;3d2d
	ld a,002h		;3d2f
L_3D31:
	inc a			;3d31
	ld (064eah),a		;3d32
	inc hl			;3d35
	ld a,(hl)			;3d36
	ld (064ebh),a		;3d37
	inc hl			;3d3a
	ld e,(hl)			;3d3b
	inc hl			;3d3c
	ld d,(hl)			;3d3d
	ld (064ech),de		;3d3e
	inc hl			;3d42
	ld a,001h		;3d43
	ld (0c06bh),a		;3d45
	jp L_3966		;3d48
orden_put_cgen:		; Orden del guion: PUT_CGEN (codigo 0x1A; nombres de EM.EXT)
	exx			;3d4b
	inc hl			;3d4c
	push hl			;3d4d
	ld de,00006h		;3d4e
	add hl,de			;3d51
	exx			;3d52
	pop hl			;3d53
	call L_2500		;3d54
	exx			;3d57
	jp L_3966		;3d58
orden_off_cgen:		; Orden del guion: OFF_CGEN (codigo 0x13; nombres de EM.EXT)
	exx			;3d5b
	inc hl			;3d5c
	ld a,(hl)			;3d5d
	exx			;3d5e
	call L_25B2		;3d5f
	exx			;3d62
	jp L_3966		;3d63
orden_cng_chr:		; Orden del guion: CNG_CHR (codigo 0x20; nombres de EM.EXT)
	exx			;3d66
	inc hl			;3d67
	ld e,(hl)			;3d68
	inc hl			;3d69
	ld d,(hl)			;3d6a
	inc hl			;3d6b
	ld (ix+007h),e		;3d6c
	ld (ix+008h),d		;3d6f
	ld a,(ix+000h)		;3d72
	and 002h		;3d75
	call nz,L_3D7D		;3d77
	jp L_3966		;3d7a
L_3D7D:
	push hl			;3d7d
	call L_46D0		;3d7e
	pop hl			;3d81
	ret			;3d82
orden_cng_chr2:		; Orden del guion: CNG_CHR2 (codigo 0x58; nombres de EM.EXT)
	exx			;3d83
	inc hl			;3d84
	ld e,(hl)			;3d85
	inc hl			;3d86
	ld d,(hl)			;3d87
	inc hl			;3d88
	ld (ix+007h),e		;3d89
	ld (ix+008h),d		;3d8c
	push hl			;3d8f
	call L_46EF		;3d90
	pop hl			;3d93
	jp L_3966		;3d94
orden_fetch:		; Orden del guion: FETCH (codigo 0x0E; nombres de EM.EXT)
	ld hl,l3da4h		;3d97
	push hl			;3d9a
	exx			;3d9b
	inc hl			;3d9c
	ld e,(hl)			;3d9d
	inc hl			;3d9e
	ld d,(hl)			;3d9f
	push de			;3da0
	exx			;3da1
	pop hl			;3da2
	jp (hl)			;3da3
L_3DA4:
	exx			;3da4
	inc hl			;3da5
	ld e,(hl)			;3da6
	inc hl			;3da7
	ld d,(hl)			;3da8
	ld l,a			;3da9
	ld h,000h		;3daa
	add hl,hl			;3dac
	add hl,de			;3dad
	ld e,(hl)			;3dae
	inc hl			;3daf
	ld d,(hl)			;3db0
	ex de,hl			;3db1
	jp L_3966		;3db2
orden_ifc_ifz_add_etc:		; Ordenes del guion: IFC, IFZ, ADD, SET (codigos 0x0F, 0x10, 0x11, 0x12; nombres de EM.EXT)
	ret			;3db5
orden_ldb:		; Orden del guion: LDB (codigo 0x14; nombres de EM.EXT)
	exx			;3db6
	inc hl			;3db7
	ld e,(hl)			;3db8
	inc hl			;3db9
	ld d,(hl)			;3dba
	inc hl			;3dbb
	ld a,(hl)			;3dbc
	inc hl			;3dbd
	ld (de),a			;3dbe
	jp L_3966		;3dbf
orden_se:		; Orden del guion: SE (codigo 0x15; nombres de EM.EXT)
	exx			;3dc2
	inc hl			;3dc3
	ld a,(hl)			;3dc4
	inc hl			;3dc5
	push ix		;3dc6
	push hl			;3dc8
	exx			;3dc9
	call L_026E		;3dca
	exx			;3dcd
	pop hl			;3dce
	pop ix		;3dcf
	jp L_3966		;3dd1
orden_bm:		; Orden del guion: BM (codigo 0x16; nombres de EM.EXT)
	ld a,(0fb18h)		;3dd4
	or a			;3dd7
	jr nz,L_3DF5		;3dd8
	ld hl,00000h		;3dda
	ld (0c01eh),hl		;3ddd
	ld (0c020h),hl		;3de0
	exx			;3de3
	inc hl			;3de4
	ld a,(hl)			;3de5
	inc hl			;3de6
	push ix		;3de7
	push hl			;3de9
	exx			;3dea
	call L_0259		;3deb
	exx			;3dee
	pop hl			;3def
	pop ix		;3df0
	jp L_3966		;3df2
L_3DF5:
	exx			;3df5
	inc hl			;3df6
	inc hl			;3df7
	jp L_3966		;3df8
orden_stop_bm:		; Orden del guion: STOP_BM (codigo 0x18; nombres de EM.EXT)
	ld a,(0fb18h)		;3dfb
	or a			;3dfe
	jr nz,L_3E15		;3dff
	exx			;3e01
	inc hl			;3e02
	push ix		;3e03
	push hl			;3e05
	exx			;3e06
	call 0c006h		;3e07
	xor a			;3e0a
	ld (0fb18h),a		;3e0b
	exx			;3e0e
	pop hl			;3e0f
	pop ix		;3e10
	jp L_3966		;3e12
L_3E15:
	exx			;3e15
	inc hl			;3e16
	jp L_3966		;3e17
orden_stop_se:		; Orden del guion: STOP_SE (codigo 0x17; nombres de EM.EXT)
	ret			;3e1a
orden_fdout_bm:		; Orden del guion: FDOUT_BM (codigo 0x19; nombres de EM.EXT)
	ld a,(0fb18h)		;3e1b
	or a			;3e1e
	jr nz,L_3E2E		;3e1f
	exx			;3e21
	inc hl			;3e22
	ld e,(hl)			;3e23
	inc hl			;3e24
	ld d,(hl)			;3e25
	inc hl			;3e26
	ld (0c01eh),de		;3e27
	jp L_3966		;3e2b
L_3E2E:
	exx			;3e2e
	inc hl			;3e2f
	inc hl			;3e30
	inc hl			;3e31
	ret			;3e32
orden_w_fdout:		; Orden del guion: W_FDOUT (codigo 0x4F; nombres de EM.EXT)
	call 0c01bh		;3e33
	ret z			;3e36
	exx			;3e37
	inc hl			;3e38
	jp L_3966		;3e39
orden_fdin_bm:		; Orden del guion: FDIN_BM (codigo 0x4E; nombres de EM.EXT)
	exx			;3e3c
	inc hl			;3e3d
	ld c,(hl)			;3e3e
	inc hl			;3e3f
	ld b,(hl)			;3e40
	inc hl			;3e41
	ld a,(hl)			;3e42
	inc hl			;3e43
	push bc			;3e44
	exx			;3e45
	pop bc			;3e46
	call L_0289		;3e47
	exx			;3e4a
	jp L_3966		;3e4b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3e4e..0x3e53  (5 bytes)
DATA_3E4E:
	defb 0ddh,036h,000h,002h,0c9h	; 3e4e

; ======================================================================
; CODIGO 0x3e53..0x3fda  (391 bytes)
; ======================================================================


orden_wait:		; Orden del guion: WAIT (codigo 0x1B; nombres de EM.EXT)
	ld a,(ix+010h)		;3e53
	or a			;3e56
	jr z,L_3E69		;3e57
	dec a			;3e59
	jr z,L_3E60		;3e5a
	ld (ix+010h),a		;3e5c
	ret			;3e5f
L_3E60:
	exx			;3e60
	ld (ix+010h),a		;3e61
	inc hl			;3e64
	inc hl			;3e65
	jp L_3966		;3e66
L_3E69:
	exx			;3e69
	inc hl			;3e6a
	ld a,(hl)			;3e6b
	ld (ix+010h),a		;3e6c
	exx			;3e6f
	ret			;3e70
orden_fora:		; Orden del guion: FORA (codigo 0x3E; nombres de EM.EXT)
	exx			;3e71
	inc hl			;3e72
	ld a,(hl)			;3e73
	ld (ix+024h),a		;3e74
	inc hl			;3e77
	jp L_3966		;3e78
orden_forb:		; Orden del guion: FORB (codigo 0x3F; nombres de EM.EXT)
	exx			;3e7b
	inc hl			;3e7c
	ld a,(hl)			;3e7d
	ld (ix+025h),a		;3e7e
	inc hl			;3e81
	jp L_3966		;3e82
orden_nexta:		; Orden del guion: NEXTA (codigo 0x40; nombres de EM.EXT)
	exx			;3e85
	inc hl			;3e86
	dec (ix+024h)		;3e87
	jr z,L_3E93		;3e8a
	ld e,(hl)			;3e8c
	inc hl			;3e8d
	ld d,(hl)			;3e8e
	ex de,hl			;3e8f
	jp L_3966		;3e90
L_3E93:
	inc hl			;3e93
	inc hl			;3e94
	jp L_3966		;3e95
orden_nextb:		; Orden del guion: NEXTB (codigo 0x41; nombres de EM.EXT)
	exx			;3e98
	inc hl			;3e99
	dec (ix+025h)		;3e9a
	jr z,L_3EA6		;3e9d
	ld e,(hl)			;3e9f
	inc hl			;3ea0
	ld d,(hl)			;3ea1
	ex de,hl			;3ea2
	jp L_3966		;3ea3
L_3EA6:
	inc hl			;3ea6
	inc hl			;3ea7
	jp L_3966		;3ea8
orden_rep:		; Orden del guion: REP (codigo 0x1C; nombres de EM.EXT)
	exx			;3eab
	ld a,(ix+015h)		;3eac
	or a			;3eaf
	jr z,L_3ED9		;3eb0
	dec a			;3eb2
	jr z,L_3EC7		;3eb3
	ld (ix+015h),a		;3eb5
	ld l,(ix+013h)		;3eb8
	ld h,(ix+014h)		;3ebb
	ld (ix+001h),l		;3ebe
	ld (ix+002h),h		;3ec1
	ld a,(hl)			;3ec4
	exx			;3ec5
	ret			;3ec6
L_3EC7:
	ld (ix+015h),a		;3ec7
	ld l,(ix+013h)		;3eca
	ld h,(ix+014h)		;3ecd
	ld (ix+001h),l		;3ed0
	ld (ix+002h),h		;3ed3
	jp L_3966		;3ed6
L_3ED9:
	ld l,(ix+001h)		;3ed9
	ld h,(ix+002h)		;3edc
	inc hl			;3edf
	ld a,(hl)			;3ee0
	inc a			;3ee1
	ld (ix+015h),a		;3ee2
	inc hl			;3ee5
	ld (ix+013h),l		;3ee6
	ld (ix+014h),h		;3ee9
	jp L_3966		;3eec
orden_cc:		; Orden del guion: CC (codigo 0x00; nombres de EM.EXT)
	ld a,(ix+017h)		;3eef
	cp (ix+009h)		;3ef2
	ret c			;3ef5
	ld (ix+017h),000h		;3ef6
	exx			;3efa
	inc hl			;3efb
	ld (ix+001h),l		;3efc
	ld (ix+002h),h		;3eff
	exx			;3f02
	ld a,(ix+01dh)		;3f03
	and 0e8h		;3f06
	jr z,L_3F0F		;3f08
	call L_4591		;3f0a
	jr L_3F16		;3f0d
L_3F0F:
	call L_4393		;3f0f
	call L_50EE		;3f12
	ret			;3f15
L_3F16:
	or a			;3f16
	ret z			;3f17
	ld (ix+000h),000h		;3f18
	ld (ix+015h),000h		;3f1c
	ld (ix+010h),000h		;3f20
	ld (ix+017h),000h		;3f24
	ret			;3f28
orden_uu_ru_rr_etc:		; Ordenes del guion: UU, RU, RR, RD, DD, LD, LL, LU (codigos 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08; nombres de EM.EXT)
	ld a,(ix+017h)		;3f29
	cp (ix+009h)		;3f2c
	ret c			;3f2f
	ld (ix+017h),000h		;3f30
	exx			;3f34
	ld a,(hl)			;3f35
	inc hl			;3f36
	ld (ix+001h),l		;3f37
	ld (ix+002h),h		;3f3a
	exx			;3f3d
	call L_436C		;3f3e
	ld a,(ix+01dh)		;3f41
	and 0e8h		;3f44
	jr z,L_3F4F		;3f46
	call L_438C		;3f48
	call L_50EE		;3f4b
	ret			;3f4e
L_3F4F:
	call L_4393		;3f4f
	call L_50EE		;3f52
	ret			;3f55
orden_iborn:		; Orden del guion: IBORN (codigo 0x4C; nombres de EM.EXT)
	exx			;3f56
	inc hl			;3f57
	ld a,(hl)			;3f58
	inc hl			;3f59
	exx			;3f5a
	ex af,af'			;3f5b
	ld b,(ix+004h)		;3f5c
	ld c,(ix+003h)		;3f5f
	ld a,(ix+000h)		;3f62
	and 002h		;3f65
	jr z,L_3F75		;3f67
	srl b		;3f69
	srl b		;3f6b
	srl b		;3f6d
	srl c		;3f6f
	srl c		;3f71
	srl c		;3f73
L_3F75:
	ex af,af'			;3f75
	call L_4866		;3f76
	exx			;3f79
	jp L_3966		;3f7a
orden_app:		; Orden del guion: APP (codigo 0x1D; nombres de EM.EXT)
	exx			;3f7d
	inc hl			;3f7e
	ld a,(hl)			;3f7f
	cp 0ffh		;3f80
	jr z,L_3F90		;3f82
	or a			;3f84
	jr z,L_3FD3		;3f85
	ld b,a			;3f87
	ld a,064h		;3f88
	call L_2D0D		;3f8a
	cp b			;3f8d
	jr nc,L_3FD3		;3f8e
L_3F90:
	inc hl			;3f90
	ld a,(hl)			;3f91
	ld (03fdah),a		;3f92
	inc hl			;3f95
	ld c,(hl)			;3f96
	inc hl			;3f97
	ld b,(hl)			;3f98
	inc hl			;3f99
	ld e,(hl)			;3f9a
	inc hl			;3f9b
	ld d,(hl)			;3f9c
	inc hl			;3f9d
	push ix		;3f9e
	push hl			;3fa0
	or a			;3fa1
	jr z,L_3FC9		;3fa2
	ld a,(ix+000h)		;3fa4
	and 003h		;3fa7
	cp 002h		;3fa9
	jr z,L_3FBF		;3fab
	ld a,(ix+004h)		;3fad
	add a,a			;3fb0
	add a,a			;3fb1
	add a,a			;3fb2
	add a,b			;3fb3
	ld b,a			;3fb4
	ld a,(ix+003h)		;3fb5
	add a,a			;3fb8
	add a,a			;3fb9
	add a,a			;3fba
	add a,c			;3fbb
	ld c,a			;3fbc
	jr L_3FC9		;3fbd
L_3FBF:
	ld a,(ix+004h)		;3fbf
	add a,b			;3fc2
	ld b,a			;3fc3
	ld a,(ix+003h)		;3fc4
	add a,c			;3fc7
	ld c,a			;3fc8
L_3FC9:
	ex de,hl			;3fc9
	call L_3128		;3fca
	pop hl			;3fcd
	pop ix		;3fce
	jp L_3966		;3fd0
L_3FD3:
	ld de,00006h		;3fd3
	add hl,de			;3fd6
	jp L_3966		;3fd7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3fda..0x3fdb  (1 bytes)
DATA_3FDA:
	defb 000h	; 3fda

; ======================================================================
; CODIGO 0x3fdb..0x40c9  (238 bytes)
; ======================================================================


orden_del_estop:		; Ordenes del guion: DEL, ESTOP (codigos 0x1E, 0x45; nombres de EM.EXT)
	call L_45E1		;3fdb
	ld a,(ix+016h)		;3fde
	and 080h		;3fe1
	jp nz,L_3FEF		;3fe3
	ld a,(ix+01dh)		;3fe6
	cp 004h		;3fe9
	call z,L_439A		;3feb
	ret			;3fee
L_3FEF:
	ld a,(06362h)		;3fef
	inc a			;3ff2
	cp 006h		;3ff3
	jr z,L_4000		;3ff5
	ld (06362h),a		;3ff7
	ld a,001h		;3ffa
	ld (0653fh),a		;3ffc
	ret			;3fff
L_4000:
	ld a,001h		;4000
	ld (06540h),a		;4002
	ret			;4005
orden_mvt:		; Orden del guion: MVT (codigo 0x56; nombres de EM.EXT)
	ld a,(ix+017h)		;4006
	cp (ix+009h)		;4009
	ret c			;400c
	ld (ix+017h),000h		;400d
	exx			;4011
	inc hl			;4012
	ld a,(hl)			;4013
	inc hl			;4014
	ld c,(hl)			;4015
	inc hl			;4016
	ld e,(hl)			;4017
	inc hl			;4018
	ld d,(hl)			;4019
	inc hl			;401a
	ld b,(hl)			;401b
	push bc			;401c
	inc hl			;401d
	ld (ix+001h),l		;401e
	ld (ix+002h),h		;4021
	push de			;4024
	cp 0ffh		;4025
	jr z,L_402F		;4027
	call L_3972		;4029
	ex de,hl			;402c
	jr L_4032		;402d
L_402F:
	push ix		;402f
	pop hl			;4031
L_4032:
	ld b,000h		;4032
	add hl,bc			;4034
	ld a,(hl)			;4035
	add a,a			;4036
	ld e,a			;4037
	ld d,000h		;4038
	pop hl			;403a
	add hl,de			;403b
	ld d,(hl)			;403c
	inc hl			;403d
	ld e,(hl)			;403e
	pop af			;403f
	or a			;4040
	jp z,L_407E		;4041
	dec a			;4044
	jr z,L_404E		;4045
	dec a			;4047
	jr z,L_4055		;4048
	dec a			;404a
	jr z,L_405C		;404b
	ret			;404d
L_404E:
	ld a,d			;404e
	neg		;404f
	ld d,a			;4051
	jp L_407E		;4052
L_4055:
	ld a,e			;4055
	neg		;4056
	ld e,a			;4058
	jp L_407E		;4059
L_405C:
	ld a,d			;405c
	neg		;405d
	ld d,a			;405f
	ld a,e			;4060
	neg		;4061
	ld e,a			;4063
	jp L_407E		;4064
orden_mv:		; Orden del guion: MV (codigo 0x1F; nombres de EM.EXT)
	ld a,(ix+017h)		;4067
	cp (ix+009h)		;406a
	ret c			;406d
	ld (ix+017h),000h		;406e
	exx			;4072
	inc hl			;4073
	ld e,(hl)			;4074
	inc hl			;4075
	ld d,(hl)			;4076
	inc hl			;4077
	ld (ix+001h),l		;4078
	ld (ix+002h),h		;407b
L_407E:
	ld a,(ix+004h)		;407e
	ld (ix+006h),a		;4081
	add a,d			;4084
	ld (ix+004h),a		;4085
	ld a,(ix+003h)		;4088
	ld (ix+005h),a		;408b
	add a,e			;408e
	ld (ix+003h),a		;408f
	exx			;4092
	ld a,(ix+000h)		;4093
	and 003h		;4096
	cp 002h		;4098
	jr z,L_40AA		;409a
	call L_5102		;409c
	ld a,(ix+01dh)		;409f
	and 0e8h		;40a2
	jp z,L_4393		;40a4
	jp L_438C		;40a7
L_40AA:
	xor a			;40aa
	ld (0422ah),a		;40ab
	ld a,(ix+01dh)		;40ae
	cp 004h		;40b1
	jr z,$+51		;40b3
	ld a,(ix+01ah)		;40b5
	cp 002h		;40b8
	jr z,$+19		;40ba
	call L_452E		;40bc
	or a			;40bf
	jp nz,L_45E1		;40c0
	ld (ix+01ah),000h		;40c3
	jr $+6		;40c7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x40c9..0x40cd  (4 bytes)
DATA_40C9:
	defb 0ddh,036h,01ah,001h	; 40c9

; ======================================================================
; CODIGO 0x40cd..0x422a  (349 bytes)
; ======================================================================


L_40CD:
	call L_5150		;40cd
	ret c			;40d0
	ld b,a			;40d1
	ld a,(ix+000h)		;40d2
	and 010h		;40d5
	jr z,L_40E6		;40d7
	ld a,(0fb12h)		;40d9
	cp b			;40dc
	jr c,L_40E6		;40dd
	ld a,001h		;40df
	ld (0422ah),a		;40e1
	jr L_410D		;40e4
L_40E6:
	ld a,(ix+01ah)		;40e6
	or a			;40e9
	jr z,L_40F3		;40ea
	ld a,001h		;40ec
	ld (0422ah),a		;40ee
	jr L_410D		;40f1
L_40F3:
	ld a,(ix+000h)		;40f3
	and 008h		;40f6
	jr z,L_410D		;40f8
	res 2,d		;40fa
	ld a,(de)			;40fc
	or a			;40fd
	jr z,L_410D		;40fe
	ld b,a			;4100
	ld a,(0fb10h)		;4101
	dec a			;4104
	cp b			;4105
	jr c,L_410D		;4106
	ld a,001h		;4108
	ld (0422ah),a		;410a
L_410D:
	ld a,(ix+019h)		;410d
	ld (0422dh),a		;4110
	ld l,(ix+007h)		;4113
	ld h,(ix+008h)		;4116
	ld de,00006h		;4119
	add hl,de			;411c
	ld (0422bh),hl		;411d
	bit 5,(ix+000h)		;4120
	jr z,L_4135		;4124
	inc (ix+01bh)		;4126
	ld a,001h		;4129
	and (ix+01bh)		;412b
	jr z,L_4135		;412e
	ld a,001h		;4130
	ld (0422ah),a		;4132
L_4135:
	ld hl,(0422bh)		;4135
	ld c,(hl)			;4138
	inc hl			;4139
	ld b,(hl)			;413a
	inc hl			;413b
	ld d,(hl)			;413c
	inc hl			;413d
	ld (0422bh),hl		;413e
	ld a,c			;4141
	add a,(ix+003h)		;4142
	ld c,a			;4145
	ld a,b			;4146
	add a,(ix+004h)		;4147
	ld b,a			;414a
	ld a,(ix+01fh)		;414b
	call L_2BE3		;414e
	ld a,(0422ah)		;4151
	or a			;4154
	jr z,L_4159		;4155
	ld c,0c8h		;4157
L_4159:
	ld (hl),c			;4159
	inc hl			;415a
	ld (hl),b			;415b
	inc hl			;415c
	ld (hl),d			;415d
	inc hl			;415e
	srl d		;415f
	srl d		;4161
	ld c,d			;4163
	ld b,000h		;4164
	ex de,hl			;4166
	ld hl,06bc0h		;4167
	add hl,bc			;416a
	ld a,(hl)			;416b
	ld (de),a			;416c
	ld hl,0422dh		;416d
	dec (hl)			;4170
	ret z			;4171
	ld hl,(0422bh)		;4172
	ld c,(hl)			;4175
	inc hl			;4176
	ld b,(hl)			;4177
	inc hl			;4178
	ld d,(hl)			;4179
	inc hl			;417a
	ld (0422bh),hl		;417b
	ld a,c			;417e
	add a,(ix+003h)		;417f
	ld c,a			;4182
	ld a,b			;4183
	add a,(ix+004h)		;4184
	ld b,a			;4187
	ld a,(ix+020h)		;4188
	call L_2BE3		;418b
	ld a,(0422ah)		;418e
	or a			;4191
	jr z,L_4196		;4192
	ld c,0c8h		;4194
L_4196:
	ld (hl),c			;4196
	inc hl			;4197
	ld (hl),b			;4198
	inc hl			;4199
	ld (hl),d			;419a
	inc hl			;419b
	srl d		;419c
	srl d		;419e
	ld c,d			;41a0
	ld b,000h		;41a1
	ex de,hl			;41a3
	ld hl,06bc0h		;41a4
	add hl,bc			;41a7
	ld a,(hl)			;41a8
	ld (de),a			;41a9
	ld hl,0422dh		;41aa
	dec (hl)			;41ad
	ret z			;41ae
	ld hl,(0422bh)		;41af
	ld c,(hl)			;41b2
	inc hl			;41b3
	ld b,(hl)			;41b4
	inc hl			;41b5
	ld d,(hl)			;41b6
	inc hl			;41b7
	ld (0422bh),hl		;41b8
	ld a,c			;41bb
	add a,(ix+003h)		;41bc
	ld c,a			;41bf
	ld a,b			;41c0
	add a,(ix+004h)		;41c1
	ld b,a			;41c4
	ld a,(ix+021h)		;41c5
	call L_2BE3		;41c8
	ld a,(0422ah)		;41cb
	or a			;41ce
	jr z,L_41D3		;41cf
	ld c,0c8h		;41d1
L_41D3:
	ld (hl),c			;41d3
	inc hl			;41d4
	ld (hl),b			;41d5
	inc hl			;41d6
	ld (hl),d			;41d7
	inc hl			;41d8
	srl d		;41d9
	srl d		;41db
	ld c,d			;41dd
	ld b,000h		;41de
	ex de,hl			;41e0
	ld hl,06bc0h		;41e1
	add hl,bc			;41e4
	ld a,(hl)			;41e5
	ld (de),a			;41e6
	ld hl,0422dh		;41e7
	dec (hl)			;41ea
	ret z			;41eb
	ld hl,(0422bh)		;41ec
	ld c,(hl)			;41ef
	inc hl			;41f0
	ld b,(hl)			;41f1
	inc hl			;41f2
	ld d,(hl)			;41f3
	inc hl			;41f4
	ld (0422bh),hl		;41f5
	ld a,c			;41f8
	add a,(ix+003h)		;41f9
	ld c,a			;41fc
	ld a,b			;41fd
	add a,(ix+004h)		;41fe
	ld b,a			;4201
	ld a,(ix+022h)		;4202
	call L_2BE3		;4205
	ld a,(0422ah)		;4208
	or a			;420b
	jr z,L_4210		;420c
	ld c,0c8h		;420e
L_4210:
	ld (hl),c			;4210
	inc hl			;4211
	ld (hl),b			;4212
	inc hl			;4213
	ld (hl),d			;4214
	inc hl			;4215
	srl d		;4216
	srl d		;4218
	ld c,d			;421a
	ld b,000h		;421b
	ex de,hl			;421d
	ld hl,06bc0h		;421e
	add hl,bc			;4221
	ld a,(hl)			;4222
	ld (de),a			;4223
	ld hl,0422dh		;4224
	dec (hl)			;4227
	ret z			;4228
	ret			;4229

; ----------------------------------------------------------------------
; DATOS sin identificar  0x422a..0x422e  (4 bytes)
DATA_422A:
	defb 000h,000h,000h,000h	; 422a

; ======================================================================
; CODIGO 0x422e..0x43c2  (404 bytes)
; ======================================================================


orden_fh:		; Orden del guion: FH (codigo 0x29; nombres de EM.EXT)
	ld a,(ix+017h)		;422e
	cp (ix+009h)		;4231
	ret c			;4234
	ld (ix+017h),000h		;4235
	exx			;4239
	inc hl			;423a
	ld e,(hl)			;423b
	inc hl			;423c
	ld d,(hl)			;423d
	inc hl			;423e
	ld (ix+001h),l		;423f
	ld (ix+002h),h		;4242
	ld a,(ix+004h)		;4245
	ld (ix+006h),a		;4248
	ld a,(06980h)		;424b
	add a,d			;424e
	ld (ix+004h),a		;424f
	ld a,(ix+003h)		;4252
	ld (ix+005h),a		;4255
	ld a,(0697fh)		;4258
	add a,e			;425b
	ld (ix+003h),a		;425c
	exx			;425f
	ld a,(ix+01ah)		;4260
	or a			;4263
	jr z,L_4268		;4264
	ld a,001h		;4266
L_4268:
	ld (0422ah),a		;4268
	jp L_410D		;426b
orden_shot:		; Orden del guion: SHOT (codigo 0x42; nombres de EM.EXT)
	ld a,(ix+000h)		;426e
	and 002h		;4271
	jr nz,L_427B		;4273
	call L_4569		;4275
	or a			;4278
	jr nz,L_42F1		;4279
L_427B:
	exx			;427b
	inc hl			;427c
	ld a,(hl)			;427d
	cp 0ffh		;427e
	jr z,L_428D		;4280
	or a			;4282
	jr z,L_42E2		;4283
	ld b,a			;4285
	ld a,r		;4286
	and 07fh		;4288
	cp b			;428a
	jr nc,L_42E2		;428b
L_428D:
	inc hl			;428d
	ld a,(hl)			;428e
	ld (064e5h),a		;428f
	inc hl			;4292
	ld a,(hl)			;4293
	ld (064e6h),a		;4294
	inc hl			;4297
	ld c,(hl)			;4298
	inc hl			;4299
	ld b,(hl)			;429a
	inc hl			;429b
	ld e,(hl)			;429c
	inc hl			;429d
	ld d,(hl)			;429e
	inc hl			;429f
	ld a,(de)			;42a0
	and 003h		;42a1
	cp 001h		;42a3
	jr z,L_42F9		;42a5
	push ix		;42a7
	push hl			;42a9
	ld a,(ix+000h)		;42aa
	and 003h		;42ad
	cp 002h		;42af
	jr z,L_42C5		;42b1
	ld a,(ix+004h)		;42b3
	add a,a			;42b6
	add a,a			;42b7
	add a,a			;42b8
	add a,b			;42b9
	ld b,a			;42ba
	ld a,(ix+003h)		;42bb
	add a,a			;42be
	add a,a			;42bf
	add a,a			;42c0
	add a,c			;42c1
	ld c,a			;42c2
	jr L_42CF		;42c3
L_42C5:
	ld a,(ix+004h)		;42c5
	add a,b			;42c8
	ld b,a			;42c9
	ld a,(ix+003h)		;42ca
	add a,c			;42cd
	ld c,a			;42ce
L_42CF:
	push bc			;42cf
	push de			;42d0
	call L_3796		;42d1
	jr c,L_42E9		;42d4
	ex de,hl			;42d6
	pop hl			;42d7
	pop bc			;42d8
	call L_36C4		;42d9
	pop hl			;42dc
	pop ix		;42dd
	jp L_3966		;42df
L_42E2:
	ld de,00007h		;42e2
	add hl,de			;42e5
	jp L_3966		;42e6
L_42E9:
	pop hl			;42e9
	pop bc			;42ea
	pop hl			;42eb
	pop ix		;42ec
	jp L_3966		;42ee
L_42F1:
	exx			;42f1
	ld de,00008h		;42f2
	add hl,de			;42f5
	jp L_3966		;42f6
L_42F9:
	push ix		;42f9
	push hl			;42fb
	ld a,(ix+000h)		;42fc
	and 003h		;42ff
	cp 001h		;4301
	jr z,L_431D		;4303
	ld a,(ix+004h)		;4305
	srl a		;4308
	srl a		;430a
	srl a		;430c
	add a,b			;430e
	ld b,a			;430f
	ld a,(ix+003h)		;4310
	srl a		;4313
	srl a		;4315
	srl a		;4317
	add a,c			;4319
	ld c,a			;431a
	jr L_4327		;431b
L_431D:
	ld a,(ix+004h)		;431d
	add a,b			;4320
	ld b,a			;4321
	ld a,(ix+003h)		;4322
	add a,c			;4325
	ld c,a			;4326
L_4327:
	push bc			;4327
	push de			;4328
	call L_3796		;4329
	jr c,L_42E9		;432c
	ex de,hl			;432e
	pop hl			;432f
	pop bc			;4330
	call L_36C4		;4331
	pop hl			;4334
	pop ix		;4335
	jp L_3966		;4337
orden_shot2_shot5_shot8_etc:		; Ordenes del guion: SHOT2, SHOT5, SHOT8, SHOT0, SCRSTR (codigos 0x21, 0x22, 0x23, 0x24, 0x43; nombres de EM.EXT)
	ld a,001h		;433a
	ld (064e7h),a		;433c
	exx			;433f
	inc hl			;4340
	jp L_3966		;4341
orden_scrstp:		; Orden del guion: SCRSTP (codigo 0x44; nombres de EM.EXT)
	xor a			;4344
	ld (064e7h),a		;4345
	ld (06377h),a		;4348
	exx			;434b
	inc hl			;434c
	jp L_3966		;434d
orden_dspstp:		; Orden del guion: DSPSTP (codigo 0x4D; nombres de EM.EXT)
	ld a,0ffh		;4350
	ld (064e7h),a		;4352
	xor a			;4355
	ld (06377h),a		;4356
	exx			;4359
	inc hl			;435a
	jp L_3966		;435b
orden_allcrash:		; Orden del guion: ALLCRASH (codigo 0x51; nombres de EM.EXT)
	exx			;435e
	push ix		;435f
	push hl			;4361
	call L_4816		;4362
	pop hl			;4365
	pop ix		;4366
	inc hl			;4368
	jp L_3966		;4369
L_436C:
	add a,a			;436c
	ld e,a			;436d
	ld d,000h		;436e
	ld hl,06ab7h		;4370
	add hl,de			;4373
	ld d,(hl)			;4374
	inc hl			;4375
	ld e,(hl)			;4376
	ld a,(ix+004h)		;4377
	ld (ix+006h),a		;437a
	add a,d			;437d
	ld (ix+004h),a		;437e
	ld a,(ix+003h)		;4381
	ld (ix+005h),a		;4384
	add a,e			;4387
	ld (ix+003h),a		;4388
	ret			;438b
L_438C:
	call L_4591		;438c
	or a			;438f
	ret z			;4390
	jr L_439A		;4391
L_4393:
	call L_45B9		;4393
	or a			;4396
	ret z			;4397
	jr L_439A		;4398
L_439A:
	ld (ix+000h),000h		;439a
	ld (ix+015h),000h		;439e
	ld (ix+010h),000h		;43a2
	ld (ix+017h),000h		;43a6
	ld a,(ix+01dh)		;43aa
	cp 001h		;43ad
	jr z,$+24		;43af
	cp 002h		;43b1
	jr z,$+20		;43b3
	cp 003h		;43b5
	jr z,$+16		;43b7
	cp 004h		;43b9
	jr z,$+12		;43bb
	cp 005h		;43bd
	jr z,$+8		;43bf
	ret			;43c1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x43c2..0x43c7  (5 bytes)
DATA_43C2:
	defb 0afh,032h,0d5h,064h,0c9h	; 43c2

; ======================================================================
; CODIGO 0x43c7..0x43de  (23 bytes)
; ======================================================================


L_43C7:
	ld a,(064d5h)		;43c7
	or a			;43ca
	ret z			;43cb
	dec a			;43cc
	ld (064d5h),a		;43cd
	ret			;43d0
L_43D1:
	ld d,(ix+004h)		;43d1
	ld e,(ix+003h)		;43d4
	ld hl,(0697fh)		;43d7
	call L_4438		;43da
	ret			;43dd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x43de..0x4437  (89 bytes)
DATA_43DE:
	defb 0edh,05bh,047h,06ah,02ah,07fh,069h,0cdh,028h,044h,038h,01ah,0feh,030h,030h,016h	; 43de  .[Gj*.i.(D8..00.
	defb 0afh,018h,01ah,0edh,05bh,06fh,06ah,02ah,07fh,069h,0cdh,028h,044h,038h,007h,0feh	; 43ee  ....[oj*.i.(D8..
	defb 050h,030h,003h,0afh,018h,007h,0cdh,038h,044h,03ch,03ch,0e6h,0feh,05fh,016h,000h	; 43fe  P0.....8D<<.._..
	defb 02ah,0ddh,064h,019h,056h,023h,05eh,0ddh,07eh,004h,082h,0ddh,077h,004h,0ddh,07eh	; 440e  *.d.V#^.~...w..~
	defb 003h,083h,0ddh,077h,003h,0c9h,0afh,03eh,010h,0c9h,07ah,094h,030h,002h,0edh,044h	; 441e  ...w...>..z.0..D
	defb 047h,07bh,095h,030h,002h,0edh,044h,080h,0c9h	; 442e  G{.0..D..

; ======================================================================
; CODIGO 0x4437..0x4620  (489 bytes)
; ======================================================================


L_4437:
	ret			;4437
L_4438:
	ld b,d			;4438
	ld c,e			;4439
	ld a,c			;443a
	sub l			;443b
	jr nc,L_4440		;443c
	neg		;443e
L_4440:
	ld e,a			;4440
	ld a,b			;4441
	sub h			;4442
	jr nc,L_444A		;4443
	neg		;4445
	ld d,a			;4447
	jr L_445C		;4448
L_444A:
	ld d,a			;444a
	ld a,d			;444b
	srl a		;444c
	srl a		;444e
	cp e			;4450
	jr nc,L_4459		;4451
	ld a,l			;4453
	cp c			;4454
	jr c,L_446D		;4455
	jr L_448F		;4457
L_4459:
	ld a,00ch		;4459
	ret			;445b
L_445C:
	ld a,d			;445c
	srl a		;445d
	srl a		;445f
	cp e			;4461
	jr nc,L_446A		;4462
	ld a,l			;4464
	cp c			;4465
	jr c,L_44B1		;4466
	jr L_44D3		;4468
L_446A:
	ld a,004h		;446a
	ret			;446c
L_446D:
	ld a,e			;446d
	srl a		;446e
	srl a		;4470
	cp d			;4472
	jr nc,L_4486		;4473
	ld a,e			;4475
	srl a		;4476
	add a,e			;4478
	cp d			;4479
	jr c,L_4489		;447a
	ld a,d			;447c
	srl a		;447d
	add a,d			;447f
	cp e			;4480
	jr c,L_448C		;4481
	ld a,00eh		;4483
	ret			;4485
L_4486:
	ld a,000h		;4486
	ret			;4488
L_4489:
	ld a,00dh		;4489
	ret			;448b
L_448C:
	ld a,00fh		;448c
	ret			;448e
L_448F:
	ld a,e			;448f
	srl a		;4490
	srl a		;4492
	cp d			;4494
	jr nc,L_44A8		;4495
	ld a,e			;4497
	srl a		;4498
	add a,e			;449a
	cp d			;449b
	jr c,L_44AB		;449c
	ld a,d			;449e
	srl a		;449f
	add a,d			;44a1
	cp e			;44a2
	jr c,L_44AE		;44a3
	ld a,00ah		;44a5
	ret			;44a7
L_44A8:
	ld a,008h		;44a8
	ret			;44aa
L_44AB:
	ld a,00bh		;44ab
	ret			;44ad
L_44AE:
	ld a,009h		;44ae
	ret			;44b0
L_44B1:
	ld e,a			;44b1
	srl a		;44b2
	srl a		;44b4
	cp d			;44b6
	jr nc,L_44CA		;44b7
	ld a,e			;44b9
	srl a		;44ba
	add a,e			;44bc
	cp d			;44bd
	jr c,L_44CD		;44be
	ld a,d			;44c0
	srl a		;44c1
	add a,d			;44c3
	cp e			;44c4
	jr c,L_44D0		;44c5
	ld a,002h		;44c7
	ret			;44c9
L_44CA:
	ld a,000h		;44ca
	ret			;44cc
L_44CD:
	ld a,003h		;44cd
	ret			;44cf
L_44D0:
	ld a,001h		;44d0
	ret			;44d2
L_44D3:
	ld a,e			;44d3
	srl a		;44d4
	srl a		;44d6
	cp d			;44d8
	jr nc,L_44EC		;44d9
	ld a,e			;44db
	srl a		;44dc
	add a,e			;44de
	cp d			;44df
	jr c,L_44EF		;44e0
	ld a,d			;44e2
	srl a		;44e3
	add a,d			;44e5
	cp e			;44e6
	jr c,L_44F2		;44e7
	ld a,006h		;44e9
	ret			;44eb
L_44EC:
	ld a,008h		;44ec
	ret			;44ee
L_44EF:
	ld a,005h		;44ef
	ret			;44f1
L_44F2:
	ld a,007h		;44f2
	ret			;44f4
L_44F5:
	ld l,(ix+003h)		;44f5
	ld h,(ix+004h)		;44f8
	ld e,(ix+005h)		;44fb
	ld d,(ix+006h)		;44fe
	ld b,000h		;4501
	ld c,0b0h		;4503
	ex af,af'			;4505
	xor a			;4506
	ex af,af'			;4507
	ld a,h			;4508
	cp d			;4509
	jr nc,L_4516		;450a
	cp 008h		;450c
	jr nc,L_451E		;450e
	ex af,af'			;4510
	or 001h		;4511
	ex af,af'			;4513
	jr L_451E		;4514
L_4516:
	cp 0d7h		;4516
	jr c,L_451E		;4518
	ex af,af'			;451a
	or 001h		;451b
	ex af,af'			;451d
L_451E:
	ld a,008h		;451e
	cp l			;4520
	jr nc,L_4528		;4521
	ld a,0a8h		;4523
	cp l			;4525
	jr nc,L_4564		;4526
L_4528:
	ex af,af'			;4528
	or 002h		;4529
	ex af,af'			;452b
	jr L_4564		;452c
L_452E:
	ld l,(ix+003h)		;452e
	ld h,(ix+004h)		;4531
	ld e,(ix+005h)		;4534
	ld d,(ix+006h)		;4537
	ld b,000h		;453a
	ld c,0b0h		;453c
	ex af,af'			;453e
	xor a			;453f
	ex af,af'			;4540
	ld a,d			;4541
	sub h			;4542
	jr c,L_454F		;4543
	cp 080h		;4545
	jr c,L_4559		;4547
	ex af,af'			;4549
	or 001h		;454a
	ex af,af'			;454c
	jr L_4559		;454d
L_454F:
	ld a,h			;454f
	sub d			;4550
	cp 0c8h		;4551
	jr c,L_4559		;4553
	ex af,af'			;4555
	or 001h		;4556
	ex af,af'			;4558
L_4559:
	ld a,0a8h		;4559
	cp l			;455b
	jr nc,L_4564		;455c
	ex af,af'			;455e
	or 002h		;455f
	ex af,af'			;4561
	jr L_4564		;4562
L_4564:
	ex af,af'			;4564
	ld b,a			;4565
	ex af,af'			;4566
	ld a,b			;4567
	ret			;4568
L_4569:
	ld l,(ix+003h)		;4569
	ld h,(ix+004h)		;456c
	ex af,af'			;456f
	xor a			;4570
	ex af,af'			;4571
	ld a,h			;4572
	cp 03fh		;4573
	jr nc,L_457B		;4575
	cp 020h		;4577
	jr nc,L_457F		;4579
L_457B:
	ex af,af'			;457b
	or 001h		;457c
	ex af,af'			;457e
L_457F:
	ld a,l			;457f
	cp 036h		;4580
	jr nc,L_4588		;4582
	cp 020h		;4584
	jr nc,L_458C		;4586
L_4588:
	ex af,af'			;4588
	or 002h		;4589
	ex af,af'			;458b
L_458C:
	ex af,af'			;458c
	ld b,a			;458d
	ex af,af'			;458e
	ld a,b			;458f
	ret			;4590
L_4591:
	ld l,(ix+003h)		;4591
	ld h,(ix+004h)		;4594
	ex af,af'			;4597
	xor a			;4598
	ex af,af'			;4599
	ld a,h			;459a
	cp 060h		;459b
	jr nc,L_45A3		;459d
	cp 000h		;459f
	jr nc,L_45A7		;45a1
L_45A3:
	ex af,af'			;45a3
	or 001h		;45a4
	ex af,af'			;45a6
L_45A7:
	ld a,l			;45a7
	cp 058h		;45a8
	jr nc,L_45B0		;45aa
	cp 000h		;45ac
	jr nc,L_45B4		;45ae
L_45B0:
	ex af,af'			;45b0
	or 002h		;45b1
	ex af,af'			;45b3
L_45B4:
	ex af,af'			;45b4
	ld b,a			;45b5
	ex af,af'			;45b6
	ld a,b			;45b7
	ret			;45b8
L_45B9:
	ld l,(ix+003h)		;45b9
	ld h,(ix+004h)		;45bc
	ex af,af'			;45bf
	xor a			;45c0
	ex af,af'			;45c1
	ld a,h			;45c2
	cp 048h		;45c3
	jr nc,L_45CB		;45c5
	cp 018h		;45c7
	jr nc,L_45CF		;45c9
L_45CB:
	ex af,af'			;45cb
	or 001h		;45cc
	ex af,af'			;45ce
L_45CF:
	ld a,l			;45cf
	cp 040h		;45d0
	jr nc,L_45D8		;45d2
	cp 018h		;45d4
	jr nc,L_45DC		;45d6
L_45D8:
	ex af,af'			;45d8
	or 002h		;45d9
	ex af,af'			;45db
L_45DC:
	ex af,af'			;45dc
	ld b,a			;45dd
	ex af,af'			;45de
	ld a,b			;45df
	ret			;45e0
L_45E1:
	ld a,(ix+000h)		;45e1
	ld (ix+000h),000h		;45e4
	and 003h		;45e8
	cp 002h		;45ea
	ret nz			;45ec
L_45ED:
	ld a,(ix+019h)		;45ed
	ld (04620h),a		;45f0
	ld a,(ix+01fh)		;45f3
	call L_2BD4		;45f6
	ld hl,04620h		;45f9
	dec (hl)			;45fc
	ret z			;45fd
	ld a,(ix+020h)		;45fe
	call L_2BD4		;4601
	ld hl,04620h		;4604
	dec (hl)			;4607
	ret z			;4608
	ld a,(ix+021h)		;4609
	call L_2BD4		;460c
	ld hl,04620h		;460f
	dec (hl)			;4612
	ret z			;4613
	ld a,(ix+022h)		;4614
	call L_2BD4		;4617
	ld hl,04620h		;461a
	dec (hl)			;461d
	ret z			;461e
	ret			;461f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4620..0x4621  (1 bytes)
DATA_4620:
	defb 000h	; 4620

; ======================================================================
; CODIGO 0x4621..0x48ec  (715 bytes)
; ======================================================================


L_4621:
	ld l,(ix+007h)		;4621
	ld h,(ix+008h)		;4624
	ld de,00005h		;4627
	add hl,de			;462a
	ld a,(hl)			;462b
	ld (ix+019h),a		;462c
	ld (0c069h),a		;462f
	inc hl			;4632
	ld (0422bh),hl		;4633
	call L_2BB1		;4636
	jp c,L_46CB		;4639
	ex de,hl			;463c
	ld (ix+01fh),b		;463d
	ld hl,(0422bh)		;4640
	inc hl			;4643
	inc hl			;4644
	ld a,(hl)			;4645
	inc hl			;4646
	ld (0422bh),hl		;4647
	ld (de),a			;464a
	ld l,a			;464b
	ld h,000h		;464c
	add hl,hl			;464e
	add hl,hl			;464f
	ld de,06c00h		;4650
	add hl,de			;4653
	call L_2B9B		;4654
	ld hl,0c069h		;4657
	dec (hl)			;465a
	ret z			;465b
	call L_2BB1		;465c
	jr c,L_46CB		;465f
	ex de,hl			;4661
	ld (ix+020h),b		;4662
	ld hl,(0422bh)		;4665
	inc hl			;4668
	inc hl			;4669
	ld a,(hl)			;466a
	inc hl			;466b
	ld (0422bh),hl		;466c
	ld (de),a			;466f
	ld l,a			;4670
	ld h,000h		;4671
	add hl,hl			;4673
	add hl,hl			;4674
	ld de,06c00h		;4675
	add hl,de			;4678
	call L_2B9B		;4679
	ld hl,0c069h		;467c
	dec (hl)			;467f
	ret z			;4680
	call L_2BB1		;4681
	jr c,L_46CB		;4684
	ex de,hl			;4686
	ld (ix+021h),b		;4687
	ld hl,(0422bh)		;468a
	inc hl			;468d
	inc hl			;468e
	ld a,(hl)			;468f
	inc hl			;4690
	ld (0422bh),hl		;4691
	ld (de),a			;4694
	ld l,a			;4695
	ld h,000h		;4696
	add hl,hl			;4698
	add hl,hl			;4699
	ld de,06c00h		;469a
	add hl,de			;469d
	call L_2B9B		;469e
	ld hl,0c069h		;46a1
	dec (hl)			;46a4
	ret z			;46a5
	call L_2BB1		;46a6
	jr c,L_46CB		;46a9
	ex de,hl			;46ab
	ld (ix+022h),b		;46ac
	ld hl,(0422bh)		;46af
	inc hl			;46b2
	inc hl			;46b3
	ld a,(hl)			;46b4
	inc hl			;46b5
	ld (0422bh),hl		;46b6
	ld (de),a			;46b9
	ld l,a			;46ba
	ld h,000h		;46bb
	add hl,hl			;46bd
	add hl,hl			;46be
	ld de,06c00h		;46bf
	add hl,de			;46c2
	call L_2B9B		;46c3
	ld hl,0c069h		;46c6
	dec (hl)			;46c9
	ret			;46ca
L_46CB:
	ld (ix+000h),000h		;46cb
	ret			;46cf
L_46D0:
	call L_471E		;46d0
	ld a,(ix+01fh)		;46d3
	call L_4734		;46d6
	ret z			;46d9
	ld a,(ix+020h)		;46da
	call L_4734		;46dd
	ret z			;46e0
	ld a,(ix+021h)		;46e1
	call L_4734		;46e4
	ret z			;46e7
	ld a,(ix+022h)		;46e8
	call L_4734		;46eb
	ret			;46ee
L_46EF:
	call L_471E		;46ef
	ld a,(ix+01fh)		;46f2
	call L_4748		;46f5
	ld hl,0c069h		;46f8
	dec (hl)			;46fb
	ret z			;46fc
	ld a,(ix+020h)		;46fd
	call L_4748		;4700
	ld hl,0c069h		;4703
	dec (hl)			;4706
	ret z			;4707
	ld a,(ix+021h)		;4708
	call L_4748		;470b
	ld hl,0c069h		;470e
	dec (hl)			;4711
	ret z			;4712
	ld a,(ix+022h)		;4713
	call L_4748		;4716
	ld hl,0c069h		;4719
	dec (hl)			;471c
	ret			;471d
L_471E:
	ld l,(ix+007h)		;471e
	ld h,(ix+008h)		;4721
	ld de,00005h		;4724
	add hl,de			;4727
	ld a,(hl)			;4728
	ld (ix+019h),a		;4729
	ld (0c069h),a		;472c
	inc hl			;472f
	ld (0422bh),hl		;4730
	ret			;4733
L_4734:
	call L_4748		;4734
	ld l,a			;4737
	ld h,000h		;4738
	add hl,hl			;473a
	add hl,hl			;473b
	ld de,06c00h		;473c
	add hl,de			;473f
	call L_2B9B		;4740
	ld hl,0c069h		;4743
	dec (hl)			;4746
	ret			;4747
L_4748:
	ld b,a			;4748
	call L_2BEF		;4749
	ex de,hl			;474c
	ld hl,(0422bh)		;474d
	inc hl			;4750
	inc hl			;4751
	ld a,(hl)			;4752
	inc hl			;4753
	ld (0422bh),hl		;4754
	ld (de),a			;4757
	ret			;4758
	ld ix,06864h		;4759
	ld a,007h		;475d
	ld de,00028h		;475f
	jp L_3936		;4762
L_4765:
	ld (ix+000h),000h		;4765
	ld a,(ix+01dh)		;4769
	and 007h		;476c
	or a			;476e
	jr z,L_4784		;476f
	cp 001h		;4771
	jr z,L_47AB		;4773
	cp 002h		;4775
	jr z,L_47EF		;4777
	cp 003h		;4779
	jp z,L_4812		;477b
	cp 004h		;477e
	jp z,L_483C		;4780
	ret			;4783
L_4784:
	ld a,030h		;4784
	call L_026E		;4786
	ei			;4789
	ld a,(064dch)		;478a
	cp 001h		;478d
	ret z			;478f
	ld hl,06537h		;4790
	dec (hl)			;4793
	ret nz			;4794
	ld (hl),003h		;4795
	ld a,05ah		;4797
	ld (0653ah),a		;4799
	ld hl,064dch		;479c
	dec (hl)			;479f
	ld a,001h		;47a0
	ld (0653ch),a		;47a2
	ld a,03eh		;47a5
	call L_026E		;47a7
	ret			;47aa
L_47AB:
	ld a,030h		;47ab
	call L_026E		;47ad
	ei			;47b0
	ld a,(0699ah)		;47b1
	cp 004h		;47b4
	ret z			;47b6
	ld a,001h		;47b7
	ld (0653bh),a		;47b9
	ld hl,06538h		;47bc
	dec (hl)			;47bf
	jr z,L_47C4		;47c0
	dec (hl)			;47c2
	ret nz			;47c3
L_47C4:
	ld (hl),006h		;47c4
	ld a,0ffh		;47c6
	ld (06539h),a		;47c8
	ld hl,0699ah		;47cb
	inc (hl)			;47ce
	ld a,(hl)			;47cf
	cp 003h		;47d0
	jr nz,L_47DB		;47d2
	ld a,001h		;47d4
	ld (064dfh),a		;47d6
	jr L_47E4		;47d9
L_47DB:
	cp 004h		;47db
	jr nz,L_47E4		;47dd
	ld a,001h		;47df
	ld (064e0h),a		;47e1
L_47E4:
	ld a,001h		;47e4
	ld (0653eh),a		;47e6
	ld a,035h		;47e9
	call L_026E		;47eb
	ret			;47ee
L_47EF:
	ld a,030h		;47ef
	call L_026E		;47f1
	ei			;47f4
	ld a,(06989h)		;47f5
	cp 005h		;47f8
	ret z			;47fa
	ld hl,06536h		;47fb
	dec (hl)			;47fe
	ret nz			;47ff
	ld a,003h		;4800
	ld (hl),a			;4802
	ld hl,06989h		;4803
	inc (hl)			;4806
	ld a,001h		;4807
	ld (0653dh),a		;4809
	ld a,038h		;480c
	call L_026E		;480e
	ret			;4811
L_4812:
	call L_4816		;4812
	ret			;4815
L_4816:
	ld ix,06544h		;4816
	ld b,014h		;481a
	ld de,00028h		;481c
L_481F:
	push de			;481f
	push bc			;4820
	ld a,(ix+000h)		;4821
	or a			;4824
	jr z,L_4835		;4825
	and 044h		;4827
	jr nz,L_4835		;4829
	ld a,(ix+016h)		;482b
	and 0c0h		;482e
	jr nz,L_4835		;4830
	call L_496E		;4832
L_4835:
	pop bc			;4835
	pop de			;4836
	add ix,de		;4837
	djnz L_481F		;4839
	ret			;483b
L_483C:
	ld a,005h		;483c
	ld (064dch),a		;483e
	xor a			;4841
	ld (0699ah),a		;4842
	ld a,003h		;4845
	ld (06537h),a		;4847
	ld a,006h		;484a
	ld (06538h),a		;484c
	ld a,001h		;484f
	ld (0653ch),a		;4851
	ld (0653eh),a		;4854
	ld (0653bh),a		;4857
	ld (064e1h),a		;485a
	ld (064e2h),a		;485d
	ld a,002h		;4860
	call L_026E		;4862
	ret			;4865
L_4866:
	push af			;4866
	push bc			;4867
	call L_489B		;4868
	jr c,L_4897		;486b
	push hl			;486d
	pop iy		;486e
	ex de,hl			;4870
	ld hl,05a0dh		;4871
	ld bc,00011h		;4874
	ldir		;4877
	pop bc			;4879
	call L_4905		;487a
	pop af			;487d
	ld b,a			;487e
	or a			;487f
	jr z,L_48AB		;4880
	cp 001h		;4882
	jr z,L_48AB		;4884
	cp 002h		;4886
	jr z,L_48AB		;4888
	ld e,00fh		;488a
	cp 003h		;488c
	jr z,L_48CC		;488e
	ld e,014h		;4890
	cp 004h		;4892
	jr z,L_48CC		;4894
	ret			;4896
L_4897:
	pop bc			;4897
	pop af			;4898
	scf			;4899
	ret			;489a
L_489B:
	ld hl,06864h		;489b
	ld de,00028h		;489e
	ld b,007h		;48a1
L_48A3:
	ld a,(hl)			;48a3
	or a			;48a4
	ret z			;48a5
	add hl,de			;48a6
	djnz L_48A3		;48a7
	scf			;48a9
	ret			;48aa
L_48AB:
	ld a,064h		;48ab
	call L_2D0D		;48ad
	ld e,00fh		;48b0
	cp 003h		;48b2
	jr c,L_48CC		;48b4
	ld e,014h		;48b6
	cp 006h		;48b8
	jr c,L_48CC		;48ba
	ld e,000h		;48bc
	cp 028h		;48be
	jr c,L_48CC		;48c0
	ld e,005h		;48c2
	cp 046h		;48c4
	jr c,L_48CC		;48c6
	ld e,00ah		;48c8
	jr L_48CC		;48ca
L_48CC:
	ld d,000h		;48cc
	ld hl,048ech		;48ce
	add hl,de			;48d1
	ld e,(hl)			;48d2
	inc hl			;48d3
	ld d,(hl)			;48d4
	inc hl			;48d5
	ld (iy+007h),e		;48d6
	ld (iy+008h),d		;48d9
	ld e,(hl)			;48dc
	inc hl			;48dd
	ld d,(hl)			;48de
	inc hl			;48df
	ld (iy+001h),e		;48e0
	ld (iy+002h),d		;48e3
	ld a,(hl)			;48e6
	ld (iy+01dh),a		;48e7
	or a			;48ea
	ret			;48eb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x48ec..0x4905  (25 bytes)
DATA_48EC:
	defb 03dh,05bh,062h,05ch,020h,04fh,05bh,07ah,05ch,021h,046h,05bh,06eh,05ch,022h,058h	; 48ec  =[b\ O[z\!F[n\"X
	defb 05bh,089h,05ch,023h,061h,05bh,089h,05ch,024h	; 48fc  [.\#a[.\$

; ======================================================================
; CODIGO 0x4905..0x49f8  (243 bytes)
; ======================================================================


L_4905:
	ld (iy+004h),b		;4905
	ld (iy+003h),c		;4908
	ld (iy+006h),b		;490b
	ld (iy+005h),c		;490e
	ld (iy+015h),000h		;4911
	ld (iy+010h),000h		;4915
	ld (iy+017h),000h		;4919
	ld (iy+016h),000h		;491d
	ret			;4921
L_4922:
	ld bc,00007h		;4922
	ld de,00028h		;4925
	call L_2D68		;4928
	dec hl			;492b
	dec hl			;492c
	ld b,h			;492d
	ld c,l			;492e
	ld hl,06864h		;492f
	ld de,06865h		;4932
	ld (hl),000h		;4935
	ldir		;4937
	ret			;4939
L_493A:
	ld a,(ix+000h)		;493a
	and 040h		;493d
	ret nz			;493f
	ld a,(iy+01dh)		;4940
	cp 004h		;4943
	jr z,L_4947		;4945
L_4947:
	ld a,(iy+00eh)		;4947
	sub (ix+00fh)		;494a
	ret c			;494d
	ret z			;494e
	ld b,a			;494f
	ld a,(ix+00dh)		;4950
	sub b			;4953
	jp z,L_496E		;4954
	jp c,L_496E		;4957
	jr L_495C		;495a
L_495C:
	ld (ix+00dh),a		;495c
	xor a			;495f
	ld (ix+018h),a		;4960
	set 5,(ix+000h)		;4963
	ld a,02dh		;4967
	call L_026E		;4969
	ei			;496c
	ret			;496d
L_496E:
	ld a,(ix+00ah)		;496e
	add a,a			;4971
	ld e,a			;4972
	ld d,000h		;4973
	ld hl,07002h		;4975
	add hl,de			;4978
	ld e,(hl)			;4979
	inc hl			;497a
	ld d,(hl)			;497b
	di			;497c
	ld (ix+001h),e		;497d
	ld (ix+002h),d		;4980
	set 2,(ix+000h)		;4983
	res 5,(ix+000h)		;4987
	ld (ix+015h),000h		;498b
	ld (ix+010h),000h		;498f
	ld (ix+009h),001h		;4993
	ld (ix+017h),000h		;4997
	ret			;499b
L_499C:
	ld a,(ix+018h)		;499c
	cp 00ah		;499f
	ret c			;49a1
	res 5,(ix+000h)		;49a2
	ret			;49a6
	ld a,(iy+00dh)		;49a7
	sub (ix+00eh)		;49aa
	jr z,L_49C8		;49ad
	jr c,L_49C8		;49af
	ld (iy+00dh),a		;49b1
	xor a			;49b4
	ld (iy+018h),a		;49b5
	set 5,(iy+000h)		;49b8
	ld a,001h		;49bc
	ld (0653dh),a		;49be
	ld a,028h		;49c1
	call L_026E		;49c3
	ei			;49c6
	ret			;49c7
L_49C8:
	xor a			;49c8
	ld (iy+00dh),a		;49c9
	set 2,(iy+000h)		;49cc
	ld a,001h		;49d0
	ld (0653dh),a		;49d2
	call 0c006h		;49d5
	di			;49d8
	set 4,(iy+016h)		;49d9
	ld hl,05ca8h		;49dd
	ld (0697dh),hl		;49e0
	ei			;49e3
	ld a,001h		;49e4
	ld (06541h),a		;49e6
	ld a,008h		;49e9
	ld (064d3h),a		;49eb
	xor a			;49ee
	ld (0cffbh),a		;49ef
	ld a,0c9h		;49f2
	ld (0c030h),a		;49f4
	ret			;49f7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x49f8..0x49fc  (4 bytes)
DATA_49F8:
	defb 0cdh,018h,030h,0c9h	; 49f8

; ======================================================================
; CODIGO 0x49fc..0x4a53  (87 bytes)
; ======================================================================


L_49FC:
	ld a,(06994h)		;49fc
	cp 080h		;49ff
	ret c			;4a01
	ld hl,0697ch		;4a02
	res 5,(hl)		;4a05
	ret			;4a07
L_4A08:
	ld a,(0697ch)		;4a08
	and 004h		;4a0b
	ret nz			;4a0d
	call L_49FC		;4a0e
	call L_4A56		;4a11
	ld ix,06544h		;4a14
	ld a,014h		;4a18
	ld de,00028h		;4a1a
	ld (04a55h),a		;4a1d
	ld (04a53h),de		;4a20
L_4A24:
	ld a,(ix+000h)		;4a24
	or a			;4a27
	jr z,L_4A46		;4a28
	ld b,a			;4a2a
	and 004h		;4a2b
	jr nz,L_4A46		;4a2d
	ld hl,L_4A46		;4a2f
	push hl			;4a32
	ld a,b			;4a33
	bit 5,a		;4a34
	jp nz,L_499C		;4a36
	and 003h		;4a39
	cp 001h		;4a3b
	jp z,L_4AAE		;4a3d
	cp 002h		;4a40
	jp z,L_4AFA		;4a42
	pop hl			;4a45
L_4A46:
	ld de,(04a53h)		;4a46
	add ix,de		;4a4a
	ld hl,04a55h		;4a4c
	dec (hl)			;4a4f
	jr nz,L_4A24		;4a50
	ret			;4a52

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4a53..0x4a56  (3 bytes)
DATA_4A53:
	defb 000h,000h,000h	; 4a53

; ======================================================================
; CODIGO 0x4a56..0x4a73  (29 bytes)
; ======================================================================


L_4A56:
	ld ix,06864h		;4a56
	ld a,007h		;4a5a
	ld de,00028h		;4a5c
	ld (04a55h),a		;4a5f
	ld (04a53h),de		;4a62
L_4A66:
	ld a,(ix+000h)		;4a66
	or a			;4a69
	jr z,$+10		;4a6a
	ld hl,04a74h		;4a6c
	push hl			;4a6f
	jp L_4A81		;4a70

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4a73..0x4a74  (1 bytes)
DATA_4A73:
	defb 0e1h	; 4a73

; ======================================================================
; CODIGO 0x4a74..0x4a9f  (43 bytes)
; ======================================================================


L_4A74:
	ld de,(04a53h)		;4a74
	add ix,de		;4a78
	ld hl,04a55h		;4a7a
	dec (hl)			;4a7d
	jr nz,$-24		;4a7e
	ret			;4a80
L_4A81:
	ld iy,0697ch		;4a81
	ld a,001h		;4a85
	ld de,00028h		;4a87
	ld (04af9h),a		;4a8a
	ld (04af7h),de		;4a8d
L_4A91:
	di			;4a91
	ld a,(iy+000h)		;4a92
	or a			;4a95
	jr z,$+10		;4a96
	ld hl,04aa0h		;4a98
	push hl			;4a9b
	jp L_4CFD		;4a9c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4a9f..0x4aa0  (1 bytes)
DATA_4A9F:
	defb 0e1h	; 4a9f

; ======================================================================
; CODIGO 0x4aa0..0x4af7  (87 bytes)
; ======================================================================


L_4AA0:
	ei			;4aa0
	ld de,(04af7h)		;4aa1
	add iy,de		;4aa5
	ld hl,04af9h		;4aa7
	dec (hl)			;4aaa
	jr nz,$-26		;4aab
	ret			;4aad
L_4AAE:
	or a			;4aae
	ld a,(0697ch)		;4aaf
	bit 5,a		;4ab2
	call nz,L_49FC		;4ab4
	jr c,L_4AC1		;4ab7
	ld iy,0697ch		;4ab9
	ld a,005h		;4abd
	jr L_4AC7		;4abf
L_4AC1:
	ld iy,069a4h		;4ac1
	ld a,004h		;4ac5
L_4AC7:
	ld de,00028h		;4ac7
	ld (04af9h),a		;4aca
	ld (04af7h),de		;4acd
L_4AD1:
	di			;4ad1
	ld a,(iy+000h)		;4ad2
	or a			;4ad5
	jr z,L_4AE9		;4ad6
	ld hl,L_4AE9		;4ad8
	push hl			;4adb
	and 003h		;4adc
	cp 001h		;4ade
	jp z,L_4C85		;4ae0
	cp 002h		;4ae3
	jp z,L_4C13		;4ae5
	pop hl			;4ae8
L_4AE9:
	ei			;4ae9
	ld de,(04af7h)		;4aea
	add iy,de		;4aee
	ld hl,04af9h		;4af0
	dec (hl)			;4af3
	jr nz,L_4AD1		;4af4
	ret			;4af6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4af7..0x4afa  (3 bytes)
DATA_4AF7:
	defb 000h,000h,000h	; 4af7

; ======================================================================
; CODIGO 0x4afa..0x4b43  (73 bytes)
; ======================================================================


L_4AFA:
	or a			;4afa
	ld a,(0697ch)		;4afb
	bit 5,a		;4afe
	call nz,L_49FC		;4b00
	jr c,L_4B0D		;4b03
	ld iy,0697ch		;4b05
	ld a,005h		;4b09
	jr L_4B13		;4b0b
L_4B0D:
	ld iy,069a4h		;4b0d
	ld a,004h		;4b11
L_4B13:
	ld de,00028h		;4b13
	ld (04b45h),a		;4b16
	ld (04b43h),de		;4b19
L_4B1D:
	di			;4b1d
	ld a,(iy+000h)		;4b1e
	or a			;4b21
	jr z,L_4B35		;4b22
	ld hl,L_4B35		;4b24
	push hl			;4b27
	and 003h		;4b28
	cp 001h		;4b2a
	jp z,L_4BA1		;4b2c
	cp 002h		;4b2f
	jp z,L_4B60		;4b31
	pop hl			;4b34
L_4B35:
	ei			;4b35
	ld de,(04b43h)		;4b36
	add iy,de		;4b3a
	ld hl,04b45h		;4b3c
	dec (hl)			;4b3f
	jr nz,L_4B1D		;4b40
	ret			;4b42

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4b43..0x4b47  (4 bytes)
DATA_4B43:
	defb 000h,000h,000h,0c9h	; 4b43

; ======================================================================
; CODIGO 0x4b47..0x4d4d  (518 bytes)
; ======================================================================


L_4B47:
	ld de,00004h		;4b47
	add hl,de			;4b4a
	ld a,(hl)			;4b4b
	add a,a			;4b4c
	ld e,a			;4b4d
	ld d,000h		;4b4e
	ld hl,061a0h		;4b50
	add hl,de			;4b53
	ld e,(hl)			;4b54
	inc hl			;4b55
	ld d,(hl)			;4b56
	ex de,hl			;4b57
	ld e,(hl)			;4b58
	inc hl			;4b59
	ld d,(hl)			;4b5a
	inc hl			;4b5b
	ld c,(hl)			;4b5c
	inc hl			;4b5d
	ld b,(hl)			;4b5e
	ret			;4b5f
L_4B60:
	ld l,(ix+007h)		;4b60
	ld h,(ix+008h)		;4b63
	call L_4B47		;4b66
	ld a,(ix+004h)		;4b69
	add a,d			;4b6c
	sub b			;4b6d
	ld h,a			;4b6e
	ld a,(ix+003h)		;4b6f
	add a,e			;4b72
	sub c			;4b73
	ld l,a			;4b74
	sla b		;4b75
	sla c		;4b77
	exx			;4b79
	ld l,(iy+007h)		;4b7a
	ld h,(iy+008h)		;4b7d
	call L_4B47		;4b80
	ld a,(iy+004h)		;4b83
	add a,d			;4b86
	sub b			;4b87
	ld d,a			;4b88
	ld a,(iy+003h)		;4b89
	add a,e			;4b8c
	sub c			;4b8d
	ld e,a			;4b8e
	sla b		;4b8f
	sla c		;4b91
	push de			;4b93
	exx			;4b94
	pop de			;4b95
	call L_4D9E		;4b96
	ret nc			;4b99
	call L_4D51		;4b9a
	call L_493A		;4b9d
	ret			;4ba0
L_4BA1:
	ld l,(ix+007h)		;4ba1
	ld h,(ix+008h)		;4ba4
	call L_4B47		;4ba7
	ld h,000h		;4baa
	ld a,(ix+004h)		;4bac
	add a,d			;4baf
	jr nc,L_4BB3		;4bb0
	inc h			;4bb2
L_4BB3:
	sub b			;4bb3
	jr nc,L_4BB7		;4bb4
	dec h			;4bb6
L_4BB7:
	ld l,a			;4bb7
	inc h			;4bb8
	push hl			;4bb9
	ld h,000h		;4bba
	ld a,(ix+003h)		;4bbc
	add a,e			;4bbf
	jr nc,L_4BC3		;4bc0
	inc h			;4bc2
L_4BC3:
	sub c			;4bc3
	jr nc,L_4BC7		;4bc4
	dec h			;4bc6
L_4BC7:
	ld l,a			;4bc7
	inc h			;4bc8
	push hl			;4bc9
	sla b		;4bca
	sla c		;4bcc
	exx			;4bce
	ld l,(iy+007h)		;4bcf
	ld h,(iy+008h)		;4bd2
	call L_4B47		;4bd5
	ld h,000h		;4bd8
	ld l,(iy+004h)		;4bda
	add hl,hl			;4bdd
	add hl,hl			;4bde
	add hl,hl			;4bdf
	ld a,l			;4be0
	add a,d			;4be1
	jr nc,L_4BE5		;4be2
	inc h			;4be4
L_4BE5:
	sub b			;4be5
	jr nc,L_4BE9		;4be6
	dec h			;4be8
L_4BE9:
	ld l,a			;4be9
	push hl			;4bea
	ld h,000h		;4beb
	ld l,(iy+003h)		;4bed
	add hl,hl			;4bf0
	add hl,hl			;4bf1
	add hl,hl			;4bf2
	ld a,l			;4bf3
	add a,e			;4bf4
	jr nc,L_4BF8		;4bf5
	inc h			;4bf7
L_4BF8:
	sub c			;4bf8
	jr nc,L_4BFC		;4bf9
	dec h			;4bfb
L_4BFC:
	ld l,a			;4bfc
	ex de,hl			;4bfd
	sla b		;4bfe
	sla c		;4c00
	exx			;4c02
	pop de			;4c03
	exx			;4c04
	pop hl			;4c05
	exx			;4c06
	pop hl			;4c07
	call L_4DC4		;4c08
	ret nc			;4c0b
	call L_4D51		;4c0c
	call L_493A		;4c0f
	ret			;4c12
L_4C13:
	ld l,(ix+007h)		;4c13
	ld h,(ix+008h)		;4c16
	call L_4B47		;4c19
	ld h,000h		;4c1c
	ld l,(ix+004h)		;4c1e
	add hl,hl			;4c21
	add hl,hl			;4c22
	add hl,hl			;4c23
	ld a,l			;4c24
	add a,d			;4c25
	jr nc,L_4C29		;4c26
	inc h			;4c28
L_4C29:
	sub b			;4c29
	jr nc,L_4C2D		;4c2a
	dec h			;4c2c
L_4C2D:
	ld l,a			;4c2d
	push hl			;4c2e
	ld h,000h		;4c2f
	ld l,(ix+003h)		;4c31
	add hl,hl			;4c34
	add hl,hl			;4c35
	add hl,hl			;4c36
	ld a,l			;4c37
	add a,e			;4c38
	jr nc,L_4C3C		;4c39
	inc h			;4c3b
L_4C3C:
	sub c			;4c3c
	jr nc,L_4C40		;4c3d
	dec h			;4c3f
L_4C40:
	ld l,a			;4c40
	push hl			;4c41
	sla b		;4c42
	sla c		;4c44
	exx			;4c46
	ld l,(iy+007h)		;4c47
	ld h,(iy+008h)		;4c4a
	call L_4B47		;4c4d
	ld h,000h		;4c50
	ld a,(iy+004h)		;4c52
	add a,d			;4c55
	jr nc,L_4C59		;4c56
	inc h			;4c58
L_4C59:
	sub b			;4c59
	jr nc,L_4C5D		;4c5a
	dec h			;4c5c
L_4C5D:
	ld l,a			;4c5d
	inc h			;4c5e
	push hl			;4c5f
	ld h,000h		;4c60
	ld a,(iy+003h)		;4c62
	add a,e			;4c65
	jr nc,L_4C69		;4c66
	inc h			;4c68
L_4C69:
	sub c			;4c69
	jr nc,L_4C6D		;4c6a
	dec h			;4c6c
L_4C6D:
	ld l,a			;4c6d
	inc h			;4c6e
	ex de,hl			;4c6f
	sla b		;4c70
	sla c		;4c72
	exx			;4c74
	pop de			;4c75
	exx			;4c76
	pop hl			;4c77
	exx			;4c78
	pop hl			;4c79
	call L_4DC4		;4c7a
	ret nc			;4c7d
	call L_4D51		;4c7e
	call L_493A		;4c81
	ret			;4c84
L_4C85:
	ld l,(ix+007h)		;4c85
	ld h,(ix+008h)		;4c88
	call L_4B47		;4c8b
	ld h,000h		;4c8e
	ld l,(ix+004h)		;4c90
	add hl,hl			;4c93
	add hl,hl			;4c94
	add hl,hl			;4c95
	ld a,l			;4c96
	add a,d			;4c97
	jr nc,L_4C9B		;4c98
	inc h			;4c9a
L_4C9B:
	sub b			;4c9b
	jr nc,L_4C9F		;4c9c
	dec h			;4c9e
L_4C9F:
	ld l,a			;4c9f
	push hl			;4ca0
	ld h,000h		;4ca1
	ld l,(ix+003h)		;4ca3
	add hl,hl			;4ca6
	add hl,hl			;4ca7
	add hl,hl			;4ca8
	ld a,l			;4ca9
	add a,e			;4caa
	jr nc,L_4CAE		;4cab
	inc h			;4cad
L_4CAE:
	sub c			;4cae
	jr nc,L_4CB2		;4caf
	dec h			;4cb1
L_4CB2:
	ld l,a			;4cb2
	push hl			;4cb3
	sla b		;4cb4
	sla c		;4cb6
	exx			;4cb8
	ld l,(iy+007h)		;4cb9
	ld h,(iy+008h)		;4cbc
	call L_4B47		;4cbf
	ld h,000h		;4cc2
	ld l,(iy+004h)		;4cc4
	add hl,hl			;4cc7
	add hl,hl			;4cc8
	add hl,hl			;4cc9
	ld a,l			;4cca
	add a,d			;4ccb
	jr nc,L_4CCF		;4ccc
	inc h			;4cce
L_4CCF:
	sub b			;4ccf
	jr nc,L_4CD3		;4cd0
	dec h			;4cd2
L_4CD3:
	ld l,a			;4cd3
	push hl			;4cd4
	ld h,000h		;4cd5
	ld l,(iy+003h)		;4cd7
	add hl,hl			;4cda
	add hl,hl			;4cdb
	add hl,hl			;4cdc
	ld a,l			;4cdd
	add a,e			;4cde
	jr nc,L_4CE2		;4cdf
	inc h			;4ce1
L_4CE2:
	sub c			;4ce2
	jr nc,L_4CE6		;4ce3
	dec h			;4ce5
L_4CE6:
	ld l,a			;4ce6
	ex de,hl			;4ce7
	sla b		;4ce8
	sla c		;4cea
	exx			;4cec
	pop de			;4ced
	exx			;4cee
	pop hl			;4cef
	exx			;4cf0
	pop hl			;4cf1
	call L_4DC4		;4cf2
	ret nc			;4cf5
	call L_4D51		;4cf6
	call L_493A		;4cf9
	ret			;4cfc
L_4CFD:
	ld l,(ix+007h)		;4cfd
	ld h,(ix+008h)		;4d00
	call L_4B47		;4d03
	ld a,(ix+004h)		;4d06
	cp 020h		;4d09
	ret c			;4d0b
	cp 040h		;4d0c
	ret nc			;4d0e
	add a,a			;4d0f
	add a,a			;4d10
	add a,a			;4d11
	add a,d			;4d12
	sub b			;4d13
	ld h,a			;4d14
	ld a,(ix+003h)		;4d15
	cp 020h		;4d18
	ret c			;4d1a
	cp 038h		;4d1b
	ret nc			;4d1d
	add a,a			;4d1e
	add a,a			;4d1f
	add a,a			;4d20
	add a,e			;4d21
	sub c			;4d22
	ld l,a			;4d23
	sla b		;4d24
	sla c		;4d26
	exx			;4d28
	ld l,(iy+007h)		;4d29
	ld h,(iy+008h)		;4d2c
	call L_4B47		;4d2f
	ld a,(iy+004h)		;4d32
	add a,d			;4d35
	sub b			;4d36
	ld d,a			;4d37
	ld a,(iy+003h)		;4d38
	add a,e			;4d3b
	sub c			;4d3c
	ld e,a			;4d3d
	sla b		;4d3e
	sla c		;4d40
	push de			;4d42
	exx			;4d43
	pop de			;4d44
	call L_4D9E		;4d45
	ret nc			;4d48
	call L_4765		;4d49
	ret			;4d4c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4d4d..0x4d51  (4 bytes)
DATA_4D4D:
	defb 000h,000h,000h,000h	; 4d4d

; ======================================================================
; CODIGO 0x4d51..0x4d5b  (10 bytes)
; ======================================================================


L_4D51:
	ld a,(iy+01dh)		;4d51
	ld de,04d5bh		;4d54
	call L_2DD4		;4d57
	ret			;4d5a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4d5b..0x4d9e  (67 bytes)
DATA_4D5B:
	defb 06dh,04dh,078h,04dh,07fh,04dh,086h,04dh,08dh,04dh,094h,04dh,028h,000h,028h,000h	; 4d5b  mMxM.M.M.M.M(.(.
	defb 0a7h,049h,0ddh,0cbh,01dh,076h,020h,028h,0fdh,036h,000h,000h,0c9h,0ddh,0cbh,01dh	; 4d6b  .I...v (.6......
	defb 076h,020h,01dh,0c9h,0ddh,0cbh,01dh,076h,020h,016h,0c9h,0ddh,0cbh,01dh,076h,020h	; 4d7b  v .....v .....v
	defb 00fh,0c9h,0ddh,0cbh,01dh,076h,020h,008h,0c9h,0ddh,0cbh,01dh,076h,020h,001h,0c9h	; 4d8b  .....v .....v ..
	defb 0e1h,0e1h,0c9h	; 4d9b

; ======================================================================
; CODIGO 0x4d9e..0x4e2b  (141 bytes)
; ======================================================================


L_4D9E:
	ld a,h			;4d9e
	sub d			;4d9f
	jr c,L_4DA9		;4da0
	exx			;4da2
	sub b			;4da3
	exx			;4da4
	jr nc,L_4DC2		;4da5
	jr L_4DB0		;4da7
L_4DA9:
	neg		;4da9
	sub b			;4dab
	jr nc,L_4DC2		;4dac
	jr L_4DB0		;4dae
L_4DB0:
	ld a,l			;4db0
	sub e			;4db1
	jr c,L_4DBB		;4db2
	exx			;4db4
	sub c			;4db5
	exx			;4db6
	jr nc,L_4DC2		;4db7
	jr L_4DC0		;4db9
L_4DBB:
	neg		;4dbb
	sub c			;4dbd
	jr nc,L_4DC2		;4dbe
L_4DC0:
	scf			;4dc0
	ret			;4dc1
L_4DC2:
	or a			;4dc2
	ret			;4dc3
L_4DC4:
	or a			;4dc4
	sbc hl,de		;4dc5
	jr c,L_4DD5		;4dc7
	inc h			;4dc9
	dec h			;4dca
	jr nz,L_4E0B		;4dcb
	exx			;4dcd
	ld a,b			;4dce
	exx			;4dcf
	sub l			;4dd0
	jr c,L_4E0B		;4dd1
	jr L_4DE4		;4dd3
L_4DD5:
	add hl,de			;4dd5
	ex de,hl			;4dd6
	or a			;4dd7
	sbc hl,de		;4dd8
	inc h			;4dda
	dec h			;4ddb
	jr nz,L_4E0B		;4ddc
	ld a,b			;4dde
	sub l			;4ddf
	jr c,L_4E0B		;4de0
	jr L_4DE4		;4de2
L_4DE4:
	exx			;4de4
	or a			;4de5
	sbc hl,de		;4de6
	jr c,L_4DF4		;4de8
	inc h			;4dea
	dec h			;4deb
	jr nz,L_4E08		;4dec
	ld a,c			;4dee
	sub l			;4def
	jr c,L_4E08		;4df0
	jr L_4E05		;4df2
L_4DF4:
	add hl,de			;4df4
	ex de,hl			;4df5
	or a			;4df6
	sbc hl,de		;4df7
	inc h			;4df9
	dec h			;4dfa
	jr nz,L_4E08		;4dfb
	exx			;4dfd
	ld a,c			;4dfe
	exx			;4dff
	sub l			;4e00
	jr c,L_4E08		;4e01
	jr L_4E05		;4e03
L_4E05:
	exx			;4e05
	scf			;4e06
	ret			;4e07
L_4E08:
	exx			;4e08
	or a			;4e09
	ret			;4e0a
L_4E0B:
	or a			;4e0b
	ret			;4e0c
L_4E0D:
	ld de,(0697fh)		;4e0d
	srl e		;4e11
	srl e		;4e13
	srl e		;4e15
	srl d		;4e17
	srl d		;4e19
	srl d		;4e1b
	ld (050ech),de		;4e1d
	ld a,(064dbh)		;4e21
	ld de,04ff8h		;4e24
	call L_2DD4		;4e27
	ret			;4e2a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4e2b..0x4e48  (29 bytes)
DATA_4E2B:
	defb 016h,000h,01eh,0ffh,0c3h,00ah,050h,016h,001h,01eh,000h,0c3h,00ah,050h,016h,000h	; 4e2b  ......P......P..
	defb 01eh,001h,0c3h,00ah,050h,016h,0ffh,01eh,000h,0c3h,00ah,050h,0c9h	; 4e3b  ....P......P.

; ======================================================================
; CODIGO 0x4e48..0x4e78  (48 bytes)
; ======================================================================


	ld de,(050ech)		;4e48
	dec d			;4e4c
	dec e			;4e4d
	call L_585D		;4e4e
	or a			;4e51
	jr z,L_4E60		;4e52
	ld hl,0fb12h		;4e54
	cp (hl)			;4e57
	jr nc,L_4E60		;4e58
	ld de,00000h		;4e5a
	jp L_500A		;4e5d
L_4E60:
	ld de,(050ech)		;4e60
	dec e			;4e64
	call L_585D		;4e65
	or a			;4e68
	jr z,L_4E77		;4e69
	ld hl,0fb12h		;4e6b
	cp (hl)			;4e6e
	jr nc,L_4E77		;4e6f
	ld de,00000h		;4e71
	jp L_500A		;4e74
L_4E77:
	ret			;4e77

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4e78..0x500a  (402 bytes)
DATA_4E78:
	defb 0edh,05bh,0ech,050h,014h,01dh,0cdh,05dh,058h,0b7h,0c8h,021h,012h,0fbh,0beh,0d0h	; 4e78  .[.P...]X..!....
	defb 0edh,05bh,0ech,050h,01dh,0cdh,05dh,058h,0b7h,0cah,02bh,04eh,021h,012h,0fbh,0beh	; 4e88  .[.P..]X..+N!...
	defb 0d2h,02bh,04eh,0edh,05bh,0ech,050h,014h,0cdh,05dh,058h,0b7h,0cah,032h,04eh,021h	; 4e98  .+N.[.P..]X..2N!
	defb 012h,0fbh,0beh,0d2h,032h,04eh,011h,000h,000h,0c3h,00ah,050h,0edh,05bh,0ech,050h	; 4ea8  ....2N.....P.[.P
	defb 014h,01dh,0cdh,05dh,058h,0b7h,028h,00ch,021h,012h,0fbh,0beh,030h,006h,011h,000h	; 4eb8  ...]X.(.!...0...
	defb 000h,0c3h,00ah,050h,0edh,05bh,0ech,050h,014h,0cdh,05dh,058h,0b7h,028h,00ch,021h	; 4ec8  ...P.[.P..]X.(.!
	defb 012h,0fbh,0beh,030h,006h,011h,000h,000h,0c3h,00ah,050h,0c9h,0edh,05bh,0ech,050h	; 4ed8  ...0......P..[.P
	defb 014h,01ch,0cdh,05dh,058h,0b7h,0c8h,021h,012h,0fbh,0beh,0d0h,0edh,05bh,0ech,050h	; 4ee8  ...]X..!.....[.P
	defb 014h,0cdh,05dh,058h,0b7h,0cah,032h,04eh,021h,012h,0fbh,0beh,0d2h,032h,04eh,0edh	; 4ef8  ..]X..2N!....2N.
	defb 05bh,0ech,050h,01ch,0cdh,05dh,058h,0b7h,0cah,039h,04eh,021h,012h,0fbh,0beh,0d2h	; 4f08  [.P..]X..9N!....
	defb 039h,04eh,011h,000h,000h,0c3h,00ah,050h,0edh,05bh,0ech,050h,01ch,0cdh,05dh,058h	; 4f18  9N.....P.[.P..]X
	defb 0b7h,028h,00ch,021h,012h,0fbh,0beh,030h,006h,011h,000h,000h,0c3h,00ah,050h,0edh	; 4f28  .(.!...0......P.
	defb 05bh,0ech,050h,01ch,015h,0cdh,05dh,058h,0b7h,028h,00ch,021h,012h,0fbh,0beh,030h	; 4f38  [.P...]X.(.!...0
	defb 006h,011h,000h,000h,0c3h,00ah,050h,0c9h,0edh,05bh,0ech,050h,015h,01ch,0cdh,05dh	; 4f48  ......P..[.P...]
	defb 058h,0b7h,0c8h,021h,012h,0fbh,0beh,0d0h,0edh,05bh,0ech,050h,01ch,0cdh,05dh,058h	; 4f58  X..!.....[.P..]X
	defb 0b7h,0cah,039h,04eh,021h,012h,0fbh,0beh,0d2h,039h,04eh,0edh,05bh,0ech,050h,015h	; 4f68  ..9N!....9N.[.P.
	defb 0cdh,05dh,058h,0b7h,0cah,040h,04eh,021h,012h,0fbh,0beh,0d2h,040h,04eh,011h,000h	; 4f78  .]X..@N!....@N..
	defb 000h,0c3h,00ah,050h,0edh,05bh,0ech,050h,015h,01dh,0cdh,05dh,058h,0b7h,028h,00ch	; 4f88  ...P.[.P...]X.(.
	defb 021h,012h,0fbh,0beh,030h,006h,011h,000h,000h,0c3h,00ah,050h,0edh,05bh,0ech,050h	; 4f98  !...0......P.[.P
	defb 015h,0cdh,05dh,058h,0b7h,028h,00ch,021h,012h,0fbh,0beh,030h,006h,011h,000h,000h	; 4fa8  ..]X.(.!...0....
	defb 0c3h,00ah,050h,0c9h,0edh,05bh,0ech,050h,015h,01dh,0cdh,05dh,058h,0b7h,0c8h,021h	; 4fb8  ..P..[.P...]X..!
	defb 012h,0fbh,0beh,0d0h,0edh,05bh,0ech,050h,015h,0cdh,05dh,058h,0b7h,0cah,040h,04eh	; 4fc8  .....[.P..]X..@N
	defb 021h,012h,0fbh,0beh,0d2h,040h,04eh,0edh,05bh,0ech,050h,01dh,0cdh,05dh,058h,0b7h	; 4fd8  !....@N.[.P..]X.
	defb 0cah,02bh,04eh,021h,012h,0fbh,0beh,0d2h,02bh,04eh,011h,000h,000h,0c3h,00ah,050h	; 4fe8  .+N!....+N.....P
	defb 047h,04eh,048h,04eh,078h,04eh,0b4h,04eh,0e4h,04eh,020h,04fh,050h,04fh,08ch,04fh	; 4ff8  GNHNxN.N.N OPO.O
	defb 0bch,04fh	; 5008

; ======================================================================
; CODIGO 0x500a..0x506b  (97 bytes)
; ======================================================================


L_500A:
	ld a,(ix+005h)		;500a
	add a,e			;500d
	ld (ix+003h),a		;500e
	ld a,(ix+006h)		;5011
	add a,d			;5014
	ld (ix+004h),a		;5015
	call L_44F5		;5018
	or a			;501b
	ret z			;501c
	jp L_2F3D		;501d
L_5020:
	ld a,(0697ch)		;5020
	or a			;5023
	ret z			;5024
	and 004h		;5025
	ret nz			;5027
	call L_509A		;5028
	ret nc			;502b
	call L_507D		;502c
	push ix		;502f
	ld ix,0697ch		;5031
	call L_44F5		;5035
	pop ix		;5038
	or a			;503a
	ret z			;503b
	ld a,(06377h)		;503c
	add a,a			;503f
	ld e,a			;5040
	ld d,000h		;5041
	ld hl,0506bh		;5043
	add hl,de			;5046
	ld e,(hl)			;5047
	inc hl			;5048
	ld d,(hl)			;5049
	ld a,(ix+006h)		;504a
	add a,d			;504d
	ld (ix+004h),a		;504e
	ld a,(ix+005h)		;5051
	add a,e			;5054
	ld (ix+003h),a		;5055
	push iy		;5058
	ld iy,0697ch		;505a
	xor a			;505e
	ld (064e7h),a		;505f
	ld (0fb18h),a		;5062
	call L_49C8		;5065
	pop iy		;5068
	ret			;506a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x506b..0x507d  (18 bytes)
DATA_506B:
	defb 000h,000h,0f8h,000h,0f8h,008h,000h,008h,008h,008h,008h,000h,008h,0f8h,000h,0f8h	; 506b  ................
	defb 0f8h,0f8h	; 507b

; ======================================================================
; CODIGO 0x507d..0x50ec  (111 bytes)
; ======================================================================


L_507D:
	ld a,(06377h)		;507d
	add a,a			;5080
	ld e,a			;5081
	ld d,000h		;5082
	ld hl,06b11h		;5084
	add hl,de			;5087
	ld d,(hl)			;5088
	inc hl			;5089
	ld e,(hl)			;508a
	ld a,(0697fh)		;508b
	add a,e			;508e
	ld (0697fh),a		;508f
	ld a,(06980h)		;5092
	add a,d			;5095
	ld (06980h),a		;5096
	ret			;5099
L_509A:
	ld de,(0697fh)		;509a
	srl e		;509e
	srl e		;50a0
	srl e		;50a2
	srl d		;50a4
	srl d		;50a6
	srl d		;50a8
	ld (050ech),de		;50aa
	dec d			;50ae
	dec e			;50af
	call L_585D		;50b0
	or a			;50b3
	jr z,L_50BB		;50b4
	ld hl,0fb12h		;50b6
	cp (hl)			;50b9
	ret c			;50ba
L_50BB:
	ld de,(050ech)		;50bb
	dec e			;50bf
	call L_585D		;50c0
	or a			;50c3
	jr z,L_50CB		;50c4
	ld hl,0fb12h		;50c6
	cp (hl)			;50c9
	ret c			;50ca
L_50CB:
	ld de,(050ech)		;50cb
	dec d			;50cf
	call L_585D		;50d0
	or a			;50d3
	jr z,L_50DB		;50d4
	ld hl,0fb12h		;50d6
	cp (hl)			;50d9
	ret c			;50da
L_50DB:
	ld de,(050ech)		;50db
	call L_585D		;50df
	or a			;50e2
	jr z,L_50EA		;50e3
	ld hl,0fb12h		;50e5
	cp (hl)			;50e8
	ret c			;50e9
L_50EA:
	or a			;50ea
	ret			;50eb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x50ec..0x50ee  (2 bytes)
DATA_50EC:
	defb 000h,000h	; 50ec

; ======================================================================
; CODIGO 0x50ee..0x5172  (132 bytes)
; ======================================================================


L_50EE:
	xor a			;50ee
	ld (064e4h),a		;50ef
	ld a,(ix+000h)		;50f2
	and 003h		;50f5
	cp 001h		;50f7
	jp z,L_5102		;50f9
	cp 002h		;50fc
	jp z,L_5150		;50fe
	ret			;5101
L_5102:
	ld a,(ix+01dh)		;5102
	cp 002h		;5105
	jr z,L_5115		;5107
	cp 003h		;5109
	ret z			;510b
	cp 001h		;510c
	jr z,L_514F		;510e
	cp 000h		;5110
	jr z,L_5128		;5112
	ret			;5114
L_5115:
	ld e,(ix+003h)		;5115
	inc e			;5118
	ld d,(ix+004h)		;5119
	inc d			;511c
	call L_585D		;511d
	or a			;5120
	ret z			;5121
	ld hl,0fb12h		;5122
	cp (hl)			;5125
	ret nc			;5126
	ret			;5127
L_5128:
	ld a,(ix+003h)		;5128
	sub 01fh		;512b
	ld e,a			;512d
	ld a,(ix+004h)		;512e
	sub 01fh		;5131
	ld d,a			;5133
	call L_585D		;5134
	or a			;5137
	ret z			;5138
	ld hl,0fb12h		;5139
	cp (hl)			;513c
	ret nc			;513d
	ld hl,0fb13h		;513e
	cp (hl)			;5141
	jr nc,L_5147		;5142
	ex de,hl			;5144
	ld (hl),000h		;5145
L_5147:
	xor a			;5147
	ld (ix+000h),a		;5148
	ld (064d5h),a		;514b
	ret			;514e
L_514F:
	ret			;514f
L_5150:
	ld e,(ix+003h)		;5150
	ld d,(ix+004h)		;5153
	call L_57CB		;5156
	ld a,(de)			;5159
	or a			;515a
	ret z			;515b
	ld hl,0fb12h		;515c
	cp (hl)			;515f
	ret nc			;5160
	push af			;5161
	ld a,(ix+01dh)		;5162
	cp 040h		;5165
	jr nz,L_516F		;5167
	call L_45E1		;5169
	pop af			;516c
	scf			;516d
	ret			;516e
L_516F:
	pop af			;516f
	or a			;5170
	ret			;5171

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5172..0x51b0  (62 bytes)
DATA_5172:
	defb 003h,053h,003h,053h,003h,053h,003h,053h,003h,053h,003h,053h,003h,053h,003h,053h	; 5172  .S.S.S.S.S.S.S.S
	defb 003h,053h,0bbh,052h,007h,053h,007h,053h,007h,053h,031h,053h,007h,053h,007h,053h	; 5182  .S.R.S.S.S1S.S.S
	defb 007h,053h,007h,053h,007h,053h,055h,053h,007h,053h,007h,053h,007h,053h,007h,053h	; 5192  .S.S.SUS.S.S.S.S
	defb 007h,053h,007h,053h,041h,053h,007h,053h,0cah,052h,008h,053h,021h,053h	; 51a2  .S.SAS.S.R.S!S

; ======================================================================
; CODIGO 0x51b0..0x51c5  (21 bytes)
; ======================================================================


L_51B0:
	or a			;51b0
	jr z,L_51BC		;51b1
	ld (0fb1eh),a		;51b3
	call L_5297		;51b6
	call L_5020		;51b9
L_51BC:
	call L_5782		;51bc
	call L_51C3		;51bf
	ret			;51c2
L_51C3:
	jr $+32		;51c3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x51c5..0x51e3  (30 bytes)
DATA_51C5:
	defb 02ah,071h,063h,0edh,05bh,075h,063h,03ah,06ch,063h,04fh,006h,000h,03ah,06bh,063h	; 51c5  *qc.[uc:lcO..:kc
	defb 0c5h,0e5h,0edh,0b0h,0e1h,0edh,04bh,067h,063h,009h,0c1h,03dh,020h,0f2h	; 51d5  ......Kgc..= .

; ======================================================================
; CODIGO 0x51e3..0x5252  (111 bytes)
; ======================================================================


L_51E3:
	ld hl,(06375h)		;51e3
	ld de,(06373h)		;51e6
	ld bc,(0636dh)		;51ea
	ldir		;51ee
	ld ix,06544h		;51f0
	ld a,020h		;51f4
	ld (05252h),a		;51f6
L_51F9:
	ld a,(ix+000h)		;51f9
	and 003h		;51fc
	cp 001h		;51fe
	jr nz,L_5237		;5200
	bit 3,(ix+016h)		;5202
	jr nz,L_5214		;5206
	bit 5,(ix+000h)		;5208
	jr z,L_5214		;520c
	bit 0,(ix+018h)		;520e
	jr z,L_5237		;5212
L_5214:
	di			;5214
	ld a,(ix+004h)		;5215
	sub 020h		;5218
	ld d,a			;521a
	ld a,(ix+003h)		;521b
	sub 020h		;521e
	ld e,a			;5220
	ld l,(ix+007h)		;5221
	ld h,(ix+008h)		;5224
	ei			;5227
	ld a,(ix+000h)		;5228
	and 010h		;522b
	jr nz,L_5234		;522d
	call L_5873		;522f
	jr L_5237		;5232
L_5234:
	call L_58E8		;5234
L_5237:
	ld de,00028h		;5237
	add ix,de		;523a
	ld hl,05252h		;523c
	dec (hl)			;523f
	jr nz,L_51F9		;5240
	ld hl,(06373h)		;5242
	ld de,01800h		;5245
	ld bc,(0636dh)		;5248
	xor a			;524c
	call L_225E		;524d
	ei			;5250
	ret			;5251

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5252..0x5253  (1 bytes)
DATA_5252:
	defb 000h	; 5252

; ======================================================================
; CODIGO 0x5253..0x5264  (17 bytes)
; ======================================================================


L_5253:
	ld hl,05264h		;5253
	add a,a			;5256
	add a,a			;5257
	ld e,a			;5258
	ld d,000h		;5259
	add hl,de			;525b
	ld c,(hl)			;525c
	inc hl			;525d
	ld b,(hl)			;525e
	inc hl			;525f
	ld e,(hl)			;5260
	inc hl			;5261
	ld d,(hl)			;5262
	ret			;5263

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5264..0x5288  (36 bytes)
DATA_5264:
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,001h,000h,0ffh,0ffh,001h,000h,000h,000h	; 5264  ................
	defb 001h,000h,001h,000h,000h,000h,001h,000h,0ffh,0ffh,001h,000h,0ffh,0ffh,000h,000h	; 5274  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 5284

; ======================================================================
; CODIGO 0x5288..0x5301  (121 bytes)
; ======================================================================


L_5288:
	ld hl,(0fb1ah)		;5288
	add hl,bc			;528b
	ld (0fb1ah),hl		;528c
	ld hl,(0fb1ch)		;528f
	add hl,de			;5292
	ld (0fb1ch),hl		;5293
	ret			;5296
L_5297:
	ld a,(06366h)		;5297
	or a			;529a
	call nz,L_52CA		;529b
L_529E:
	ld hl,(06364h)		;529e
	ld a,(hl)			;52a1
	ld de,05172h		;52a2
	call L_2DD4		;52a5
	ld (06377h),a		;52a8
	call L_5253		;52ab
	call L_5288		;52ae
	ld a,(06377h)		;52b1
	call L_536D		;52b4
	call L_30AB		;52b7
	ret			;52ba
	ld hl,(06364h)		;52bb
	inc hl			;52be
	ld e,(hl)			;52bf
	inc hl			;52c0
	ld d,(hl)			;52c1
	ld (06364h),de		;52c2
	pop hl			;52c6
	jp L_5297		;52c7
L_52CA:
	ld a,(06366h)		;52ca
	or a			;52cd
	jr z,L_52EE		;52ce
	dec a			;52d0
	jr z,L_52E0		;52d1
	ld (06366h),a		;52d3
	ld hl,(05301h)		;52d6
	ld (06364h),hl		;52d9
	pop hl			;52dc
	jp L_529E		;52dd
L_52E0:
	ld (06366h),a		;52e0
	ld hl,(05301h)		;52e3
	inc hl			;52e6
	ld (06364h),hl		;52e7
	pop hl			;52ea
	jp L_529E		;52eb
L_52EE:
	ld hl,(06364h)		;52ee
	inc hl			;52f1
	ld a,(hl)			;52f2
	ld (06366h),a		;52f3
	inc hl			;52f6
	ld (06364h),hl		;52f7
	ld (05301h),hl		;52fa
	pop hl			;52fd
	jp L_529E		;52fe

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5301..0x5303  (2 bytes)
DATA_5301:
	defb 000h,000h	; 5301

; ======================================================================
; CODIGO 0x5303..0x5307  (4 bytes)
; ======================================================================


	call L_5365		;5303
	ret			;5306

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5307..0x5341  (58 bytes)
DATA_5307:
	defb 0c9h,02ah,064h,063h,023h,07eh,023h,05eh,023h,056h,023h,04eh,023h,046h,023h,022h	; 5307  .*dc#~#^#V#N#F#"
	defb 064h,063h,0ebh,0cdh,028h,031h,0e1h,0c3h,097h,052h,02ah,064h,063h,023h,07eh,023h	; 5317  dc..(1...R*dc#~#
	defb 022h,064h,063h,0cdh,080h,031h,0e1h,0c3h,097h,052h,02ah,064h,063h,023h,07eh,023h	; 5327  "dc..1...R*dc#~#
	defb 022h,064h,063h,0cdh,003h,01dh,0e1h,0c3h,097h,052h	; 5337  "dc......R

; ======================================================================
; CODIGO 0x5341..0x5355  (20 bytes)
; ======================================================================


	ld hl,(06364h)		;5341
	inc hl			;5344
	push hl			;5345
	ld de,00006h		;5346
	add hl,de			;5349
	ld (06364h),hl		;534a
	pop hl			;534d
	call L_2500		;534e
	pop hl			;5351
	jp L_5297		;5352

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5355..0x5365  (16 bytes)
DATA_5355:
	defb 02ah,064h,063h,023h,07eh,023h,022h,064h,063h,0cdh,0b2h,025h,0e1h,0c3h,097h,052h	; 5355  *dc#~#"dc..%...R

; ======================================================================
; CODIGO 0x5365..0x5377  (18 bytes)
; ======================================================================


L_5365:
	ld hl,(06364h)		;5365
	inc hl			;5368
	ld (06364h),hl		;5369
	ret			;536c
L_536D:
	ld de,05377h		;536d
	call L_2DD4		;5370
	call L_544C		;5373
	ret			;5376

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5377..0x5389  (18 bytes)
DATA_5377:
	defb 089h,053h,0edh,053h,007h,054h,024h,054h,035h,054h,08ah,053h,09eh,053h,0b6h,053h	; 5377  .S.S.T$T5T.S.S.S
	defb 0d0h,053h	; 5387

; ======================================================================
; CODIGO 0x5389..0x53d0  (71 bytes)
; ======================================================================


	ret			;5389
	ld hl,(06375h)		;538a
	ld de,00020h		;538d
	add hl,de			;5390
	ld de,(06375h)		;5391
	ld bc,002a0h		;5395
	ldir		;5398
	call L_5496		;539a
	ret			;539d
	ld hl,(06375h)		;539e
	ld de,00020h		;53a1
	add hl,de			;53a4
	ld de,(06375h)		;53a5
	inc de			;53a9
	ld bc,0029fh		;53aa
	ldir		;53ad
	call L_5496		;53af
	call L_5530		;53b2
	ret			;53b5
	ld hl,(06375h)		;53b6
	ld de,002beh		;53b9
	add hl,de			;53bc
	push hl			;53bd
	ld hl,(06375h)		;53be
	ld de,002bfh		;53c1
	add hl,de			;53c4
	ex de,hl			;53c5
	pop hl			;53c6
	ld bc,002bfh		;53c7
	lddr		;53ca
	call L_5530		;53cc
	ret			;53cf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x53d0..0x53ed  (29 bytes)
DATA_53D0:
	defb 02ah,075h,063h,011h,09eh,002h,019h,0e5h,02ah,075h,063h,011h,0bfh,002h,019h,0ebh	; 53d0  *uc.....*uc.....
	defb 0e1h,001h,09fh,002h,0edh,0b8h,0cdh,0e9h,054h,0cdh,030h,055h,0c9h	; 53e0  ........T.0U.

; ======================================================================
; CODIGO 0x53ed..0x5471  (132 bytes)
; ======================================================================


	ld hl,(06375h)		;53ed
	ld de,0029fh		;53f0
	add hl,de			;53f3
	push hl			;53f4
	ld hl,(06375h)		;53f5
	ld de,002bfh		;53f8
	add hl,de			;53fb
	ex de,hl			;53fc
	pop hl			;53fd
	ld bc,002a0h		;53fe
	lddr		;5401
	call L_54E9		;5403
	ret			;5406
	ld hl,(06375h)		;5407
	ld de,0029fh		;540a
	add hl,de			;540d
	push hl			;540e
	ld hl,(06375h)		;540f
	ld de,002beh		;5412
	add hl,de			;5415
	ex de,hl			;5416
	pop hl			;5417
	ld bc,0029fh		;5418
	lddr		;541b
	call L_54E9		;541d
	call L_5582		;5420
	ret			;5423
	ld hl,(06375h)		;5424
	inc hl			;5427
	ld de,(06375h)		;5428
	ld bc,002bfh		;542c
	ldir		;542f
	call L_5582		;5431
	ret			;5434
	ld hl,(06375h)		;5435
	ld de,00021h		;5438
	add hl,de			;543b
	ld de,(06375h)		;543c
	ld bc,0029fh		;5440
	ldir		;5443
	call L_5496		;5445
	call L_5582		;5448
	ret			;544b
L_544C:
	ld ix,06544h		;544c
	ld a,01bh		;5450
	ld de,00028h		;5452
	ld (05473h),a		;5455
	ld (05471h),de		;5458
L_545C:
	ld a,(ix+000h)		;545c
	and 080h		;545f
	call nz,L_5474		;5461
	ld de,(05471h)		;5464
	add ix,de		;5468
	ld hl,05473h		;546a
	dec (hl)			;546d
	jr nz,L_545C		;546e
	ret			;5470

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5471..0x5474  (3 bytes)
DATA_5471:
	defb 000h,000h,000h	; 5471

; ======================================================================
; CODIGO 0x5474..0x55e5  (369 bytes)
; ======================================================================


L_5474:
	ld a,(ix+000h)		;5474
	and 003h		;5477
	cp 001h		;5479
	jr z,L_5482		;547b
	ld hl,06b11h		;547d
	jr L_5485		;5480
L_5482:
	ld hl,06affh		;5482
L_5485:
	ld a,(06377h)		;5485
	add a,a			;5488
	ld e,a			;5489
	ld d,000h		;548a
	add hl,de			;548c
	ld d,(hl)			;548d
	inc hl			;548e
	ld e,(hl)			;548f
	di			;5490
	call L_407E		;5491
	ei			;5494
	ret			;5495
L_5496:
	exx			;5496
	ld hl,(06375h)		;5497
	ld de,002a0h		;549a
	add hl,de			;549d
	ld b,020h		;549e
	exx			;54a0
	ld bc,(0fb1ah)		;54a1
	ld de,(0fb1ch)		;54a5
	ld hl,(0636bh)		;54a9
	ld h,000h		;54ac
	dec l			;54ae
	add hl,de			;54af
	ex de,hl			;54b0
	ld hl,(0565ch)		;54b1
	call L_5680		;54b4
	ld (055e5h),de		;54b7
	ld (055e7h),bc		;54bb
L_54BF:
	ld hl,(055e5h)		;54bf
	call L_5745		;54c2
	ld bc,(055e7h)		;54c5
	call L_575E		;54c9
	ld bc,(055e7h)		;54cc
	ld a,(0565dh)		;54d0
	sub b			;54d3
	ld b,a			;54d4
L_54D5:
	ld a,(hl)			;54d5
	inc hl			;54d6
	exx			;54d7
	ld (hl),a			;54d8
	inc hl			;54d9
	dec b			;54da
	exx			;54db
	ret z			;54dc
	djnz L_54D5		;54dd
	ld hl,055e6h		;54df
	inc (hl)			;54e2
	xor a			;54e3
	ld (055e8h),a		;54e4
	jr L_54BF		;54e7
L_54E9:
	exx			;54e9
	ld hl,(06375h)		;54ea
	ld b,020h		;54ed
	exx			;54ef
	ld bc,(0fb1ah)		;54f0
	ld de,(0fb1ch)		;54f4
	ld hl,(0565ch)		;54f8
	call L_5680		;54fb
	ld (055e5h),de		;54fe
	ld (055e7h),bc		;5502
L_5506:
	ld hl,(055e5h)		;5506
	call L_5745		;5509
	ld bc,(055e7h)		;550c
	call L_575E		;5510
	ld bc,(055e7h)		;5513
	ld a,(0565dh)		;5517
	sub b			;551a
	ld b,a			;551b
L_551C:
	ld a,(hl)			;551c
	inc hl			;551d
	exx			;551e
	ld (hl),a			;551f
	inc hl			;5520
	dec b			;5521
	exx			;5522
	ret z			;5523
	djnz L_551C		;5524
	ld hl,055e6h		;5526
	inc (hl)			;5529
	xor a			;552a
	ld (055e8h),a		;552b
	jr L_5506		;552e
L_5530:
	exx			;5530
	ld hl,(06375h)		;5531
	ld bc,(0636bh)		;5534
	ld d,000h		;5538
	ld e,b			;553a
	exx			;553b
	ld bc,(0fb1ah)		;553c
	ld de,(0fb1ch)		;5540
	ld hl,(0565ch)		;5544
	call L_5680		;5547
	ld (055e5h),de		;554a
	ld (055e7h),bc		;554e
L_5552:
	ld hl,(055e5h)		;5552
	call L_5745		;5555
	ld bc,(055e7h)		;5558
	call L_575E		;555c
	ld bc,(055e7h)		;555f
	ld a,(0565ch)		;5563
	sub c			;5566
	ld b,a			;5567
L_5568:
	ld a,(hl)			;5568
	ld de,(0565dh)		;5569
	ld d,000h		;556d
	add hl,de			;556f
	exx			;5570
	ld (hl),a			;5571
	add hl,de			;5572
	dec b			;5573
	exx			;5574
	ret z			;5575
	djnz L_5568		;5576
	ld hl,055e5h		;5578
	inc (hl)			;557b
	xor a			;557c
	ld (055e7h),a		;557d
	jr L_5552		;5580
L_5582:
	exx			;5582
	ld hl,(06375h)		;5583
	ld de,(0636ch)		;5586
	ld d,000h		;558a
	dec e			;558c
	add hl,de			;558d
	ld bc,(0636bh)		;558e
	ld d,000h		;5592
	ld e,b			;5594
	exx			;5595
	ld bc,(0fb1ah)		;5596
	ld hl,(0636ch)		;559a
	ld h,000h		;559d
	dec l			;559f
	add hl,bc			;55a0
	ld b,h			;55a1
	ld c,l			;55a2
	ld de,(0fb1ch)		;55a3
	ld hl,(0565ch)		;55a7
	call L_5680		;55aa
	ld (055e5h),de		;55ad
	ld (055e7h),bc		;55b1
L_55B5:
	ld hl,(055e5h)		;55b5
	call L_5745		;55b8
	ld bc,(055e7h)		;55bb
	call L_575E		;55bf
	ld bc,(055e7h)		;55c2
	ld a,(0565ch)		;55c6
	sub c			;55c9
	ld b,a			;55ca
L_55CB:
	ld a,(hl)			;55cb
	ld de,(0565dh)		;55cc
	ld d,000h		;55d0
	add hl,de			;55d2
	exx			;55d3
	ld (hl),a			;55d4
	add hl,de			;55d5
	dec b			;55d6
	exx			;55d7
	ret z			;55d8
	djnz L_55CB		;55d9
	ld hl,055e5h		;55db
	inc (hl)			;55de
	xor a			;55df
	ld (055e7h),a		;55e0
	jr L_55B5		;55e3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x55e5..0x55e9  (4 bytes)
DATA_55E5:
	defb 000h,000h,000h,000h	; 55e5

; ======================================================================
; CODIGO 0x55e9..0x5656  (109 bytes)
; ======================================================================


L_55E9:
	call L_55FE		;55e9
	ld hl,(0565ch)		;55ec
	ex de,hl			;55ef
	call L_2D3C		;55f0
	ld (0565ah),hl		;55f3
	xor a			;55f6
	ld (06366h),a		;55f7
	call L_56A4		;55fa
	ret			;55fd
L_55FE:
	ld hl,07000h		;55fe
	ld e,(hl)			;5601
	inc hl			;5602
	ld d,(hl)			;5603
	ex de,hl			;5604
	ld e,(hl)			;5605
	inc hl			;5606
	ld d,(hl)			;5607
	inc hl			;5608
	ld (05656h),de		;5609
	ld e,(hl)			;560d
	inc hl			;560e
	ld d,(hl)			;560f
	inc hl			;5610
	ld (06542h),de		;5611
	ld e,(hl)			;5615
	inc hl			;5616
	ld d,(hl)			;5617
	inc hl			;5618
	ld (06364h),de		;5619
	ld e,(hl)			;561d
	inc hl			;561e
	ld d,(hl)			;561f
	inc hl			;5620
	ld (05660h),de		;5621
	ld e,(hl)			;5625
	inc hl			;5626
	ld d,(hl)			;5627
	inc hl			;5628
	ld (05658h),de		;5629
	ld e,(hl)			;562d
	inc hl			;562e
	ld d,(hl)			;562f
	inc hl			;5630
	ld (05662h),de		;5631
	ld c,(hl)			;5635
	inc hl			;5636
	ld b,(hl)			;5637
	inc hl			;5638
	ld (0565eh),bc		;5639
	ld c,(hl)			;563d
	inc hl			;563e
	ld b,(hl)			;563f
	inc hl			;5640
	ld (0565ch),bc		;5641
	call L_566B		;5645
	ld (0fb1ah),bc		;5648
	ld (0fb1ch),de		;564c
	ld a,001h		;5650
	ld (064e7h),a		;5652
	ret			;5655

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5656..0x566b  (21 bytes)
DATA_5656:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5656  ................
	defb 000h,000h,000h,000h,000h	; 5666

; ======================================================================
; CODIGO 0x566b..0x579b  (304 bytes)
; ======================================================================


L_566B:
	push bc			;566b
	push de			;566c
	ld e,b			;566d
	call L_2D3C		;566e
	ld (0c05fh),hl		;5671
	pop de			;5674
	pop bc			;5675
	ld d,c			;5676
	call L_2D3C		;5677
	ex de,hl			;567a
	ld bc,(0c05fh)		;567b
	ret			;567f
L_5680:
	push de			;5680
	push hl			;5681
	ld d,b			;5682
	ld e,c			;5683
	ld b,000h		;5684
	ld c,h			;5686
	call L_2D89		;5687
	ld a,e			;568a
	ld (0c05fh),a		;568b
	ld a,l			;568e
	ld (0c061h),a		;568f
	pop hl			;5692
	pop de			;5693
	ld b,000h		;5694
	ld c,l			;5696
	call L_2D89		;5697
	ld c,l			;569a
	ld a,(0c05fh)		;569b
	ld d,a			;569e
	ld a,(0c061h)		;569f
	ld b,a			;56a2
	ret			;56a3
L_56A4:
	ld hl,00000h		;56a4
	ld (05664h),hl		;56a7
	exx			;56aa
	ld de,00000h		;56ab
	exx			;56ae
	ld hl,(05662h)		;56af
	ld (05666h),hl		;56b2
	ld hl,(0636bh)		;56b5
	dec h			;56b8
	dec l			;56b9
	ld (05668h),hl		;56ba
	xor a			;56bd
	ld (0566ah),a		;56be
L_56C1:
	ld hl,(05666h)		;56c1
	call L_5745		;56c4
	ld bc,00000h		;56c7
	call L_575E		;56ca
	ld bc,(0565ch)		;56cd
L_56D1:
	exx			;56d1
	push de			;56d2
	exx			;56d3
	pop de			;56d4
	call L_580B		;56d5
L_56D8:
	ldi		;56d8
	inc bc			;56da
	exx			;56db
	ld hl,(05668h)		;56dc
	or a			;56df
	sbc hl,de		;56e0
	ret z			;56e2
	inc d			;56e3
	ld a,(0636ch)		;56e4
	cp d			;56e7
	exx			;56e8
	jr nz,L_56F2		;56e9
	ld a,001h		;56eb
	ld (0566ah),a		;56ed
	jr L_56F5		;56f0
L_56F2:
	dec b			;56f2
	jr nz,L_56D8		;56f3
L_56F5:
	exx			;56f5
	ld a,(05665h)		;56f6
	ld d,a			;56f9
	inc e			;56fa
	ld a,(0636bh)		;56fb
	cp e			;56fe
	exx			;56ff
	jr z,L_5709		;5700
	ld a,(0565dh)		;5702
	ld b,a			;5705
	dec c			;5706
	jr nz,L_56D1		;5707
L_5709:
	ld a,(0566ah)		;5709
	or a			;570c
	jr z,L_5730		;570d
	ld a,(05663h)		;570f
	ld (05667h),a		;5712
	ld hl,05666h		;5715
	inc (hl)			;5718
	ld hl,05664h		;5719
	ld a,(0565ch)		;571c
	add a,(hl)			;571f
	ld (hl),a			;5720
	inc hl			;5721
	ld (hl),000h		;5722
	exx			;5724
	ld de,(05664h)		;5725
	exx			;5729
	xor a			;572a
	ld (0566ah),a		;572b
	jr L_56C1		;572e
L_5730:
	ld hl,05667h		;5730
	inc (hl)			;5733
	ld hl,05665h		;5734
	ld a,(0565dh)		;5737
	add a,(hl)			;573a
	ld (hl),a			;573b
	exx			;573c
	ld de,(05664h)		;573d
	exx			;5741
	jp L_56C1		;5742
L_5745:
	push hl			;5745
	ld e,l			;5746
	ld d,000h		;5747
	ld bc,(0565fh)		;5749
	ld b,000h		;574d
	call L_2D68		;574f
	pop de			;5752
	ld e,d			;5753
	ld d,000h		;5754
	add hl,de			;5756
	ld de,(05660h)		;5757
	add hl,de			;575b
	ld a,(hl)			;575c
	ret			;575d
L_575E:
	push bc			;575e
	ld e,a			;575f
	ld d,000h		;5760
	ld bc,(0565ah)		;5762
	call L_2D68		;5766
	ld de,(05658h)		;5769
	add hl,de			;576d
	pop bc			;576e
	ld e,b			;576f
	ld d,000h		;5770
	add hl,de			;5772
	push hl			;5773
	ld de,(0565dh)		;5774
	ld d,000h		;5778
	ld b,000h		;577a
	call L_2D68		;577c
	pop de			;577f
	add hl,de			;5780
	ret			;5781
L_5782:
	ld bc,(0fb1ch)		;5782
	ld de,(06367h)		;5786
	call L_2D68		;578a
	ld de,(0fb1ah)		;578d
	add hl,de			;5791
	ld de,(0636fh)		;5792
	add hl,de			;5796
	ld (06371h),hl		;5797
	ret			;579a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x579b..0x57cb  (48 bytes)
DATA_579B:
	defb 03eh,0f8h,0a3h,06fh,026h,000h,029h,029h,0cbh,03ah,0cbh,03ah,0cbh,03ah,05ah,016h	; 579b  >..o&.)).:.:.:Z.
	defb 000h,019h,011h,000h,018h,019h,0ebh,0c9h,03eh,0f8h,0a3h,06fh,026h,000h,029h,029h	; 57ab  ........>..o&.))
	defb 0cbh,03ah,0cbh,03ah,0cbh,03ah,05ah,016h,000h,019h,011h,000h,0a0h,019h,0ebh,0c9h	; 57bb  .:.:.:Z.........

; ======================================================================
; CODIGO 0x57cb..0x581f  (84 bytes)
; ======================================================================


L_57CB:
	ld a,0f8h		;57cb
	and e			;57cd
	ld l,a			;57ce
	ld h,000h		;57cf
	add hl,hl			;57d1
	add hl,hl			;57d2
	srl d		;57d3
	srl d		;57d5
	srl d		;57d7
	ld e,d			;57d9
	ld d,000h		;57da
	add hl,de			;57dc
	ld de,0a400h		;57dd
	add hl,de			;57e0
	ex de,hl			;57e1
	ret			;57e2
L_57E3:
	push hl			;57e3
	ld a,d			;57e4
	ld l,e			;57e5
	ld h,000h		;57e6
	add hl,hl			;57e8
	ld de,06378h		;57e9
	add hl,de			;57ec
	ld e,(hl)			;57ed
	inc hl			;57ee
	ld d,(hl)			;57ef
	ld l,a			;57f0
	ld h,000h		;57f1
	add hl,de			;57f3
	ex de,hl			;57f4
	pop hl			;57f5
	ret			;57f6
L_57F7:
	push hl			;57f7
	ld a,d			;57f8
	ld l,e			;57f9
	ld h,000h		;57fa
	add hl,hl			;57fc
	ld de,063a8h		;57fd
	add hl,de			;5800
	ld e,(hl)			;5801
	inc hl			;5802
	ld d,(hl)			;5803
	ld l,a			;5804
	ld h,000h		;5805
	add hl,de			;5807
	ex de,hl			;5808
	pop hl			;5809
	ret			;580a
L_580B:
	push hl			;580b
	ld a,d			;580c
	ld l,e			;580d
	ld h,000h		;580e
	add hl,hl			;5810
	ld de,063d8h		;5811
	add hl,de			;5814
	ld e,(hl)			;5815
	inc hl			;5816
	ld d,(hl)			;5817
	ld l,a			;5818
	ld h,000h		;5819
	add hl,de			;581b
	ex de,hl			;581c
	pop hl			;581d
	ret			;581e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x581f..0x585d  (62 bytes)
DATA_581F:
	defb 0cdh,00bh,058h,0edh,053h,0cfh,064h,056h,023h,05eh,023h,0edh,053h,0d1h,064h,022h	; 581f  ..X.S.dV#^#.S.d"
	defb 0cdh,064h,02ah,0cdh,064h,0edh,05bh,0cfh,064h,006h,000h,03ah,0d2h,064h,04fh,0edh	; 582f  .d*.d.[.d..:.dO.
	defb 0b0h,022h,0cdh,064h,021h,0d1h,064h,035h,0c8h,0edh,05bh,0cfh,064h,03ah,06ch,063h	; 583f  .".d!.d5..[.d:lc
	defb 026h,000h,06fh,019h,022h,0cfh,064h,018h,0d9h,0cdh,0f7h,057h,01ah,0c9h	; 584f  &.o.".d....W..

; ======================================================================
; CODIGO 0x585d..0x5872  (21 bytes)
; ======================================================================


L_585D:
	ld a,d			;585d
	cp 020h		;585e
	jr nc,L_586C		;5860
	ld a,e			;5862
	cp 016h		;5863
	jr nc,L_586C		;5865
	call L_580B		;5867
	ld a,(de)			;586a
	ret			;586b
L_586C:
	ld de,05872h		;586c
	ld a,001h		;586f
	ret			;5871

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5872..0x5873  (1 bytes)
DATA_5872:
	defb 001h	; 5872

; ======================================================================
; CODIGO 0x5873..0x5966  (243 bytes)
; ======================================================================


L_5873:
	ld c,(hl)			;5873
	inc hl			;5874
	ld b,(hl)			;5875
	inc hl			;5876
	ld (064d1h),bc		;5877
	ld a,(hl)			;587b
	inc hl			;587c
	add a,e			;587d
	ld (05966h),a		;587e
	ld a,(hl)			;5881
	inc hl			;5882
	add a,d			;5883
	ld (05967h),a		;5884
	inc hl			;5887
	ld (064cdh),hl		;5888
	ex af,af'			;588b
	xor a			;588c
	ex af,af'			;588d
	exx			;588e
	ld hl,(05966h)		;588f
	exx			;5892
L_5893:
	ld hl,(064cdh)		;5893
	ld bc,(064d1h)		;5896
	ld a,(0596bh)		;589a
	ld c,a			;589d
	exx			;589e
	ld a,l			;589f
	exx			;58a0
	cp 018h		;58a1
	jr c,L_58AB		;58a3
	ld c,b			;58a5
	ld b,000h		;58a6
	add hl,bc			;58a8
	jr L_58D4		;58a9
L_58AB:
	exx			;58ab
	ld a,h			;58ac
	exx			;58ad
	cp 020h		;58ae
	jr nc,L_58CD		;58b0
	ex af,af'			;58b2
	or a			;58b3
	jr nz,L_58C3		;58b4
	ex af,af'			;58b6
	exx			;58b7
	ld d,h			;58b8
	ld e,l			;58b9
	call L_57F7		;58ba
	push de			;58bd
	exx			;58be
	pop de			;58bf
	ex af,af'			;58c0
	ld a,001h		;58c1
L_58C3:
	ex af,af'			;58c3
	ld a,(hl)			;58c4
	or a			;58c5
	jr z,L_58CD		;58c6
	ld i,a		;58c8   ; Pasa el patron por el registro I (ld i,a ; ld a,i): el objeto de fondo se pinta solo donde no es 0
	ld a,i		;58ca
	ld (de),a			;58cc
L_58CD:
	inc de			;58cd
	inc hl			;58ce
	exx			;58cf
	inc h			;58d0
	exx			;58d1
	djnz L_58AB		;58d2
L_58D4:
	ex af,af'			;58d4
	xor a			;58d5
	ex af,af'			;58d6
	ld (064cdh),hl		;58d7
	ld hl,064d1h		;58da
	dec (hl)			;58dd
	ret z			;58de
	exx			;58df
	ld a,(05967h)		;58e0
	ld h,a			;58e3
	inc l			;58e4
	exx			;58e5
	jr L_5893		;58e6
L_58E8:
	ld c,(hl)			;58e8
	inc hl			;58e9
	ld b,(hl)			;58ea
	inc hl			;58eb
	ld (064d1h),bc		;58ec
	ld a,(hl)			;58f0
	inc hl			;58f1
	add a,d			;58f2
	ld (05967h),a		;58f3
	ld a,(hl)			;58f6
	inc hl			;58f7
	add a,e			;58f8
	ld (05966h),a		;58f9
	inc hl			;58fc
	ld (064cdh),hl		;58fd
	ex af,af'			;5900
	xor a			;5901
	ex af,af'			;5902
	exx			;5903
	ld hl,(05966h)		;5904
	exx			;5907
L_5908:
	ld hl,(064cdh)		;5908
	ld bc,(064d1h)		;590b
	ld a,(0fb11h)		;590f
	ld c,a			;5912
	exx			;5913
	inc l			;5914
	ld a,l			;5915
	exx			;5916
	cp 018h		;5917
	jr c,L_5921		;5919
	ld c,b			;591b
	ld b,000h		;591c
	add hl,bc			;591e
	jr L_5953		;591f
L_5921:
	exx			;5921
	inc h			;5922
	ld a,h			;5923
	exx			;5924
	cp 020h		;5925
	jr nc,L_594F		;5927
	ex af,af'			;5929
	or a			;592a
	jr nz,L_593A		;592b
	ex af,af'			;592d
	exx			;592e
	ld d,h			;592f
	ld e,l			;5930
	call L_57F7		;5931
	push de			;5934
	exx			;5935
	pop de			;5936
	ex af,af'			;5937
	ld a,001h		;5938
L_593A:
	ex af,af'			;593a
	ld a,(hl)			;593b
	or a			;593c
	jr z,L_594F		;593d
	ld i,a		;593f
	set 2,d		;5941
	ld a,(de)			;5943
	res 2,d		;5944
	or a			;5946
	jr z,L_594C		;5947
	cp c			;5949
	jr c,L_594F		;594a
L_594C:
	ld a,i		;594c
	ld (de),a			;594e
L_594F:
	inc de			;594f
	inc hl			;5950
	djnz L_5921		;5951
L_5953:
	ex af,af'			;5953
	xor a			;5954
	ex af,af'			;5955
	ld (064cdh),hl		;5956
	ld hl,064d1h		;5959
	dec (hl)			;595c
	ret z			;595d
	exx			;595e
	ld a,(05967h)		;595f
	ld h,a			;5962
	exx			;5963
	jr L_5908		;5964

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5966..0x596c  (6 bytes)
DATA_5966:
	defb 000h,000h,000h,000h,000h,000h	; 5966

; ======================================================================
; CODIGO 0x596c..0x59af  (67 bytes)
; ======================================================================


L_596C:
	ld a,(06362h)		;596c
	dec a			;596f
	ld e,a			;5970
	ld d,000h		;5971
	ld hl,059afh		;5973
	add hl,de			;5976
	ld a,(hl)			;5977
	ld (0fb11h),a		;5978
	ld hl,059b4h		;597b
	add hl,de			;597e
	ld a,(hl)			;597f
	ld (0fb12h),a		;5980
	ld hl,059b9h		;5983
	add hl,de			;5986
	ld a,(hl)			;5987
	ld (0fb13h),a		;5988
	ld b,018h		;598b
	ld de,01800h		;598d
	ld hl,06378h		;5990
	call L_59DA		;5993
	ld b,018h		;5996
	ld de,(06373h)		;5998
	ld hl,063a8h		;599c
	call L_59DA		;599f
	ld b,018h		;59a2
	ld de,(06375h)		;59a4
	ld hl,063d8h		;59a8
	call L_59DA		;59ab
	ret			;59ae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x59af..0x59be  (15 bytes)
DATA_59AF:
	defb 0e9h,0ech,0ech,0f6h,0f7h,0e9h,0ech,0ech,0f6h,0f7h,000h,000h,000h,000h,000h	; 59af  ...............

; ======================================================================
; CODIGO 0x59be..0x59fd  (63 bytes)
; ======================================================================


L_59BE:
	ld hl,(06373h)		;59be
	ld (hl),000h		;59c1
	ld bc,00300h		;59c3
	ld d,h			;59c6
	ld e,l			;59c7
	inc de			;59c8
	ldir		;59c9
	ld hl,(06373h)		;59cb
	ld de,01800h		;59ce
	ld bc,00300h		;59d1
	xor a			;59d4
	call L_225E		;59d5
	ei			;59d8
	ret			;59d9
L_59DA:
	ld (0c069h),de		;59da
	ld (0c05fh),hl		;59de
	ld hl,00000h		;59e1
L_59E4:
	push hl			;59e4
	ld de,(0c069h)		;59e5
	add hl,de			;59e9
	ex de,hl			;59ea
	ld hl,(0c05fh)		;59eb
	ld (hl),e			;59ee
	inc hl			;59ef
	ld (hl),d			;59f0
	inc hl			;59f1
	ld (0c05fh),hl		;59f2
	pop hl			;59f5
	ld de,00020h		;59f6
	add hl,de			;59f9
	djnz L_59E4		;59fa
	ret			;59fc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x59fd..0x5cd6  (729 bytes)
DATA_59FD:
	defb 002h,028h,000h,032h,050h,050h,050h,06ah,05bh,005h,000h,000h,000h,005h,001h,000h	; 59fd  .(.2PPPj[.......
	defb 081h,062h,05ch,000h,000h,000h,000h,03dh,05bh,005h,000h,000h,000h,000h,000h,000h	; 5a0d  .b\....=[.......
	defb 001h,028h,000h,004h,006h,000h,000h,04dh,05ah,001h,000h,000h,000h,001h,001h,000h	; 5a1d  .(.....MZ.......
	defb 011h,028h,000h,004h,006h,000h,000h,0eeh,064h,001h,000h,000h,000h,001h,001h,000h	; 5a2d  .(......d.......
	defb 002h,0c0h,05dh,008h,00ch,000h,000h,09ah,05bh,000h,000h,000h,000h,001h,001h,000h	; 5a3d  ..].....[.......
	defb 001h,001h,000h,000h,000h,005h,001h,001h,000h,000h,000h,006h,001h,001h,000h,000h	; 5a4d  ................
	defb 000h,007h,001h,001h,000h,000h,000h,008h,001h,001h,000h,000h,000h,007h,002h,001h	; 5a5d  ................
	defb 000h,000h,002h,007h,007h,003h,001h,000h,000h,060h,007h,007h,007h,004h,001h,000h	; 5a6d  .........`......
	defb 000h,061h,007h,007h,007h,007h,005h,001h,000h,000h,062h,007h,007h,007h,007h,007h	; 5a7d  .a........b.....
	defb 006h,001h,000h,000h,063h,007h,007h,007h,007h,007h,007h,007h,001h,000h,000h,064h	; 5a8d  ....c..........d
	defb 007h,007h,007h,007h,007h,007h,007h,008h,001h,000h,000h,065h,007h,007h,007h,007h	; 5a9d  ...........e....
	defb 007h,007h,007h,007h,009h,001h,000h,000h,066h,007h,007h,007h,007h,007h,007h,007h	; 5aad  ........f.......
	defb 007h,007h,00ah,001h,000h,000h,067h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5abd  ......g.........
	defb 007h,00bh,001h,000h,000h,068h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5acd  .....h..........
	defb 007h,00ch,001h,000h,000h,069h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5add  .....i..........
	defb 007h,007h,00dh,001h,000h,000h,06ah,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5aed  ......j.........
	defb 007h,007h,007h,007h,00eh,001h,000h,000h,06bh,007h,007h,007h,007h,007h,007h,007h	; 5afd  ........k.......
	defb 007h,007h,007h,007h,007h,007h,007h,00fh,001h,000h,000h,06ch,007h,007h,007h,007h	; 5b0d  ...........l....
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,010h,001h,000h,000h,06dh	; 5b1d  ...............m
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 5b2d  ................
	defb 002h,002h,0ffh,0ffh,00eh,009h,00ah,00bh,00ch,002h,002h,0ffh,0ffh,00eh,024h,025h	; 5b3d  ..............$%
	defb 026h,027h,002h,002h,0ffh,0ffh,00eh,01ah,01bh,01ch,01dh,002h,002h,0ffh,0ffh,001h	; 5b4d  &'..............
	defb 02eh,02fh,030h,031h,002h,002h,0ffh,0ffh,00eh,02ah,02bh,02ch,02dh,000h,000h,000h	; 5b5d  ./01.....*+,-...
	defb 000h,00fh,002h,0f8h,0f8h,000h,0f8h,0f8h,004h,000h,000h,000h,000h,001h,002h,0f8h	; 5b6d  ................
	defb 0f8h,02ch,0f8h,0f8h,030h,000h,000h,000h,000h,001h,002h,0f8h,0f8h,034h,0f8h,0f8h	; 5b7d  .,..0........4..
	defb 034h,000h,000h,000h,000h,001h,002h,0f8h,0f8h,038h,0f8h,0f8h,038h,000h,000h,000h	; 5b8d  4........8..8...
	defb 000h,001h,001h,0f8h,0f8h,018h,000h,000h,000h,000h,001h,001h,0f8h,0f8h,01ch,04dh	; 5b9d  ...............M
	defb 05ah,053h,05ah,059h,05ah,000h,05dh,00bh,05dh,016h,05dh,021h,05dh,02ch,05dh,037h	; 5bad  ZSZYZ.].].]!],]7
	defb 05dh,042h,05dh,04dh,05dh,0fch,05fh,05ch,060h,0bch,060h,01ch,061h,0fch,05fh,02ch	; 5bbd  ]B]M]._\`.`.a._,
	defb 060h,05ch,060h,08ch,060h,0bch,060h,0ech,060h,01ch,061h,04ch,061h,0fch,05fh,014h	; 5bcd  `\`.`.`.`.aLa._.
	defb 060h,02ch,060h,044h,060h,05ch,060h,074h,060h,08ch,060h,0a4h,060h,0bch,060h,0d4h	; 5bdd  `,`D`\`t`.`.`.`.
	defb 060h,0ech,060h,004h,061h,01ch,061h,034h,061h,04ch,061h,064h,061h,01ch,061h,028h	; 5bed  `.`.a.a4aLada.a(
	defb 061h,034h,061h,040h,061h,04ch,061h,058h,061h,064h,061h,070h,061h,0fch,05fh,008h	; 5bfd  a4a@aLaXadapa._.
	defb 060h,014h,060h,020h,060h,02ch,060h,038h,060h,044h,060h,050h,060h,05ch,060h,068h	; 5c0d  `.` `,`8`D`P`\`h
	defb 060h,074h,060h,080h,060h,08ch,060h,098h,060h,0a4h,060h,0b0h,060h,0bch,060h,0c8h	; 5c1d  `t`.`.`.`.`.`.`.
	defb 060h,0d4h,060h,0e0h,060h,0ech,060h,0f8h,060h,004h,061h,010h,061h,0d9h,05dh,0d9h	; 5c2d  `.`.`.`.`.a.a.].
	defb 05dh,0c1h,05dh,0c1h,05dh,0e6h,05dh,0e6h,05dh,0cch,05dh,0cch,05dh,0e2h,05dh,0c8h	; 5c3d  ].].].].].].].].
	defb 05dh,0edh,05dh,0d5h,05dh,0f1h,05dh,0f1h,05dh,071h,05eh,071h,05eh,031h,05eh,031h	; 5c4d  ].].].].]q^q^1^1
	defb 05eh,0d4h,05eh,0d4h,05eh,027h,0ffh,007h,03dh,05bh,026h,0ffh,01dh,020h,01ch,03ch	; 5c5d  ^.^.^'..=[&.. .<
	defb 000h,027h,0ffh,007h,046h,05bh,026h,0ffh,01dh,021h,01ch,03ch,000h,027h,0ffh,007h	; 5c6d  .'..F[&..!.<.'..
	defb 04fh,05bh,026h,0ffh,01dh,022h,01ch,03ch,000h,009h,062h,05ch,000h,009h,089h,05ch	; 5c7d  O[&..".<..b\...\
	defb 047h,0ffh,000h,005h,03eh,01eh,01fh,000h,000h,040h,093h,05ch,03eh,014h,046h,0ffh	; 5c8d  G...>....@.\>.F.
	defb 000h,005h,01fh,000h,000h,040h,09fh,05ch,009h,08dh,05ch,015h,01bh,025h,0d6h,05ch	; 5c9d  .....@.\..\..%.\
	defb 020h,076h,05bh,01ch,01eh,01fh,000h,000h,020h,082h,05bh,01ch,01eh,01fh,000h,000h	; 5cad   v[..... .[.....
	defb 020h,08eh,05bh,01ch,01eh,01fh,000h,000h,028h,016h,003h,03dh,018h,0fbh,001h,026h	; 5cbd   .[.....(..=...&
	defb 0ffh,01ah,002h,01fh,000h,000h,009h,0f5h,05ch	; 5ccd  ........\

; ======================================================================
; CODIGO 0x5cd6..0x5cf5  (31 bytes)
; ======================================================================


	ld hl,05d58h		;5cd6
	ld (06a45h),hl		;5cd9
	ld (06a6dh),hl		;5cdc
	ld a,002h		;5cdf
	ld (06a5eh),a		;5ce1
	ld (06a86h),a		;5ce4
	xor a			;5ce7
	ld (06a59h),a		;5ce8
	ld (06a81h),a		;5ceb
	ld (06a54h),a		;5cee
	ld (06a7ch),a		;5cf1
	ret			;5cf4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5cf5..0x6b95  (3744 bytes)
DATA_5CF5:
	defb 01bh,001h,009h,0f5h,05ch,01ch,020h,003h,009h,0fah,05ch,020h,05fh,05ah,001h,020h	; 5cf5  ....\. ...\ _Z.
	defb 059h,05ah,000h,009h,000h,05dh,020h,053h,05ah,002h,020h,059h,05ah,000h,009h,00bh	; 5d05  YZ...] SZ. YZ...
	defb 05dh,020h,04dh,05ah,003h,020h,059h,05ah,000h,009h,016h,05dh,020h,04dh,05ah,004h	; 5d15  ] MZ. YZ...] MZ.
	defb 020h,05fh,05ah,000h,009h,021h,05dh,020h,059h,05ah,005h,020h,05fh,05ah,000h,009h	; 5d25   _Z..!] YZ. _Z..
	defb 02ch,05dh,020h,059h,05ah,006h,020h,053h,05ah,000h,009h,037h,05dh,020h,059h,05ah	; 5d35  ,] YZ. SZ..7] YZ
	defb 007h,020h,04dh,05ah,000h,009h,042h,05dh,020h,05fh,05ah,008h,020h,04dh,05ah,000h	; 5d45  . MZ..B] _Z. MZ.
	defb 009h,04dh,05dh,045h,01eh,020h,09ah,05bh,03eh,008h,025h,0f1h,043h,025h,0f1h,043h	; 5d55  .M]E. .[>.%.C%.C
	defb 01fh,000h,000h,040h,05fh,05dh,020h,0a3h,05bh,03eh,008h,025h,0f1h,043h,025h,0f1h	; 5d65  ...@_] .[>.%.C%.
	defb 043h,01fh,000h,000h,040h,070h,05dh,032h,0e2h,064h,001h,085h,05dh,009h,05ah,05dh	; 5d75  C...@p]2.d..].Z]
	defb 02bh,0e3h,064h,03dh,0e2h,064h,000h,01eh,020h,09ah,05bh,03eh,008h,025h,0deh,043h	; 5d85  +.d=.d.. .[>.%.C
	defb 025h,0deh,043h,01fh,000h,000h,040h,092h,05dh,020h,0a3h,05bh,03eh,008h,025h,0deh	; 5d95  %.C...@.] .[>.%.
	defb 043h,025h,0deh,043h,01fh,000h,000h,040h,0a3h,05dh,032h,0e1h,064h,001h,0b8h,05dh	; 5da5  C%.C...@.]2.d..]
	defb 009h,08dh,05dh,02bh,0e3h,064h,03dh,0e1h,064h,000h,01eh,01eh,025h,0cch,035h,000h	; 5db5  ..]+.d=.d...%.5.
	defb 009h,0c1h,05dh,003h,009h,0c8h,05dh,025h,0cch,035h,01fh,000h,0feh,009h,0cch,05dh	; 5dc5  ..]...]%.5.....]
	defb 007h,009h,0d5h,05dh,025h,0cch,035h,01fh,0feh,000h,009h,0d9h,05dh,001h,009h,0e2h	; 5dd5  ...]%.5.....]...
	defb 05dh,025h,02fh,036h,000h,009h,0e6h,05dh,005h,009h,0edh,05dh,025h,0cch,035h,008h	; 5de5  ]%/6...]...]%.5.
	defb 025h,0cch,035h,008h,025h,0cch,035h,008h,025h,0cch,035h,008h,025h,0cch,035h,008h	; 5df5  %.5.%.5.%.5.%.5.
	defb 025h,0cch,035h,008h,025h,0cch,035h,008h,025h,0cch,035h,008h,025h,0cch,035h,008h	; 5e05  %.5.%.5.%.5.%.5.
	defb 025h,0cch,035h,008h,025h,0cch,035h,008h,025h,0cch,035h,008h,025h,0cch,035h,008h	; 5e15  %.5.%.5.%.5.%.5.
	defb 025h,0cch,035h,008h,025h,0cch,035h,008h,001h,009h,02dh,05eh,025h,0cch,035h,006h	; 5e25  %.5.%.5...-^%.5.
	defb 025h,0cch,035h,006h,025h,0cch,035h,006h,025h,0cch,035h,006h,025h,0cch,035h,006h	; 5e35  %.5.%.5.%.5.%.5.
	defb 025h,0cch,035h,006h,025h,0cch,035h,006h,025h,0cch,035h,006h,025h,0cch,035h,006h	; 5e45  %.5.%.5.%.5.%.5.
	defb 025h,0cch,035h,006h,025h,0cch,035h,006h,025h,0cch,035h,006h,025h,0cch,035h,006h	; 5e55  %.5.%.5.%.5.%.5.
	defb 025h,0cch,035h,006h,025h,0cch,035h,006h,006h,009h,06dh,05eh,027h,0ffh,007h,065h	; 5e65  %.5.%.5...m^'..e
	defb 05ah,003h,027h,0ffh,007h,06bh,05ah,002h,027h,0ffh,007h,072h,05ah,003h,027h,0ffh	; 5e75  Z.'..kZ.'..rZ.'.
	defb 007h,07ah,05ah,002h,027h,0ffh,007h,083h,05ah,003h,027h,0ffh,007h,08dh,05ah,002h	; 5e85  .zZ.'...Z.'...Z.
	defb 027h,0ffh,007h,098h,05ah,003h,027h,0ffh,007h,0a4h,05ah,002h,027h,0ffh,007h,0b1h	; 5e95  '...Z.'...Z.'...
	defb 05ah,003h,027h,0ffh,007h,0bfh,05ah,002h,027h,0ffh,007h,0ceh,05ah,003h,027h,0ffh	; 5ea5  Z.'...Z.'...Z.'.
	defb 007h,0deh,05ah,002h,027h,0ffh,007h,0efh,05ah,003h,027h,0ffh,007h,001h,05bh,002h	; 5eb5  ..Z.'...Z.'...[.
	defb 027h,0ffh,007h,014h,05bh,003h,027h,0ffh,007h,028h,05bh,003h,009h,0d0h,05eh,027h	; 5ec5  '...[.'..([...^'
	defb 0ffh,007h,065h,05ah,027h,0ffh,007h,06bh,05ah,008h,027h,0ffh,007h,072h,05ah,007h	; 5ed5  ..eZ'..kZ.'..rZ.
	defb 027h,0ffh,007h,07ah,05ah,008h,027h,0ffh,007h,083h,05ah,007h,027h,0ffh,007h,08dh	; 5ee5  '..zZ.'...Z.'...
	defb 05ah,008h,027h,0ffh,007h,098h,05ah,007h,027h,0ffh,007h,0a4h,05ah,008h,027h,0ffh	; 5ef5  Z.'...Z.'...Z.'.
	defb 007h,0b1h,05ah,007h,027h,0ffh,007h,0bfh,05ah,008h,027h,0ffh,007h,0ceh,05ah,007h	; 5f05  ..Z.'...Z.'...Z.
	defb 027h,0ffh,007h,0deh,05ah,008h,027h,0ffh,007h,0efh,05ah,007h,027h,0ffh,007h,001h	; 5f15  '...Z.'...Z.'...
	defb 05bh,008h,027h,0ffh,007h,014h,05bh,007h,027h,0ffh,007h,028h,05bh,007h,009h,032h	; 5f25  [.'...[.'..([..2
	defb 05fh,080h,061h,07ch,061h,084h,061h,07ch,061h,088h,061h,07ch,061h,08ch,061h,07ch	; 5f35  _.a|a.a|a.a|a.a|
	defb 061h,090h,061h,07ch,061h,094h,061h,07ch,061h,098h,061h,07ch,061h,09ch,061h,07ch	; 5f45  a.a|a.a|a.a|a.a|
	defb 061h,01ch,061h,028h,061h,034h,061h,040h,061h,04ch,061h,058h,061h,064h,061h,070h	; 5f55  a.a(a4a@aLaXadap
	defb 061h,0fch,05fh,008h,060h,014h,060h,020h,060h,02ch,060h,038h,060h,044h,060h,050h	; 5f65  a._.`.` `,`8`D`P
	defb 060h,05ch,060h,068h,060h,074h,060h,080h,060h,08ch,060h,098h,060h,0a4h,060h,0b0h	; 5f75  `\`h`t`.`.`.`.`.
	defb 060h,0bch,060h,0c8h,060h,0d4h,060h,0e0h,060h,0ech,060h,0f8h,060h,004h,061h,010h	; 5f85  `.`.`.`.`.`.`.a.
	defb 061h,0bch,05fh,0c0h,05fh,0c4h,05fh,0c8h,05fh,0cch,05fh,0d0h,05fh,0d4h,05fh,0d8h	; 5f95  a._._._._._._._.
	defb 05fh,0dch,05fh,0e0h,05fh,0e4h,05fh,0e8h,05fh,0ech,05fh,0f0h,05fh,0f4h,05fh,0f8h	; 5fa5  _._._._._._._._.
	defb 05fh,0b8h,05fh,01fh,000h,000h,00ch,01fh,0feh,000h,00ch,01fh,0feh,000h,00ch,01fh	; 5fb5  _._.............
	defb 0feh,002h,00ch,01fh,0feh,002h,00ch,01fh,000h,002h,00ch,01fh,000h,002h,00ch,01fh	; 5fc5  ................
	defb 002h,002h,00ch,01fh,002h,002h,00ch,01fh,002h,000h,00ch,01fh,002h,000h,00ch,01fh	; 5fd5  ................
	defb 002h,0feh,00ch,01fh,002h,0feh,00ch,01fh,000h,0feh,00ch,01fh,000h,0feh,00ch,01fh	; 5fe5  ................
	defb 0feh,0feh,00ch,01fh,0feh,0feh,00ch,01fh,0fch,000h,01fh,0fch,000h,01fh,0fch,000h	; 5ff5  ................
	defb 009h,0fch,05fh,01fh,0fch,001h,01fh,0fch,001h,01fh,0fch,000h,009h,008h,060h,01fh	; 6005  .._...........`.
	defb 0fch,002h,01fh,0fdh,001h,01fh,0fch,002h,009h,014h,060h,01fh,0fdh,002h,01fh,0fdh	; 6015  ..........`.....
	defb 002h,01fh,0fch,003h,009h,020h,060h,01fh,0fdh,003h,01fh,0fdh,003h,01fh,0fdh,003h	; 6025  ..... `.........
	defb 009h,02ch,060h,01fh,0feh,003h,01fh,0feh,003h,01fh,0fdh,004h,009h,038h,060h,01fh	; 6035  .,`..........8`.
	defb 0feh,004h,01fh,0ffh,003h,01fh,0feh,004h,009h,044h,060h,01fh,0ffh,004h,01fh,0ffh	; 6045  .........D`.....
	defb 004h,01fh,000h,004h,009h,050h,060h,01fh,000h,004h,01fh,000h,004h,01fh,000h,004h	; 6055  .....P`.........
	defb 009h,05ch,060h,01fh,001h,004h,01fh,001h,004h,01fh,000h,004h,009h,068h,060h,01fh	; 6065  .\`..........h`.
	defb 002h,004h,01fh,001h,003h,01fh,002h,004h,009h,074h,060h,01fh,002h,003h,01fh,002h	; 6075  .........t`.....
	defb 003h,01fh,003h,004h,009h,080h,060h,01fh,003h,003h,01fh,003h,003h,01fh,003h,003h	; 6085  ......`.........
	defb 009h,08ch,060h,01fh,003h,002h,01fh,003h,002h,01fh,004h,003h,009h,098h,060h,01fh	; 6095  ..`...........`.
	defb 004h,002h,01fh,003h,001h,01fh,004h,002h,009h,0a4h,060h,01fh,004h,001h,01fh,004h	; 60a5  ..........`.....
	defb 001h,01fh,004h,000h,009h,0b0h,060h,01fh,004h,000h,01fh,004h,000h,01fh,004h,000h	; 60b5  ......`.........
	defb 009h,0bch,060h,01fh,004h,0ffh,01fh,004h,0ffh,01fh,004h,000h,009h,0c8h,060h,01fh	; 60c5  ..`...........`.
	defb 004h,0feh,01fh,003h,0ffh,01fh,004h,0feh,009h,0d4h,060h,01fh,003h,0feh,01fh,003h	; 60d5  ..........`.....
	defb 0feh,01fh,004h,0fdh,009h,0e0h,060h,01fh,003h,0fdh,01fh,003h,0fdh,01fh,003h,0fdh	; 60e5  ......`.........
	defb 009h,0ech,060h,01fh,002h,0fdh,01fh,002h,0fdh,01fh,003h,0fch,009h,0f8h,060h,01fh	; 60f5  ..`...........`.
	defb 002h,0fch,01fh,001h,0fdh,01fh,002h,0fch,009h,004h,061h,01fh,001h,0fch,01fh,001h	; 6105  ..........a.....
	defb 0fch,01fh,000h,0fch,009h,010h,061h,01fh,000h,0fch,01fh,000h,0fch,01fh,000h,0fch	; 6115  ......a.........
	defb 009h,01ch,061h,01fh,0ffh,0fch,01fh,0ffh,0fch,01fh,000h,0fch,009h,028h,061h,01fh	; 6125  ..a..........(a.
	defb 0feh,0fch,01fh,0ffh,0fdh,01fh,0feh,0fch,009h,034h,061h,01fh,0feh,0fdh,01fh,0feh	; 6135  .........4a.....
	defb 0fdh,01fh,0fdh,0fch,009h,040h,061h,01fh,0fdh,0fdh,01fh,0fdh,0fdh,01fh,0fdh,0fdh	; 6145  .....@a.........
	defb 009h,04ch,061h,01fh,0fdh,0feh,01fh,0fdh,0feh,01fh,0fch,0fdh,009h,058h,061h,01fh	; 6155  .La..........Xa.
	defb 0fch,0feh,01fh,0fdh,0ffh,01fh,0fch,0feh,009h,064h,061h,01fh,0fch,0ffh,01fh,0fch	; 6165  .........da.....
	defb 0ffh,01fh,0fch,000h,009h,070h,061h,000h,009h,07ch,061h,001h,009h,080h,061h,002h	; 6175  .....pa..|a...a.
	defb 009h,084h,061h,003h,009h,088h,061h,004h,009h,08ch,061h,005h,009h,090h,061h,006h	; 6185  ..a...a...a...a.
	defb 009h,094h,061h,007h,009h,098h,061h,008h,009h,09ch,061h,0a0h,062h,0a4h,062h,0a8h	; 6195  ..a...a...a.b.b.
	defb 062h,0ach,062h,0b0h,062h,0b4h,062h,0b8h,062h,0bch,062h,0c0h,062h,0c4h,062h,0c8h	; 61a5  b.b.b.b.b.b.b.b.
	defb 062h,0cch,062h,0d0h,062h,0d4h,062h,0d4h,062h,0d8h,062h,0dch,062h,0e0h,062h,0e4h	; 61b5  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 61c5  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 61d5  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 61e5  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 61f5  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 6205  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 6215  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 6225  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 6235  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h	; 6245  b.b.b.b.b.b.b.b.
	defb 062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0e8h,062h,0ech,062h,0f0h	; 6255  b.b.b.b.b.b.b.b.
	defb 062h,0f4h,062h,0f8h,062h,0fch,062h,000h,063h,004h,063h,008h,063h,00ch,063h,010h	; 6265  b.b.b.b.c.c.c.c.
	defb 063h,014h,063h,018h,063h,01ch,063h,020h,063h,020h,063h,020h,063h,024h,063h,028h	; 6275  c.c.c.c c c c$c(
	defb 063h,02ch,063h,030h,063h,034h,063h,038h,063h,03ch,063h,040h,063h,044h,063h,048h	; 6285  c,c0c4c8c<c@cDcH
	defb 063h,04ch,063h,050h,063h,054h,063h,058h,063h,05ch,063h,000h,000h,003h,003h,000h	; 6295  cLcPcTcXc\c.....
	defb 000h,006h,006h,000h,000h,006h,003h,000h,000h,003h,006h,000h,000h,00ch,00ch,000h	; 62a5  ................
	defb 000h,009h,009h,000h,000h,012h,012h,000h,000h,00ch,012h,000h,000h,012h,00ch,000h	; 62b5  ................
	defb 000h,006h,00ch,000h,000h,00ch,006h,000h,000h,006h,012h,038h,030h,028h,028h,000h	; 62c5  ...........80((.
	defb 000h,00ch,00ch,000h,000h,004h,004h,018h,038h,018h,030h,000h,000h,02dh,02dh,030h	; 62d5  ........8.0..--0
	defb 008h,030h,006h,000h,000h,009h,003h,000h,000h,00ch,003h,000h,000h,00fh,003h,000h	; 62e5  .0..............
	defb 000h,012h,003h,000h,000h,015h,003h,000h,000h,018h,003h,000h,000h,01bh,003h,000h	; 62f5  ................
	defb 000h,048h,005h,000h,000h,021h,003h,000h,000h,024h,003h,000h,000h,027h,003h,000h	; 6305  .H...!...$...'..
	defb 000h,02ah,003h,000h,000h,02dh,003h,000h,000h,030h,003h,006h,004h,004h,003h,006h	; 6315  .*...-...0......
	defb 008h,004h,006h,006h,00ch,004h,009h,006h,010h,004h,00ch,006h,014h,004h,00fh,006h	; 6325  ................
	defb 018h,004h,012h,006h,01ch,004h,015h,006h,020h,004h,018h,006h,024h,004h,01bh,006h	; 6335  ........ ...$...
	defb 028h,004h,01eh,006h,02ch,004h,021h,006h,030h,004h,024h,006h,034h,004h,027h,006h	; 6345  (...,.!.0.$.4.'.
	defb 038h,004h,02ah,006h,03ch,004h,02dh,006h,040h,004h,030h,000h,000h	; 6355  8.*.<.-.@.0..
fase:		; La fase (1-5): elige MAP, PAT, EN y SP (SF 0x1B96, 0x1C86); al acabar la 5 vuelve a 1 y pasa al final (0x3FEF)
	defb 001h	; 6362
guion:		; El guion STG que se carga en 0x7000 (SF 0x1803): 1-5 fases, 6 continuar, 7 titulo, 8 final, 9 demo/partida
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6363  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6373  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6383  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6393  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 63f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6403  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6413  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6423  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6433  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6443  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6453  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6463  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6473  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6483  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6493  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64d3  .........
corazones:		; Los corazones del marcador: 5 al empezar (SF 0x304A, 0x483C)
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; 64dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 650c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 651c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,006h,000h,000h,001h	; 652c  ................
	defb 001h,001h,001h,000h,000h	; 653c
muriendo:		; Distinto de 0: la nave ha caido; cada 60 cuadros baja 0x64D3 y a 0 se pasa a continuar (SF 0x04B6)
	defb 000h,000h,000h	; 6541
enemy_work:		; ENEMY_WORK de la fuente (extern EMMAX,EMLEN,ENEMY_WORK en lo libre del disco): 32 objetos de 0x28 bytes
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6544  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6554  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6564  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6574  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6584  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6594  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6604  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6614  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6624  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6634  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6644  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6654  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6664  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6674  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6684  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6694  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6704  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6714  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6724  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6734  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6744  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6754  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6764  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6774  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6784  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6794  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6804  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6814  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6824  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6834  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6844  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6854  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6864  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6874  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6884  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6894  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6904  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6914  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6924  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6934  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6944  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6954  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6964  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6984  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6994  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a84  ................
	defb 0d4h,066h,0fch,066h,024h,067h,04ch,067h,074h,067h,09ch,067h,0c4h,067h,0ech,067h	; 6a94  .f.f$gLgtg.g.g.g
	defb 014h,068h,03ch,068h,001h,0edh,06ah,001h,0dbh,06ah,001h,0c9h,06ah,001h,0b7h,06ah	; 6aa4  .h<h..j..j..j..j
	defb 002h,0b7h,06ah,000h,000h,000h,0ffh,001h,0ffh,001h,000h,001h,001h,000h,001h,0ffh	; 6ab4  ..j.............
	defb 001h,0ffh,000h,0ffh,0ffh,000h,000h,000h,0feh,002h,0feh,002h,000h,002h,002h,000h	; 6ac4  ................
	defb 002h,0feh,002h,0feh,000h,0feh,0feh,000h,000h,000h,0fdh,003h,0fdh,003h,000h,003h	; 6ad4  ................
	defb 003h,000h,003h,0fdh,003h,0fdh,000h,0fdh,0fdh,000h,000h,000h,0fch,004h,0fch,004h	; 6ae4  ................
	defb 000h,004h,004h,000h,004h,0fch,004h,0fch,000h,0fch,0fch,000h,000h,000h,001h,0ffh	; 6af4  ................
	defb 001h,0ffh,000h,0ffh,0ffh,000h,0ffh,001h,0ffh,001h,000h,001h,001h,000h,000h,000h	; 6b04  ................
	defb 008h,0f8h,008h,0f8h,000h,0f8h,0f8h,000h,0f8h,008h,0f8h,008h,000h,008h,008h,000h	; 6b14  ................
	defb 000h,020h,000h,040h,000h,060h,000h,080h,000h,0a0h,000h,0c0h,000h,0e0h,000h,000h	; 6b24  . .@.`..........
	defb 001h,020h,001h,040h,001h,060h,001h,080h,001h,0a0h,001h,0c0h,001h,0e0h,001h,000h	; 6b34  . .@.`..........
	defb 002h,020h,002h,040h,002h,060h,002h,080h,002h,0a0h,002h,0c0h,002h,0e0h,002h,000h	; 6b44  . .@.`..........
	defb 003h,000h,000h,000h,000h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,037h	; 6b54  .......3...'.Q.7
	defb 006h,071h,001h,073h,003h,061h,006h,063h,006h,011h,004h,065h,002h,055h,005h,077h	; 6b64  .q.s.a.c...e.U.w
	defb 007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b84  ................
	defb 000h	; 6b94
