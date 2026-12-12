; ==========================================================================
; Barunba - Namcot (1990) - MSX2 - disquete - arranque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS sin identificar  0xc000..0xc01e  (30 bytes)

; ----------------------------------------------------------------------
; El sector de arranque de Barunba (sector 0, que la ROM del disco carga en 0xC000): los datos del disco (BPB) y un arranque propio, sin MSXDOS.SYS. Con el BDOS de la ROM (0xF37D) lee el sector 0x59E (el cargador) en 0xC200 y salta alli. Lleva dentro, saltados, dos restos de otro arranque que cambiaba de slot (ENASLT, 0x0024) y saltaba a una ROM en 0x4000
; ----------------------------------------------------------------------
DATA_C000:
	defb 0ebh,000h,000h,042h,041h,052h,055h,04eh,042h,041h,000h,000h,002h,002h,001h,000h	; c000  ...BARUNBA......
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc036  (24 bytes)
; ======================================================================


arranque:		; La ROM lo llama dos veces: sin acarreo vuelve; con acarreo arranca. Pone en 0xDA00 y 0xDC00 un jp 0xF37D (el BDOS de la ROM), la pila en 0xDC00, y lee el cargador
	ret nc			;c01e   ; la primera llamada (sin acarreo): nada
	ld a,0c3h		;c01f   ; jp
	ld hl,0f37dh		;c021   ; al BDOS de la ROM
	ld (0dc00h),a		;c024   ; 0xDC00: jp 0xF37D
	ld (0dc01h),hl		;c027   ; ...
	ld hl,0dc00h		;c02a   ; la pila, debajo
	ld (0da00h),a		;c02d   ; 0xDA00: jp 0xF37D (lo que llama abajo)
	ld (0da01h),hl		;c030   ; ...
	ld sp,hl			;c033   ; la pila en 0xDC00
	jr $+18		;c034   ; salta el resto de 0xC036 (codigo de otro arranque: cambiaba de slot con ENASLT; nadie lo ejecuta)

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc036..0xc046  (16 bytes)
DATA_C036:
	defb 040h,0cdh,072h,0c0h,0cdh,024h,000h,021h,000h,080h,0cdh,072h,0c0h,0cdh,024h,000h	; c036  @.r..$.!...r..$.

; ======================================================================
; CODIGO 0xc046..0xc05f  (25 bytes)
; ======================================================================


lee_cargador:		; BDOS 0x1A (DMA 0xC200) y 0x2F (leer sectores: DE = 0x59E, H = 1 sector, L = 0 unidad A); si va bien, salta a 0xC200
	ld de,0c200h		;c046   ; la direccion de lectura: 0xC200
	ld c,01ah		;c049   ; BDOS 0x1A: fijar DMA
	call 0da00h		;c04b   ; ...
	ld de,0059eh		;c04e   ; el sector 0x59E (fuera de todo fichero)
	ld hl,00100h		;c051   ; H = 1 sector, L = 0 (unidad A)
	ld c,02fh		;c054   ; BDOS 0x2F: leer sectores
	call 0da00h		;c056   ; ...
	or a			;c059   ; 0 = bien
	jr nz,$+13		;c05a   ; si no: "Boot Error!!" (0xC067); salta el resto de 0xC05F (ld h,0 / call ENASLT / jp 0x4000)
	jp 0c200h		;c05c   ; al cargador

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc05f..0xc067  (8 bytes)
DATA_C05F:
	defb 026h,000h,0cdh,024h,000h,0c3h,000h,040h	; c05f  &..$...@

; ======================================================================
; CODIGO 0xc067..0xc072  (11 bytes)
; ======================================================================


error_de_arranque:		; Escribe "Boot Error!! Please Reset" (BDOS 0x09, cadena acabada en '$') y se queda parado
	ld de,0c096h		;c067   ; el mensaje de 0xC096
	ld c,009h		;c06a   ; BDOS 0x09: escribir cadena
	call 0f37dh		;c06c   ; ...
	di			;c06f   ; sin interrupciones
L_C070:
	jr L_C070		;c070   ; para siempre

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc072..0xc200  (398 bytes)
DATA_C072:
	defb 03eh,000h,01eh,057h,016h,090h,0e5h,0d5h,0f5h,0cdh,014h,000h,0f1h,0d1h,0e1h,0e5h	; c072  >..W............
	defb 0d5h,0f5h,0cdh,00ch,000h,0feh,057h,028h,007h,0f1h,0d1h,0e1h,03ch,015h,020h,0e6h	; c082  ......W(....<. .
	defb 0f1h,0d1h,0e1h,0c9h,042h,06fh,06fh,074h,020h,045h,072h,072h,06fh,072h,021h,021h	; c092  ....Boot Error!!
	defb 020h,050h,06ch,065h,061h,073h,065h,020h,052h,065h,073h,065h,074h,00dh,00ah,02ah	; c0a2   Please Reset..*
	defb 07eh,004h,0c7h,007h,003h,000h,0e9h,007h,000h,08bh,05eh,004h,0c7h,007h,000h,000h	; c0b2  ~.........^.....
	defb 08bh,05eh,00ah,08bh,076h,0f4h,0b1h,005h,0d3h,0e6h,080h,088h,000h,001h,080h,0e9h	; c0c2  .^..v...........
	defb 044h,000h,08bh,05eh,00ah,08bh,076h,0f4h,0b1h,005h,0d3h,0e6h,080h,0a0h,000h,001h	; c0d2  D..^..v.........
	defb 070h,0ffh,036h,09ch,065h,0b8h,032h,000h,0f7h,06eh,0eeh,003h,046h,008h,005h,02ch	; c0e2  p.6.e.2..n..F..,
	defb 000h,050h,0e8h,084h,02fh,083h,0c4h,004h,0b8h,019h,065h,050h,0b8h,032h,0f4h,0f4h	; c0f2  .P../.....eP.2..
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c102  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c112  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c122  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c132  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c142  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c152  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c162  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c172  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c182  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c192  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1a2  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1b2  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1c2  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1d2  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1e2  ................
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; c1f2  ..............
