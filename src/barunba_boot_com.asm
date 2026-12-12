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



; ----------------------------------------------------------------------
; BOOT.COM: el primer programa (lo arranca AUTOEXEC). Prepara la maquina (SCREEN y colores por la BIOS), carga PSG.COM en 0xC000 y SYS.COM en 0xD000, lee los puertos del VDP, engancha la musica a la interrupcion y salta a SYS (0xD04A), que carga SF.COM. Sin uso dentro: un trozo que escribia "Zap corporation" y "Namcot" con CHPUT, un buscador de MSX-MUSIC ("OPLL" en los slots) y una rutina que cargaba BGM1
; ----------------------------------------------------------------------
boot:		; Arranque: pila en 0xD600, maquina, PSG, SYS, puertos del VDP, musica parada, ganchos y a SYS
	di			;0100   ; sin interrupciones
	ld sp,0d600h		;0101   ; pila por debajo de SYS
	call prepara_maquina		;0104   ; slots, SCREEN y colores
	call carga_psg		;0107   ; PSG.COM en 0xC000
	call carga_sys		;010a   ; SYS.COM en 0xD000
	call puertos_vdp		;010d   ; puertos del VDP para SYS
	call 0c006h		;0110   ; musica parada (PSG: parar)
	di			;0113
	call ganchos		;0114   ; ganchos de interrupcion
	ld a,000h		;0117   ; 0xD009 = 0
	ld (0d009h),a		;0119
	ld a,001h		;011c   ; 0xD00A = 1
	ld (0d00ah),a		;011e
	jp 0d04ah		;0121   ; a SYS: carga SF.COM y el juego
prepara_maquina:		; Lee la version de MSX (0x002D de la BIOS): MSX1 -> SCREEN 2, MSX2 -> SCREEN 4. Borra los sprites, colores 1/1/1, pone la RAM en las paginas 1 y 2 y apaga la pantalla
	ld a,(0fcc1h)		;0124   ; EXPTBL: slot de la BIOS
	ld (0028ah),a		;0127   ; para la llamada entre slots
	ld a,(0fcc1h)		;012a
	ld hl,0002dh		;012d   ; 0x002D: version de MSX
	call 0000ch		;0130   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0fb08h),a		;0133   ; la guarda en 0xFB08
	or a			;0136
	jr z,L_013D		;0137   ; 0 = MSX1
	ld a,004h		;0139   ; MSX2: SCREEN 4
	jr L_013F		;013b
L_013D:
	ld a,002h		;013d   ; MSX1: SCREEN 2
L_013F:
	ld (0fcafh),a		;013f   ; SCRMOD
	ld a,(0fcafh)		;0142   ; el modo
	ld hl,0005fh		;0145   ; CHGMOD
	ld (0028bh),hl		;0148   ; la rutina de la BIOS
	call llama_bios		;014b   ; llamada entre slots
	ld hl,00069h		;014e   ; CLRSPR
	ld (0028bh),hl		;0151   ; la rutina
	call llama_bios		;0154   ; llamada
	ld a,001h		;0157   ; FORCLR, BAKCLR y BDRCLR = 1 (negro)
	ld (0f3e9h),a		;0159
	ld (0f3eah),a		;015c
	ld (0f3ebh),a		;015f
	ld a,(0fcafh)		;0162
	ld hl,00062h		;0165   ; CHGCLR
	ld (0028bh),hl		;0168   ; la rutina
	call llama_bios		;016b   ; llamada
	di			;016e   ; sin interrupciones
	ld a,(0f342h)		;016f   ; RAM de la pagina 1 (0xF342)
	ld hl,04000h		;0172
	call 00024h		;0175   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0f343h)		;0178   ; RAM de la pagina 2 (0xF343)
	ld hl,08000h		;017b
	call 00024h		;017e   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,00041h		;0181   ; DISSCR: pantalla apagada
	ld (0028bh),hl		;0184   ; la rutina
	call llama_bios		;0187   ; llamada
	ret			;018a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x018b..0x0289  (254 bytes)

; ----------------------------------------------------------------------
; Sin uso (nadie salta aqui): rutinas viejas. 0x018B escribia "Zap corporation" y "Namcot" con CHPUT (0x00A2) y hacia una espera; 0x0207 ponia un slot en la pagina 1; 0x0214 buscaba "OPLL" en los 4 slots (el MSX-MUSIC; A = slot o 0xFF); 0x024D buscaba otro slot escribiendo y leyendo; 0x0273 y 0x027F son WRSLT y RDSLT guardando registros
; ----------------------------------------------------------------------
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


llama_bios:		; CALSLT (rst 30h) al slot de 0x028A y la direccion de 0x028B, que se rellenan antes de llamar
	rst 30h			;0289   ; CALSLT
	nop			;028a   ; el slot (se escribe antes)
	nop			;028b   ; la direccion (se escribe antes)
	nop			;028c
	ret			;028d
puertos_vdp:		; Lee los puertos del VDP de la BIOS (0x0006 lectura, 0x0007 escritura) y los deja en SYS: 0xD039/0xD03A y 0xD034/0xD035/0xD036/0xD038
	ld a,(0fcc1h)		;028e   ; slot de la BIOS
	ld hl,00006h		;0291   ; puerto de lectura del VDP
	call 0000ch		;0294   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0d039h),a		;0297   ; 0x98 y 0x99 de lectura
	inc a			;029a   ; +1
	ld (0d03ah),a		;029b
	ld a,(0fcc1h)		;029e   ; slot de la BIOS
	ld hl,00007h		;02a1   ; puerto de escritura del VDP
	call 0000ch		;02a4   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (0d034h),a		;02a7   ; 0x98, 0x99, 0x9A y 0x9B
	inc a			;02aa   ; +1
	ld (0d035h),a		;02ab
	inc a			;02ae   ; +2
	ld (0d036h),a		;02af
	inc a			;02b2   ; +3
	ld (0d038h),a		;02b3
	ret			;02b6
ganchos:		; Guarda lo que habia, pone la musica en la interrupcion y anula H.KEYI
	di			;02b7   ; sin interrupciones
	call guarda_ganchos		;02b8   ; guarda lo viejo
	call engancha_musica		;02bb   ; la musica
	ld hl,0fd9ah		;02be   ; H.KEYI = ret
	ld (hl),0c9h		;02c1
	ret			;02c3
engancha_musica:		; El salto de 0x0038 va a 0xC000 (PSG) y H.TIMI salta a 0xC003
	ld hl,0c000h		;02c4   ; PSG
	ld (00039h),hl		;02c7   ; 0x0039 = 0xC000
	ld a,0c3h		;02ca
	ld (0fd9fh),a		;02cc   ; H.TIMI = jp 0xC003
	ld hl,0c003h		;02cf   ; PSG 0xC003
	ld (0fda0h),hl		;02d2
	ret			;02d5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02d6..0x02e2  (12 bytes)

; ----------------------------------------------------------------------
; Sin uso: devolvia los 3 bytes guardados a 0x0038
; ----------------------------------------------------------------------
DATA_02D6:
	defb 021h,0f9h,002h,011h,038h,000h,001h,003h,000h,0edh,0b0h,0c9h	; 02d6  !...8.......

; ======================================================================
; CODIGO 0x02e2..0x02f9  (23 bytes)
; ======================================================================


guarda_ganchos:		; Copia 0x0038 (3 bytes) a 0x02F9 y H.TIMI (5 bytes) a 0xC02A, para que PSG pueda seguir llamando al gancho viejo
	ld hl,00038h		;02e2   ; lo de 0x0038
	ld de,002f9h		;02e5   ; a 0x02F9
	ld bc,00003h		;02e8
	ldir		;02eb
	ld hl,0fd9fh		;02ed   ; el H.TIMI
	ld de,0c02ah		;02f0   ; a 0xC02A
	ld bc,00005h		;02f3
	ldir		;02f6
	ret			;02f8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02f9..0x0312  (25 bytes)

; ----------------------------------------------------------------------
; Los 3 bytes de 0x0038 guardados; detras, sin uso, una rutina que leia con el BDOS (DMA en 0x8000)
; ----------------------------------------------------------------------
DATA_02F9:
	defb 000h,000h,000h,0c9h,0c5h,011h,000h,080h,00eh,01ah,0cdh,07dh,0f3h,011h,00dh,000h	; 02f9  ...........}....
	defb 026h,001h,02eh,000h,0c1h,0cdh,07dh,0f3h,0c9h	; 0309  &.....}..

; ======================================================================
; CODIGO 0x0312..0x0351  (63 bytes)
; ======================================================================


carga_com:		; Pone ".COM" detras del nombre (DE) y lo carga en HL; si falla se queda parado en 0x0365 (como SYS en 0xD0CD)
	di			;0312   ; sin interrupciones
	push hl			;0313   ; guarda destino y nombre
	push de			;0314
	push hl			;0315
	push de			;0316
	ld hl,00356h		;0317   ; limpia el nombre (13 bytes en 0x0356)
	ld (hl),000h		;031a
	ld d,h			;031c
	ld e,l			;031d
	inc de			;031e
	ld bc,0000ch		;031f
	ldir		;0322
	pop hl			;0324   ; el nombre
	ld de,00356h		;0325   ; al hueco
	ld bc,00009h		;0328
	ldir		;032b   ; copia el nombre
	ld hl,00356h		;032d   ; desde el principio
	xor a			;0330
	ld bc,00008h		;0331
	cpir		;0334   ; busca el 0 del final
	dec hl			;0336   ; el 0
	ex de,hl			;0337
	ld hl,00351h		;0338   ; ".COM"
	ld bc,00005h		;033b
	ldir		;033e   ; le pone ".COM"
	pop hl			;0340   ; el destino
	ld de,00356h		;0341   ; el nombre con ".COM"
	call carga_fcb		;0344   ; lo carga
	or a			;0347   ; bien
	jr z,L_034E		;0348
	cp 003h		;034a   ; errores 1 y 2: colgado
	jr c,$+23		;034c
L_034E:
	pop de			;034e   ; vuelve
	pop hl			;034f
	ret			;0350

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0351..0x0363  (18 bytes)

; ----------------------------------------------------------------------
; ".COM" y el sitio del nombre
; ----------------------------------------------------------------------
DATA_0351:
	defb 02eh,043h,04fh,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0351  .COM............
	defb 000h,000h	; 0361

; ======================================================================
; CODIGO 0x0363..0x0367  (4 bytes)
; ======================================================================


error:		; Error de carga: se queda colgado aqui para siempre
	pop de			;0363   ; error
	pop hl			;0364
L_0365:
	jr L_0365		;0365   ; para siempre

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0367..0x0368  (1 bytes)
DATA_0367:
	defb 0c9h	; 0367

; ======================================================================
; CODIGO 0x0368..0x037c  (20 bytes)
; ======================================================================


carga_psg:		; PSG.COM en 0xC000
	ld hl,0c000h		;0368   ; destino
	ld de,00386h		;036b   ; "PSG"
	call carga_com		;036e   ; carga
	ret			;0371
carga_sys:		; SYS.COM en 0xD000
	ld hl,0d000h		;0372   ; destino
	ld de,0038ah		;0375   ; "SYS"
	call carga_com		;0378   ; carga
	ret			;037b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x037c..0x0392  (22 bytes)

; ----------------------------------------------------------------------
; Sin uso: cargaba BGM1.COM en 0xB000 (ahora lo hace SF). Detras los nombres "PSG", "SYS" y "BGM1"
; ----------------------------------------------------------------------
DATA_037C:
	defb 021h,000h,0b0h,011h,08eh,003h,0cdh,012h,003h,0c9h,050h,053h,047h,000h,053h,059h	; 037c  !.........PSG.SY
	defb 053h,000h,042h,047h,04dh,031h	; 038c

; ======================================================================
; CODIGO 0x0392..0x043b  (169 bytes)
; ======================================================================


carga_fcb:		; Carga un fichero por FCB (0x043B) en HL. A = 0 bien, 1 nombre malo, 2 no esta
	ld (00080h),hl		;0392   ; el destino
	push de			;0395
	call limpia_fcb		;0396   ; FCB a cero
	pop de			;0399
	call nombre_fcb		;039a   ; nombre al FCB
	jp c,L_03AB		;039d
	call abre		;03a0   ; abrirlo
	jp c,L_03AE		;03a3
	call lee		;03a6   ; leerlo entero
	xor a			;03a9
	ret			;03aa
L_03AB:
	ld a,001h		;03ab   ; nombre malo
	ret			;03ad
L_03AE:
	ld a,002h		;03ae   ; no esta
	ret			;03b0
limpia_fcb:		; FCB a cero y el nombre a espacios
	xor a			;03b1
	ld hl,0043bh		;03b2   ; el FCB en 0x043B
	ld de,0043ch		;03b5
	ld bc,00023h		;03b8
	ld (hl),a			;03bb   ; a cero
	ldir		;03bc
	ld a,020h		;03be   ; espacios
	ld hl,0043ch		;03c0
	ld de,0043dh		;03c3
	ld bc,0000ah		;03c6
	ld (hl),a			;03c9
	ldir		;03ca
	ret			;03cc
nombre_fcb:		; "A:NOMBRE.EXT" al FCB: unidad, nombre (8) y extension (3)
	ld hl,0043bh		;03cd
	call unidad		;03d0   ; unidad
	ld hl,0043ch		;03d3
	call nombre		;03d6   ; nombre
	ld hl,00444h		;03d9
	call extension		;03dc   ; extension
	ret			;03df
unidad:		; Si hay "X:", la unidad en el FCB
	inc de			;03e0
	ld a,(de)			;03e1
	cp 03ah		;03e2   ; ":"
	jr z,L_03E8		;03e4
	dec de			;03e6   ; no hay
	ret			;03e7
L_03E8:
	dec de			;03e8
	ld a,(de)			;03e9
	sub 040h		;03ea   ; letra - 0x40
	ld (hl),a			;03ec
	inc de			;03ed
	inc de			;03ee
	ret			;03ef
nombre:		; Hasta 8 letras o el punto
	ld b,008h		;03f0   ; 8 letras
L_03F2:
	ld a,(de)			;03f2
	cp 02eh		;03f3   ; el punto
	jr z,L_03FD		;03f5
	ld (hl),a			;03f7   ; copia
	inc de			;03f8
	inc hl			;03f9
	djnz L_03F2		;03fa
	ret			;03fc
L_03FD:
	inc de			;03fd   ; salta el punto
	ret			;03fe
extension:		; Hasta 3 letras, para en 0 o retorno
	ld b,003h		;03ff   ; 3 letras
L_0401:
	ld a,(de)			;0401
	or a			;0402
	ret z			;0403
	cp 00dh		;0404   ; retorno
	ret z			;0406
	ld (hl),a			;0407   ; copia
	inc de			;0408
	inc hl			;0409
	djnz L_0401		;040a
	ret			;040c
abre:		; BDOS 0x0F (abrir); acarreo si falla
	ld de,0043bh		;040d
	ld c,00fh		;0410   ; abrir
	call 0f37dh		;0412   ; el BDOS
	or a			;0415
	ret z			;0416   ; bien
	scf			;0417   ; acarreo: error
	ret			;0418
lee:		; BDOS 0x1A (DMA) y 0x14 (lectura secuencial) de 128 en 128 hasta el final
	ld de,(00080h)		;0419
	ld c,01ah		;041d   ; DMA
	call 0f37dh		;041f
	ld de,0043bh		;0422   ; lee 128 bytes
	ld c,014h		;0425   ; lectura secuencial
	call 0f37dh		;0427
	or a			;042a
	jr nz,L_0439		;042b   ; final del fichero
	ld hl,(00080h)		;042d   ; 128 mas alla
	ld de,00080h		;0430
	add hl,de			;0433
	ld (00080h),hl		;0434   ; los siguientes 128
	jr lee		;0437
L_0439:
	xor a			;0439   ; bien
	ret			;043a
