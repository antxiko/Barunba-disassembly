; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - psg_com
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc01e  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; PSG.COM (BOOT.COM lo carga en 0xC000): el motor de sonido y la interrupcion del juego. Seis canales de 0x28 bytes: tres de musica en 0xC075/0xC09D/0xC0C5 y tres de efectos en 0xC0ED/0xC115/0xC13D; el efecto calla al canal de musica que comparte el mismo canal del PSG y lo suelta al acabar. Campos de un canal: +0/+1 puntero a la partitura, +2 largo de nota, +3 lo que le queda, +4 cuando se suelta, +5 volumen, +6 proporcion sonada, +7 afinacion fina, +8 transporte, +9 canal acabado, +0A volumen escrito, +0B duracion del ruido, +0C canal callado, +0D bits: 0 volumen por escribir, 1 nota por escribir, +0E/+0F divisor de tempo, +10..+16 envolvente de volumen, +17..+1D la de altura (+1B/+1C la nota que suena), +1C..+27 pila de repeticiones y llamadas (3 bytes cada una)
; ----------------------------------------------------------------------
int:		; (salto) Interrupcion: BOOT pone jp 0xC000 en 0x0038
	jp interrupcion		;c000   ; la interrupcion
timi:		; (salto) H.TIMI: solo el tic de la musica
	jp timi_tic		;c003   ; H.TIMI
calla:		; (salto) Calla todo y deja los seis canales parados
	jp calla_todo		;c006   ; calla
toca:		; (salto) Calla y toca la pieza de HL (tres canales de musica)
	jp toca_pieza		;c009   ; toca
toca_sin_callar:		; (salto) Toca la pieza de HL sin callar antes
	jp toca_tres		;c00c   ; toca sin callar
efecto:		; (salto) Toca el efecto de HL en los tres canales de efectos
	jp toca_efecto		;c00f   ; efecto
toca_seis:		; (salto) Calla y toca HL en los seis canales
	jp toca_seis_c		;c012   ; seis canales
pausa:		; (salto) Pausa: el tic no hace nada y el PSG calla
	jp pon_pausa		;c015   ; pausa
sigue:		; (salto) Quita la pausa y manda reescribir todos los canales
	jp quita_pausa		;c018   ; sin pausa
acabado:		; (salto) A distinto de 0 si los seis canales han acabado
	jp todos_acabados		;c01b   ; han acabado

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc01e..0xc030  (18 bytes)

; ----------------------------------------------------------------------
; Variables: 0xC01E paso del fundido (palabra, negativo), 0xC020 volumen general (palabra; 0xC021 se suma a todos los volumenes), 0xC022 estado (1 pausa; bits 1 en el tic, 3 arrancando, 6 callando), 0xC023/0xC027/0xC03F/0xC041 cuentas que suben cada cuadro, 0xC02A el H.TIMI viejo (BOOT lo copia aqui)
; ----------------------------------------------------------------------
DATA_C01E:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c01e  ................
	defb 000h,0c9h	; c02e

; ======================================================================
; CODIGO 0xc030..0xc03c  (12 bytes)
; ======================================================================


gancho0:		; Diez ganchos de interrupcion (nop nop nop ret): el juego escribe aqui una llamada; 0xCD4D los llama todos cada cuadro
	nop			;c030   ; el juego pone aqui una llamada
	nop			;c031
	nop			;c032
	ret			;c033   ; libre: vuelve
L_C034:
	nop			;c034   ; gancho 1
	nop			;c035
	nop			;c036
	ret			;c037
L_C038:
	nop			;c038   ; gancho 2
	nop			;c039
	nop			;c03a
	ret			;c03b

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc03c..0xc047  (11 bytes)

; ----------------------------------------------------------------------
; 0xC03C la entrada leida (palanca y botones juntos), 0xC03D cada cuantos cuadros se lee (0xFF nunca), 0xC03E si se llama a 0x010C (SF), 0xC042 lo que devolvio SF en BC
; ----------------------------------------------------------------------
DATA_C03C:
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,0c3h,0f6h,0cdh	; c03c  ...........

; ======================================================================
; CODIGO 0xc047..0xc05f  (24 bytes)
; ======================================================================


L_C047:
	nop			;c047   ; gancho 3
	nop			;c048
	nop			;c049
	ret			;c04a
L_C04B:
	nop			;c04b   ; gancho 4
	nop			;c04c
	nop			;c04d
	ret			;c04e
L_C04F:
	nop			;c04f   ; gancho 5
	nop			;c050
	nop			;c051
	ret			;c052
L_C053:
	nop			;c053   ; gancho 6
	nop			;c054
	nop			;c055
	ret			;c056
L_C057:
	nop			;c057   ; gancho 7
	nop			;c058
	nop			;c059
	ret			;c05a
L_C05B:
	nop			;c05b   ; gancho 8
	nop			;c05c
	nop			;c05d
	ret			;c05e

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc05f..0xc600  (1441 bytes)

; ----------------------------------------------------------------------
; 12 bytes que la interrupcion guarda en 0xCE1B y devuelve al salir. Detras, hasta 0xC5FF, los seis canales y la pila de trabajo
; ----------------------------------------------------------------------
DATA_C05F:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c05f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c06f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c07f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c08f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c09f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c10f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c11f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c12f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c13f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c14f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c15f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c16f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c17f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c18f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c19f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c20f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c21f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c22f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c23f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c24f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c25f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c26f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c27f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c28f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c29f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c30f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c31f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c32f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c33f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c34f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c35f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c36f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c37f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c38f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c39f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c40f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c41f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c42f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c43f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c44f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c45f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c46f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c47f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c48f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c49f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c50f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c51f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c52f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c53f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c54f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c55f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c56f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c57f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c58f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c59f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ef  ................
	defb 000h	; c5ff

; ======================================================================
; CODIGO 0xc600..0xc698  (152 bytes)
; ======================================================================


volumen:		; Un paso de la envolvente de volumen: lo guarda en +14/+15, suma el volumen del canal (+5) y el general (0xC021) y lo recorta: menos de 0 = 0, 16..63 = 15, 64 o mas = 16 (la envolvente del PSG). Queda en 0xC06F
	call paso_envolvente		;c600   ; HL = la envolvente
	ld a,h			;c603   ; parte alta
	cp 010h		;c604
	jr c,L_C61E		;c606   ; menos de 0x10: vale
	or a			;c608
	jp m,L_C618		;c609   ; negativo
	cp 040h		;c60c   ; 0x10..0x3F
	jr c,L_C614		;c60e
	ld h,060h		;c610   ; 0x40..0x7F: 0x60
	jr L_C61E		;c612
L_C614:
	ld h,010h		;c614   ; se queda en 0x10
	jr L_C61E		;c616
L_C618:
	cp 0e0h		;c618   ; negativo: como mucho -0x20
	jr nc,L_C61E		;c61a   ; no tanto
	ld h,0e0h		;c61c   ; tope
L_C61E:
	ld (ix+014h),l		;c61e   ; el acumulado
	ld (ix+015h),h		;c621
	ld a,h			;c624
	add a,(ix+005h)		;c625   ; + volumen del canal
	ld h,a			;c628
	ld a,(0c021h)		;c629   ; + volumen general (fundido)
	add a,h			;c62c
	cp 010h		;c62d
	jr c,L_C642		;c62f   ; 0..15
	or a			;c631
	jp m,L_C641		;c632   ; negativo: 0
	cp 040h		;c635
	jr c,L_C63D		;c637   ; 16..63
	ld a,010h		;c639   ; 64 o mas: 16, la envolvente del PSG
	jr L_C642		;c63b
L_C63D:
	ld a,00fh		;c63d   ; 15
	jr L_C642		;c63f
L_C641:
	xor a			;c641   ; 0
L_C642:
	ld (0c06fh),a		;c642   ; el volumen que toca escribir
	ret			;c645
paso_envolvente:		; Un paso de una envolvente (IX+0x10, o IX+0x17 con IX corrido 7): entradas de 3 bytes (cuadros, palabra que se suma); cuadros 0xFF = salto (palabra relativa). +16 cuenta los cuadros. Devuelve HL = acumulado + paso
	ld a,(ix+016h)		;c646   ; cuadros que quedan
	or a			;c649
	jr z,L_C669		;c64a   ; 0: entrada sin fin
	dec a			;c64c
	jr nz,L_C669		;c64d   ; aun no se acaba
	ld l,(ix+012h)		;c64f   ; la entrada actual
	ld h,(ix+013h)		;c652
	inc hl			;c655   ; la siguiente
	inc hl			;c656
	inc hl			;c657
	ld a,(hl)			;c658
	inc a			;c659   ; 0xFF: salto
	jr nz,L_C662		;c65a
	inc hl			;c65c
	ld c,(hl)			;c65d   ; el desplazamiento
	inc hl			;c65e
	ld b,(hl)			;c65f
	inc hl			;c660
	add hl,bc			;c661   ; salta
L_C662:
	ld a,(hl)			;c662   ; sus cuadros
	ld (ix+012h),l		;c663   ; la entrada nueva
	ld (ix+013h),h		;c666
L_C669:
	ld (ix+016h),a		;c669   ; la cuenta
	ld l,(ix+012h)		;c66c   ; la entrada
	ld h,(ix+013h)		;c66f
	inc hl			;c672   ; saltando sus cuadros
	ld c,(hl)			;c673   ; lo que suma
	inc hl			;c674
	ld b,(hl)			;c675
	ld l,(ix+014h)		;c676   ; el acumulado
	ld h,(ix+015h)		;c679
	add hl,bc			;c67c   ; devuelve la suma
	ret			;c67d
altura:		; La envolvente de altura (campos +17..+1D) da la nota que suena; si cambia se calcula el periodo y se escribe, y si cambio el volumen tambien
	push ix		;c67e
	ld bc,00007h		;c680   ; IX + 7: los campos de altura
	add ix,bc		;c683
	call paso_envolvente		;c685   ; HL = nota + paso
	pop ix		;c688
	ld a,h			;c68a
	cp 070h		;c68b   ; menos de 0x70 o 0xC0 y mas: vale
	jr c,$+14		;c68d
	cp 0c0h		;c68f
	jr nc,$+10		;c691
	ld hl,0a000h		;c693   ; 0x70..0xBF: nota 0xA0 (silencio)
	jr $+5		;c696

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc698..0xc69b  (3 bytes)

; ----------------------------------------------------------------------
; ld hl,0xE000 al que nadie salta
; ----------------------------------------------------------------------
DATA_C698:
	defb 021h,000h,0e0h	; c698

; ======================================================================
; CODIGO 0xc69b..0xc75e  (195 bytes)
; ======================================================================


L_C69B:
	bit 1,(ix+00dh)		;c69b   ; ya pedida la nota
	jr nz,L_C6AD		;c69f
	ld a,l			;c6a1   ; la misma nota
	cp (ix+01bh)		;c6a2
	jr nz,L_C6AD		;c6a5   ; otra nota
	ld a,h			;c6a7
	cp (ix+01ch)		;c6a8   ; la misma octava
	jr z,L_C6BD		;c6ab   ; igual: solo el volumen
L_C6AD:
	ld (ix+01bh),l		;c6ad   ; la nota nueva
	ld (ix+01ch),h		;c6b0
	res 1,(ix+00dh)		;c6b3   ; escrita
	call periodo		;c6b7   ; nota -> periodo
	call pon_periodo		;c6ba   ; al PSG
L_C6BD:
	ld a,(0c06fh)		;c6bd   ; el volumen de este cuadro
	ld e,a			;c6c0
	bit 0,(ix+00dh)		;c6c1   ; hay que escribirlo
	jr nz,L_C6CB		;c6c5   ; pedido: escribirlo
	cp (ix+00ah)		;c6c7   ; el mismo: nada
	ret z			;c6ca
L_C6CB:
	res 0,(ix+00dh)		;c6cb   ; hecho
	ld (ix+00ah),e		;c6cf   ; el escrito
pon_volumen:		; Volumen E en el registro 8 + canal
	call canal		;c6d2   ; canal 0..2
	add a,008h		;c6d5   ; registro de volumen
	jp escribe_si_suena		;c6d7
mezclador_tonos:		; R7: tonos de los tres canales, sin ruido (deja los bits de los puertos)
	ld a,007h		;c6da
	call lee_psg		;c6dc   ; lee R7
	and 0f8h		;c6df   ; los puertos se quedan
	or 038h		;c6e1   ; ruidos fuera, tonos dentro
	ld e,a			;c6e3
	ld a,007h		;c6e4
escribe_psg:		; Registro A del PSG = E
	di			;c6e6
	out (0a0h),a		;c6e7   ; el registro
	push af			;c6e9   ; guarda el registro
	ld a,e			;c6ea   ; el valor
	di			;c6eb
	out (0a1h),a		;c6ec   ; el valor
	pop af			;c6ee
	ret			;c6ef
lee_psg:		; A = registro A del PSG
	out (0a0h),a		;c6f0
	in a,(0a2h)		;c6f2   ; lo lee
	ret			;c6f4
escribe_si_suena:		; Como escribe_psg, pero no si el canal esta callado (+0C)
	ld d,a			;c6f5
	ld a,(ix+00ch)		;c6f6   ; callado por un efecto
	or a			;c6f9
	ld a,d			;c6fa   ; el registro
	ret nz			;c6fb   ; callado: nada
	jp escribe_psg		;c6fc   ; lo escribe
silencio:		; Volumenes y envolvente a 0, mezclador a tonos y los periodos a 0 (registros 13 a 0)
	ld a,00dh		;c6ff   ; R13..R8 = 0
	ld e,000h		;c701
	ld b,006h		;c703
	call escribe_bajando		;c705
	call mezclador_tonos		;c708   ; mezclador
	ld a,006h		;c70b   ; R6..R0 = 0
	ld e,000h		;c70d
	ld b,007h		;c70f
escribe_bajando:		; B registros desde A hacia abajo, todos con E
	call escribe_psg		;c711
	dec a			;c714   ; el registro anterior
	djnz escribe_bajando		;c715   ; B veces
	ret			;c717
periodo:		; HL = nota (H) y fraccion (L) -> BC = periodo del PSG: la octava divide entre 2, la tabla 0xC75E da 12 notas con 8 pasos cada una. Nota 0x61 o mas: 0
	ld b,000h		;c718   ; octava
	ld a,h			;c71a
	cp 061h		;c71b   ; nota 0x61 o mas: silencio
	jr nc,L_C749		;c71d
L_C71F:
	cp 00ch		;c71f   ; quita octavas de 12
	jr c,L_C728		;c721
	inc b			;c723   ; una octava mas
	sub 00ch		;c724
	jr L_C71F		;c726
L_C728:
	rlc l		;c728   ; 3 bits de la fraccion
	rla			;c72a
	rlc l		;c72b
	rla			;c72d
	rlc l		;c72e
	rla			;c730
	sla a		;c731   ; x2: palabras
	ld hl,0c75eh		;c733   ; la tabla de periodos
	add a,l			;c736   ; + la nota
	ld l,a			;c737
	jr nc,L_C73B		;c738
	inc h			;c73a
L_C73B:
	ld a,b			;c73b   ; el periodo de la octava 0
	ld c,(hl)			;c73c
	inc hl			;c73d
	ld b,(hl)			;c73e
	or a			;c73f   ; octava 0
	ret z			;c740
L_C741:
	srl b		;c741   ; /2 por octava
	rr c		;c743
	dec a			;c745
	jr nz,L_C741		;c746
	ret			;c748
L_C749:
	ld bc,00000h		;c749   ; silencio: periodo 0
	ret			;c74c
pon_periodo:		; BC al periodo del canal (registros 2*canal y 2*canal+1)
	call canal		;c74d   ; canal
	rlca			;c750   ; x2
	ld e,c			;c751   ; parte baja
	push af			;c752
	push bc			;c753
	call escribe_si_suena		;c754   ; registro bajo
	pop bc			;c757
	pop af			;c758
	inc a			;c759   ; registro alto
	ld e,b			;c75a   ; parte alta
	jp escribe_si_suena		;c75b

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc75e..0xc81e  (192 bytes)

; ----------------------------------------------------------------------
; Tabla de periodos: 96 palabras, 12 notas de la octava mas grave con 8 pasos de afinacion cada una (0x0D5E = do)
; ----------------------------------------------------------------------
DATA_C75E:
	defb 05eh,00dh,045h,00dh,02ch,00dh,014h,00dh,0fch,00ch,0e4h,00ch,0cch,00ch,0b5h,00ch	; c75e  ^.E.,...........
	defb 09dh,00ch,086h,00ch,06fh,00ch,058h,00ch,041h,00ch,02bh,00ch,014h,00ch,0feh,00bh	; c76e  ....o.X.A.+.....
	defb 0e8h,00bh,0d2h,00bh,0bch,00bh,0a7h,00bh,091h,00bh,07ch,00bh,067h,00bh,052h,00bh	; c77e  ..........|.g.R.
	defb 03dh,00bh,028h,00bh,014h,00bh,0ffh,00ah,0ebh,00ah,0d7h,00ah,0c3h,00ah,0afh,00ah	; c78e  =.(.............
	defb 09ch,00ah,088h,00ah,075h,00ah,061h,00ah,04eh,00ah,03bh,00ah,028h,00ah,016h,00ah	; c79e  ....u.a.N...(...
	defb 003h,00ah,0f1h,009h,0deh,009h,0cch,009h,0bah,009h,0a8h,009h,096h,009h,085h,009h	; c7ae  ................
	defb 073h,009h,062h,009h,051h,009h,03fh,009h,02eh,009h,01dh,009h,00dh,009h,0fch,008h	; c7be  s.b.Q.?.........
	defb 0ebh,008h,0dbh,008h,0cbh,008h,0bah,008h,0aah,008h,09ah,008h,08bh,008h,07bh,008h	; c7ce  ..............{.
	defb 06bh,008h,05ch,008h,04ch,008h,03dh,008h,02eh,008h,01fh,008h,010h,008h,001h,008h	; c7de  k.\.L.=.........
	defb 0f2h,007h,0e4h,007h,0d5h,007h,0c7h,007h,0b8h,007h,0aah,007h,09ch,007h,08eh,007h	; c7ee  ................
	defb 080h,007h,072h,007h,064h,007h,057h,007h,049h,007h,03ch,007h,02fh,007h,021h,007h	; c7fe  ..r.d.W.I.<./.!.
	defb 014h,007h,007h,007h,0fah,006h,0edh,006h,0e1h,006h,0d4h,006h,0c7h,006h,0bbh,006h	; c80e  ................

; ======================================================================
; CODIGO 0xc81e..0xcbaf  (913 bytes)
; ======================================================================


tic_canal:		; El tic de un canal: si esta acabado, nada; si la nota sigue, cuenta; si no, lee ordenes hasta la siguiente nota (12 como mucho por cuadro)
	ld a,00ch		;c81e
	ld (0c070h),a		;c820   ; tope de ordenes
L_C823:
	ld a,(ix+009h)		;c823   ; canal acabado
	or a			;c826
	ret nz			;c827
	ld a,(ix+003h)		;c828   ; la nota sigue sonando
	or a			;c82b
	jp nz,cuenta_nota		;c82c
	ld hl,0c070h		;c82f   ; demasiadas ordenes: lo deja aqui
	dec (hl)			;c832
	jp z,cuenta_nota		;c833
	ld l,(ix+000h)		;c836   ; la orden
	ld h,(ix+001h)		;c839
	ld a,(hl)			;c83c
	call orden		;c83d   ; la hace
	call avanza		;c840   ; la siguiente
	jr L_C823		;c843
parametro:		; E = el byte siguiente de la partitura
	inc hl			;c845   ; siguiente byte
	ld e,(hl)			;c846   ; el parametro
avanza:		; +0/+1 + 1
	inc (ix+000h)		;c847   ; puntero + 1
	ret nz			;c84a
	inc (ix+001h)		;c84b   ; acarreo
	ret			;c84e
orden:		; Reparte una orden: 0x00-0x5F nota, 0x60-0x6F volumen, 0x70-0x7F instrumento, 0x80 suelta, 0x81 canal por defecto, 0x82-0x9F con parametro, 0xA0-0xFF sin el
	cp 060h		;c84f   ; 00-5F: nota
	jp c,nota		;c851
	cp 070h		;c854   ; 60-6F: volumen
	jp c,volumen_canal		;c856
	cp 080h		;c859   ; 70-7F: instrumento
	jp c,instrumento		;c85b
	jp z,suelta_ya		;c85e   ; 80: suelta la nota
	cp 082h		;c861   ; 81: canal como al empezar
	jp c,canal_inicial		;c863
	cp 0a0h		;c866   ; A0-FF
	jp nc,orden_a0		;c868
	call parametro		;c86b   ; el parametro en E
	cp 082h		;c86e   ; 82: largo
	jr z,largo		;c870
	cp 084h		;c872   ; 83: proporcion sonada
	jr c,proporcion		;c874
	jr z,transporte		;c876   ; 84: transporte
	cp 086h		;c878   ; 85: afinacion fina
	jr c,afina		;c87a
	jr z,ruido		;c87c   ; 86: ruido durante E cuadros
	cp 088h		;c87e   ; 87: periodo del ruido
	jr c,periodo_ruido		;c880
	jp z,repite		;c882   ; 88: empieza repeticion de E veces
	cp 08ah		;c885   ; 89: divisor de tempo
	jr c,tempo		;c887
	jr z,mas_ruido		;c889   ; 8A: ruido + E
	cp 08ch		;c88b   ; 8B: volumen + E
	jr c,mas_volumen		;c88d
	jr z,mas_transporte		;c88f   ; 8C: transporte + E
	cp 08eh		;c891   ; 8D: largo + E
	jr c,mas_largo		;c893
	jr z,nota_ruido		;c895   ; 8E: nota de ruido
	cp 090h		;c897   ; 8F: forma de la envolvente (R13)
	jp c,forma_envolvente		;c899
	jp z,periodo_envolvente		;c89c   ; 90: periodo de la envolvente
	cp 09eh		;c89f   ; 9E: llamada
	jp z,llamada		;c8a1
	jp salto		;c8a4   ; el resto: salto
largo:		; 82: largo de nota
	ld (ix+002h),e		;c8a7   ; +2
	ret			;c8aa
proporcion:		; 83: cuanto suena de la nota (x/256)
	ld (ix+006h),e		;c8ab   ; +6
	ret			;c8ae
transporte:		; 84
	ld (ix+008h),e		;c8af   ; +8
	ret			;c8b2
afina:		; 85
	ld (ix+007h),e		;c8b3   ; +7
	ret			;c8b6
periodo_ruido:		; 87: periodo del ruido; al PSG si no estan los efectos tocando el ruido
	ld a,e			;c8b7   ; el periodo
	ld (0c071h),a		;c8b8   ; guardado
	ld a,(0c072h)		;c8bb   ; lo lleva otro
	or a			;c8be
	ret nz			;c8bf
	ld a,006h		;c8c0   ; R6
	jp escribe_psg		;c8c2   ; al PSG
tempo:		; 89: el canal pierde un cuadro cada E
	ld (ix+00eh),e		;c8c5   ; cada cuantos cuadros
	ld (ix+00fh),e		;c8c8   ; la cuenta
	ret			;c8cb
nota_ruido:		; 8E: suelta la nota y pone ruido
	push de			;c8cc
	call suelta		;c8cd   ; la nota a silencio
	pop de			;c8d0
ruido:		; 86: ruido durante E cuadros en este canal
	ld (ix+00bh),e		;c8d1   ; duracion
	ld a,(0c072h)		;c8d4   ; el ruido es de otro
	or a			;c8d7
	ret nz			;c8d8
	ld a,(0c071h)		;c8d9   ; el periodo
	ld e,a			;c8dc
	ld a,006h		;c8dd   ; R6
	call escribe_psg		;c8df
	call bit_ruido		;c8e2   ; bit de ruido del canal
	cpl			;c8e5   ; a 0 = encendido
	and c			;c8e6
pon_mezclador:		; R7 = A
	ld e,a			;c8e7
	ld a,007h		;c8e8   ; R7
	jp escribe_psg		;c8ea
mas_ruido:		; 8A
	ld a,(0c071h)		;c8ed   ; el periodo
	add a,e			;c8f0   ; + E
	ld e,a			;c8f1
	jr periodo_ruido		;c8f2   ; al PSG
mas_volumen:		; 8B
	ld a,(ix+005h)		;c8f4   ; volumen
	add a,e			;c8f7   ; + E
	ld (ix+005h),a		;c8f8
	ret			;c8fb
mas_transporte:		; 8C
	ld a,(ix+008h)		;c8fc   ; transporte
	add a,e			;c8ff   ; + E
	ld (ix+008h),a		;c900
	ret			;c903
mas_largo:		; 8D
	ld a,(ix+002h)		;c904   ; largo
	add a,e			;c907   ; + E
	ld (ix+002h),a		;c908
	ret			;c90b
orden_a0:		; A0-AF largo de tabla, B0-B1 dueno del ruido, B2-B3 nada, B4-BB callar o soltar al companero, BC fin de repeticion, BD vuelta de llamada, BE suelta, BF-FF fin del canal
	cp 0b0h		;c90c   ; A0-AF
	jp c,largo_tabla		;c90e
	cp 0b2h		;c911   ; B0-B1
	jr c,dueno_ruido		;c913
	cp 0b4h		;c915   ; B2-B3
	jp c,nada		;c917
	cp 0bch		;c91a   ; B4-BB
	jp c,companero		;c91c
	jp z,fin_repite		;c91f   ; BC
	cp 0beh		;c922   ; BD
	jp c,vuelta		;c924
	jp z,suelta		;c927   ; BE
	call calla_canal		;c92a   ; BF-FF: el canal acaba
	xor a			;c92d
	call companero		;c92e   ; y suelta a su companero
	ld (ix+009h),001h		;c931   ; acabado
	ret			;c935
nada:		; B2-B3: no hace nada (resto)
	and 001h		;c936   ; resto sin efecto
	push ix		;c938
	di			;c93a
	di			;c93b
	pop ix		;c93c
	ret			;c93e
bit_ruido:		; C = R7 sin los ruidos; A = el bit de ruido de este canal
	ld a,007h		;c93f
	call lee_psg		;c941   ; R7
	and 0f8h		;c944   ; sin los ruidos
	ld c,a			;c946   ; en C
	ld b,004h		;c947   ; bit 3
	call canal		;c949   ; canal 0..2
L_C94C:
	sla b		;c94c   ; uno por canal
	sub 001h		;c94e   ; un bit por canal
	jr nc,L_C94C		;c950
	ld a,b			;c952
	and 038h		;c953   ; bits 3..5
	ret			;c955
calla_canal:		; Periodo y volumen del canal a 0 y su ruido fuera
	ld bc,00000h		;c956
	call pon_periodo		;c959   ; periodo 0
	ld e,000h		;c95c
	call pon_volumen		;c95e   ; volumen 0
quita_ruido:		; Apaga el ruido de este canal (si el ruido es suyo)
	ld a,(0c072h)		;c961   ; el ruido es de otro
	or a			;c964
	ret nz			;c965
	call bit_ruido		;c966   ; este canal
	or c			;c969   ; a 1 = apagado
	jp pon_mezclador		;c96a
dueno_ruido:		; B0-B1: 0xC072 = bit 0 (con 1 los canales de musica no tocan el ruido)
	and 001h		;c96d   ; 0 musica, 1 efectos
	ld (0c072h),a		;c96f   ; el dueno
	jp mezclador_tonos		;c972   ; ruido fuera
canal:		; A = canal del PSG (0xC06E entre 0 y 2)
	ld a,(0c06eh)		;c975
L_C978:
	cp 003h		;c978   ; de 0 a 2
	ret c			;c97a
	sub 003h		;c97b   ; los efectos van de 3 a 5
	jr L_C978		;c97d
companero:		; El canal de musica y el de efectos que comparten canal del PSG: el companero +0C = A&1 (y todo a reescribir), este = el contrario
	and 001h		;c97f   ; callado o no
	ld c,a			;c981
	push ix		;c982
	pop hl			;c984
	ld de,0c0edh		;c985   ; efectos o musica
	and a			;c988
	sbc hl,de		;c989   ; IX - 0xC0ED
	ld de,00078h		;c98b   ; musica: el companero 0x78 mas alla
	jr c,L_C993		;c98e
	ld de,0ff88h		;c990   ; efectos: 0x78 mas aca
L_C993:
	push ix		;c993
	add ix,de		;c995
	ld (ix+00ch),c		;c997   ; callado o no
	ld (ix+00dh),0ffh		;c99a   ; a reescribir
	pop ix		;c99e
	ld a,c			;c9a0
	xor 001h		;c9a1
	ld (ix+00ch),a		;c9a3   ; este, al reves
	ret			;c9a6
suelta:		; BE: la nota a 0x80 (silencio) y envolventes de nuevo
	ld (ix+01bh),000h		;c9a7   ; nota 0x80
	ld (ix+01ch),080h		;c9ab   ; silencio
	jr L_C9CA		;c9af   ; y envolventes de nuevo
largo_tabla:		; A0-AF: largo de nota de la tabla 0xCE27
	ld hl,0ce27h		;c9b1   ; la tabla de largos
	and 00fh		;c9b4   ; A0..AF
	ld c,a			;c9b6
	ld b,000h		;c9b7
	add hl,bc			;c9b9
	ld e,(hl)			;c9ba   ; el largo
	jp largo		;c9bb   ; al canal
nota:		; 00-5F: nota + transporte, afinacion, envolventes al principio, largo y cuando se suelta (largo x proporcion / 256 + 2)
	add a,(ix+008h)		;c9be   ; nota + transporte
	ld (ix+01ch),a		;c9c1
	ld a,(ix+007h)		;c9c4   ; la afinacion
	ld (ix+01bh),a		;c9c7
L_C9CA:
	xor a			;c9ca   ; volumen acumulado a 0
	ld (ix+014h),a		;c9cb
	ld (ix+015h),a		;c9ce
	ld l,(ix+010h)		;c9d1   ; envolvente de volumen al principio
	ld h,(ix+011h)		;c9d4
	ld (ix+012h),l		;c9d7
	ld (ix+013h),h		;c9da
	ld a,(hl)			;c9dd   ; sus cuadros
	ld (ix+016h),a		;c9de
	ld l,(ix+017h)		;c9e1   ; la de altura al principio
	ld h,(ix+018h)		;c9e4
	ld (ix+019h),l		;c9e7
	ld (ix+01ah),h		;c9ea
	ld a,(hl)			;c9ed   ; sus cuadros
	ld (ix+01dh),a		;c9ee
	ld a,(ix+002h)		;c9f1   ; el largo
	ld (ix+003h),a		;c9f4
	ld c,a			;c9f7
	ld a,(ix+006h)		;c9f8   ; la proporcion
	or a			;c9fb   ; 0: sin soltar
	jr z,L_CA18		;c9fc
	ld b,000h		;c9fe
	ld hl,00000h		;ca00   ; producto
L_CA03:
	or a			;ca03   ; largo x proporcion
	jr z,L_CA11		;ca04
	srl a		;ca06   ; bit a bit
	jr nc,L_CA0B		;ca08
	add hl,bc			;ca0a   ; suma
L_CA0B:
	sla c		;ca0b   ; el siguiente doble
	rl b		;ca0d
	jr L_CA03		;ca0f
L_CA11:
	ld a,h			;ca11   ; /256 + 2
	add a,002h		;ca12
	jr nc,L_CA18		;ca14   ; no pasa de 255
	ld a,0ffh		;ca16
L_CA18:
	ld (ix+004h),a		;ca18   ; cuando se suelta
	ld a,0ffh		;ca1b   ; todo a escribir
	ld (ix+00dh),a		;ca1d
	ret			;ca20
forma_envolvente:		; 8F: R13 = E
	ld a,00dh		;ca21   ; R13
	jp escribe_psg		;ca23   ; forma
periodo_envolvente:		; 90: el periodo de la nota E a R11/R12
	ld h,e			;ca26   ; la nota del parametro
	ld l,000h		;ca27
	call periodo		;ca29   ; su periodo
	push bc			;ca2c
	ld a,00bh		;ca2d   ; R11
	ld e,c			;ca2f
	call escribe_psg		;ca30
	pop bc			;ca33
	ld a,00ch		;ca34   ; R12
	ld e,b			;ca36
	jp escribe_psg		;ca37
cuenta_nota:		; La nota sigue: tempo, soltar, duracion, ruido y las dos envolventes
	dec (ix+00fh)		;ca3a   ; divisor de tempo
	jr nz,L_CA47		;ca3d
	ld a,(ix+00eh)		;ca3f   ; se lo salta este cuadro
	ld (ix+00fh),a		;ca42
	jr L_CA5C		;ca45
L_CA47:
	dec (ix+004h)		;ca47   ; hora de soltar
	call z,suelta_env		;ca4a
	dec (ix+003h)		;ca4d   ; duracion
	ld a,(ix+00bh)		;ca50   ; ruido con duracion
	or a			;ca53
	jr z,L_CA5C		;ca54
	dec (ix+00bh)		;ca56
	call z,quita_ruido		;ca59   ; se acaba el ruido
L_CA5C:
	call volumen		;ca5c   ; volumen
	call altura		;ca5f   ; altura
	ret			;ca62
suelta_ya:		; 80: silencio de un largo; suelta ya
	ld a,(ix+002h)		;ca63   ; duracion
	ld (ix+003h),a		;ca66
	ld (ix+004h),000h		;ca69   ; soltar ya
suelta_env:		; Las dos envolventes pasan a su parte de soltar
	call al_soltar		;ca6d   ; la de volumen
	push ix		;ca70
	ld bc,00007h		;ca72   ; IX + 7
	add ix,bc		;ca75
	call al_soltar		;ca77   ; la de altura
	pop ix		;ca7a
	ret			;ca7c
al_soltar:		; Avanza la envolvente hasta la entrada 0 (empieza la parte de soltar)
	ld l,(ix+012h)		;ca7d   ; la entrada actual
	ld h,(ix+013h)		;ca80
L_CA83:
	ld a,(hl)			;ca83   ; cuadros
	or a			;ca84   ; 0: aqui
	jr z,L_CA90		;ca85
	inc hl			;ca87   ; la siguiente
	inc hl			;ca88
	inc hl			;ca89
	inc a			;ca8a   ; no es salto
	jr nz,L_CA83		;ca8b
	ld a,(hl)			;ca8d   ; despues del salto
	or a			;ca8e
	ret nz			;ca8f   ; no hay parte de soltar
L_CA90:
	ld (ix+016h),000h		;ca90   ; cuenta a 0
	ld (ix+012h),l		;ca94   ; desde aqui
	ld (ix+013h),h		;ca97
	inc hl			;ca9a
	inc hl			;ca9b
	inc hl			;ca9c
	ld a,(hl)			;ca9d   ; no sube por encima de lo que hay
	cp (ix+015h)		;ca9e
	ret nc			;caa1
	ld (ix+015h),a		;caa2
	ret			;caa5
volumen_canal:		; 60-6F: volumen del canal = A - 0x6F
	sub 06fh		;caa6   ; 1..16
	ld (ix+005h),a		;caa8   ; volumen del canal
	ret			;caab
instrumento:		; 70-7F: las dos envolventes del instrumento A&0F (tabla 0xCE37, dos desplazamientos por instrumento)
	and 00fh		;caac   ; instrumento 0..15
	rlca			;caae   ; x4
	rlca			;caaf
	ld c,a			;cab0
	ld b,000h		;cab1
	ld hl,0ce37h		;cab3   ; la tabla de instrumentos
	add hl,bc			;cab6
	ld e,(hl)			;cab7   ; desplazamiento de la de volumen
	inc hl			;cab8
	ld d,(hl)			;cab9
	inc hl			;caba
	push hl			;cabb
	add hl,de			;cabc   ; relativo a la tabla
	dec hl			;cabd
	dec hl			;cabe
	ld (ix+010h),l		;cabf   ; su principio
	ld (ix+011h),h		;cac2
	pop hl			;cac5
	ld e,(hl)			;cac6   ; el de la de altura
	inc hl			;cac7
	ld d,(hl)			;cac8
	dec hl			;cac9
	add hl,de			;caca
	ld (ix+017h),l		;cacb   ; su principio
	ld (ix+018h),h		;cace
	ret			;cad1
saca:		; Saca de la pila del canal: A = cuenta, DE = direccion (y la deja libre)
	call hueco		;cad2   ; la entrada de arriba
	inc hl			;cad5
	inc hl			;cad6
	inc hl			;cad7
	ld a,(hl)			;cad8   ; la cuenta
	inc hl			;cad9
	ld e,(hl)			;cada   ; la direccion
	ld (hl),000h		;cadb   ; libre
	inc hl			;cadd
	ld d,(hl)			;cade
	ld (hl),000h		;cadf
	ret			;cae1
mete:		; Mete en la pila del canal A = cuenta y DE = direccion
	call hueco		;cae2   ; el hueco
	ld (hl),a			;cae5   ; la cuenta
	inc hl			;cae6
	ld (hl),e			;cae7   ; la direccion
	inc hl			;cae8
	ld (hl),d			;cae9
	ret			;caea
hueco:		; HL = la entrada de la pila de mas arriba que este en uso (o la de debajo)
	push af			;caeb
	push ix		;caec   ; el canal
	pop hl			;caee
	ld bc,00028h		;caef   ; el final del canal
	add hl,bc			;caf2
	ld b,004h		;caf3   ; cuatro entradas
L_CAF5:
	dec hl			;caf5   ; la direccion de la entrada
	ld a,(hl)			;caf6
	dec hl			;caf7
	or (hl)			;caf8
	dec hl			;caf9
	or a			;cafa   ; libre
	jr z,L_CAFF		;cafb   ; la primera libre desde arriba
	djnz L_CAF5		;cafd
L_CAFF:
	pop af			;caff
	ret			;cb00
repite:		; 88: empieza una repeticion de E veces
	ld a,e			;cb01   ; las veces
	ld e,(ix+000h)		;cb02   ; la vuelta: el puntero
	ld d,(ix+001h)		;cb05
	jp mete		;cb08   ; a la pila
fin_repite:		; BC: una vuelta menos; si quedan, vuelve al principio
	call saca		;cb0b
	dec a			;cb0e   ; era la ultima
	ret z			;cb0f
	ld (ix+000h),e		;cb10   ; vuelve
	ld (ix+001h),d		;cb13
	jp mete		;cb16   ; y otra vez a la pila
llamada:		; 9E: guarda la vuelta y salta
	push hl			;cb19   ; llamada
	push de			;cb1a
	ld e,(ix+000h)		;cb1b   ; la vuelta
	ld d,(ix+001h)		;cb1e
	xor a			;cb21   ; sin cuenta
	inc de			;cb22   ; detras del parametro
	call mete		;cb23   ; a la pila
	pop de			;cb26
	pop hl			;cb27
salto:		; 91-9D, 9F: salto relativo de 16 bits
	push de			;cb28   ; parte baja
	call parametro		;cb29   ; parte alta
	pop hl			;cb2c
	ld h,e			;cb2d   ; desplazamiento
	ld e,(ix+000h)		;cb2e
	ld d,(ix+001h)		;cb31
	add hl,de			;cb34   ; + puntero
	ld (ix+000h),l		;cb35   ; el puntero nuevo
	ld (ix+001h),h		;cb38
	ret			;cb3b
vuelta:		; BD: vuelve de la llamada
	call saca		;cb3c   ; la direccion guardada
	ld (ix+000h),e		;cb3f   ; el puntero
	ld (ix+001h),d		;cb42
	ret			;cb45
calla_todo:		; Calla: estado a 0, canal 0 por defecto copiado a los otros cinco, PSG en silencio
	push ix		;cb46
	push hl			;cb48
	di			;cb49
	ld hl,0c06ch		;cb4a   ; 0xC06C..0xC074 a 0
	ld de,0c06dh		;cb4d
	ld bc,00008h		;cb50
	ld (hl),000h		;cb53
	ldir		;cb55
	ld hl,0c022h		;cb57   ; callando
	set 6,(hl)		;cb5a
	xor a			;cb5c
	ld (0c06eh),a		;cb5d
	ld ix,0c075h		;cb60   ; canal 0
	call canal_parado		;cb64
	di			;cb67
	ld hl,0c075h		;cb68   ; copiado a los otros cinco
	ld de,0c09dh		;cb6b
	ld bc,000c8h		;cb6e
	ldir		;cb71
	call silencio		;cb73   ; PSG en silencio
	di			;cb76
	ld hl,0c022h		;cb77   ; ya
	res 6,(hl)		;cb7a
	pop hl			;cb7c
	pop ix		;cb7d
	ret			;cb7f
canal_inicial:		; El canal como al empezar (38 bytes de 0xCBB1 desde +2), callado y con el instrumento 0
	push ix		;cb80
	pop de			;cb82
	inc de			;cb83
	inc de			;cb84
	ld hl,0cbb1h		;cb85   ; los valores de salida
	ld bc,00026h		;cb88
	ldir		;cb8b   ; copiado
	xor a			;cb8d
	ld (0c072h),a		;cb8e   ; el ruido es de la musica
	call calla_canal		;cb91   ; callado
	di			;cb94
	xor a			;cb95
	jp instrumento		;cb96   ; instrumento 0
canal_parado:		; El canal inicial y acabado
	call canal_inicial		;cb99
	ld a,001h		;cb9c   ; acabado
	ld (ix+009h),a		;cb9e
	ret			;cba1
canal_siguiente:		; 0xC06E + 1, de 0 a 2
	ld a,(0c06eh)		;cba2   ; el canal del PSG
	inc a			;cba5
	cp 003h		;cba6   ; de 0 a 2
	jr c,L_CBAB		;cba8
	xor a			;cbaa
L_CBAB:
	ld (0c06eh),a		;cbab
	ret			;cbae

; ----------------------------------------------------------------------
; DATOS sin identificar  0xcbaf..0xcbdf  (48 bytes)
DATA_CBAF:
	defb 000h,000h	; cbaf

; ----------------------------------------------------------------------
; Los valores de salida de un canal (desde +2)
; ----------------------------------------------------------------------
	defb 040h,000h,000h,000h,0c0h,000h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h	; cbb1  @...............
	defb 0cfh,0cbh,0ffh,0ffh,000h,000h,000h,0cfh,0cbh,0ffh,0ffh,000h,000h,000h,000h,000h	; cbc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cbd1  ..............

; ======================================================================
; CODIGO 0xcbdf..0xccd2  (243 bytes)
; ======================================================================


toca_pieza:		; 0xC009: calla y toca HL en los tres canales de musica
	call calla_todo		;cbdf   ; primero calla
toca_tres:		; 0xC00C
	ld b,003h		;cbe2   ; tres canales
desde_musica:		; IX = el primer canal de musica
	ld ix,0c075h		;cbe4   ; los de musica
	jr arranca		;cbe8
toca_seis_c:		; 0xC012
	call calla_todo		;cbea   ; calla
	ld b,006h		;cbed   ; seis canales
	jr desde_musica		;cbef
toca_efecto:		; 0xC00F: los tres canales de efectos
	ld ix,0c0edh		;cbf1   ; los de efectos
	ld b,003h		;cbf5   ; tres
arranca:		; B canales desde IX: HL = una palabra por canal (0 = no se toca, 0xFFFF = se para, otra = desplazamiento a su partitura)
	di			;cbf7
	xor a			;cbf8
	ld (0c06eh),a		;cbf9   ; canal 0 del PSG
L_CBFC:
	di			;cbfc
	ld a,(0c022h)		;cbfd   ; arrancando
	set 3,a		;cc00
	ld (0c022h),a		;cc02
	push bc			;cc05
	ld e,(hl)			;cc06   ; la palabra del canal
	inc hl			;cc07
	ld d,(hl)			;cc08
	inc hl			;cc09
	push hl			;cc0a
	ld a,d			;cc0b
	or e			;cc0c
	jr z,L_CC33		;cc0d   ; 0: este no
	ld a,d			;cc0f
	and e			;cc10
	inc a			;cc11   ; 0xFFFF: lo para
	jr nz,L_CC19		;cc12
	call canal_parado		;cc14   ; parado
	jr L_CC33		;cc17
L_CC19:
	add hl,de			;cc19   ; su partitura
	dec hl			;cc1a
	dec hl			;cc1b
	push hl			;cc1c
	call canal_inicial		;cc1d   ; el canal inicial
	call calla_canal		;cc20   ; sin sonar
	call mezclador_tonos		;cc23   ; tonos
	di			;cc26
	ld a,001h		;cc27   ; calla al companero
	call companero		;cc29
	pop hl			;cc2c
	ld (ix+000h),l		;cc2d   ; el puntero
	ld (ix+001h),h		;cc30
L_CC33:
	ld bc,00028h		;cc33   ; el canal siguiente
	add ix,bc		;cc36
	call canal_siguiente		;cc38
	pop hl			;cc3b
	pop bc			;cc3c
	djnz L_CBFC		;cc3d   ; B canales
	ld a,(0c022h)		;cc3f   ; ya
	res 3,a		;cc42
	ld (0c022h),a		;cc44
	ret			;cc47
tic:		; El tic de la musica (cada interrupcion): si no hay pausa, todos los canales
	di			;cc48
	push af			;cc49
	ld hl,0c022h		;cc4a
	ld a,(hl)			;cc4d
	or a			;cc4e   ; pausa o trabajando
	jr nz,L_CC5F		;cc4f
	set 1,(hl)		;cc51   ; en el tic
	push hl			;cc53
	call tic_seis		;cc54   ; los seis canales
	ld a,00bh		;cc57   ; R11
	call lee_psg		;cc59   ; lectura que no se usa
	pop hl			;cc5c
	res 1,(hl)		;cc5d   ; fuera del tic
L_CC5F:
	pop af			;cc5f
	ret			;cc60
tic_tres:		; Desde el canal 0 del PSG
	xor a			;cc61   ; canal 0 del PSG
	ld (0c06eh),a		;cc62
tic_uno:		; Un canal y el siguiente
	call tic_canal		;cc65   ; un canal
	ld hl,0c06eh		;cc68   ; canal del PSG + 1
	inc (hl)			;cc6b
	ld bc,00028h		;cc6c   ; el siguiente canal
	add ix,bc		;cc6f
	ret			;cc71
tic_seis:		; Los tres de musica (con su periodo de ruido 0xC073) y los tres de efectos (0xC074); despues el fundido
	ld a,(0c073h)		;cc72   ; el ruido de la musica
	ld (0c071h),a		;cc75
	ld ix,0c075h		;cc78   ; musica
	call tic_tres		;cc7c
	call tic_uno		;cc7f
	call tic_uno		;cc82
	ld a,(0c071h)		;cc85   ; guarda su ruido
	ld (0c073h),a		;cc88
	ld hl,0c072h		;cc8b   ; ahora los efectos
	ld a,(hl)			;cc8e
	xor 001h		;cc8f
	ld (hl),a			;cc91
	push hl			;cc92
	ld a,(0c074h)		;cc93   ; su ruido
	ld (0c071h),a		;cc96
	call tic_tres		;cc99   ; efectos
	call tic_uno		;cc9c
	call tic_uno		;cc9f
	ld a,(0c071h)		;cca2   ; guarda su ruido
	ld (0c074h),a		;cca5
	pop hl			;cca8
	ld a,(hl)			;cca9
	xor 001h		;ccaa
	ld (hl),a			;ccac   ; otra vez musica
	ld hl,(0c01eh)		;ccad   ; fundido
	ld a,h			;ccb0   ; hay fundido
	or l			;ccb1
	jr z,L_CCD1		;ccb2
	ld hl,(0c020h)		;ccb4   ; volumen general + paso
	ld bc,(0c01eh)		;ccb7
	add hl,bc			;ccbb
	ld a,h			;ccbc
	bit 7,a		;ccbd   ; positivo: acaba el fundido
	jr nz,L_CCC9		;ccbf
	ld hl,00000h		;ccc1   ; volumen general a 0
	ld (0c01eh),hl		;ccc4   ; fundido acabado
	jr L_CCCE		;ccc7
L_CCC9:
	cp 0f4h		;ccc9   ; por debajo de -12: calla todo
	jp c,calla_todo		;cccb
L_CCCE:
	ld (0c020h),hl		;ccce   ; el volumen general
L_CCD1:
	ret			;ccd1

; ----------------------------------------------------------------------
; DATOS sin identificar  0xccd2..0xccd3  (1 bytes)
DATA_CCD2:
	defb 0c9h	; ccd2

; ======================================================================
; CODIGO 0xccd3..0xcdca  (247 bytes)
; ======================================================================


quita_pausa:		; Todos los canales a reescribir y fuera la pausa
	di			;ccd3
	ld hl,0c082h		;ccd4   ; +0D del canal 0
	ld b,006h		;ccd7   ; seis canales
	ld de,00028h		;ccd9
L_CCDC:
	ld (hl),0ffh		;ccdc   ; todo a reescribir
	add hl,de			;ccde
	djnz L_CCDC		;ccdf
	xor a			;cce1   ; sin pausa
	ld (0c022h),a		;cce2
	ret			;cce5
pon_pausa:		; Pausa y silencio
	di			;cce6
	ld a,001h		;cce7   ; pausa
	ld (0c022h),a		;cce9
	jp silencio		;ccec   ; PSG callado
todos_acabados:		; A = +9 de los seis canales juntos (AND)
	di			;ccef
	ld hl,0c07eh		;ccf0   ; +9 del canal 0
	ld a,(hl)			;ccf3
	ld de,00028h		;ccf4
	ld b,005h		;ccf7   ; y los otros cinco
L_CCF9:
	add hl,de			;ccf9
	and (hl)			;ccfa   ; juntos
	djnz L_CCF9		;ccfb
	or a			;ccfd
	ret			;ccfe
estado_vdp:		; Lee el registro de estado A del VDP (R15 = A)
	push bc			;ccff
	ld b,a			;cd00   ; el registro de estado
	ld a,(0d035h)		;cd01   ; puerto 0x99
	ld c,a			;cd04
	out (c),b		;cd05
	ld a,08fh		;cd07   ; R15
	out (c),a		;cd09
	nop			;cd0b
	in a,(c)		;cd0c   ; S#n
	pop bc			;cd0e
	ret			;cd0f
interrupcion:		; La interrupcion del juego: guarda todo, lee S#0, tic de la musica y cuentas; si 0xC06B = 0, el gancho de SF, las cuentas de 0xC041, los diez ganchos y la entrada cada 0xC03D cuadros (0x010F palanca, 0x0112 botones)
	di			;cd10   ; guarda todos los registros
	push af			;cd11
	push bc			;cd12
	push de			;cd13
	push hl			;cd14
	push ix		;cd15
	push iy		;cd17
	exx			;cd19   ; y los alternativos
	ex af,af'			;cd1a
	push af			;cd1b
	push bc			;cd1c
	push de			;cd1d
	push hl			;cd1e
	exx			;cd1f
	ex af,af'			;cd20
	ld a,i		;cd21   ; guarda I
	ld (0cdceh),a		;cd23
	ld bc,0000ch		;cd26   ; guarda 0xC05F..0xC06A
	ld hl,0c05fh		;cd29
	ld de,0ce1bh		;cd2c
	ldir		;cd2f
	xor a			;cd31   ; S#0: atiende al VDP
	call estado_vdp		;cd32
	call tic		;cd35   ; musica
	call cuentas		;cd38   ; cuentas
	ld a,(0c06bh)		;cd3b   ; solo musica
	or a			;cd3e
	jr nz,L_CDA8		;cd3f
	ld a,(0c03eh)		;cd41   ; gancho de SF
	or a			;cd44
	jr z,L_CD4A		;cd45
	call 0010ch		;cd47   ; SF 0x010C
L_CD4A:
	call cuentas_juego		;cd4a   ; cuentas del juego
	call gancho0		;cd4d   ; los diez ganchos
	call L_C034		;cd50
	call L_C038		;cd53
	call L_C047		;cd56
	call L_C04B		;cd59
	call L_C04F		;cd5c
	call L_C053		;cd5f
	call L_C057		;cd62
	call L_C05B		;cd65
	ld hl,0c03dh		;cd68   ; cada cuantos cuadros se lee la entrada
	ld a,0ffh		;cd6b
	cp (hl)			;cd6d   ; nunca
	jr z,L_CDA5		;cd6e
	ld a,(0cdcdh)		;cd70   ; aun no
	inc a			;cd73
	cp (hl)			;cd74
	jr c,L_CDA5		;cd75
	call 0010fh		;cd77   ; SF: palanca
	ld (0cdcah),a		;cd7a   ; guarda la palanca
	call 00112h		;cd7d   ; SF: botones
	ld (0cdcbh),a		;cd80   ; guarda los botones
	ld (0c042h),bc		;cd83   ; y BC
	ld a,(0cdcah)		;cd87   ; los 4 bits bajos de 0x010F
	and 00fh		;cd8a
	jr nz,L_CD93		;cd8c   ; si son 0, los 5 bajos de 0x0112
	ld a,(0cdcbh)		;cd8e   ; de 0x0112
	and 01fh		;cd91
L_CD93:
	ld b,a			;cd93
	ld a,(0cdcah)		;cd94   ; y los 2 altos de los dos
	and 0c0h		;cd97
	ld c,a			;cd99
	ld a,(0cdcbh)		;cd9a
	and 0c0h		;cd9d
	or c			;cd9f
	or b			;cda0
	ld (0c03ch),a		;cda1   ; la entrada
	xor a			;cda4   ; cuenta a 0
L_CDA5:
	ld (0cdcdh),a		;cda5   ; cuenta a 0
L_CDA8:
	ld bc,0000ch		;cda8   ; devuelve 0xC05F..0xC06A
	ld hl,0ce1bh		;cdab
	ld de,0c05fh		;cdae
	ldir		;cdb1
	ld a,(0cdceh)		;cdb3   ; y la I
	ld i,a		;cdb6
	exx			;cdb8   ; devuelve todos los registros
	ex af,af'			;cdb9
	pop hl			;cdba
	pop de			;cdbb
	pop bc			;cdbc
	pop af			;cdbd
	exx			;cdbe
	ex af,af'			;cdbf
	pop iy		;cdc0
	pop ix		;cdc2
	pop hl			;cdc4
	pop de			;cdc5
	pop bc			;cdc6
	pop af			;cdc7
	ei			;cdc8   ; vuelve con interrupciones
	ret			;cdc9

; ----------------------------------------------------------------------
; DATOS sin identificar  0xcdca..0xcdcf  (5 bytes)

; ----------------------------------------------------------------------
; Variables de la interrupcion: palanca, botones, cuenta de cuadros, la I guardada
; ----------------------------------------------------------------------
DATA_CDCA:
	defb 000h,000h,000h,000h,000h	; cdca

; ======================================================================
; CODIGO 0xcdcf..0xce1b  (76 bytes)
; ======================================================================


timi_tic:		; H.TIMI: guarda todo y solo el tic y las cuentas
	di			;cdcf   ; guarda todos los registros
	push af			;cdd0
	push bc			;cdd1
	push de			;cdd2
	push hl			;cdd3
	push ix		;cdd4
	push iy		;cdd6
	exx			;cdd8
	ex af,af'			;cdd9
	push af			;cdda
	push bc			;cddb
	push de			;cddc
	push hl			;cddd
	exx			;cdde
	ex af,af'			;cddf
	call tic		;cde0   ; musica
	call cuentas		;cde3   ; cuentas
	exx			;cde6   ; devuelve los registros
	ex af,af'			;cde7
	pop hl			;cde8
	pop de			;cde9
	pop bc			;cdea
	pop af			;cdeb
	exx			;cdec
	ex af,af'			;cded
	pop iy		;cdee
	pop ix		;cdf0
	pop hl			;cdf2
	pop de			;cdf3
	pop bc			;cdf4
	pop af			;cdf5
	ret			;cdf6
cuentas:		; Las 16 cuentas de 0xCFF0..0xCFFF + 1 cada cuadro (el juego las usa como relojes)
	ld b,010h		;cdf7   ; 16 cuentas
	ld hl,0cfffh		;cdf9   ; desde 0xCFFF
L_CDFC:
	inc (hl)			;cdfc   ; + 1
	dec hl			;cdfd
	djnz L_CDFC		;cdfe
	ret			;ce00
cuentas_juego:		; Si 0xC041: 0xC03F parejas de bytes desde 0xC023, cada 0xC027 bytes, + 1
	ld a,(0c041h)		;ce01   ; activas
	or a			;ce04
	ret z			;ce05
	ld hl,(0c023h)		;ce06   ; la primera
	ld a,(0c027h)		;ce09   ; el paso entre ellas
	dec a			;ce0c
	ld e,a			;ce0d
	ld d,000h		;ce0e
	ld a,(0c03fh)		;ce10   ; cuantas
	ld b,a			;ce13
L_CE14:
	inc (hl)			;ce14   ; + 1 la primera
	inc hl			;ce15
	inc (hl)			;ce16   ; + 1 la segunda
	add hl,de			;ce17   ; la siguiente
	djnz L_CE14		;ce18
	ret			;ce1a

; ----------------------------------------------------------------------
; DATOS sin identificar  0xce1b..0xcfa2  (391 bytes)

; ----------------------------------------------------------------------
; Donde se guardan 0xC05F..0xC06A. 0xCE27 tabla de largos (A0-AF); 0xCE37 tabla de instrumentos (dos desplazamientos por instrumento: envolvente de volumen y de altura)
; ----------------------------------------------------------------------
DATA_CE1B:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,008h	; ce1b  ................
	defb 010h,020h,040h,014h,000h,003h,006h,00ch,018h,030h,028h,024h,03ch,000h,044h,000h	; ce2b  . @......0($<.D.
	defb 046h,000h,04eh,000h,059h,000h,064h,000h,06fh,000h,077h,000h,082h,000h,090h,000h	; ce3b  F.N.Y.d.o.w.....
	defb 092h,000h,09dh,000h,0a5h,000h,0b0h,000h,0b8h,000h,0c0h,000h,0c8h,000h,0d3h,000h	; ce4b  ................
	defb 0d5h,000h,0dah,000h,0dch,000h,0e4h,000h,0e6h,000h,0f7h,000h,002h,001h,007h,001h	; ce5b  ................
	defb 009h,001h,011h,001h,01ch,001h,024h,001h,002h,000h,00fh,0feh,000h,000h,000h,0c0h	; ce6b  ......$.........
	defb 0ffh,00fh,000h,000h,000h,00fh,002h,000h,00fh,0feh,000h,000h,000h,04ch,0ffh,00fh	; ce7b  .............L..
	defb 005h,000h,000h,004h,011h,000h,004h,0efh,0ffh,0ffh,0f7h,0ffh,0ffh,002h,000h,009h	; ce8b  ................
	defb 00ah,000h,001h,0feh,000h,000h,000h,0f0h,0ffh,00fh,010h,000h,000h,005h,010h,000h	; ce9b  ................
	defb 005h,0f0h,0ffh,0ffh,0f7h,0ffh,0ffh,002h,0a0h,00fh,0feh,0b0h,0ffh,000h,0e2h,0ffh	; ceab  ................
	defb 00bh,010h,000h,000h,006h,010h,000h,006h,0f0h,0ffh,0ffh,0f7h,0ffh,001h,002h,0a0h	; cebb  ................
	defb 00fh,014h,040h,0ffh,0feh,000h,000h,00eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,080h	; cecb  ..@.............
	defb 0ffh,00fh,002h,0a0h,00fh,003h,000h,0ffh,002h,000h,001h,000h,0f0h,0ffh,00fh,001h	; cedb  ................
	defb 080h,000h,001h,080h,0ffh,0ffh,0f7h,0ffh,0ffh,002h,0a0h,00fh,003h,000h,0ffh,002h	; ceeb  ................
	defb 000h,001h,000h,0f0h,0ffh,00fh,002h,060h,000h,002h,0a0h,0ffh,0ffh,0f7h,0ffh,0ffh	; cefb  .......`........
	defb 002h,000h,00fh,0feh,000h,000h,000h,0e0h,0ffh,0ffh,001h,060h,000h,001h,0a0h,0ffh	; cf0b  ...........`....
	defb 0ffh,0f7h,0ffh,0ffh,002h,000h,00fh,014h,09ch,0ffh,0feh,000h,000h,0ffh,0fah,0ffh	; cf1b  ................
	defb 0ffh,000h,000h,000h,000h,002h,0a0h,00fh,000h,07eh,0ffh,0ffh,000h,0a0h,0ffh,0ffh	; cf2b  .........~......
	defb 002h,0a0h,00fh,0feh,0e0h,0ffh,000h,0f0h,0ffh,00ah,000h,000h,000h,0ffh,002h,000h	; cf3b  ................
	defb 00fh,005h,000h,000h,002h,048h,0f4h,002h,0b8h,00bh,0feh,000h,000h,000h,0f0h,0ffh	; cf4b  .....H..........
	defb 00fh,010h,000h,000h,006h,010h,000h,006h,0f0h,0ffh,0ffh,0f7h,0ffh,0ffh,002h,000h	; cf5b  ................
	defb 00fh,000h,080h,0ffh,00fh,000h,0e8h,003h,000h,002h,000h,00fh,0feh,000h,000h,000h	; cf6b  ................
	defb 0f0h,0ffh,00fh,00dh,000h,000h,005h,010h,000h,005h,0f0h,0ffh,0ffh,0f7h,0ffh,0ffh	; cf7b  ................
	defb 002h,000h,00fh,0feh,000h,000h,000h,0f0h,0ffh,00bh,010h,000h,000h,005h,010h,000h	; cf8b  ................
	defb 005h,0f0h,0ffh,0ffh,0f7h,0ffh,0ffh	; cf9b
