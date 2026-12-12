; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - sys_com
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd009  (9 bytes)
; ======================================================================


L_D000:
	jp L_D000		;d000
L_D003:
	jp L_D000		;d003
L_D006:
	jp L_D000		;d006

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd009..0xd041  (56 bytes)
DATA_D009:
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d009  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d019  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,050h,000h,000h,098h,099h,09ah,000h,09bh	; d029  ........P.......
	defb 098h,099h,0c3h,000h,0d0h,0c3h,000h,0d0h	; d039  ........

; ======================================================================
; CODIGO 0xd041..0xd044  (3 bytes)
; ======================================================================


L_D041:
	jp L_D07A		;d041

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd044..0xd04a  (6 bytes)
DATA_D044:
	defb 000h,000h,000h,001h,000h,000h	; d044

; ======================================================================
; CODIGO 0xd04a..0xd04d  (3 bytes)
; ======================================================================


L_D04A:
	jp L_D04E		;d04a

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd04d..0xd04e  (1 bytes)
DATA_D04D:
	defb 000h	; d04d

; ======================================================================
; CODIGO 0xd04e..0xd05d  (15 bytes)
; ======================================================================


L_D04E:
	ld hl,00100h		;d04e
	ld de,0d05dh		;d051
	call L_D07A		;d054
	call 00100h		;d057
	jp 00106h		;d05a

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd05d..0xd07a  (29 bytes)
DATA_D05D:
	defb 053h,046h,000h,044h,045h,04dh,04fh,000h,0c5h,011h,000h,080h,00eh,01ah,0cdh,07dh	; d05d  SF.DEMO........}
	defb 0f3h,011h,00dh,000h,026h,001h,02eh,000h,0c1h,0cdh,07dh,0f3h,0c9h	; d06d  ....&.....}..

; ======================================================================
; CODIGO 0xd07a..0xd0b9  (63 bytes)
; ======================================================================


L_D07A:
	di			;d07a
	push hl			;d07b
	push de			;d07c
	push hl			;d07d
	push de			;d07e
	ld hl,0d0beh		;d07f
	ld (hl),000h		;d082
	ld d,h			;d084
	ld e,l			;d085
	inc de			;d086
	ld bc,0000ch		;d087
	ldir		;d08a
	pop hl			;d08c
	ld de,0d0beh		;d08d
	ld bc,00009h		;d090
	ldir		;d093
	ld hl,0d0beh		;d095
	xor a			;d098
	ld bc,00008h		;d099
	cpir		;d09c
	dec hl			;d09e
	ex de,hl			;d09f
	ld hl,0d0b9h		;d0a0
	ld bc,00005h		;d0a3
	ldir		;d0a6
	pop hl			;d0a8
	ld de,0d0beh		;d0a9
	call L_D0FA		;d0ac
	or a			;d0af
	jr z,L_D0B6		;d0b0
	cp 003h		;d0b2
	jr c,$+23		;d0b4
L_D0B6:
	pop de			;d0b6
	pop hl			;d0b7
	ret			;d0b8

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd0b9..0xd0cb  (18 bytes)
DATA_D0B9:
	defb 02eh,043h,04fh,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0b9  .COM............
	defb 000h,000h	; d0c9

; ======================================================================
; CODIGO 0xd0cb..0xd0cf  (4 bytes)
; ======================================================================


L_D0CB:
	pop de			;d0cb
	pop hl			;d0cc
L_D0CD:
	jr L_D0CD		;d0cd

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd0cf..0xd0fa  (43 bytes)
DATA_D0CF:
	defb 0c9h,021h,000h,0c0h,011h,0eeh,0d0h,0cdh,07ah,0d0h,0c9h,021h,000h,0d0h,011h,0f2h	; d0cf  .!......z..!....
	defb 0d0h,0cdh,07ah,0d0h,0c9h,021h,000h,0b0h,011h,0f6h,0d0h,0cdh,07ah,0d0h,0c9h,050h	; d0df  ..z..!......z..P
	defb 053h,047h,000h,053h,059h,053h,000h,042h,047h,04dh,031h	; d0ef  SG.SYS.BGM1

; ======================================================================
; CODIGO 0xd0fa..0xd1a3  (169 bytes)
; ======================================================================


L_D0FA:
	ld (00080h),hl		;d0fa
	push de			;d0fd
	call L_D119		;d0fe
	pop de			;d101
	call L_D135		;d102
	jp c,L_D113		;d105
	call L_D175		;d108
	jp c,L_D116		;d10b
	call L_D181		;d10e
	xor a			;d111
	ret			;d112
L_D113:
	ld a,001h		;d113
	ret			;d115
L_D116:
	ld a,002h		;d116
	ret			;d118
L_D119:
	xor a			;d119
	ld hl,0d1a3h		;d11a
	ld de,0d1a4h		;d11d
	ld bc,00023h		;d120
	ld (hl),a			;d123
	ldir		;d124
	ld a,020h		;d126
	ld hl,0d1a4h		;d128
	ld de,0d1a5h		;d12b
	ld bc,0000ah		;d12e
	ld (hl),a			;d131
	ldir		;d132
	ret			;d134
L_D135:
	ld hl,0d1a3h		;d135
	call L_D148		;d138
	ld hl,0d1a4h		;d13b
	call L_D158		;d13e
	ld hl,0d1ach		;d141
	call L_D167		;d144
	ret			;d147
L_D148:
	inc de			;d148
	ld a,(de)			;d149
	cp 03ah		;d14a
	jr z,L_D150		;d14c
	dec de			;d14e
	ret			;d14f
L_D150:
	dec de			;d150
	ld a,(de)			;d151
	sub 040h		;d152
	ld (hl),a			;d154
	inc de			;d155
	inc de			;d156
	ret			;d157
L_D158:
	ld b,008h		;d158
L_D15A:
	ld a,(de)			;d15a
	cp 02eh		;d15b
	jr z,L_D165		;d15d
	ld (hl),a			;d15f
	inc de			;d160
	inc hl			;d161
	djnz L_D15A		;d162
	ret			;d164
L_D165:
	inc de			;d165
	ret			;d166
L_D167:
	ld b,003h		;d167
L_D169:
	ld a,(de)			;d169
	or a			;d16a
	ret z			;d16b
	cp 00dh		;d16c
	ret z			;d16e
	ld (hl),a			;d16f
	inc de			;d170
	inc hl			;d171
	djnz L_D169		;d172
	ret			;d174
L_D175:
	ld de,0d1a3h		;d175
	ld c,00fh		;d178
	call 0f37dh		;d17a
	or a			;d17d
	ret z			;d17e
	scf			;d17f
	ret			;d180
L_D181:
	ld de,(00080h)		;d181
	ld c,01ah		;d185
	call 0f37dh		;d187
	ld de,0d1a3h		;d18a
	ld c,014h		;d18d
	call 0f37dh		;d18f
	or a			;d192
	jr nz,L_D1A1		;d193
	ld hl,(00080h)		;d195
	ld de,00080h		;d198
	add hl,de			;d19b
	ld (00080h),hl		;d19c
	jr L_D181		;d19f
L_D1A1:
	xor a			;d1a1
	ret			;d1a2
