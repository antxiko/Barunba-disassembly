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



; ----------------------------------------------------------------------
; SYS.COM (BOOT.COM lo carga en 0xD000): el cargador de ficheros del juego. 0xD041 carga "NOMBRE" + ".COM" en HL (lo usa SF para todo: fases, graficos, musica); 0xD04A carga SF.COM en 0x0100 y salta a 0x0106. Es el mismo cargador por FCB del sector 0x59E (BDOS 0x0F y 0x14 de 128 en 128). Restos sin uso: el nombre "DEMO" (no hay DEMO.COM en el disco), un trozo que leia sectores (0xD063) y tres rutinas que cargaban PSG, SYS y BGM1 (0xD0D0)
; ----------------------------------------------------------------------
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


carga:		; DE = nombre sin extension (acabado en 0), HL = destino. Lo carga (con ".COM")
	jp carga_com		;d041

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd044..0xd04a  (6 bytes)
DATA_D044:
	defb 000h,000h,000h,001h,000h,000h	; d044

; ======================================================================
; CODIGO 0xd04a..0xd04d  (3 bytes)
; ======================================================================


arranca_sf:		; Entrada de BOOT.COM: a 0xD04E
	jp carga_sf		;d04a

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd04d..0xd04e  (1 bytes)
DATA_D04D:
	defb 000h	; d04d

; ======================================================================
; CODIGO 0xd04e..0xd05d  (15 bytes)
; ======================================================================


carga_sf:		; Carga SF.COM en 0x0100, llama a su arranque (0x0100) y luego salta a 0x0106 (el bucle del juego)
	ld hl,00100h		;d04e   ; a 0x0100
	ld de,0d05dh		;d051   ; "SF"
	call carga_com		;d054   ; carga
	call 00100h		;d057   ; la preparacion de SF
	jp 00106h		;d05a   ; el juego

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd05d..0xd07a  (29 bytes)
DATA_D05D:
	defb 053h,046h,000h,044h,045h,04dh,04fh,000h,0c5h,011h,000h,080h,00eh,01ah,0cdh,07dh	; d05d  SF.DEMO........}
	defb 0f3h,011h,00dh,000h,026h,001h,02eh,000h,0c1h,0cdh,07dh,0f3h,0c9h	; d06d  ....&.....}..

; ======================================================================
; CODIGO 0xd07a..0xd0b9  (63 bytes)
; ======================================================================


carga_com:		; Copia el nombre (hasta 9 bytes) a 0xD0BE, le pone ".COM" detras del 0, y carga; si falla (A >= 3 no pasa: 1 nombre malo, 2 no esta) se queda parado en 0xD0CD
	di			;d07a   ; sin interrupciones
	push hl			;d07b   ; el destino
	push de			;d07c   ; el nombre
	push hl			;d07d   ; ...
	push de			;d07e   ; ...
	ld hl,0d0beh		;d07f   ; 13 bytes a 0 en 0xD0BE
	ld (hl),000h		;d082   ; ...
	ld d,h			;d084   ; ...
	ld e,l			;d085   ; ...
	inc de			;d086   ; ...
	ld bc,0000ch		;d087   ; ...
	ldir		;d08a   ; ...
	pop hl			;d08c   ; el nombre
	ld de,0d0beh		;d08d   ; a 0xD0BE
	ld bc,00009h		;d090   ; 9 bytes
	ldir		;d093   ; ...
	ld hl,0d0beh		;d095   ; busca el 0 del final
	xor a			;d098   ; ...
	ld bc,00008h		;d099   ; en 8 bytes
	cpir		;d09c   ; ...
	dec hl			;d09e   ; alli
	ex de,hl			;d09f   ; ...
	ld hl,0d0b9h		;d0a0   ; ".COM" y 0
	ld bc,00005h		;d0a3   ; 5 bytes
	ldir		;d0a6   ; ...
	pop hl			;d0a8   ; el destino
	ld de,0d0beh		;d0a9   ; "NOMBRE.COM"
	call carga_fichero		;d0ac   ; carga_fichero
	or a			;d0af   ; 0 = bien
	jr z,L_D0B6		;d0b0   ; ...
	cp 003h		;d0b2   ; 1 o 2: error (0xD0CB)
	jr c,$+23		;d0b4   ; ...
L_D0B6:
	pop de			;d0b6   ; ...
	pop hl			;d0b7   ; ...
	ret			;d0b8   ; ...

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd0b9..0xd0cb  (18 bytes)
DATA_D0B9:
	defb 02eh,043h,04fh,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0b9  .COM............
	defb 000h,000h	; d0c9

; ======================================================================
; CODIGO 0xd0cb..0xd0cf  (4 bytes)
; ======================================================================


error_de_carga:		; Parado para siempre
	pop de			;d0cb   ; ...
	pop hl			;d0cc   ; ...
L_D0CD:
	jr L_D0CD		;d0cd   ; parado

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd0cf..0xd0fa  (43 bytes)
DATA_D0CF:
	defb 0c9h,021h,000h,0c0h,011h,0eeh,0d0h,0cdh,07ah,0d0h,0c9h,021h,000h,0d0h,011h,0f2h	; d0cf  .!......z..!....
	defb 0d0h,0cdh,07ah,0d0h,0c9h,021h,000h,0b0h,011h,0f6h,0d0h,0cdh,07ah,0d0h,0c9h,050h	; d0df  ..z..!......z..P
	defb 053h,047h,000h,053h,059h,053h,000h,042h,047h,04dh,031h	; d0ef  SG.SYS.BGM1

; ======================================================================
; CODIGO 0xd0fa..0xd1a3  (169 bytes)
; ======================================================================


carga_fichero:		; HL = destino (en 0x0080), DE = "NOMBRE.EXT": arma el FCB de 0xD1A3, lo abre y lo lee entero. A = 0 bien, 1 nombre malo, 2 no esta (lo mismo que el cargador del sector 0x59E)
	ld (00080h),hl		;d0fa   ; el destino
	push de			;d0fd   ; ...
	call limpia_fcb		;d0fe   ; limpia_fcb
	pop de			;d101   ; ...
	call arma_fcb		;d102   ; arma_fcb
	jp c,error_nombre		;d105   ; acarreo: A = 1
	call abre_fcb		;d108   ; abre_fcb
	jp c,error_no_esta		;d10b   ; acarreo: A = 2
	call lee_todo		;d10e   ; lee_todo
	xor a			;d111   ; A = 0
	ret			;d112   ; ...
error_nombre:		; A = 1
	ld a,001h		;d113
	ret			;d115   ; ...
error_no_esta:		; A = 2
	ld a,002h		;d116
	ret			;d118   ; ...
limpia_fcb:		; El FCB de 0xD1A3: 0x24 bytes a 0 y el nombre a espacios
	xor a			;d119   ; 0
	ld hl,0d1a3h		;d11a   ; el FCB
	ld de,0d1a4h		;d11d   ; ...
	ld bc,00023h		;d120   ; 0x24 bytes
	ld (hl),a			;d123   ; ...
	ldir		;d124   ; ...
	ld a,020h		;d126   ; espacio
	ld hl,0d1a4h		;d128   ; nombre y extension
	ld de,0d1a5h		;d12b   ; ...
	ld bc,0000ah		;d12e   ; 11 bytes
	ld (hl),a			;d131   ; ...
	ldir		;d132   ; ...
	ret			;d134   ; ...
arma_fcb:		; La unidad, el nombre y la extension del texto en DE
	ld hl,0d1a3h		;d135   ; la unidad
	call unidad		;d138   ; unidad
	ld hl,0d1a4h		;d13b   ; el nombre
	call nombre		;d13e   ; nombre
	ld hl,0d1ach		;d141   ; la extension
	call extension		;d144   ; extension
	ret			;d147   ; ...
unidad:		; "X:" delante: la letra - 0x40
	inc de			;d148   ; el segundo caracter
	ld a,(de)			;d149   ; ...
	cp 03ah		;d14a   ; ':'?
	jr z,L_D150		;d14c   ; ...
	dec de			;d14e   ; no: sin unidad
	ret			;d14f   ; ...
L_D150:
	dec de			;d150   ; la letra
	ld a,(de)			;d151   ; ...
	sub 040h		;d152   ; 'A' -> 1
	ld (hl),a			;d154   ; al FCB
	inc de			;d155   ; salta "X:"
	inc de			;d156   ; ...
	ret			;d157   ; ...
nombre:		; Hasta 8 caracteres o el '.'
	ld b,008h		;d158   ; 8 como mucho
L_D15A:
	ld a,(de)			;d15a   ; ...
	cp 02eh		;d15b   ; '.'?
	jr z,L_D165		;d15d   ; ...
	ld (hl),a			;d15f   ; al FCB
	inc de			;d160   ; ...
	inc hl			;d161   ; ...
	djnz L_D15A		;d162   ; ...
	ret			;d164   ; ...
L_D165:
	inc de			;d165   ; salta el '.'
	ret			;d166   ; ...
extension:		; Hasta 3 caracteres, un 0 o un retorno
	ld b,003h		;d167   ; 3 como mucho
L_D169:
	ld a,(de)			;d169   ; ...
	or a			;d16a   ; 0: fin
	ret z			;d16b   ; ...
	cp 00dh		;d16c   ; retorno: fin
	ret z			;d16e   ; ...
	ld (hl),a			;d16f   ; al FCB
	inc de			;d170   ; ...
	inc hl			;d171   ; ...
	djnz L_D169		;d172   ; ...
	ret			;d174   ; ...
abre_fcb:		; BDOS 0x0F; acarreo si no esta
	ld de,0d1a3h		;d175   ; el FCB
	ld c,00fh		;d178   ; BDOS 0x0F: abrir
	call 0f37dh		;d17a   ; ...
	or a			;d17d   ; 0 = abierto
	ret z			;d17e   ; ...
	scf			;d17f   ; no esta
	ret			;d180   ; ...
lee_todo:		; BDOS 0x1A y 0x14 de 128 en 128 bytes hasta el final (el traductor de 0xD192 es donde la maquina ve cada carga)
	ld de,(00080h)		;d181   ; el destino
	ld c,01ah		;d185   ; BDOS 0x1A: fijar DMA
	call 0f37dh		;d187   ; ...
	ld de,0d1a3h		;d18a   ; el FCB
	ld c,014h		;d18d   ; BDOS 0x14: leer 128 bytes
	call 0f37dh		;d18f   ; ...
	or a			;d192   ; no 0: fin
	jr nz,L_D1A1		;d193   ; ...
	ld hl,(00080h)		;d195   ; el destino
	ld de,00080h		;d198   ; + 128
	add hl,de			;d19b   ; ...
	ld (00080h),hl		;d19c   ; ...
	jr lee_todo		;d19f   ; otro
L_D1A1:
	xor a			;d1a1   ; A = 0
	ret			;d1a2   ; ...
