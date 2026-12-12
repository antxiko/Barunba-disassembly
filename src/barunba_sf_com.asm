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

; ======================================================================
; CODIGO 0x0100..0x013f  (63 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; SF.COM: el juego (SYS lo carga en 0x0100, llama a 0x0100 y salta a 0x0106). Delante, una tabla de saltos que usan PSG.COM (0x010C, 0x010F, 0x0112) y los STG (0x0121, 0x0124, 0x0139)
; ----------------------------------------------------------------------
sf_prepara:		; (salto) Preparacion: variables de la interrupcion y el VDP
	jp prepara		;0100   ; a prepara
sf_variables:		; (salto) Solo las variables de la interrupcion
	jp variables_int		;0103   ; a variables_int
sf_juego:		; (salto) El juego: la partida y el bucle principal
	jp juego		;0106   ; al juego
sf_prepara2:		; (salto) Lo mismo que 0x0100
	jp prepara		;0109   ; a prepara
sf_paleta_int:		; (salto) La interrupcion lo llama si 0xC03E: el cambio de paleta poco a poco
	jp paleta_paso		;010c   ; paso de paleta
sf_palanca:		; (salto) La interrupcion: palanca 1
	jp palanca		;010f   ; la palanca
sf_teclado:		; (salto) La interrupcion: teclado
	jp teclado		;0112   ; el teclado
sf_reinicia:		; (salto) Vuelve a empezar (pila nueva, fase elegida)
	jp reinicia		;0115   ; vuelve a empezar
sf_nave:		; (salto) Ganchos: la nave y sus opciones
	jp nave		;0118   ; la nave
sf_sprites:		; (salto) Todos los sprites fuera
	jp pantalla_limpia		;011b   ; pantalla limpia
sf_scroll:		; (salto) Recalcula el scroll
	jp ventana_entera		;011e   ; la ventana entera
sf_mapa:		; (salto) Lee la cabecera de la fase y arranca el scroll (STG8 lo llama)
	jp mapa_fase		;0121   ; mapa y scroll
sf_paleta:		; (salto) Paleta nueva poco a poco (STG8 lo llama)
	jp paleta_poco_a_poco		;0124   ; paleta poco a poco
sf_libre1:		; (salto) Sin uso: a un ret
	jp nada		;0127   ; libre
L_012A:
	jp nada		;012a   ; libre
L_012D:
	jp nada		;012d   ; libre
L_0130:
	jp nada		;0130   ; libre
L_0133:
	jp nada		;0133   ; libre
L_0136:
	jp nada		;0136   ; libre
sf_z80:		; (salto) Los STG llaman aqui con FETCH: codigo Z80 del guion
	jp hacia_nave		;0139   ; direccion a la nave
sf_z80b:		; (salto) Otra entrada del guion
	jp nada3		;013c   ; libre

; ----------------------------------------------------------------------
; DATOS sin identificar  0x013f..0x0144  (5 bytes)
DATA_013F:
	defb 000h,000h,000h,000h,000h	; 013f

; ======================================================================
; CODIGO 0x0144..0x0283  (319 bytes)
; ======================================================================


nada:		; Un ld a,a: no hace nada
	ld a,a			;0144   ; nada
prepara:		; Variables de la interrupcion y el VDP (modo y registros); vuelve con interrupciones
	call variables_int		;0145   ; variables de la interrupcion
	call prepara_vdp		;0148   ; el VDP
	ei			;014b   ; interrupciones dentro
	ret			;014c
reinicia:		; Pila nueva; si no hay fase o se pulsa algo, la fase es la tecla (1..5; mas de 5 = 1); y a jugar
	di			;014d
	ld sp,0da00h		;014e   ; la pila
	ld a,(06362h)		;0151   ; la fase
	or a			;0154
	jr z,L_015D		;0155   ; 0: elegirla
	ld a,(0c03ch)		;0157   ; la entrada
	or a			;015a
	jr z,a_jugar		;015b   ; nada pulsado: la que habia
L_015D:
	ld a,(0c03ch)		;015d   ; la entrada como fase
	cp 006h		;0160   ; 1..5
	jr c,pon_fase		;0162
	ld a,001h		;0164   ; si no, 1
pon_fase:		; 0x6362 = A
	ld (06362h),a		;0166   ; la fase
a_jugar:		; Prepara y al juego
	call prepara		;0169   ; prepara
	jp juego		;016c   ; el juego
variables_int:		; Lo que la interrupcion de PSG usa: slot de la BIOS, entrada cada cuadro, sin gancho de paleta, y 34 cuentas desde 0x655B (cada 40 bytes: los objetos)
	di			;016f
	ld a,(0fcc1h)		;0170   ; slot de la BIOS
	ld (02de4h),a		;0173   ; para la llamada entre slots
	ld a,001h		;0176   ; la entrada cada cuadro
	ld (0c03dh),a		;0178
	ld a,0ffh		;017b   ; 0xC043 = 0xFF
	ld (0c043h),a		;017d
	xor a			;0180   ; sin cambio de paleta
	ld (0c03eh),a		;0181
	ld hl,06544h		;0184   ; objetos + 0x17
	ld e,017h		;0187
	ld d,000h		;0189
	add hl,de			;018b
	ld (0c023h),hl		;018c   ; la primera cuenta
	ld a,022h		;018f   ; 34 objetos
	ld (0c03fh),a		;0191
	ld a,028h		;0194   ; de 40 en 40 bytes
	ld (0c027h),a		;0196
	ld a,001h		;0199   ; cuentas activas
	ld (0c041h),a		;019b
	ret			;019e
prepara_vdp:		; SCREEN 4 en MSX2 (2 en MSX1) y los registros del VDP: R7 0, R45 0, R2 6, R4 3, R3 0xFF, R10 0, R6 7, R5 0x3F, R11 0, R8 0x0A
	di			;019f
	ld a,001h		;01a0   ; 0x21C1 = 1
	ld (021c1h),a		;01a2
	ld a,(0fb08h)		;01a5   ; version de MSX
	or a			;01a8
	jr z,L_01AF		;01a9   ; MSX1: SCREEN 2
	ld a,004h		;01ab   ; MSX2: SCREEN 4
	jr L_01B1		;01ad
L_01AF:
	ld a,002h		;01af   ; SCREEN 2
L_01B1:
	call modo		;01b1   ; el modo
	di			;01b4
	push bc			;01b5
	ld b,000h		;01b6   ; R7 = 0: borde negro
	ld a,(0d035h)		;01b8
	ld c,a			;01bb
	out (c),b		;01bc
	ld a,080h		;01be
	or 007h		;01c0
	out (c),a		;01c2
	pop bc			;01c4
	push bc			;01c5
	ld b,000h		;01c6   ; R45 = 0
	ld a,(0d035h)		;01c8
	ld c,a			;01cb
	out (c),b		;01cc
	ld a,080h		;01ce
	or 02dh		;01d0
	out (c),a		;01d2
	pop bc			;01d4
	push bc			;01d5
	ld b,006h		;01d6   ; R2 = 6: nombres en 0x1800
	ld a,(0d035h)		;01d8
	ld c,a			;01db
	out (c),b		;01dc
	ld a,080h		;01de
	or 002h		;01e0
	out (c),a		;01e2
	pop bc			;01e4
	push bc			;01e5
	ld b,003h		;01e6   ; R4 = 3: patrones en 0x0000
	ld a,(0d035h)		;01e8
	ld c,a			;01eb
	out (c),b		;01ec
	ld a,080h		;01ee
	or 004h		;01f0
	out (c),a		;01f2
	pop bc			;01f4
	push bc			;01f5
	ld b,0ffh		;01f6   ; R3 = 0xFF: colores en 0x2000
	ld a,(0d035h)		;01f8
	ld c,a			;01fb
	out (c),b		;01fc
	ld a,080h		;01fe
	or 003h		;0200
	out (c),a		;0202
	pop bc			;0204
	push bc			;0205
	ld b,000h		;0206   ; R10 = 0
	ld a,(0d035h)		;0208
	ld c,a			;020b
	out (c),b		;020c
	ld a,080h		;020e
	or 00ah		;0210
	out (c),a		;0212
	pop bc			;0214
	push bc			;0215
	ld b,007h		;0216   ; R6 = 7: patrones de sprite en 0x3800
	ld a,(0d035h)		;0218
	ld c,a			;021b
	out (c),b		;021c
	ld a,080h		;021e
	or 006h		;0220
	out (c),a		;0222
	pop bc			;0224
	push bc			;0225
	ld b,03fh		;0226   ; R5 = 0x3F: atributos de sprite en 0x1E00
	ld a,(0d035h)		;0228
	ld c,a			;022b
	out (c),b		;022c
	ld a,080h		;022e
	or 005h		;0230
	out (c),a		;0232
	pop bc			;0234
	push bc			;0235
	ld b,000h		;0236   ; R11 = 0
	ld a,(0d035h)		;0238
	ld c,a			;023b
	out (c),b		;023c
	ld a,080h		;023e
	or 00bh		;0240
	out (c),a		;0242
	pop bc			;0244
	push bc			;0245
	ld b,00ah		;0246   ; R8 = 0x0A
	ld a,(0d035h)		;0248
	ld c,a			;024b
	out (c),b		;024c
	ld a,080h		;024e
	or 008h		;0250
	out (c),a		;0252
	pop bc			;0254
	call sprites_on		;0255   ; pantalla encendida
	ret			;0258
toca_musica:		; Toca la pieza A del BGM cargado (tabla 0xB000)
	push ix		;0259
	add a,a			;025b   ; x2
	ld e,a			;025c
	ld d,000h		;025d
	ld hl,0b000h		;025f   ; la tabla de piezas
	add hl,de			;0262
	ld e,(hl)			;0263   ; la pieza
	inc hl			;0264
	ld d,(hl)			;0265
	ex de,hl			;0266
	di			;0267
	call 0c009h		;0268   ; PSG: toca
	pop ix		;026b
	ret			;026d
toca_efecto:		; Toca el efecto A (tabla 0xB080)
	push ix		;026e
	add a,a			;0270   ; x2
	ld e,a			;0271
	ld d,000h		;0272
	ld hl,0b080h		;0274   ; la tabla de efectos
	add hl,de			;0277
	ld e,(hl)			;0278   ; el efecto
	inc hl			;0279
	ld d,(hl)			;027a
	ex de,hl			;027b
	di			;027c
	call 0c00fh		;027d   ; PSG: efecto
	pop ix		;0280
	ret			;0282

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0283..0x0289  (6 bytes)

; ----------------------------------------------------------------------
; Sin uso: di; ld (0xC01E),hl; ei; ret (poner el fundido)
; ----------------------------------------------------------------------
DATA_0283:
	defb 0f3h,022h,01eh,0c0h,0fbh,0c9h	; 0283

; ======================================================================
; CODIGO 0x0289..0x02ac  (35 bytes)
; ======================================================================


musica_fundida:		; Calla, volumen general a -7 y toca la pieza A subiendo con el paso BC
	push bc			;0289
	push af			;028a
	di			;028b
	call 0c006h		;028c   ; PSG: calla
	ld hl,0f900h		;028f   ; volumen -7
	ld (0c020h),hl		;0292
	pop af			;0295
	pop bc			;0296
	ld (0c01eh),bc		;0297   ; el paso del fundido
	add a,a			;029b
	ld e,a			;029c
	ld d,000h		;029d
	ld hl,0b000h		;029f   ; la tabla de piezas
	add hl,de			;02a2
	ld e,(hl)			;02a3
	inc hl			;02a4
	ld d,(hl)			;02a5
	ex de,hl			;02a6
	call 0c009h		;02a7   ; PSG: toca
	ei			;02aa
	ret			;02ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02ac..0x02b2  (6 bytes)

; ----------------------------------------------------------------------
; Sin uso: espera a que acaben todos los canales (call 0xC01B)
; ----------------------------------------------------------------------
DATA_02AC:
	defb 0cdh,01bh,0c0h,0c0h,018h,0fah	; 02ac

; ======================================================================
; CODIGO 0x02b2..0x02c5  (19 bytes)
; ======================================================================


juego:		; La partida desde el principio y el bucle
	call partida		;02b2   ; titulo, partida nueva
sigue_partida:		; Los ganchos de la interrupcion y el bucle
	call ganchos		;02b5   ; los ganchos
bucle:		; El bucle principal: scroll, objetos y lo demas, sin fin
	call scroll_a_tiempo		;02b8   ; scroll
	call objetos_a_tiempo		;02bb   ; objetos
	call tareas		;02be   ; el resto
	ei			;02c1
	jp bucle		;02c2   ; otra vuelta

; ----------------------------------------------------------------------
; DATOS sin identificar  0x02c5..0x02da  (21 bytes)

; ----------------------------------------------------------------------
; Sin uso: el mismo bucle sin el salto. Detras las esperas: 0x02D3 cada cuantos cuadros se redibuja (3), 0x02D7 cada cuantos avanza el scroll (25), 0x02D8 cada cuantos se mueven los objetos (3)
; ----------------------------------------------------------------------
DATA_02C5:
	defb 0cdh,0ebh,002h,0cdh,0dah,002h,0cdh,029h,004h,0c9h,003h,000h,001h,00fh,003h,001h	; 02c5  .......)........
	defb 001h,001h,019h,003h,003h	; 02d5

; ======================================================================
; CODIGO 0x02da..0x0335  (91 bytes)
; ======================================================================


objetos_a_tiempo:		; Cada 0x02D8 cuadros (cuenta 0xCFF5) mueve los objetos
	ei			;02da
	ld a,(0cff5h)		;02db   ; la cuenta
	ld hl,002d8h		;02de   ; la espera
	cp (hl)			;02e1
	ret c			;02e2   ; aun no
	xor a			;02e3   ; cuenta a 0
	ld (0cff5h),a		;02e4
	call choques_todos		;02e7   ; los objetos
	ret			;02ea
scroll_a_tiempo:		; Con el scroll en marcha (0x64E7), cada 0x02D7 cuadros avanza; si no, cada 0x02D3 se redibuja sin avanzar
	ei			;02eb
	ld a,(064e7h)		;02ec   ; scroll
	or a			;02ef
	jr z,redibuja_a_tiempo		;02f0   ; parado: solo redibujar
	cp 0ffh		;02f2   ; 0xFF: nada
	ret z			;02f4
	ld a,(0cff7h)		;02f5   ; la cuenta del avance
	ld hl,002d7h		;02f8   ; la espera
	cp (hl)			;02fb
	jr c,redibuja_a_tiempo		;02fc
	xor a			;02fe   ; cuentas a 0
	ld (0cff7h),a		;02ff
	ld (0cff9h),a		;0302
	ld a,001h		;0305   ; avanza
	call scroll_paso		;0307
	ret			;030a
redibuja_a_tiempo:		; Cada 0x02D3 cuadros, el scroll sin avanzar
	ld a,(0cff9h)		;030b   ; la cuenta
	ld hl,002d3h		;030e   ; la espera
	cp (hl)			;0311
	ret c			;0312
	xor a			;0313   ; cuenta a 0
	ld (0cff9h),a		;0314
	call scroll_paso		;0317   ; sin avanzar
	ret			;031a
gira_canon:		; Boton A (gatillo A o Z): la direccion de disparo 0x64DA pasa a la siguiente (0..3), efecto 0x39 y el marcador
	ld a,(064dah)		;031b   ; la direccion de disparo
	ld b,a			;031e
	inc a			;031f   ; la siguiente
	cp 004h		;0320
	jr nz,L_0326		;0322
	ld a,000h		;0324   ; despues de la 3, la 0
L_0326:
	jr L_0328		;0326   ; (salto inutil)
L_0328:
	ld (064dah),a		;0328
	ld a,039h		;032b   ; efecto
	call toca_efecto		;032d
	ei			;0330
	call pinta_canon		;0331   ; al marcador
	ret			;0334

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0335..0x033a  (5 bytes)

; ----------------------------------------------------------------------
; Sin uso: call 0x033A; ret
; ----------------------------------------------------------------------
DATA_0335:
	defb 0cdh,03ah,003h,0c9h,000h	; 0335

; ======================================================================
; CODIGO 0x033a..0x0356  (28 bytes)
; ======================================================================


arma_marcador:		; El arma en el marcador
	call pinta_arma		;033a   ; pinta el arma
	ret			;033d
pinta_arma:		; El arma 0x699A en el marcador: 4 trozos de la tabla (0x0356) en los patrones 5..8
	ld a,(0699ah)		;033e   ; el arma
	add a,a			;0341
	ld l,a			;0342
	ld h,000h		;0343
	ld de,(00356h)		;0345   ; la tabla de textos
	add hl,de			;0349
	ld e,(hl)			;034a   ; su texto
	inc hl			;034b
	ld d,(hl)			;034c
	ld b,004h		;034d   ; 4 trozos
	ld hl,00028h		;034f   ; donde
	call trozos_x3		;0352
	ret			;0355

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0356..0x0358  (2 bytes)

; ----------------------------------------------------------------------
; La tabla de textos de las armas (se pone en marcha)
; ----------------------------------------------------------------------
DATA_0356:
	defb 000h,000h	; 0356

; ======================================================================
; CODIGO 0x0358..0x03d3  (123 bytes)
; ======================================================================


pinta_canon:		; La direccion de disparo 0x64DA en el marcador: 4 trozos (tabla 0x0FE0) en los patrones 1..4 del tercio 3, y la cadencia
	ld a,(064dah)		;0358   ; la direccion
	add a,a			;035b
	ld e,a			;035c
	ld d,000h		;035d
	ld hl,00fe0h		;035f   ; la tabla
	add hl,de			;0362
	ld e,(hl)			;0363   ; su texto
	inc hl			;0364
	ld d,(hl)			;0365
	ld hl,01008h		;0366   ; en la VRAM
	ld b,004h		;0369
	call trozos		;036b   ; lo pinta
	call cadencia		;036e   ; la cadencia
	ret			;0371
trozos_x3:		; Pinta B trozos de SF (0x078B, 133 de 8x8: el marcador y los adornos de cada fase) en los tres tercios de la pantalla: patrones en HL y colores 0x2000 mas alla
	ld (003d3h),hl		;0372   ; la VRAM
	ex de,hl			;0375
trozo_x3:
	push hl			;0376
	push bc			;0377
	ld e,(hl)			;0378   ; el trozo
	ld d,000h		;0379
	ex de,hl			;037b
	add hl,hl			;037c   ; x8
	add hl,hl			;037d
	add hl,hl			;037e
	ld de,0078bh		;037f   ; los trozos de SF
	add hl,de			;0382
	push hl			;0383
	ld de,(003d3h)		;0384   ; donde
	ld b,003h		;0388   ; tres tercios
tercio_patron:
	push hl			;038a
	push de			;038b
	push bc			;038c
	ld bc,00008h		;038d   ; 8 bytes
	xor a			;0390
	call a_vram		;0391   ; a la VRAM
	ei			;0394
	pop bc			;0395
	pop de			;0396
	ld hl,00800h		;0397   ; el tercio siguiente
	add hl,de			;039a
	ex de,hl			;039b
	pop hl			;039c
	djnz tercio_patron		;039d
colores_x3:		; Los colores del trozo (0x428 mas alla), en los tres tercios
	ld hl,(003d3h)		;039f
	ld de,02000h		;03a2   ; la tabla de colores
	add hl,de			;03a5
	ex de,hl			;03a6
	pop hl			;03a7
	ld bc,00428h		;03a8   ; los colores del trozo
	add hl,bc			;03ab
	ld b,003h		;03ac
tercio_color:
	push hl			;03ae
	push de			;03af
	push bc			;03b0
	ld bc,00008h		;03b1
	xor a			;03b4
	call a_vram		;03b5   ; a la VRAM
	ei			;03b8
	pop bc			;03b9
	pop de			;03ba
	ld hl,00800h		;03bb   ; el tercio siguiente
	add hl,de			;03be
	ex de,hl			;03bf
	pop hl			;03c0
	djnz tercio_color		;03c1
	ld hl,(003d3h)		;03c3   ; el siguiente trozo
	ld de,00008h		;03c6
	add hl,de			;03c9
	ld (003d3h),hl		;03ca
	pop bc			;03cd
	pop hl			;03ce
	inc hl			;03cf   ; B trozos
	djnz trozo_x3		;03d0
	ret			;03d2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x03d3..0x03d5  (2 bytes)

; ----------------------------------------------------------------------
; La direccion de VRAM de trozos_x3
; ----------------------------------------------------------------------
DATA_03D3:
	defb 000h,000h	; 03d3

; ======================================================================
; CODIGO 0x03d5..0x0418  (67 bytes)
; ======================================================================


trozos:		; Pinta B trozos (patrones en HL y colores 0x2000 mas alla), solo un tercio
	ld (00418h),hl		;03d5   ; la VRAM
	ex de,hl			;03d8
trozo:
	push hl			;03d9
	push bc			;03da
	ld e,(hl)			;03db   ; el trozo
	ld d,000h		;03dc
	ex de,hl			;03de
	add hl,hl			;03df   ; x8
	add hl,hl			;03e0
	add hl,hl			;03e1
	ld de,0078bh		;03e2   ; los trozos de SF
	add hl,de			;03e5
	push hl			;03e6
	ld de,(00418h)		;03e7
	ld bc,00008h		;03eb   ; 8 bytes
	xor a			;03ee
	call a_vram		;03ef   ; patron
	ei			;03f2
	ld hl,(00418h)		;03f3
	ld de,02000h		;03f6   ; colores
	add hl,de			;03f9
	ex de,hl			;03fa
	pop hl			;03fb
	ld bc,00428h		;03fc   ; los colores del trozo
	add hl,bc			;03ff
	ld bc,00008h		;0400
	xor a			;0403
	call a_vram		;0404   ; color
	ei			;0407
	ld hl,(00418h)		;0408
	ld de,00008h		;040b   ; la siguiente
	add hl,de			;040e
	ld (00418h),hl		;040f
	pop bc			;0412
	pop hl			;0413
	inc hl			;0414
	djnz trozo		;0415   ; B trozos
	ret			;0417

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0418..0x041a  (2 bytes)

; ----------------------------------------------------------------------
; La direccion de VRAM de trozos
; ----------------------------------------------------------------------
DATA_0418:
	defb 000h,000h	; 0418

; ======================================================================
; CODIGO 0x041a..0x04ec  (210 bytes)
; ======================================================================


sat_a_vram:		; Gancho: los atributos de sprite (128 bytes de 0x6409) a la VRAM (0x6360)
	ld hl,06409h		;041a   ; la copia de la SAT
	ld de,(06360h)		;041d   ; donde va
	ld bc,00080h		;0421   ; 32 sprites
	xor a			;0424
	call a_vram		;0425
	ret			;0428
tareas:		; Lo que el bucle hace cada vuelta: cargas pedidas, fin de fase o de partida, explosiones, pausa, cuentas, teclas de prueba, direccion de disparo y marcador
	ei			;0429
	call carga_en_pedida		;042a   ; carga de enemigos pedida
	call carga_graficos_pedida		;042d   ; carga de graficos pedida
	call fase_o_final		;0430   ; fase acabada o final
	call companeros		;0433   ; los companeros pedidos
	call pausa		;0436   ; pausa
	call fin_partida		;0439   ; fin del juego
	call segundo		;043c   ; reloj: sube la velocidad
	call teclas_prueba		;043f   ; teclas 1, 2 y 3
	call boton_a		;0442   ; boton A
	call marcador_energia		;0445   ; marcador: arma
	call marcador_velocidad		;0448   ; marcador: energia
	call marcador_arma		;044b   ; marcador: velocidad
	call marcador_arma2		;044e   ; marcador: arma nueva
	xor a			;0451
	ld (006dfh),a		;0452
	ret			;0455
segundo:		; Cada 60 cuadros (0xCFF0)
	ld hl,0cff0h		;0456   ; cuenta de cuadros
	ld a,(hl)			;0459
	cp 03ch		;045a   ; 60
	call nc,cada_segundo		;045c
	ret			;045f
baja_arma:		; Cada disparo gasta: 0x6539 - 1; a 0 (255 disparos) el arma 0x699A baja un nivel (lo llaman 0x340A y 0x3544)
	ld hl,06539h		;0460   ; la cuenta
	dec (hl)			;0463
	ret nz			;0464
	ld (hl),0ffh		;0465   ; de nuevo a 255
	call baja_arma2		;0467
	ret			;046a
cada_segundo:		; 0x653A - 1 cada segundo; a los 90 la nave pierde una velocidad (0x64DC + 1: 1 es la mas rapida, 5 la mas lenta)
	ld (hl),000h		;046b   ; la cuenta de cuadros
	ld hl,0653ah		;046d   ; la de segundos
	dec (hl)			;0470
	ret nz			;0471
	ld (hl),05ah		;0472   ; 90 segundos
	call sube_velocidad		;0474
	ret			;0477
fase_o_final:		; 0x653F (jefe muerto: fase siguiente, 0x3FEF) o 0x6540 (acabada la fase 5: el final)
	ld a,(0653fh)		;0478   ; fase acabada
	or a			;047b
	jp nz,fase_siguiente		;047c
	ld a,(06540h)		;047f   ; acabo
	or a			;0482
	jp nz,final		;0483
	ret			;0486
fase_siguiente:		; Fase acabada: la siguiente (0x6362 ya sumada) sin cargar el titulo
	di			;0487
	xor a			;0488   ; hecho
	ld (0653fh),a		;0489
	ld a,(06362h)		;048c   ; la fase
	ld (01779h),a		;048f
	ld sp,0da00h		;0492   ; la pila
	call fase_nueva		;0495   ; la fase nueva
	jp sigue_partida		;0498   ; al bucle
final:		; Acabo: fase 1, velocidad 5, el final (0x12AB) y otra vez
	xor a			;049b
	ld (06540h),a		;049c   ; hecho
	ld a,001h		;049f   ; fase 1
	ld (06362h),a		;04a1
	ld a,005h		;04a4   ; velocidad 5
	ld (064dch),a		;04a6
	call el_final		;04a9   ; el final
	jp reinicia		;04ac   ; de nuevo
fin_partida:		; Con 0x6541 (la nave murio, 0x49C8), cada 60 cuadros 0x64D3 - 1; a 0 la paleta funde y luego la pantalla de continuar (0x13B9)
	ld a,(004ech)		;04af   ; ya fundiendo
	or a			;04b2
	jp nz,fundido_acabado		;04b3
	ld a,(06541h)		;04b6   ; partida acabandose
	or a			;04b9
	ret z			;04ba
	ld a,(0cffbh)		;04bb   ; cada segundo
	cp 03ch		;04be
	ret c			;04c0
	xor a			;04c1
	ld (0cffbh),a		;04c2
	ld a,(064d3h)		;04c5   ; la espera
	dec a			;04c8
	ld (064d3h),a		;04c9
	ret nz			;04cc
	xor a			;04cd   ; se acabo
	ld (06541h),a		;04ce
	di			;04d1
	ld a,005h		;04d2   ; en 5 pasos
	ld hl,06b75h		;04d4   ; a la paleta de 0x6B75
	call paleta_poco_a_poco		;04d7
	ld a,001h		;04da   ; fundiendo
	ld (004ech),a		;04dc
	ret			;04df
fundido_acabado:		; Cuando acaba el cambio de paleta: continuar
	ld a,(0c03eh)		;04e0   ; aun cambiando
	or a			;04e3
	ret nz			;04e4
	xor a			;04e5
	ld (004ech),a		;04e6
	jp continuar		;04e9   ; continuar

; ----------------------------------------------------------------------
; DATOS sin identificar  0x04ec..0x04ed  (1 bytes)

; ----------------------------------------------------------------------
; 1 mientras funde la paleta del fin de partida
; ----------------------------------------------------------------------
DATA_04EC:
	defb 000h	; 04ec

; ======================================================================
; CODIGO 0x04ed..0x059c  (175 bytes)
; ======================================================================


carga_en_pedida:		; 0x64E8: carga el juego de enemigos 0x64E9 (SF 0x1D03) y suelta la interrupcion
	ld a,(064e8h)		;04ed   ; pedida
	or a			;04f0
	ret z			;04f1
	ld a,(064e9h)		;04f2   ; cual
	call carga_en		;04f5   ; lo carga
	ei			;04f8
	xor a			;04f9   ; hecho
	ld (064e8h),a		;04fa
	ld (0c06bh),a		;04fd   ; la interrupcion completa
	ret			;0500
carga_graficos_pedida:		; 0x64EA: graficos de 0x64EC a la VRAM en la parte 0x64EB (con 3 de otra forma)
	ld a,(064eah)		;0501   ; pedida
	or a			;0504
	ret z			;0505
	cp 003h		;0506   ; 3
	jr z,carga_graficos3		;0508
	ld a,(064ebh)		;050a   ; la parte
	ld hl,(064ech)		;050d   ; de donde
	call vram_a_tercios		;0510   ; a la VRAM
	ei			;0513
	xor a			;0514   ; hecho
	ld (064eah),a		;0515
	ld (0c06bh),a		;0518
	ret			;051b
carga_graficos3:		; La otra forma
	ld a,(064ebh)		;051c
	ld hl,(064ech)		;051f   ; de donde
	call vram_a_tercio3		;0522   ; a la VRAM
	ei			;0525
	xor a			;0526   ; hecho
	ld (064eah),a		;0527
	ld (0c06bh),a		;052a
	ret			;052d
marcador_arma:		; 0x653B: pinta en el marcador la barra de 0x6538
	ld a,(0653bh)		;052e   ; pedido
	or a			;0531
	ret z			;0532
	call pinta_barra		;0533   ; la barra
	xor a			;0536   ; hecho
	ld (0653bh),a		;0537
	ret			;053a
marcador_energia:		; 0x653D: la energia de la nave (0x6989 = nave +0x0D)
	ld a,(0653dh)		;053b   ; pedido
	or a			;053e
	ret z			;053f
	call pinta_energia		;0540   ; la energia
	xor a			;0543   ; hecho
	ld (0653dh),a		;0544
	ret			;0547
marcador_velocidad:		; 0x653C: la velocidad 0x64DC y lo que da
	ld a,(0653ch)		;0548
	or a			;054b   ; pedido
	ret z			;054c
	call velocidad		;054d   ; lo que da la velocidad
	call pinta_velocidad		;0550   ; al marcador
	xor a			;0553   ; hecho
	ld (0653ch),a		;0554
	ret			;0557
velocidad:		; La velocidad 0x64DC (1 la mas rapida: 8 pixeles cada cuadro; 5 la mas lenta: 2 pixeles cada 2 cuadros): tres bytes de 0x6AA8: cada cuantos cuadros se mueve la nave (0x6985) y su tabla de pasos por direccion (0x64DD)
	ld a,(064dch)		;0558   ; 1..5
	dec a			;055b
	ld e,a			;055c
	add a,a			;055d   ; x3
	add a,e			;055e
	ld e,a			;055f
	ld d,000h		;0560
	ld hl,06aa8h		;0562   ; la tabla
	add hl,de			;0565
	ld a,(hl)			;0566   ; retraso
	ld (06985h),a		;0567
	inc hl			;056a
	ld e,(hl)			;056b   ; la tabla de pasos
	inc hl			;056c
	ld d,(hl)			;056d
	ld (064ddh),de		;056e
	ret			;0572
marcador_arma2:		; 0x653E: el arma nueva en el marcador
	ld a,(0653eh)		;0573
	or a			;0576   ; pedido
	ret z			;0577
	call pinta_arma2		;0578   ; dos letras
	call pinta_arma		;057b   ; el nombre
	call cadencia		;057e   ; la cadencia
	xor a			;0581   ; hecho
	ld (0653eh),a		;0582
	ret			;0585
cadencia:		; 0x64D4 (cada cuantos cuadros dispara) = tabla 0x059C [arma x 4 + direccion]
	ld a,(0699ah)		;0586   ; el arma
	add a,a			;0589
	add a,a			;058a   ; x4
	ld b,a			;058b
	ld a,(064dah)		;058c   ; la direccion
	add a,b			;058f
	ld e,a			;0590
	ld d,000h		;0591
	ld hl,0059ch		;0593   ; la tabla
	add hl,de			;0596
	ld a,(hl)			;0597
	ld (064d4h),a		;0598   ; la cadencia
	ret			;059b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x059c..0x05b4  (24 bytes)

; ----------------------------------------------------------------------
; Cadencia de disparo por arma (filas) y direccion (4 columnas)
; ----------------------------------------------------------------------
DATA_059C:
	defb 002h,002h,004h,004h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h,004h	; 059c  ................
	defb 002h,002h,004h,004h,002h,002h,004h,004h	; 05ac  ........

; ======================================================================
; CODIGO 0x05b4..0x063c  (136 bytes)
; ======================================================================


pinta_barra:		; La barra 0x6538 (0..6) en la fila 22: 5 nombres arriba y 5 abajo de la tabla 0x1070
	ld d,003h		;05b4   ; columna 3
	ld e,016h		;05b6   ; fila 22
	call vram_de		;05b8   ; a la VRAM
	ld a,(06538h)		;05bb   ; lo que queda
	ld b,a			;05be
	ld a,006h		;05bf   ; 6 - barra
	sub b			;05c1
	add a,a			;05c2   ; x10
	ld b,a			;05c3
	add a,a			;05c4
	add a,a			;05c5
	add a,b			;05c6
	ld c,a			;05c7
	ld b,000h		;05c8
	ld hl,01070h		;05ca   ; la tabla
	add hl,bc			;05cd
	push hl			;05ce
	push de			;05cf
	ld bc,00005h		;05d0   ; 5 nombres
	xor a			;05d3
	call a_vram		;05d4   ; arriba
	ei			;05d7
	pop hl			;05d8
	ld de,00020h		;05d9   ; la fila siguiente
	add hl,de			;05dc
	ex de,hl			;05dd
	pop hl			;05de
	ld bc,00005h		;05df
	add hl,bc			;05e2
	xor a			;05e3
	call a_vram		;05e4   ; abajo
	ei			;05e7
	ret			;05e8
pinta_energia:		; La energia 0x6989 en la fila 22, columna 13 (tabla 0x10F7)
	ld d,00dh		;05e9   ; columna 13
	ld e,016h		;05eb   ; fila 22
	call vram_de		;05ed
	ld a,(06989h)		;05f0   ; la energia
	add a,a			;05f3   ; x10
	ld b,a			;05f4
	add a,a			;05f5
	add a,a			;05f6
	add a,b			;05f7
	ld c,a			;05f8
	ld b,000h		;05f9
	ld hl,010f7h		;05fb   ; la tabla
	add hl,bc			;05fe
	ld bc,00005h		;05ff
	xor a			;0602
	call a_vram		;0603   ; a la VRAM
	ei			;0606
	ret			;0607
pinta_velocidad:		; La velocidad 0x64DC en la fila 22, columna 24 (tabla 0x10DE)
	ld d,018h		;0608   ; columna 24
	ld e,016h		;060a   ; fila 22
	call vram_de		;060c
	ld a,(064dch)		;060f   ; la velocidad
	dec a			;0612   ; x5
	ld b,a			;0613
	add a,a			;0614
	add a,a			;0615
	add a,b			;0616
	ld c,a			;0617
	ld b,000h		;0618
	ld hl,010deh		;061a   ; la tabla
	add hl,bc			;061d
	ld bc,00005h		;061e
	xor a			;0621
	call a_vram		;0622   ; a la VRAM
	ei			;0625
	ret			;0626
pinta_arma2:		; Dos trozos del arma 0x699A (pares de 0x1064) en los patrones 0x11-0x12 del tercio 3
	ld a,(0699ah)		;0627   ; el arma
	add a,a			;062a
	ld e,a			;062b
	ld d,000h		;062c
	ld hl,01064h		;062e   ; la tabla
	add hl,de			;0631
	ex de,hl			;0632
	ld hl,01088h		;0633   ; en la VRAM
	ld b,002h		;0636
	call trozos		;0638   ; dos trozos
	ret			;063b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x063c..0x067b  (63 bytes)

; ----------------------------------------------------------------------
; Sin uso: lee 0xC043 (teclas) y llamaba a subir escudo, bajar arma, etc.
; ----------------------------------------------------------------------
DATA_063C:
	defb 03ah,043h,0c0h,021h,06bh,006h,0beh,077h,0c8h,0cbh,067h,0cch,06ch,006h,03ah,043h	; 063c  :C.!k..w..g.l.:C
	defb 0c0h,0cbh,047h,0cch,07bh,006h,03ah,043h,0c0h,0cbh,04fh,0cch,08ah,006h,03ah,043h	; 064c  ..G.{.:C..O...:C
	defb 0c0h,0cbh,077h,0cch,0b3h,006h,03ah,043h,0c0h,0cbh,057h,0cch,0e0h,006h,0c9h,000h	; 065c  ..w...:C..W.....
	defb 021h,0dch,064h,07eh,03dh,0feh,001h,0d8h,077h,03eh,001h,032h,03ch,065h,0c9h	; 066c  !.d~=...w>.2<e.

; ======================================================================
; CODIGO 0x067b..0x06b3  (56 bytes)
; ======================================================================


sube_velocidad:		; La velocidad 0x64DC + 1 (hasta 5) y al marcador
	ld hl,064dch		;067b
	ld a,(hl)			;067e   ; la velocidad
	inc a			;067f
	cp 006h		;0680   ; 5 como mucho
	ret nc			;0682
	ld (hl),a			;0683
	ld a,001h		;0684   ; a pintar
	ld (0653ch),a		;0686
	ret			;0689
baja_arma2:		; El arma 0x699A - 1 (no por debajo de 0); al llegar a 2 o 3 pide companero
	ld a,(006dfh)		;068a   ; no ahora
	dec a			;068d
	ret z			;068e
	ld hl,0699ah		;068f   ; el arma
	ld a,(hl)			;0692
	dec a			;0693
	cp 0ffh		;0694   ; ya era 0
	ret z			;0696
	ld (hl),a			;0697
	ld a,001h		;0698
	ld (0653eh),a		;069a   ; a pintar
	ld a,(hl)			;069d
	cp 002h		;069e   ; arma 2
	jr z,pide_comp1		;06a0
	cp 003h		;06a2   ; arma 3
	jr z,pide_comp2		;06a4
	ret			;06a6
pide_comp1:		; 0x64E1 = 1
	ld a,001h		;06a7   ; pide el companero 1
	ld (064e1h),a		;06a9
	ret			;06ac
pide_comp2:		; 0x64E2 = 1
	ld a,001h		;06ad   ; pide el companero 2
	ld (064e2h),a		;06af
	ret			;06b2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x06b3..0x06ed  (58 bytes)

; ----------------------------------------------------------------------
; Sin uso: subia el arma 0x699A (hasta 4) y pedia los companeros
; ----------------------------------------------------------------------
DATA_06B3:
	defb 03ah,0dfh,006h,03dh,0c8h,021h,09ah,069h,07eh,0feh,004h,0c8h,03ch,077h,03eh,001h	; 06b3  :..=.!.i~...<w>.
	defb 032h,03eh,065h,03eh,001h,032h,0dfh,006h,07eh,0feh,004h,028h,009h,0feh,003h,0c0h	; 06c3  2>e>.2..~..(....
	defb 03eh,001h,032h,0dfh,064h,0c9h,03eh,001h,032h,0e0h,064h,0c9h,001h,021h,089h,069h	; 06d3  >.2.d.>.2.d..!.i
	defb 07eh,03ch,0c8h,077h,03eh,001h,032h,03dh,065h,0c9h	; 06e3  ~<.w>.2=e.

; ======================================================================
; CODIGO 0x06ed..0x0729  (60 bytes)
; ======================================================================


companeros:		; Los companeros pedidos (0x64DF y 0x64E0) aparecen
	ld a,(064dfh)		;06ed   ; el primero
	or a			;06f0
	jr z,L_06F8		;06f1
	di			;06f3
	call companero1		;06f4   ; lo pone
	ei			;06f7
L_06F8:
	ld a,(064e0h)		;06f8   ; el segundo
	or a			;06fb
	ret z			;06fc
	di			;06fd
	call companero2		;06fe   ; lo pone
	ei			;0701
	ret			;0702
pausa:		; La tecla 0 (fila 0 del teclado): pausa
	ld a,(0c042h)		;0703   ; resto: no se usa
	cpl			;0706
	and 040h		;0707
	ld a,(0c042h)		;0709   ; fila 0
	ld hl,0072ah		;070c   ; la de antes
	cp (hl)			;070f
	ld (hl),a			;0710
	ret z			;0711   ; sin cambio
	cpl			;0712   ; la 0 pulsada
	and 001h		;0713
	call nz,en_pausa		;0715
	ret			;0718
boton_a:		; Boton A recien pulsado: gira la direccion de disparo
	ld a,(0c03ch)		;0719   ; la entrada
	and 080h		;071c   ; boton A (bit 7)
	ld hl,00729h		;071e   ; la de antes
	cp (hl)			;0721
	ld (hl),a			;0722
	ret z			;0723   ; sin cambio
	or a			;0724   ; soltado
	ret z			;0725
	jp gira_canon		;0726   ; pulsado

; ----------------------------------------------------------------------
; DATOS sin identificar  0x0729..0x072e  (5 bytes)

; ----------------------------------------------------------------------
; Lo de antes del boton A y de la fila 0
; ----------------------------------------------------------------------
DATA_0729:
	defb 000h,000h,000h,000h,000h	; 0729

; ======================================================================
; CODIGO 0x072e..0x078a  (92 bytes)
; ======================================================================


en_pausa:		; Pausa: ganchos fuera, musica en pausa, espera a soltar y a pulsar otra vez la 0
	di			;072e
	call ganchos_fuera		;072f   ; ganchos fuera
	call 0c015h		;0732   ; PSG: pausa
	ei			;0735
suelta_0:
	ld a,(0c042h)		;0736
	cpl			;0739   ; la 0 aun pulsada
	and 001h		;073a
	jr nz,suelta_0		;073c
pulsa_0:
	ld a,(0c042h)		;073e
	cpl			;0741   ; hasta pulsarla
	and 001h		;0742
	jr nz,fin_pausa		;0744
	jr pulsa_0		;0746
fin_pausa:
	call 0c018h		;0748   ; PSG: sigue
	call ganchos		;074b   ; ganchos dentro
	ei			;074e
	ret			;074f
teclas_prueba:		; Teclas de prueba: 1 hace el scroll mas lento, 2 mas rapido (cada 5 vueltas), 3 a su paso (25)
	ld a,(0c042h)		;0750
	cpl			;0753   ; la 1
	and 002h		;0754
	jr nz,mas_lento		;0756
	ld a,(0c042h)		;0758
	cpl			;075b   ; la 2
	and 004h		;075c
	jr nz,mas_rapido		;075e
	ld a,(0c042h)		;0760
	cpl			;0763   ; la 3
	and 008h		;0764
	jr nz,paso_normal		;0766
	ret			;0768
mas_lento:		; Cada 5 vueltas, la espera del scroll + 1
	ld hl,0078ah		;0769   ; cada 5
	dec (hl)			;076c
	ret nz			;076d
	ld (hl),005h		;076e
	ld hl,002d7h		;0770   ; la espera
	inc (hl)			;0773
	ret			;0774
mas_rapido:		; Cada 5 vueltas, la espera - 1 (minimo 1)
	ld hl,0078ah		;0775   ; cada 5
	dec (hl)			;0778
	ret nz			;0779
	ld (hl),005h		;077a
	ld hl,002d7h		;077c   ; la espera
	dec (hl)			;077f
	ret nz			;0780
	ld (hl),001h		;0781   ; minimo 1
	ret			;0783
paso_normal:		; La espera del scroll a 25
	ld a,019h		;0784   ; 25
	ld (002d7h),a		;0786
	ret			;0789

; ----------------------------------------------------------------------
; DATOS sin identificar  0x078a..0x121b  (2705 bytes)

; ----------------------------------------------------------------------
; La cuenta de las teclas de prueba (5) y, desde 0x078B, los trozos de SF (133 de 8x8; colores 0x428 mas alla)
; ----------------------------------------------------------------------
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


partida:		; Partida nueva: todo fuera, la fase que toca, el titulo (STG7), la preparacion y la fase
	call todo_fuera		;121b   ; pantalla y sonido fuera
	call otra_fase		;121e   ; la misma fase o una nueva
	ld a,(01894h)		;1221   ; con 0x1894 = 2 (STG6 ya en la VRAM) no carga aqui el BGM
	cp 002h		;1224
	call nz,carga_bgm		;1226   ; el BGM de la fase
	call sprites_fase		;1229   ; sprites de la fase
	call titulo		;122c   ; el titulo
	call vars_partida		;122f   ; variables de la partida
	call prepara_fase		;1232   ; la fase
	ret			;1235
fase_nueva:		; La fase de 0x6362 (tras acabar la anterior)
	ld a,001h		;1236   ; recarga lo de la fase
	ld (01778h),a		;1238
	call prepara_fase		;123b
	ret			;123e
prepara_fase:		; Todo lo de una fase: limpia, carga del disco MAP/PAT/EN/STG/BGM (si es otra fase), sprites, marcador, mapa y musica
	call todo_fuera		;123f   ; pantalla y sonido fuera
	ld a,001h		;1242
	ld (01778h),a		;1244   ; cargar
	xor a			;1247
	ld (0fb18h),a		;1248   ; 0xFB18 = 0
	xor a			;124b
	call sprites_fuera_desde		;124c   ; sprites fuera
	call pantalla_off		;124f   ; pantalla apagada
	call nada2		;1252
	call objetos_cero		;1255   ; objetos a cero
	call balas_cero		;1258   ; la tabla de objetos
	call enemigos_cero		;125b   ; tablas del guion
	call objetos_cero2		;125e   ; variables de la fase
	call sat_a_cero		;1261   ; SAT a cero
	call pantalla_fase		;1264   ; la pantalla de la fase (STG6)
	call fase9		;1267   ; la fase 9
	call nave_inicio		;126a   ; la nave
	call carga_bgm		;126d   ; el BGM
	call marcador_vram		;1270   ; el marcador y las direcciones de la VRAM
	call limites_fase		;1273   ; el scroll
	ld a,(01778h)		;1276   ; misma fase: no recarga el guion
	cp 002h		;1279
	jr z,prepara_fase2		;127b
	ld a,(06362h)		;127d   ; el STGn de la fase
	call carga_stg		;1280
prepara_fase2:
	call pantalla_limpia		;1283   ; sprites fuera
	call carga_fase		;1286   ; MAP, PAT y EN de la fase
	call sprites_fase		;1289   ; sprites de la fase
	ld hl,06b55h		;128c   ; paleta de 0x6B55
	call paleta_ya		;128f   ; de golpe
	call sat_a_cero		;1292   ; SAT a cero
	call pinta_marcador		;1295   ; el marcador
	call mapa_fase		;1298   ; la cabecera y el scroll
	call musica_fase		;129b   ; la musica de la fase
	call pinta_canon		;129e   ; la direccion de disparo
	call arma_marcador		;12a1   ; el arma
	call pantalla_on		;12a4   ; pantalla encendida
	call sprites_on		;12a7   ; sprites encendidos
	ret			;12aa
el_final:		; El final: STG8, BGM8, los graficos del final (0x1993), el scroll a su paso (cada 10 cuadros) hasta que se pulsa
	ld a,008h		;12ab   ; STG8
	ld (06363h),a		;12ad
	call todo_fuera		;12b0   ; todo fuera
	xor a			;12b3
	ld (0fb18h),a		;12b4
	xor a			;12b7
	call sprites_fuera_desde		;12b8   ; sprites fuera
	call pantalla_off		;12bb   ; pantalla apagada
	call nada2		;12be
	ld a,008h		;12c1   ; BGM8
	call carga_bgm_n		;12c3
	call objetos_cero		;12c6   ; objetos a cero
	call balas_cero		;12c9   ; la tabla de objetos
	call enemigos_cero		;12cc   ; tablas del guion
	call objetos_cero2		;12cf   ; variables
	call sat_a_cero		;12d2   ; SAT a cero
	call marcador_vram		;12d5   ; marcador
	call limites_fase		;12d8   ; scroll
	call pantalla_limpia		;12db   ; sprites fuera
	call graficos_final		;12de   ; los ficheros del final
	call mapa_fase		;12e1   ; la cabecera
	xor a			;12e4
	call scroll_paso		;12e5   ; el mapa
	call pantalla_on		;12e8   ; pantalla encendida
	call sprites_on		;12eb   ; sprites encendidos
	xor a			;12ee
	call marcador_todo		;12ef   ; marcador sin pintar
	ld a,0c3h		;12f2   ; ganchos: la SAT
	ld (0c038h),a		;12f4
	ld hl,0041ah		;12f7
	ld (0c039h),hl		;12fa
	ld (0c04fh),a		;12fd   ; los guiones
	ld hl,03087h		;1300
	ld (0c050h),hl		;1303
	ld (0c057h),a		;1306   ; la animacion de patrones
	ld hl,025fbh		;1309
	ld (0c058h),hl		;130c
	ei			;130f
	ld a,001h		;1310   ; scroll en marcha
	ld (064e7h),a		;1312
	ld a,00ah		;1315   ; cada 10 cuadros
	ld (002d7h),a		;1317
	ld a,002h		;131a   ; redibujar cada 2
	ld (002d3h),a		;131c
	xor a			;131f   ; la nave fuera
	ld (0697ch),a		;1320
	ld a,014h		;1323   ; efecto 0x14
	call toca_efecto		;1325
	ei			;1328
	ld a,078h		;1329   ; 0xCFF4 = 120
	ld (0cff4h),a		;132b
	ld a,001h		;132e
	ld (01572h),a		;1330
	ld a,0a5h		;1333   ; textos con +0xA5
	ld (01737h),a		;1335
	xor a			;1338   ; la interrupcion completa
	ld (0c06bh),a		;1339
final_bucle:		; Scroll y tareas hasta pulsar el boton; luego todo fuera
	ei			;133c
	call scroll_a_tiempo		;133d   ; scroll
	call tareas		;1340   ; tareas
	call boton		;1343   ; boton
	jr nc,final_bucle		;1346
	ld a,019h		;1348   ; el scroll a su paso
	ld (002d7h),a		;134a
	di			;134d
	ld a,0c9h		;134e   ; ganchos fuera
	ld (0c038h),a		;1350
	ld (0c04fh),a		;1353
	call 0c006h		;1356   ; PSG: calla
	call pantalla_off		;1359   ; pantalla apagada
	call nada2		;135c
	ret			;135f
fase9:		; STG9 (la entrada a la partida): scroll hasta que el guion pone 0xFB19
	ld a,009h		;1360   ; STG9
	ld (06363h),a		;1362
	call objetos_cero		;1365   ; objetos a cero
	call balas_cero		;1368   ; la tabla de objetos
	call enemigos_cero		;136b   ; tablas del guion
	call objetos_cero2		;136e   ; variables
	call sat_a_cero		;1371   ; SAT a cero
	call vram_pantalla		;1374   ; direcciones de la VRAM
	call limites_fase		;1377   ; scroll
	call pantalla_limpia		;137a   ; sprites fuera
	call cache_stg9		;137d   ; lo de STG9 (cache de la VRAM)
	call mapa_fase		;1380   ; la cabecera
	xor a			;1383
	call scroll_paso		;1384   ; el mapa
	call pantalla_on		;1387   ; pantalla encendida
	call nada2		;138a
	xor a			;138d
	call sprites_fuera_desde		;138e   ; sprites fuera
	di			;1391
	call sat_a_vram		;1392   ; SAT a la VRAM
	ld a,0c3h		;1395   ; gancho: los guiones
	ld (0c04fh),a		;1397
	ld hl,03087h		;139a
	ld (0c050h),hl		;139d
	ei			;13a0
	ei			;13a1
fase9_bucle:
	call scroll_a_tiempo		;13a2   ; scroll
	ld a,(0fb19h)		;13a5   ; el guion acaba
	or a			;13a8
	jr z,fase9_bucle		;13a9
	xor a			;13ab   ; hecho
	ld (0fb19h),a		;13ac
	di			;13af
	ld a,0c9h		;13b0   ; gancho fuera
	ld (0c04fh),a		;13b2
	call objetos_cero		;13b5   ; objetos a cero
	ret			;13b8
continuar:		; La pantalla de continuar (STG6): F1..F5 vuelven a empezar en esa fase (si ya se llego a ella); el boton, partida nueva desde la 1
	call sin_fin_partida		;13b9   ; fin de partida hecho
	call pantalla_off		;13bc   ; pantalla apagada
	call pantalla_limpia		;13bf   ; sprites fuera
	di			;13c2
	ld hl,06b55h		;13c3   ; paleta
	call paleta_a_vdp		;13c6   ; de golpe
	call todo_fuera		;13c9   ; todo fuera
	ld a,006h		;13cc   ; STG6
	ld (06363h),a		;13ce
	call nada2		;13d1
	call cache_stg6		;13d4   ; lo de STG6 (cache de la VRAM)
	call textos_continuar		;13d7   ; los textos
	call pantalla_on		;13da   ; pantalla encendida
	xor a			;13dd
	call sprites_fuera_desde		;13de   ; sprites fuera
	di			;13e1
	call sat_a_vram		;13e2   ; SAT a la VRAM
	call nada2		;13e5
continuar_bucle:		; Lee las teclas de funcion (fila 6: F1 F2 F3; fila 7: F4 F5) y el boton
	di			;13e8
	ld a,006h		;13e9   ; fila 6 del teclado
	call fila_teclado		;13eb
	ei			;13ee
	bit 5,a		;13ef   ; F1
	jr z,f1		;13f1
	bit 6,a		;13f3   ; F2
	jr z,f2		;13f5
	bit 7,a		;13f7   ; F3
	jr z,f3		;13f9
	di			;13fb
	ld a,007h		;13fc   ; fila 7
	call fila_teclado		;13fe
	ei			;1401
	bit 0,a		;1402   ; F4
	jr z,f4		;1404
	bit 1,a		;1406   ; F5
	jr z,f5		;1408
	call boton		;140a   ; el boton
	jr nc,continuar_bucle		;140d
	ld a,001h		;140f   ; partida nueva: fase 1
	ld (06362h),a		;1411
	call 0c006h		;1414   ; PSG: calla
	jp reinicia		;1417   ; a empezar
f1:		; Fase 1
	ld a,001h		;141a   ; fase 1
	ld (06362h),a		;141c
	jr continua		;141f   ; continua
f2:		; Fase 2, si se llego
	ld a,(06362h)		;1421
	sub 002h		;1424   ; aun no
	jr c,continuar_bucle		;1426
	ld a,002h		;1428
	ld (06362h),a		;142a
	jr continua		;142d
f3:		; Fase 3, si se llego
	ld a,(06362h)		;142f
	sub 003h		;1432   ; aun no
	jr c,continuar_bucle		;1434
	ld a,003h		;1436   ; fase 3
	ld (06362h),a		;1438
	jr continua		;143b   ; continua
f4:		; Fase 4, si se llego
	ld a,(06362h)		;143d
	sub 004h		;1440   ; aun no
	jr c,continuar_bucle		;1442
	ld a,004h		;1444   ; fase 4
	ld (06362h),a		;1446
	jr continua		;1449   ; continua
f5:		; Fase 5, si se llego
	ld a,(06362h)		;144b
	sub 005h		;144e   ; aun no
	jr c,continuar_bucle		;1450
	ld a,005h		;1452   ; fase 5
	ld (06362h),a		;1454
	jr continua		;1457   ; continua
continua:		; Los colores de sprite, variables de partida y la fase elegida
	ld hl,06c00h		;1459   ; colores de sprite de la fase
	ld de,01c00h		;145c   ; a 0x1C00
	ld bc,00040h		;145f
	xor a			;1462
	call a_vram		;1463
	ei			;1466
	call vars_partida		;1467   ; variables de la partida
	call prepara_fase		;146a   ; la fase
	ld sp,0da00h		;146d   ; pila nueva
	jp sigue_partida		;1470   ; al bucle
titulo:		; El titulo (STG7): scroll rapido, los textos de 0x7B40/0x7B60; cuando aparecen los tres textos, espera el boton (si tarda, otra vez)
	ld a,007h		;1473   ; STG7
	ld (06363h),a		;1475
	call objetos_cero		;1478   ; objetos a cero
	call balas_cero		;147b   ; la tabla
	call enemigos_cero		;147e   ; tablas del guion
	call objetos_cero2		;1481   ; variables
	call sat_a_cero		;1484   ; SAT a cero
	call vram_pantalla		;1487   ; direcciones de la VRAM
	call limites_fase		;148a   ; scroll
	call pantalla_limpia		;148d   ; sprites fuera
	call cache_stg7		;1490   ; lo de STG7 (cache)
	call mapa_fase		;1493   ; la cabecera
	call 0c006h		;1496   ; PSG: calla
	xor a			;1499
	call scroll_paso		;149a   ; el mapa
	call pantalla_on		;149d   ; pantalla encendida
	call sprites_on		;14a0   ; sprites encendidos
	ld a,0c3h		;14a3   ; ganchos: SAT y guiones
	ld (0c038h),a		;14a5
	ld hl,0041ah		;14a8
	ld (0c039h),hl		;14ab
	ld (0c04fh),a		;14ae
	ld hl,03087h		;14b1
	ld (0c050h),hl		;14b4
	ei			;14b7
	ld a,001h		;14b8   ; scroll en marcha
	ld (064e7h),a		;14ba
	ld a,001h		;14bd   ; cada cuadro
	ld (002d7h),a		;14bf
	xor a			;14c2   ; la nave fuera
	ld (0697ch),a		;14c3
	ld a,014h		;14c6   ; efecto 0x14
	call toca_efecto		;14c8
	ei			;14cb
	xor a			;14cc   ; 0xCFF4 = 0
	ld (0cff4h),a		;14cd
	ld a,001h		;14d0   ; texto 1
	ld (01572h),a		;14d2
	ld a,0a5h		;14d5   ; textos con +0xA5
	ld (01737h),a		;14d7
	ld hl,07b40h		;14da   ; un texto
	ld e,(hl)			;14dd
	inc hl			;14de
	ld d,(hl)			;14df
	inc hl			;14e0
	inc hl			;14e1
	call pinta_texto		;14e2   ; lo pinta
	ld hl,07b60h		;14e5   ; otro
	ld e,(hl)			;14e8
	inc hl			;14e9
	ld d,(hl)			;14ea
	inc hl			;14eb
	inc hl			;14ec
	call pinta_texto		;14ed   ; lo pinta
	xor a			;14f0   ; espera: 256 x 256 vueltas
	ld (0153dh),a		;14f1
	ld a,0ffh		;14f4
	ld (0153eh),a		;14f6
titulo_textos:		; Scroll y los textos uno a uno
	ei			;14f9
	call scroll_a_tiempo		;14fa   ; scroll
	call titulo_texto		;14fd   ; el texto siguiente
	ld a,(01572h)		;1500   ; hasta el tercero
	cp 003h		;1503
	jr nz,titulo_textos		;1505
titulo_espera:		; Espera el boton; si no llega, el titulo de nuevo
	ld hl,0153dh		;1507   ; cuenta
	dec (hl)			;150a
	jr nz,titulo_boton		;150b
	ld hl,0153eh		;150d   ; otra cuenta
	dec (hl)			;1510
	jp z,titulo		;1511   ; se acabo: de nuevo
titulo_boton:
	call pausa_corta		;1514   ; una pausa
	call boton		;1517   ; boton
	jr nc,titulo_espera		;151a
	ld a,019h		;151c   ; el scroll a su paso
	ld (002d7h),a		;151e
	di			;1521
	ld a,0c9h		;1522   ; ganchos fuera
	ld (0c038h),a		;1524
	ld (0c04fh),a		;1527
	call 0c006h		;152a   ; PSG: calla
	call pantalla_off		;152d   ; pantalla apagada
	call nada2		;1530
	ret			;1533
pausa_corta:		; 48 vueltas
	ld hl,00030h		;1534   ; 48 vueltas
L_1537:
	dec hl			;1537   ; una menos
	ld a,h			;1538
	or l			;1539
	jr nz,L_1537		;153a   ; hasta 0
	ret			;153c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x153d..0x1540  (3 bytes)
DATA_153D:
	defb 000h,000h,000h	; 153d

; ======================================================================
; CODIGO 0x1540..0x1572  (50 bytes)
; ======================================================================


titulo_texto:		; Cada 240 cuadros, el texto siguiente (tabla 0x1710) y dos lineas de 0x7B00
	ld a,(0cff4h)		;1540   ; la cuenta
	cp 0f0h		;1543   ; 240
	ret c			;1545
	ld a,(01572h)		;1546   ; cual toca
	cp 003h		;1549   ; ya estan los tres
	ret z			;154b
	ld hl,07b00h		;154c   ; la linea de 0x7B00
	ld e,(hl)			;154f
	inc hl			;1550
	ld d,(hl)			;1551
	inc hl			;1552
	inc hl			;1553
	call pinta_texto		;1554   ; la pinta
	ld hl,07b00h		;1557
	ld e,(hl)			;155a
	inc e			;155b   ; una fila mas abajo
	inc hl			;155c
	ld d,(hl)			;155d
	inc hl			;155e
	inc hl			;155f
	call pinta_texto		;1560   ; la pinta
	ld a,(01572h)		;1563   ; el texto
	call texto_titulo		;1566   ; lo pinta
	ld hl,01572h		;1569   ; el siguiente
	inc (hl)			;156c
	xor a			;156d
	ld (0cff4h),a		;156e   ; cuenta a 0
	ret			;1571

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1572..0x1573  (1 bytes)
DATA_1572:
	defb 000h	; 1572

; ======================================================================
; CODIGO 0x1573..0x160e  (155 bytes)
; ======================================================================


pantalla_fase:		; Entre fases (STG6): la fase con su texto, la musica 4, la nave entrando y espera el boton
	ld a,006h		;1573   ; STG6
	ld (06363h),a		;1575
	call marcador_vram		;1578   ; marcador
	call limites_fase		;157b   ; scroll
	call pantalla_limpia		;157e   ; sprites fuera
	call cache_stg6		;1581   ; lo de STG6
	call mapa_fase		;1584   ; la cabecera
	ld a,004h		;1587   ; pieza 4
	call toca_musica		;1589
	ei			;158c
	xor a			;158d
	call scroll_paso		;158e   ; el mapa
	call texto_fase		;1591   ; el texto de la fase
	call nave_entrando		;1594   ; la nave
	call pantalla_on		;1597   ; pantalla encendida
	call sprites_on		;159a   ; sprites encendidos
	xor a			;159d   ; 0x6996 = 0
	ld (06996h),a		;159e
	inc a			;15a1
	ld (06a5eh),a		;15a2   ; los dos companeros
	ld (06a86h),a		;15a5
	di			;15a8
	ld a,0c3h		;15a9   ; ganchos: SAT y nave
	ld (0c038h),a		;15ab
	ld hl,0041ah		;15ae
	ld (0c039h),hl		;15b1
	ld (0c034h),a		;15b4
	ld hl,02ef1h		;15b7
	ld (0c035h),hl		;15ba
	ei			;15bd
pantalla_fase_boton:
	call boton		;15be   ; boton
	jr nc,pantalla_fase_boton		;15c1
	di			;15c3
	ld a,0c9h		;15c4   ; ganchos fuera
	ld (0c038h),a		;15c6
	ld (0c034h),a		;15c9
	xor a			;15cc   ; companeros fuera
	ld (06a5eh),a		;15cd
	ld (06a86h),a		;15d0
	call 0c006h		;15d3   ; PSG: calla
	call pantalla_off		;15d6   ; pantalla apagada
	call nada2		;15d9
	ret			;15dc
nave_entrando:		; La nave donde dice la tabla 0x160E por fase, con su guion 0x5C8D
	ld a,(06362h)		;15dd   ; la fase
	dec a			;15e0
	add a,a			;15e1
	ld e,a			;15e2
	ld d,000h		;15e3
	ld hl,0160eh		;15e5   ; la tabla
	add hl,de			;15e8
	ld e,(hl)			;15e9   ; la posicion
	inc hl			;15ea
	ld d,(hl)			;15eb
	ld hl,06411h		;15ec   ; en la SAT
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
	ld (0697fh),de		;15f9   ; en la nave
	ld (06981h),de		;15fd
	ld hl,06992h		;1601   ; con guion
	set 4,(hl)		;1604
	ld hl,05c8dh		;1606   ; el guion
	ld (0697dh),hl		;1609
	ei			;160c
	ret			;160d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x160e..0x1618  (10 bytes)

; ----------------------------------------------------------------------
; La posicion de la nave en la pantalla entre fases, una por fase
; ----------------------------------------------------------------------
DATA_160E:
	defb 06ch,060h,032h,034h,020h,078h,032h,0bah,010h,0a0h	; 160e  l`24 x2...

; ======================================================================
; CODIGO 0x1618..0x1637  (31 bytes)
; ======================================================================


texto_fase:		; El texto de la fase (tabla 0x1637), letras + 0xA0
	ld a,0a0h		;1618   ; letras + 0xA0
	ld (01737h),a		;161a
	ld a,(06362h)		;161d   ; la fase
	dec a			;1620
	add a,a			;1621
	ld e,a			;1622
	ld d,000h		;1623
	ld hl,01637h		;1625   ; la tabla
	add hl,de			;1628
	ld e,(hl)			;1629
	inc hl			;162a
	ld d,(hl)			;162b
	ex de,hl			;162c
	ld e,(hl)			;162d   ; donde
	inc hl			;162e
	ld d,(hl)			;162f
	inc hl			;1630
	ld a,(hl)			;1631   ; cuantas
	inc hl			;1632
	call pinta_texto		;1633   ; lo pinta
	ret			;1636

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1637..0x1641  (10 bytes)

; ----------------------------------------------------------------------
; Los textos de cada fase
; ----------------------------------------------------------------------
DATA_1637:
	defb 000h,072h,020h,072h,040h,072h,060h,072h,080h,072h	; 1637  .r r@r`r.r

; ======================================================================
; CODIGO 0x1641..0x1658  (23 bytes)
; ======================================================================


textos_continuar:		; Los textos de continuar (0x72A0, 0x72C0) y los de las fases a las que se llego (tabla 0x1658)
	ld hl,072a0h		;1641   ; un texto
	call texto		;1644
	ld hl,072c0h		;1647   ; otro
	call texto		;164a
	ld a,(06362h)		;164d   ; la fase
	dec a			;1650
	ld de,01658h		;1651   ; la tabla de textos
	call salta_tabla		;1654   ; los de esa fase
	ret			;1657

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1658..0x1662  (10 bytes)
DATA_1658:
	defb 06ch,016h,076h,016h,089h,016h,0a5h,016h,0cch,016h	; 1658  l.v.......

; ======================================================================
; CODIGO 0x1662..0x1676  (20 bytes)
; ======================================================================


texto:		; Un texto: palabra (columna, fila) y las letras
	ld e,(hl)			;1662   ; la posicion
	inc hl			;1663
	ld d,(hl)			;1664
	inc hl			;1665
	ld a,(hl)			;1666   ; el largo
	inc hl			;1667
	call pinta_texto		;1668   ; lo pinta
	ret			;166b

; ----------------------------------------------------------------------
; Textos de las fases en continuar (uno por fase, cada uno pinta las anteriores)
; ----------------------------------------------------------------------
	ld de,0080fh		;166c
	ld hl,072e3h		;166f
	call pinta_texto		;1672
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


texto_titulo:		; El texto A del titulo (tabla 0x1710)
	add a,a			;16fa
	ld e,a			;16fb
	ld d,000h		;16fc
	ld hl,01710h		;16fe   ; la tabla
	add hl,de			;1701
	ld e,(hl)			;1702
	inc hl			;1703
	ld d,(hl)			;1704
	ex de,hl			;1705
	ld e,(hl)			;1706   ; la posicion
	inc hl			;1707
	ld d,(hl)			;1708
	inc hl			;1709
	ld a,(hl)			;170a   ; cuantas
	inc hl			;170b
	call pinta_texto		;170c   ; lo pinta
	ret			;170f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1710..0x1717  (7 bytes)

; ----------------------------------------------------------------------
; Los textos del titulo
; ----------------------------------------------------------------------
DATA_1710:
	defb 000h,07bh,080h,07bh,0e0h,07bh,0c9h	; 1710

; ======================================================================
; CODIGO 0x1717..0x1736  (31 bytes)
; ======================================================================


pinta_texto:		; Las letras de HL (acabadas en 0) en la columna D, fila E, mas 0x1737
	call vram_de		;1717   ; la VRAM
letra_texto:
	push hl			;171a
	push de			;171b
	ld b,(hl)			;171c   ; la letra
	ld a,(01737h)		;171d   ; + base
	add a,b			;1720
	ld hl,01736h		;1721
	ld (hl),a			;1724   ; en 0x1736
	xor a			;1725
	ld bc,00001h		;1726   ; una
	call a_vram		;1729   ; a la VRAM
	ei			;172c
	pop de			;172d
	pop hl			;172e
	inc hl			;172f   ; la siguiente
	inc de			;1730
	ld a,(hl)			;1731   ; 0: fin
	or a			;1732
	jr nz,letra_texto		;1733
	ret			;1735

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1736..0x1738  (2 bytes)

; ----------------------------------------------------------------------
; La letra a escribir y la base (0x1737)
; ----------------------------------------------------------------------
DATA_1736:
	defb 000h,000h	; 1736

; ======================================================================
; CODIGO 0x1738..0x1778  (64 bytes)
; ======================================================================


boton:		; Acarreo si se pulsa: espacio (fila 8) o el boton A recien pulsado
	ld a,008h		;1738   ; fila 8
	di			;173a
	call fila_teclado		;173b
	ei			;173e
	and 001h		;173f   ; espacio
	jr z,si		;1741
	ei			;1743
	ld a,(0c03ch)		;1744   ; la entrada
	and 080h		;1747   ; boton A
	ld hl,00729h		;1749   ; lo de antes
	cp (hl)			;174c
	ld (hl),a			;174d
	jr z,no		;174e   ; sin cambio
	or a			;1750   ; soltado
	jr z,no		;1751
si:		; Acarreo
	scf			;1753   ; si
	ret			;1754
no:		; Sin acarreo
	or a			;1755   ; no
	ret			;1756
otra_fase:		; 0x1778 = 1 (cargar del disco) si la fase es otra o se tiene pulsada la tecla 7; 2 si es la misma
	ld a,(01779h)		;1757   ; la ultima cargada
	ld d,a			;175a
	ld a,(06362h)		;175b   ; la de ahora
	cp d			;175e
	jr z,misma_fase		;175f   ; la misma
	ld (01779h),a		;1761   ; apuntada
cargar:		; 0x1778 = 1
	ld a,001h		;1764   ; cargar del disco
	ld (01778h),a		;1766
	ret			;1769
misma_fase:		; La misma fase: con la tecla 7 pulsada se carga de nuevo; si no, 2 (sin cargar)
	ld a,(0c042h)		;176a   ; fila 0
	cpl			;176d
	and 080h		;176e   ; la tecla 7
	jr nz,cargar		;1770
	ld a,002h		;1772   ; sin cargar
	ld (01778h),a		;1774
	ret			;1777

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1778..0x177a  (2 bytes)
DATA_1778:
	defb 000h,000h	; 1778

; ======================================================================
; CODIGO 0x177a..0x1894  (282 bytes)
; ======================================================================


todo_fuera:		; Calla, ganchos fuera y los cuatro animadores parados
	di			;177a
	call 0c006h		;177b   ; PSG: calla
	ei			;177e
	call ganchos_fuera		;177f   ; ganchos fuera
	xor a			;1782
	call para_animador		;1783   ; animador 0
	ld a,001h		;1786
	call para_animador		;1788   ; animador 1
	ld a,002h		;178b
	call para_animador		;178d   ; animador 2
	ld a,003h		;1790
	call para_animador		;1792   ; animador 3
	ei			;1795
	ret			;1796
ganchos_fuera:		; Los nueve ganchos de PSG a ret
	di			;1797
	ld a,0c9h		;1798   ; ret
	ld (0c030h),a		;179a   ; en cada gancho
	ld (0c034h),a		;179d
	ld (0c038h),a		;17a0
	ld (0c047h),a		;17a3
	ld (0c04bh),a		;17a6
	ld (0c04fh),a		;17a9
	ld (0c053h),a		;17ac
	ld (0c057h),a		;17af
	ld (0c05bh),a		;17b2
	ret			;17b5
ganchos:		; Los ganchos de PSG: 0x3198, nave 0x2EF1, SAT 0x041A, 0x3180, 0x318C, guiones 0x3087, 0x4759, patrones 0x25FB
	di			;17b6
	ld a,0c3h		;17b7   ; jp
	ld (0c030h),a		;17b9
	ld hl,03198h		;17bc   ; 0x3198
	ld (0c031h),hl		;17bf
	ld (0c034h),a		;17c2
	ld hl,02ef1h		;17c5   ; la nave
	ld (0c035h),hl		;17c8
	ld (0c038h),a		;17cb
	ld hl,0041ah		;17ce   ; la SAT
	ld (0c039h),hl		;17d1
	ld (0c047h),a		;17d4
	ld hl,03180h		;17d7   ; 0x3180
	ld (0c048h),hl		;17da
	ld (0c04bh),a		;17dd
	ld hl,0318ch		;17e0   ; 0x318C
	ld (0c04ch),hl		;17e3
	ld (0c04fh),a		;17e6
	ld hl,03087h		;17e9   ; los guiones
	ld (0c050h),hl		;17ec
	ld (0c053h),a		;17ef
	ld hl,04759h		;17f2   ; 0x4759
	ld (0c054h),hl		;17f5
	ld (0c057h),a		;17f8
	ld hl,025fbh		;17fb   ; la animacion de patrones
	ld (0c058h),hl		;17fe
	ei			;1801
	ret			;1802
carga_stg:		; Carga el STG A en 0x7000 (nombres en 0x1ED3)
	dec a			;1803   ; x2
	add a,a			;1804
	ld e,a			;1805
	ld d,000h		;1806
	ld hl,01ed3h		;1808   ; la tabla de nombres
	add hl,de			;180b
	ld e,(hl)			;180c   ; el nombre
	inc hl			;180d
	ld d,(hl)			;180e
	ld hl,07000h		;180f   ; en 0x7000
	call 0d041h		;1812   ; SYS: carga
	ret			;1815
cache_stg6:		; STG6: la primera vez del disco (y copia en la VRAM 0x4000/0x6000/0x7000 si hay 128 KB); luego de la VRAM
	ld a,(0fafch)		;1816   ; 128 KB de VRAM
	and 004h		;1819
	jr z,cache_stg6_disco		;181b   ; no
	ld a,(01894h)		;181d   ; ya en la VRAM
	cp 002h		;1820
	jr z,cache_stg6_vram		;1822   ; de la VRAM
	ld a,002h		;1824   ; la proxima vez
	ld (01894h),a		;1826
cache_stg6_disco:
	ld a,(06363h)		;1829   ; el STG
	call carga_stg		;182c
	ld hl,07000h		;182f   ; a la VRAM
	ld de,04000h		;1832
	ld bc,02000h		;1835
	xor a			;1838
	call a_cache		;1839
	ld a,(06363h)		;183c   ; su MAP
	call carga_map		;183f
	ld hl,09000h		;1842   ; a la VRAM
	ld de,06000h		;1845
	ld bc,01000h		;1848
	xor a			;184b
	call a_cache		;184c
	ld a,(06363h)		;184f   ; su PAT
	call carga_pat		;1852
	ld hl,0a000h		;1855   ; a la VRAM
	ld de,07000h		;1858
	ld bc,01000h		;185b
	xor a			;185e
	call a_cache		;185f
	call pat_a_vram		;1862   ; los patrones a la pantalla
	ret			;1865
cache_stg6_vram:		; De la VRAM a la RAM
	ld hl,07000h		;1866   ; el STG
	ld de,04000h		;1869   ; desde VRAM 0x04000
	ld bc,02000h		;186c   ; 0x2000 bytes
	ex de,hl			;186f   ; HL = origen, DE = destino
	xor a			;1870   ; pagina baja de la VRAM
	call de_cache		;1871
	ld hl,09000h		;1874   ; el MAP, a RAM 0x9000
	ld de,06000h		;1877   ; desde VRAM 0x06000
	ld bc,01000h		;187a   ; 0x1000 bytes
	ex de,hl			;187d   ; HL = origen, DE = destino
	xor a			;187e   ; pagina baja de la VRAM
	call de_cache		;187f
	ld hl,0a000h		;1882   ; el PAT, a RAM 0xA000
	ld de,07000h		;1885   ; desde VRAM 0x07000
	ld bc,01000h		;1888   ; 0x1000 bytes
	ex de,hl			;188b   ; HL = origen, DE = destino
	xor a			;188c   ; pagina baja de la VRAM
	call de_cache		;188d
	call pat_a_vram		;1890   ; a la pantalla
	ret			;1893

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1894..0x1895  (1 bytes)
DATA_1894:
	defb 000h	; 1894

; ======================================================================
; CODIGO 0x1895..0x1913  (126 bytes)
; ======================================================================


cache_stg7:		; STG7 (titulo), igual en 0x8000/0xA000/0xB000
	ld a,(0fafch)		;1895   ; 128 KB de VRAM
	and 004h		;1898
	jr z,cache_stg7_disco		;189a
	ld a,(01913h)		;189c   ; ya en la VRAM
	cp 002h		;189f
	jr z,cache_stg7_vram		;18a1
	ld a,002h		;18a3
	ld (01913h),a		;18a5
cache_stg7_disco:
	ld a,(06363h)		;18a8   ; el STG
	call carga_stg		;18ab
	ld hl,07000h		;18ae   ; a la VRAM
	ld de,08000h		;18b1
	ld bc,02000h		;18b4
	xor a			;18b7
	call a_cache		;18b8
	ld a,(06363h)		;18bb   ; su MAP
	call carga_map		;18be
	ld hl,09000h		;18c1   ; a la VRAM
	ld de,0a000h		;18c4
	ld bc,01000h		;18c7
	xor a			;18ca
	call a_cache		;18cb
	ld a,(06363h)		;18ce   ; su PAT
	call carga_pat		;18d1
	ld hl,0a000h		;18d4   ; a la VRAM
	ld de,0b000h		;18d7
	ld bc,01000h		;18da
	xor a			;18dd
	call a_cache		;18de
	call pat_a_vram		;18e1   ; a la pantalla
	ret			;18e4
cache_stg7_vram:
	ld hl,07000h		;18e5   ; el STG
	ld de,08000h		;18e8   ; desde VRAM 0x08000
	ld bc,02000h		;18eb   ; 0x2000 bytes
	ex de,hl			;18ee   ; HL = origen, DE = destino
	xor a			;18ef   ; pagina baja de la VRAM
	call de_cache		;18f0
	ld hl,09000h		;18f3   ; el MAP, a RAM 0x9000
	ld de,0a000h		;18f6   ; desde VRAM 0x0A000
	ld bc,01000h		;18f9   ; 0x1000 bytes
	ex de,hl			;18fc   ; HL = origen, DE = destino
	xor a			;18fd   ; pagina baja de la VRAM
	call de_cache		;18fe
	ld hl,0a000h		;1901   ; el PAT, a RAM 0xA000
	ld de,0b000h		;1904   ; desde VRAM 0x0B000
	ld bc,01000h		;1907   ; 0x1000 bytes
	ex de,hl			;190a   ; HL = origen, DE = destino
	xor a			;190b   ; pagina baja de la VRAM
	call de_cache		;190c
	call pat_a_vram		;190f   ; a la pantalla
	ret			;1912

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1913..0x1914  (1 bytes)
DATA_1913:
	defb 000h	; 1913

; ======================================================================
; CODIGO 0x1914..0x1992  (126 bytes)
; ======================================================================


cache_stg9:		; STG9, igual en 0xC000/0xE000/0xF000
	ld a,(0fafch)		;1914   ; 128 KB de VRAM
	and 004h		;1917
	jr z,cache_stg9_disco		;1919
	ld a,(01992h)		;191b   ; ya en la VRAM
	cp 002h		;191e
	jr z,cache_stg9_vram		;1920
	ld a,002h		;1922
	ld (01992h),a		;1924
cache_stg9_disco:
	ld a,(06363h)		;1927   ; el STG
	call carga_stg		;192a
	ld hl,07000h		;192d   ; a la VRAM
	ld de,0c000h		;1930
	ld bc,02000h		;1933
	xor a			;1936
	call a_cache		;1937
	ld a,(06363h)		;193a   ; su MAP
	call carga_map		;193d
	ld hl,09000h		;1940   ; a la VRAM
	ld de,0e000h		;1943
	ld bc,01000h		;1946
	xor a			;1949
	call a_cache		;194a
	ld a,(06363h)		;194d   ; su PAT
	call carga_pat		;1950
	ld hl,0a000h		;1953   ; a la VRAM
	ld de,0f000h		;1956
	ld bc,01000h		;1959
	xor a			;195c
	call a_cache		;195d
	call pat_a_vram		;1960   ; a la pantalla
	ret			;1963
cache_stg9_vram:
	ld hl,07000h		;1964   ; el STG
	ld de,0c000h		;1967   ; desde VRAM 0x0C000
	ld bc,02000h		;196a   ; 0x2000 bytes
	ex de,hl			;196d   ; HL = origen, DE = destino
	xor a			;196e   ; pagina baja de la VRAM
	call de_cache		;196f
	ld hl,09000h		;1972   ; el MAP, a RAM 0x9000
	ld de,0e000h		;1975   ; desde VRAM 0x0E000
	ld bc,01000h		;1978   ; 0x1000 bytes
	ex de,hl			;197b   ; HL = origen, DE = destino
	xor a			;197c   ; pagina baja de la VRAM
	call de_cache		;197d
	ld hl,0a000h		;1980   ; el PAT, a RAM 0xA000
	ld de,0f000h		;1983   ; desde VRAM 0x0F000
	ld bc,01000h		;1986   ; 0x1000 bytes
	ex de,hl			;1989   ; HL = origen, DE = destino
	xor a			;198a   ; pagina baja de la VRAM
	call de_cache		;198b
	call pat_a_vram		;198e   ; a la pantalla
	ret			;1991

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1992..0x1993  (1 bytes)
DATA_1992:
	defb 000h	; 1992

; ======================================================================
; CODIGO 0x1993..0x1aa6  (275 bytes)
; ======================================================================


graficos_final:		; El final: STG8 y los ficheros EN8* (nombres 0x204B..) a la VRAM alta (0x10000 + n x 0x800)
	ld a,(0fafch)		;1993   ; 128 KB (sin efecto: siempre igual)
	and 004h		;1996
	jr z,final_ficheros		;1998
final_ficheros:		; STG8, ocho ficheros EN8B..EN8E (P y C) a VRAM 0x11000-0x14FFF, EN8AP/EN8AC a 0x10000; MAP y PAT, los de la cache del titulo (VRAM 0xA000/0xB000)
	ld a,(06363h)		;199a   ; el STG
	call carga_stg		;199d
	ld hl,0a800h		;19a0   ; un fichero
	ld de,02057h		;19a3   ; nombre en 0x2057
	call 0d041h		;19a6   ; SYS: carga
	ld hl,0a800h		;19a9   ; desde el bufer
	ld de,01000h		;19ac   ; a 0x11000
	ld bc,00800h		;19af   ; 0x800 bytes
	ld a,001h		;19b2   ; VRAM 0x1xxxx
	call a_cache		;19b4   ; a la VRAM alta
	ld hl,0a800h		;19b7
	ld de,0205dh		;19ba   ; nombre en 0x205D
	call 0d041h		;19bd
	ld hl,0a800h		;19c0   ; desde el bufer
	ld de,01800h		;19c3   ; a 0x11800
	ld bc,00800h		;19c6   ; 0x800 bytes
	ld a,001h		;19c9   ; VRAM 0x1xxxx
	call a_cache		;19cb
	ld hl,0a800h		;19ce
	ld de,02063h		;19d1   ; nombre en 0x2063
	call 0d041h		;19d4
	ld hl,0a800h		;19d7   ; desde el bufer
	ld de,02000h		;19da   ; a 0x12000
	ld bc,00800h		;19dd   ; 0x800 bytes
	ld a,001h		;19e0   ; VRAM 0x1xxxx
	call a_cache		;19e2
	ld hl,0a800h		;19e5
	ld de,02069h		;19e8   ; nombre en 0x2069
	call 0d041h		;19eb
	ld hl,0a800h		;19ee   ; desde el bufer
	ld de,02800h		;19f1   ; a 0x12800
	ld bc,00800h		;19f4   ; 0x800 bytes
	ld a,001h		;19f7   ; VRAM 0x1xxxx
	call a_cache		;19f9
	ld hl,0a800h		;19fc
	ld de,0206fh		;19ff   ; nombre en 0x206F
	call 0d041h		;1a02
	ld hl,0a800h		;1a05   ; desde el bufer
	ld de,03000h		;1a08   ; a 0x13000
	ld bc,00800h		;1a0b   ; 0x800 bytes
	ld a,001h		;1a0e   ; VRAM 0x1xxxx
	call a_cache		;1a10
	ld hl,0a800h		;1a13
	ld de,02075h		;1a16   ; nombre en 0x2075
	call 0d041h		;1a19
	ld hl,0a800h		;1a1c   ; desde el bufer
	ld de,03800h		;1a1f   ; a 0x13800
	ld bc,00800h		;1a22   ; 0x800 bytes
	ld a,001h		;1a25   ; VRAM 0x1xxxx
	call a_cache		;1a27
	ld hl,0a800h		;1a2a
	ld de,0207bh		;1a2d   ; nombre en 0x207B
	call 0d041h		;1a30
	ld hl,0a800h		;1a33   ; desde el bufer
	ld de,04000h		;1a36   ; a 0x14000
	ld bc,00800h		;1a39   ; 0x800 bytes
	ld a,001h		;1a3c   ; VRAM 0x1xxxx
	call a_cache		;1a3e
	ld hl,0a800h		;1a41
	ld de,02081h		;1a44   ; nombre en 0x2081
	call 0d041h		;1a47
	ld hl,0a800h		;1a4a   ; desde el bufer
	ld de,04800h		;1a4d   ; a 0x14800
	ld bc,00800h		;1a50   ; 0x800 bytes
	ld a,001h		;1a53   ; VRAM 0x1xxxx
	call a_cache		;1a55
	ld hl,0a800h		;1a58
	ld de,0204bh		;1a5b   ; nombre en 0x204B
	call 0d041h		;1a5e
	ld hl,0a800h		;1a61   ; desde el bufer
	ld de,00000h		;1a64   ; a 0x10000
	ld bc,00800h		;1a67   ; 0x800 bytes
	ld a,001h		;1a6a   ; VRAM 0x1xxxx
	call a_cache		;1a6c
	ld hl,0a800h		;1a6f
	ld de,02051h		;1a72   ; nombre en 0x2051
	call 0d041h		;1a75
	ld hl,0a800h		;1a78   ; desde el bufer
	ld de,00800h		;1a7b
	ld bc,00800h		;1a7e   ; 0x800 bytes
	ld a,001h		;1a81   ; VRAM 0x1xxxx
	call a_cache		;1a83
	ld hl,09000h		;1a86   ; el MAP del titulo (cache STG7)
	ld de,0a000h		;1a89   ; VRAM 0xA000 -> RAM 0x9000
	ld bc,01000h		;1a8c
	ex de,hl			;1a8f
	xor a			;1a90
	call de_cache		;1a91
	ld hl,0a000h		;1a94   ; y el PAT
	ld de,0b000h		;1a97   ; VRAM 0xB000 -> RAM 0xA000
	ld bc,01000h		;1a9a
	ex de,hl			;1a9d
	xor a			;1a9e
	call de_cache		;1a9f
	call pat_a_vram		;1aa2
	ret			;1aa5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1aa6..0x1aa7  (1 bytes)
DATA_1AA6:
	defb 000h	; 1aa6

; ======================================================================
; CODIGO 0x1aa7..0x1ad0  (41 bytes)
; ======================================================================


carga_bgm:		; Si es otra fase, el BGM de la fase
	ld a,(01778h)		;1aa7   ; misma fase: nada
	cp 002h		;1aaa
	ret z			;1aac
	ld a,(06362h)		;1aad   ; la fase
carga_bgm_n:		; BGMn en 0xB000 (nombres en 0x1AD0)
	dec a			;1ab0
	add a,a			;1ab1   ; x2
	ld e,a			;1ab2
	ld d,000h		;1ab3
	ld hl,01ad0h		;1ab5   ; la tabla
	add hl,de			;1ab8
	ld e,(hl)			;1ab9   ; el nombre
	inc hl			;1aba
	ld d,(hl)			;1abb
	ld hl,0b000h		;1abc   ; en 0xB000
	call 0d041h		;1abf   ; SYS: carga
	ret			;1ac2
musica_fase:		; La pieza 0 del BGM
	ld a,(01778h)		;1ac3   ; la misma fase
	cp 002h		;1ac6
	jr z,pieza0		;1ac8   ; (igual)
pieza0:
	xor a			;1aca
	call toca_musica		;1acb   ; toca
	ei			;1ace
	ret			;1acf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1ad0..0x1ae0  (16 bytes)

; ----------------------------------------------------------------------
; Nombres de BGM por fase (los tres ultimos, BGM8)
; ----------------------------------------------------------------------
DATA_1AD0:
	defb 053h,01fh,058h,01fh,05dh,01fh,062h,01fh,067h,01fh,06ch,01fh,06ch,01fh,06ch,01fh	; 1ad0  S.X.].b.g.l.l.l.

; ======================================================================
; CODIGO 0x1ae0..0x1e13  (819 bytes)
; ======================================================================


marcador_vram:		; El marcador y las direcciones de la VRAM de la fase: 32 x 22 de pantalla, SAT en 0x1E00 (0x1B00 en SCREEN 2), textos de las armas, limite de EN (0xFB10) y la cadencia
	ld a,020h		;1ae0   ; 32 columnas
	ld (0636ch),a		;1ae2
	ld a,016h		;1ae5   ; 22 filas
	ld (0636bh),a		;1ae7
	ld hl,002c0h		;1aea   ; 0x02C0
	ld (0636dh),hl		;1aed
	ld hl,0a000h		;1af0   ; 0xA000
	ld (06373h),hl		;1af3
	ld hl,0a400h		;1af6   ; 0xA400
	ld (06375h),hl		;1af9
	ld a,(0fcafh)		;1afc   ; SCREEN 4
	cp 004h		;1aff
	jr z,sat_s4		;1b01
	ld hl,01b00h		;1b03   ; SCREEN 2: SAT en 0x1B00
	jr marcador_vram2		;1b06
sat_s4:		; SCREEN 4: SAT en 0x1E00
	ld hl,01e00h		;1b08   ; la SAT de SCREEN 4
marcador_vram2:
	ld (06360h),hl		;1b0b   ; la SAT
	ld a,(06362h)		;1b0e   ; la fase
	dec a			;1b11
	add a,a			;1b12
	ld e,a			;1b13
	ld d,000h		;1b14
	ld hl,0101ah		;1b16   ; tabla de textos de las armas
	add hl,de			;1b19
	ld e,(hl)			;1b1a
	inc hl			;1b1b
	ld d,(hl)			;1b1c
	ld (00356h),de		;1b1d   ; para pinta_arma
	ld a,(06362h)		;1b21   ; la fase
	dec a			;1b24
	ld e,a			;1b25
	ld d,000h		;1b26
	ld hl,00fdbh		;1b28   ; el limite inicial de EN
	add hl,de			;1b2b
	ld a,(hl)			;1b2c
	ld (0fb10h),a		;1b2d   ; 0xFB10
	ld a,(0059ch)		;1b30   ; la cadencia
	ld (064d4h),a		;1b33
	ld a,001h		;1b36   ; todo el marcador a pintar
	call marcador_todo		;1b38
	call sin_fin_partida		;1b3b
	ret			;1b3e
marcador_todo:		; Los cuatro avisos del marcador = A
	ld (0653dh),a		;1b3f   ; energia
	ld (0653eh),a		;1b42   ; arma
	ld (0653bh),a		;1b45   ; barra
	ld (0653ch),a		;1b48   ; velocidad
	ret			;1b4b
sin_fin_partida:		; 0x6541 y 0x04EC a 0
	xor a			;1b4c   ; sin muerte pendiente
	ld (06541h),a		;1b4d
	ld (004ech),a		;1b50   ; sin fundido
	ret			;1b53
vram_pantalla:		; Como marcador_vram, sin el marcador
	ld a,020h		;1b54   ; 32 columnas
	ld (0636ch),a		;1b56
	ld a,016h		;1b59   ; 22 filas
	ld (0636bh),a		;1b5b
	ld hl,002c0h		;1b5e
	ld (0636dh),hl		;1b61
	ld hl,0a000h		;1b64
	ld (06373h),hl		;1b67
	ld hl,0a400h		;1b6a
	ld (06375h),hl		;1b6d
	ld a,(0fcafh)		;1b70   ; SCREEN 4
	cp 004h		;1b73
	jr z,sat_s4b		;1b75
	ld hl,01b00h		;1b77
	jr vram_pantalla2		;1b7a
sat_s4b:
	ld hl,01e00h		;1b7c   ; la SAT de SCREEN 4
vram_pantalla2:
	ld (06360h),hl		;1b7f   ; la SAT
	ret			;1b82
carga_map:		; MAPn en 0x9000 (nombres 0x1E75)
	dec a			;1b83
	add a,a			;1b84   ; x2
	ld l,a			;1b85
	ld h,000h		;1b86
	ld de,01e75h		;1b88   ; la tabla
	add hl,de			;1b8b
	ld e,(hl)			;1b8c   ; el nombre
	inc hl			;1b8d
	ld d,(hl)			;1b8e
	ld hl,09000h		;1b8f   ; en 0x9000
	call 0d041h		;1b92   ; SYS: carga
	ret			;1b95
carga_fase:		; MAP, PAT e IN de la fase: patrones y colores a la VRAM, la letra, los textos y el juego de enemigos
	ld a,(01778h)		;1b96   ; misma fase: nada
	cp 002h		;1b99
	ret z			;1b9b
	ld a,(06362h)		;1b9c   ; el MAP
	call carga_map		;1b9f
	ld a,(06362h)		;1ba2   ; el PAT
	call carga_pat		;1ba5
	call pat_a_vram		;1ba8   ; a la pantalla
	ld hl,0a000h		;1bab   ; IN.COM (nombre en 0x1EFB): los patrones comunes 0x00-0x39
	ld de,01efbh		;1bae
	call 0d041h		;1bb1   ; SYS: carga
	ld hl,0a000h		;1bb4   ; los patrones
	ld (0c069h),hl		;1bb7
	ld hl,001d0h		;1bba   ; 0x1D0 bytes
	ld (0c05fh),hl		;1bbd
	ld hl,00000h		;1bc0   ; a 0x0000 (tres tercios)
	ld (0c061h),hl		;1bc3
	call a_tres_tercios		;1bc6
	ld hl,0a1d0h		;1bc9   ; los colores
	ld (0c069h),hl		;1bcc
	ld hl,001d0h		;1bcf
	ld (0c05fh),hl		;1bd2
	ld hl,02000h		;1bd5   ; a 0x2000
	ld (0c061h),hl		;1bd8
	call a_tres_tercios		;1bdb
	ld a,(06362h)		;1bde   ; el color del patron 0 por fase (tabla 0x1010)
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
	ld hl,02000h		;1bf1   ; a 0x2000
	ld (0c061h),hl		;1bf4
	ld hl,00008h		;1bf7   ; 8 bytes
	ld (0c05fh),hl		;1bfa
	call a_tres_tercios		;1bfd
textos_marcador:		; Los textos del marcador de la fase (tablas 0x0FE8 y 0x0FF2) y el primer juego de enemigos
	ld a,(06362h)		;1c00   ; la fase
	dec a			;1c03   ; desde 0
	add a,a			;1c04   ; x2
	ld e,a			;1c05
	ld d,000h		;1c06
	ld hl,00fe8h		;1c08   ; tabla 0x0FE8
	add hl,de			;1c0b   ; la entrada
	ld e,(hl)			;1c0c   ; el nombre de la fase
	inc hl			;1c0d
	ld d,(hl)			;1c0e
	ld hl,00190h		;1c0f   ; en 0x0190
	ld b,008h		;1c12   ; 8 letras
	call trozos_x3		;1c14
	ld a,(06362h)		;1c17   ; la fase otra vez
	dec a			;1c1a
	add a,a			;1c1b   ; x2
	ld e,a			;1c1c
	ld d,000h		;1c1d
	ld hl,00ff2h		;1c1f   ; tabla 0x0FF2
	add hl,de			;1c22
	ld e,(hl)			;1c23   ; la lista de 5 textos
	inc hl			;1c24
	ld d,(hl)			;1c25
	ex de,hl			;1c26   ; HL a la lista
	ld e,(hl)			;1c27   ; primer texto
	inc hl			;1c28
	ld d,(hl)			;1c29
	inc hl			;1c2a
	push hl			;1c2b   ; guarda la lista
	ld hl,00048h		;1c2c   ; en 0x0048
	ld b,004h		;1c2f   ; 4 letras
	call trozos_x3		;1c31
	pop hl			;1c34
	ld e,(hl)			;1c35   ; segundo texto
	inc hl			;1c36
	ld d,(hl)			;1c37
	inc hl			;1c38
	push hl			;1c39
	ld hl,000d0h		;1c3a   ; en 0x00D0
	ld b,004h		;1c3d
	call trozos_x3		;1c3f
	pop hl			;1c42
	ld e,(hl)			;1c43   ; tercero
	inc hl			;1c44
	ld d,(hl)			;1c45
	inc hl			;1c46
	push hl			;1c47
	ld hl,00120h		;1c48   ; en 0x0120
	ld b,004h		;1c4b
	call trozos_x3		;1c4d
	pop hl			;1c50
	ld e,(hl)			;1c51   ; cuarto
	inc hl			;1c52
	ld d,(hl)			;1c53
	inc hl			;1c54
	push hl			;1c55
	ld hl,00150h		;1c56   ; en 0x0150
	ld b,004h		;1c59
	call trozos_x3		;1c5b
	pop hl			;1c5e
	ld e,(hl)			;1c5f   ; quinto
	inc hl			;1c60
	ld d,(hl)			;1c61
	inc hl			;1c62
	ld hl,00170h		;1c63   ; en 0x0170
	ld b,004h		;1c66
	call trozos_x3		;1c68
	ld a,(06362h)		;1c6b   ; la fase
	dec a			;1c6e   ; desde 0
	call carga_en		;1c6f   ; juego de enemigos
	ei			;1c72   ; interrupciones de nuevo
	ret			;1c73
sprites_fase:		; SPPn (patrones de sprite) en 0x3800 y SPCn (colores) en 0x6BC0; los colores a 0x1C00
	ld a,(01778h)		;1c74   ; misma fase
	cp 002h		;1c77
	jr z,colores_sprite		;1c79
	call colores_a_cero		;1c7b   ; colores a cero
	ld a,(06362h)		;1c7e
	dec a			;1c81
	add a,a			;1c82
	ld e,a			;1c83
	ld d,000h		;1c84
	ld hl,01ee7h		;1c86   ; tabla SPP
	add hl,de			;1c89
	ld e,(hl)			;1c8a
	inc hl			;1c8b
	ld d,(hl)			;1c8c
	ld hl,0a800h		;1c8d   ; en 0xA800
	call 0d041h		;1c90   ; SYS: carga
	ld a,(06362h)		;1c93
	dec a			;1c96
	add a,a			;1c97
	ld e,a			;1c98
	ld d,000h		;1c99
	ld hl,01ef1h		;1c9b   ; tabla SPC
	add hl,de			;1c9e
	ld e,(hl)			;1c9f
	inc hl			;1ca0
	ld d,(hl)			;1ca1
	ld hl,06bc0h		;1ca2   ; en 0x6BC0
	call 0d041h		;1ca5   ; SYS: carga
	ld hl,0a800h		;1ca8   ; los patrones
	ld de,03800h		;1cab   ; a 0x3800
	ld bc,00800h		;1cae
	xor a			;1cb1
	call a_vram		;1cb2
	ei			;1cb5
colores_sprite:		; 0x6C00 (512 bytes) a 0x1C00
	ld hl,06c00h		;1cb6   ; los colores
	ld de,textos_marcador		;1cb9   ; VRAM 0x1C00, colores de los sprites (el numero coincide con textos_marcador)
	ld bc,00200h		;1cbc
	xor a			;1cbf
	call a_vram		;1cc0
	ei			;1cc3
	ret			;1cc4
carga_pat:		; PATn en 0xA000 (nombres 0x1E63)
	dec a			;1cc5
	add a,a			;1cc6   ; x2
	ld l,a			;1cc7
	ld h,000h		;1cc8
	ld de,01e63h		;1cca   ; la tabla
	add hl,de			;1ccd
	ld e,(hl)			;1cce   ; el nombre
	inc hl			;1ccf
	ld d,(hl)			;1cd0
	ld hl,0a000h		;1cd1   ; en 0xA000
	call 0d041h		;1cd4   ; SYS: carga
	ret			;1cd7
pat_a_vram:		; 0xA000 (patrones) a 0x0000 y 0xA800 (colores) a 0x2000, en los tres tercios
	ld hl,0a000h		;1cd8   ; patrones
	ld (0c069h),hl		;1cdb
	ld hl,00800h		;1cde   ; 2 KB
	ld (0c05fh),hl		;1ce1
	ld hl,00000h		;1ce4   ; a 0x0000
	ld (0c061h),hl		;1ce7
	call a_tres_tercios		;1cea
	ld hl,0a800h		;1ced   ; colores
	ld (0c069h),hl		;1cf0
	ld hl,00800h		;1cf3
	ld (0c05fh),hl		;1cf6
	ld hl,02000h		;1cf9   ; a 0x2000
	ld (0c061h),hl		;1cfc
	call a_tres_tercios		;1cff
	ret			;1d02
carga_en:		; El juego de enemigos A (tabla 0x1E87: ENxxP y ENxxC): patrones desde el 0x3A hasta 0xFB10 - 1 y sus colores
	ld hl,01e87h		;1d03   ; la tabla
	add a,a			;1d06   ; x4
	add a,a			;1d07
	ld e,a			;1d08
	ld d,000h		;1d09
	add hl,de			;1d0b
	ld e,(hl)			;1d0c   ; los patrones
	inc hl			;1d0d
	ld d,(hl)			;1d0e
	inc hl			;1d0f
	push hl			;1d10   ; el de colores despues
	ld hl,0a800h		;1d11   ; en 0xA800
	call 0d041h		;1d14   ; SYS: carga
	ld hl,0a9d0h		;1d17   ; desde el patron 0x3A
	ld (0c069h),hl		;1d1a
	ld hl,001d0h		;1d1d   ; a 0x01D0
	ld (0c061h),hl		;1d20
	ld a,(06362h)		;1d23
	dec a			;1d26
	ld e,a			;1d27
	ld d,000h		;1d28
	ld a,(0fb10h)		;1d2a   ; el limite
	ld b,03ah		;1d2d   ; desde 0x3A
	sub b			;1d2f
	ld l,a			;1d30
	ld h,000h		;1d31
	add hl,hl			;1d33   ; x8: bytes
	add hl,hl			;1d34
	add hl,hl			;1d35
	ld (0c05fh),hl		;1d36
	call a_tres_tercios_di		;1d39   ; los tres tercios
	pop hl			;1d3c   ; los colores
	ld e,(hl)			;1d3d
	inc hl			;1d3e
	ld d,(hl)			;1d3f
	ld hl,0a800h		;1d40   ; en 0xA800
	call 0d041h		;1d43   ; SYS: carga
	ld hl,021d0h		;1d46   ; a 0x21D0
	ld (0c061h),hl		;1d49
	call a_tres_tercios_di		;1d4c   ; los tres tercios
	ret			;1d4f
vram_a_tercios:		; De la VRAM HL (caché) a los dos primeros tercios de la pantalla, patrones y colores
	push hl			;1d50
	push af			;1d51
	ld de,0a800h		;1d52   ; a 0xA800
	ld bc,00800h		;1d55
	call de_cache		;1d58   ; VRAM -> RAM
	call espera		;1d5b   ; espera
	ld hl,0a800h		;1d5e
	ld (0c069h),hl		;1d61
	ld hl,00000h		;1d64   ; a 0x0000
	ld (0c061h),hl		;1d67
	ld hl,00800h		;1d6a
	ld (0c05fh),hl		;1d6d
	call a_tercio1		;1d70   ; tercio 1
	call espera		;1d73
	call a_tercio2		;1d76   ; tercio 2
	call espera		;1d79
	pop af			;1d7c
	pop hl			;1d7d
	ld de,00800h		;1d7e   ; los colores
	add hl,de			;1d81
	ld de,0a800h		;1d82
	ld bc,00800h		;1d85
	call de_cache		;1d88   ; VRAM -> RAM
	call espera		;1d8b
	ld hl,0a800h		;1d8e
	ld (0c069h),hl		;1d91
	ld hl,02000h		;1d94   ; a 0x2000
	ld (0c061h),hl		;1d97
	ld hl,00800h		;1d9a
	ld (0c05fh),hl		;1d9d
	call a_tercio1		;1da0   ; tercio 1
	call espera		;1da3
	call a_tercio2		;1da6   ; tercio 2
	call espera		;1da9
	xor a			;1dac   ; la interrupcion completa
	ld (0c06bh),a		;1dad
	ret			;1db0
vram_a_tercio3:		; Igual, solo el tercer tercio
	push hl			;1db1   ; guarda el origen
	push af			;1db2
	ld de,0a800h		;1db3   ; a 0xA800
	ld bc,00800h		;1db6   ; 0x800 bytes
	call de_cache		;1db9   ; VRAM -> RAM
	call espera		;1dbc   ; un cuadro
	ld hl,0a800h		;1dbf   ; desde el bufer
	ld (0c069h),hl		;1dc2   ; origen de la copia
	ld hl,00000h		;1dc5   ; a 0x0000
	ld (0c061h),hl		;1dc8
	ld hl,00800h		;1dcb   ; 0x800 bytes
	ld (0c05fh),hl		;1dce   ; la cuenta
	call a_tercio3		;1dd1   ; tercio 3
	call espera		;1dd4
	pop af			;1dd7   ; el origen
	pop hl			;1dd8
	ld de,00800h		;1dd9   ; la mitad siguiente
	add hl,de			;1ddc
	ld de,0a800h		;1ddd   ; al bufer
	ld bc,00800h		;1de0
	call de_cache		;1de3   ; VRAM -> RAM
	call espera		;1de6
	ld hl,0a800h		;1de9   ; desde el bufer
	ld (0c069h),hl		;1dec
	ld hl,02000h		;1def   ; a 0x2000
	ld (0c061h),hl		;1df2
	ld hl,00800h		;1df5   ; 0x800 bytes
	ld (0c05fh),hl		;1df8
	call a_tercio3		;1dfb   ; tercio 3
	call espera		;1dfe   ; un cuadro
	xor a			;1e01   ; la interrupcion completa
	ld (0c06bh),a		;1e02
	ret			;1e05
espera:		; 0x200 vueltas
	ei			;1e06   ; 0x200 vueltas
	ld bc,00200h		;1e07
espera_bucle:
	nop			;1e0a   ; espera
	nop			;1e0b
	nop			;1e0c
	dec bc			;1e0d   ; una menos
	ld a,b			;1e0e
	or c			;1e0f
	jr nz,espera_bucle		;1e10   ; hasta 0
	ret			;1e12

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1e13..0x1e50  (61 bytes)

; ----------------------------------------------------------------------
; Sin uso: limpiaba 0x1800/0x1900/0x1A00 (los nombres) y esperaba una tecla
; ----------------------------------------------------------------------
DATA_1E13:
	defb 0afh,021h,000h,0a8h,077h,023h,03ch,020h,0fbh,0afh,021h,000h,0a8h,011h,000h,018h	; 1e13  .!..w#< ..!.....
	defb 001h,000h,001h,0cdh,05eh,022h,0fbh,0afh,021h,000h,0a8h,011h,000h,019h,001h,000h	; 1e23  ....^"..!.......
	defb 001h,0cdh,05eh,022h,0fbh,0afh,021h,000h,0a8h,011h,000h,01ah,001h,000h,001h,0cdh	; 1e33  ..^"..!.........
	defb 05eh,022h,0fbh,03ah,042h,0c0h,02fh,0e6h,040h,0c2h,046h,01eh,0c9h	; 1e43  ^".:B./.@.F..

; ======================================================================
; CODIGO 0x1e50..0x1e63  (19 bytes)
; ======================================================================


pinta_marcador:		; Las 64 letras del marcador (0x1024) en las filas 22 y 23
	ld d,000h		;1e50   ; columna 0
	ld e,016h		;1e52   ; fila 22
	call vram_de		;1e54
	ld hl,01024h		;1e57   ; el marcador
	ld bc,00040h		;1e5a   ; 64
	xor a			;1e5d
	call a_vram		;1e5e
	ei			;1e61
	ret			;1e62

; ----------------------------------------------------------------------
; DATOS sin identificar  0x1e63..0x20e3  (640 bytes)

; ----------------------------------------------------------------------
; Tablas de nombres: PAT (0x1E63), MAP (0x1E75), EN (0x1E87, cuatro bytes: P y C), STG (0x1ED3), SPP (0x1EE7), SPC (0x1EF1); los nombres de los ficheros, el primero IN (0x1EFB, que carga 0x1BAB)
; ----------------------------------------------------------------------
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


espera_vdp:		; Espera a que el VDP acabe una orden (S#2 bit 0)
	push af			;20e3   ; guarda A
espera_vdp_bucle:
	ld a,002h		;20e4   ; S#2
	di			;20e6
	call estado_vdp		;20e7
	ei			;20ea
	and 001h		;20eb   ; CE: ocupado
	jr nz,espera_vdp_bucle		;20ed
	xor a			;20ef   ; S#0 otra vez
	di			;20f0
	call estado_vdp		;20f1
	ei			;20f4
	pop af			;20f5
	ret			;20f6
estado_vdp:		; A = registro de estado A
	push bc			;20f7   ; guarda BC
	ld b,a			;20f8   ; el registro de estado
	ld a,(0d035h)		;20f9   ; puerto del VDP
	ld c,a			;20fc
	out (c),b		;20fd   ; R15
	ld a,08fh		;20ff   ; R15
	out (c),a		;2101
	in a,(c)		;2103   ; lee
	pop bc			;2105   ; BC de vuelta
	ret			;2106

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2107..0x214d  (70 bytes)

; ----------------------------------------------------------------------
; Sin uso: escribia R46 y elegia una orden del VDP
; ----------------------------------------------------------------------
DATA_2107:
	defb 0c5h,006h,000h,03ah,035h,0d0h,04fh,0edh,041h,03eh,080h,0f6h,02eh,0edh,079h,0c1h	; 2107  ...:5.O.A>....y.
	defb 0c9h,0c5h,0f5h,0cdh,0e3h,020h,0b7h,028h,00dh,0feh,001h,028h,00dh,0feh,002h,028h	; 2117  ..... .(...(...(
	defb 00dh,0feh,003h,028h,00dh,0c9h,03eh,01fh,018h,00ch,03eh,03fh,018h,008h,03eh,05fh	; 2127  ...(..>...>?..>_
	defb 018h,004h,03eh,07fh,018h,000h,0f3h,047h,03ah,035h,0d0h,04fh,0edh,041h,03eh,082h	; 2137  ..>....G:5.O.A>.
	defb 0edh,079h,0fbh,0f1h,0c1h,0c9h	; 2147

; ======================================================================
; CODIGO 0x214d..0x21a1  (84 bytes)
; ======================================================================


modo:		; SCREEN A: R0 y R1 de la tabla 0x21A1 (con sprites 16x16 y ampliados segun 0x21C2/0x21C3)
	push hl			;214d   ; guarda HL
	push de			;214e
	push af			;214f
	ld (0fcafh),a		;2150   ; SCRMOD
	dec a			;2153   ; desde 0
	add a,a			;2154   ; x2
	ld e,a			;2155
	ld d,000h		;2156
	ld hl,021a1h		;2158   ; la tabla
	add hl,de			;215b   ; la entrada
	ld e,(hl)			;215c   ; R0 del modo
	inc hl			;215d
	di			;215e   ; sin interrupciones
	push bc			;215f
	ld b,e			;2160   ; R0
	ld a,(0d035h)		;2161   ; puerto del VDP
	ld c,a			;2164
	out (c),b		;2165
	ld a,080h		;2167   ; escribir R0
	or 000h		;2169
	out (c),a		;216b
	pop bc			;216d
	ei			;216e   ; interrupciones de nuevo
	ld e,(hl)			;216f   ; R1
	ld a,(021c1h)		;2170   ; 0x21C1: pantalla encendida
	dec a			;2173
	jr nz,modo_sprites		;2174
	set 6,e		;2176   ; encendida
modo_sprites:
	ld a,(021c2h)		;2178   ; 16x16
	dec a			;217b
	jr nz,modo_ampliados		;217c
	set 1,e		;217e
modo_ampliados:
	ld a,(021c3h)		;2180   ; ampliados
	dec a			;2183
	jr nz,modo_r1		;2184
	set 0,e		;2186
modo_r1:
	ld a,e			;2188
	ld (021c4h),a		;2189   ; guardado
	di			;218c   ; sin interrupciones
	push bc			;218d
	ld b,e			;218e   ; R1
	ld a,(0d035h)		;218f   ; puerto del VDP
	ld c,a			;2192
	out (c),b		;2193
	ld a,080h		;2195   ; escribir R1
	or 001h		;2197
	out (c),a		;2199
	pop bc			;219b
	ei			;219c   ; interrupciones de nuevo
	pop af			;219d
	pop de			;219e
	pop hl			;219f
	ret			;21a0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21a1..0x21c5  (36 bytes)

; ----------------------------------------------------------------------
; R0 y R1 de cada SCREEN; 0x21C1 pantalla, 0x21C2 sprites 16x16, 0x21C3 ampliados, 0x21C4 R1 actual
; ----------------------------------------------------------------------
DATA_21A1:
	defb 000h,020h,002h,020h,000h,028h,004h,020h,006h,020h,008h,020h,00ah,020h,00eh,020h	; 21a1  . . .(. . . . .
	defb 000h,020h,002h,020h,000h,028h,004h,020h,006h,020h,008h,020h,00ah,020h,00eh,020h	; 21b1  . . .(. . . . .
	defb 001h,001h,000h,000h	; 21c1

; ======================================================================
; CODIGO 0x21c5..0x21e1  (28 bytes)
; ======================================================================


sprites_on:		; R8 = 0x28 (sprites encendidos, color 0 opaco no)
	push bc			;21c5
	push af			;21c6
	call espera_vdp		;21c7   ; espera al VDP
	ld b,028h		;21ca   ; R8
	di			;21cc   ; sin interrupciones
	push bc			;21cd
	ld b,b			;21ce
	ld a,(0d035h)		;21cf   ; puerto del VDP
	ld c,a			;21d2
	out (c),b		;21d3
	ld a,080h		;21d5   ; escribir R8
	or 008h		;21d7
	out (c),a		;21d9
	pop bc			;21db
	ei			;21dc   ; interrupciones de nuevo
	pop af			;21dd
	pop bc			;21de
	ret			;21df
nada2:		; ret
	ret			;21e0   ; nada

; ----------------------------------------------------------------------
; DATOS sin identificar  0x21e1..0x21fc  (27 bytes)

; ----------------------------------------------------------------------
; Sin uso: R8 = 0x2A
; ----------------------------------------------------------------------
DATA_21E1:
	defb 0c5h,0f5h,0cdh,0e3h,020h,006h,02ah,0f3h,0c5h,040h,03ah,035h,0d0h,04fh,0edh,041h	; 21e1  .... .*..@:5.O.A
	defb 03eh,080h,0f6h,008h,0edh,079h,0c1h,0fbh,0f1h,0c1h,0c9h	; 21f1  >....y.....

; ======================================================================
; CODIGO 0x21fc..0x22ba  (190 bytes)
; ======================================================================


pantalla_on:		; R1 bit 6 a 1
	push bc			;21fc
	push af			;21fd
	call espera_vdp		;21fe   ; espera al VDP
	ld a,(021c4h)		;2201   ; R1
	set 6,a		;2204   ; encendida
	ld (021c4h),a		;2206
	ld b,a			;2209
	di			;220a   ; sin interrupciones
	push bc			;220b
	ld b,b			;220c
	ld a,(0d035h)		;220d   ; puerto del VDP
	ld c,a			;2210
	out (c),b		;2211
	ld a,080h		;2213   ; escribir R1
	or 001h		;2215
	out (c),a		;2217
	pop bc			;2219
	ei			;221a
	pop af			;221b
	pop bc			;221c
	ret			;221d
pantalla_off:		; R1 bit 6 a 0
	push bc			;221e
	push af			;221f
	call espera_vdp		;2220   ; espera al VDP
	ld a,(021c4h)		;2223   ; R1
	res 6,a		;2226   ; apagada
	ld (021c4h),a		;2228
	ld b,a			;222b
	di			;222c   ; sin interrupciones
	push bc			;222d
	ld b,b			;222e
	ld a,(0d035h)		;222f   ; puerto del VDP
	ld c,a			;2232
	out (c),b		;2233
	ld a,080h		;2235   ; escribir R1
	or 001h		;2237
	out (c),a		;2239
	pop bc			;223b
	ei			;223c
	pop af			;223d
	pop bc			;223e
	ret			;223f
a_cache:		; RAM -> VRAM solo si hay 128 KB de VRAM (si no, acarreo)
	push af			;2240
	ld a,(0fafch)		;2241   ; MODE
	and 004h		;2244   ; 128 KB
	jr z,sin_cache		;2246
	pop af			;2248
	jp a_vram		;2249
sin_cache:
	pop af			;224c   ; sin cache
	scf			;224d   ; acarreo
	ret			;224e
de_cache:		; VRAM -> RAM solo si hay 128 KB
	push af			;224f
	ld a,(0fafch)		;2250   ; MODE: hay 128 KB de VRAM?
	and 004h		;2253
	jr z,sin_cache2		;2255   ; no: copia sin cache
	pop af			;2257
	jp de_vram		;2258   ; si: de la VRAM
sin_cache2:
	pop af			;225b   ; sin cache
	scf			;225c   ; acarreo
	ret			;225d
a_vram:		; BC bytes de HL a la VRAM DE (A = bit 16 de la direccion)
	call direccion_vram		;225e   ; la direccion
	call escribe_vram		;2261   ; los bytes
	ret			;2264
de_vram:		; BC bytes de la VRAM HL a DE
	ex de,hl			;2265
	or 080h		;2266   ; para leer
	call direccion_vram		;2268   ; la direccion
	call lee_vram		;226b   ; los bytes
	ret			;226e
escribe_vram:		; BC bytes por el puerto 0x98
	ld d,b			;226f   ; DE = cuantos
	ld e,c			;2270
	ld a,(0d034h)		;2271   ; puerto 0x98
	ld c,a			;2274
	di			;2275   ; sin interrupciones
escribe_vram_bucle:
	outi		;2276   ; un byte
	dec de			;2278   ; uno menos
	ld a,d			;2279
	or e			;227a
	jr nz,escribe_vram_bucle		;227b   ; quedan
	ret			;227d
lee_vram:		; BC bytes del puerto 0x98
	ld d,b			;227e   ; DE = cuantos
	ld e,c			;227f
	ld a,(0d034h)		;2280   ; puerto 0x98
	ld c,a			;2283
	di			;2284   ; sin interrupciones
lee_vram_bucle:
	ini		;2285   ; un byte
	dec de			;2287   ; uno menos
	ld a,d			;2288
	or e			;2289
	jr nz,lee_vram_bucle		;228a   ; quedan
	ret			;228c
direccion_vram:		; La direccion DE (bits 14-16 a R14) y la parte baja; A bit 7 = leer
	push de			;228d
	push bc			;228e
	push af			;228f
	push af			;2290
	ld b,d			;2291   ; bits 14 y 15
	sla d		;2292
	rla			;2294   ; a A
	sla d		;2295
	rla			;2297
	di			;2298
	push af			;2299
	ld a,(0d035h)		;229a
	ld c,a			;229d
	pop af			;229e
	out (c),a		;229f   ; R14
	ld a,08eh		;22a1
	out (c),a		;22a3
	out (c),e		;22a5   ; parte baja
	res 7,b		;22a7   ; sin el bit 7
	pop af			;22a9
	bit 7,a		;22aa   ; leer o escribir
	jr nz,para_leer		;22ac
	set 6,b		;22ae   ; escribir
	jr direccion_alta		;22b0
para_leer:
	res 6,b		;22b2   ; leer
direccion_alta:
	out (c),b		;22b4   ; parte alta
	pop af			;22b6
	pop bc			;22b7
	pop de			;22b8
	ret			;22b9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x22ba..0x2450  (406 bytes)

; ----------------------------------------------------------------------
; Sin uso: pintaba un texto letra a letra
; ----------------------------------------------------------------------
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


a_tres_tercios:		; 0xC05F bytes de 0xC069 a 0xC061 y 0x800 y 0x1000 mas alla (los tres tercios)
	xor a			;2450
	ld de,(0c061h)		;2451   ; la VRAM
	ld hl,(0c069h)		;2455   ; de donde
	ld bc,(0c05fh)		;2458   ; cuantos
	call a_vram		;245c   ; tercio 1
	ei			;245f
	xor a			;2460
	ld de,(0c061h)		;2461
	ld hl,00800h		;2465   ; + 0x800
	add hl,de			;2468
	ex de,hl			;2469
	ld hl,(0c069h)		;246a
	ld bc,(0c05fh)		;246d
	call a_vram		;2471   ; tercio 2
	ei			;2474
	xor a			;2475
	ld de,(0c061h)		;2476
	ld hl,01000h		;247a   ; + 0x1000
	add hl,de			;247d
	ex de,hl			;247e
	ld hl,(0c069h)		;247f
	ld bc,(0c05fh)		;2482
	call a_vram		;2486   ; tercio 3
	ei			;2489
	ret			;248a
a_tres_tercios_di:		; Igual, sin interrupciones
	xor a			;248b   ; pagina baja
	ld de,(0c061h)		;248c   ; la VRAM
	ld hl,(0c069h)		;2490   ; el bufer
	ld bc,(0c05fh)		;2493   ; cuantos
	call a_vram		;2497   ; tercio 1
	xor a			;249a
	ld de,(0c061h)		;249b
	ld hl,00800h		;249f   ; + 0x800
	add hl,de			;24a2
	ex de,hl			;24a3
	ld hl,(0c069h)		;24a4
	ld bc,(0c05fh)		;24a7
	call a_vram		;24ab   ; tercio 2
	xor a			;24ae
	ld de,(0c061h)		;24af
	ld hl,01000h		;24b3   ; + 0x1000
	add hl,de			;24b6
	ex de,hl			;24b7
	ld hl,(0c069h)		;24b8
	ld bc,(0c05fh)		;24bb
	call a_vram		;24bf   ; tercio 3
	ret			;24c2
a_tercio1:		; Solo el primer tercio
	xor a			;24c3
	ld de,(0c061h)		;24c4   ; la VRAM
	ld hl,(0c069h)		;24c8   ; el bufer
	ld bc,(0c05fh)		;24cb   ; cuantos
	call a_vram		;24cf   ; a la VRAM
	ei			;24d2
	ret			;24d3
a_tercio2:		; Solo el segundo
	xor a			;24d4
	ld de,(0c061h)		;24d5   ; la VRAM
	ld hl,00800h		;24d9   ; + 0x800
	add hl,de			;24dc
	ex de,hl			;24dd
	ld hl,(0c069h)		;24de   ; el bufer
	ld bc,(0c05fh)		;24e1   ; cuantos
	call a_vram		;24e5   ; a la VRAM
	ei			;24e8
	ret			;24e9
a_tercio3:		; Solo el tercero
	xor a			;24ea
	ld de,(0c061h)		;24eb   ; la VRAM
	ld hl,01000h		;24ef   ; + 0x1000
	add hl,de			;24f2
	ex de,hl			;24f3
	ld hl,(0c069h)		;24f4   ; el bufer
	ld bc,(0c05fh)		;24f7   ; cuantos
	call a_vram		;24fb   ; a la VRAM
	ei			;24fe
	ret			;24ff
animador:		; Prepara el animador de patrones (HL): 0..3, cuadros de espera, cuantos cuadros, patron y origen
	ld a,(hl)			;2500   ; cual
	inc hl			;2501
	or a			;2502
	jr z,animador0		;2503   ; el 0
	cp 001h		;2505
	jr z,animador1		;2507   ; el 1
	cp 002h		;2509
	jr z,animador2		;250b   ; el 2
	cp 003h		;250d
	jr z,animador3		;250f   ; el 3
	ret			;2511
animador0:		; Espera (y su cuenta), cuantos cuadros, patron x 8, origen y cuadro 0
	di			;2512
	ld a,(hl)			;2513   ; espera
	ld (025dbh),a		;2514
	ld (025e2h),a		;2517
	inc hl			;251a
	ld a,(hl)			;251b   ; cuantos cuadros
	ld (025dch),a		;251c
	inc hl			;251f
	ld a,(hl)			;2520   ; el patron
	push hl			;2521
	ld l,a			;2522
	ld h,000h		;2523
	add hl,hl			;2525   ; x8
	add hl,hl			;2526
	add hl,hl			;2527
	ld (025ddh),hl		;2528
	pop hl			;252b
	inc hl			;252c
	ld e,(hl)			;252d   ; el origen
	inc hl			;252e
	ld d,(hl)			;252f
	ld (025dfh),de		;2530
	xor a			;2534   ; cuadro 0
	ld (025e1h),a		;2535
	ei			;2538
	ret			;2539
animador1:
	di			;253a   ; sin interrupciones
	ld a,(hl)			;253b   ; espera
	ld (025e3h),a		;253c   ; en 0x25E3
	ld (025eah),a		;253f   ; y la cuenta 0x25EA
	inc hl			;2542   ; siguiente byte
	ld a,(hl)			;2543   ; cuantos
	ld (025e4h),a		;2544   ; en 0x25E4
	inc hl			;2547   ; siguiente byte
	ld a,(hl)			;2548   ; el patron
	push hl			;2549   ; guarda el puntero
	ld l,a			;254a   ; patron en HL
	ld h,000h		;254b   ; parte alta 0
	add hl,hl			;254d   ; x2
	add hl,hl			;254e   ; x4
	add hl,hl			;254f   ; x8
	ld (025e5h),hl		;2550   ; direccion en VRAM, 0x25E5
	pop hl			;2553   ; el puntero
	inc hl			;2554   ; siguiente
	ld e,(hl)			;2555   ; el origen
	inc hl			;2556   ; siguiente
	ld d,(hl)			;2557   ; alta
	ld (025e7h),de		;2558   ; guardado en 0x25E7
	xor a			;255c
	ld (025e9h),a		;255d   ; en 0x25E9
	ei			;2560   ; interrupciones de nuevo
	ret			;2561
animador2:
	di			;2562   ; sin interrupciones
	ld a,(hl)			;2563   ; espera
	ld (025ebh),a		;2564   ; en 0x25EB
	ld (025f2h),a		;2567   ; y la cuenta 0x25F2
	inc hl			;256a   ; siguiente byte
	ld a,(hl)			;256b   ; cuantos
	ld (025ech),a		;256c   ; en 0x25EC
	inc hl			;256f   ; siguiente byte
	ld a,(hl)			;2570   ; el patron
	push hl			;2571   ; guarda el puntero
	ld l,a			;2572   ; patron en HL
	ld h,000h		;2573   ; parte alta 0
	add hl,hl			;2575   ; x2
	add hl,hl			;2576   ; x4
	add hl,hl			;2577   ; x8
	ld (025edh),hl		;2578   ; direccion en VRAM, 0x25ED
	pop hl			;257b   ; el puntero
	inc hl			;257c   ; siguiente
	ld e,(hl)			;257d   ; el origen
	inc hl			;257e   ; siguiente
	ld d,(hl)			;257f   ; alta
	ld (025efh),de		;2580   ; guardado en 0x25EF
	xor a			;2584
	ld (025f1h),a		;2585   ; en 0x25F1
	ei			;2588   ; interrupciones de nuevo
	ret			;2589
animador3:
	di			;258a   ; sin interrupciones
	ld a,(hl)			;258b   ; espera
	ld (025f3h),a		;258c   ; en 0x25F3
	ld (025fah),a		;258f   ; y la cuenta 0x25FA
	inc hl			;2592   ; siguiente byte
	ld a,(hl)			;2593   ; cuantos
	ld (025f4h),a		;2594   ; en 0x25F4
	inc hl			;2597   ; siguiente byte
	ld a,(hl)			;2598   ; el patron
	push hl			;2599   ; guarda el puntero
	ld l,a			;259a   ; patron en HL
	ld h,000h		;259b   ; parte alta 0
	add hl,hl			;259d   ; x2
	add hl,hl			;259e   ; x4
	add hl,hl			;259f   ; x8
	ld (025f5h),hl		;25a0   ; direccion en VRAM, 0x25F5
	pop hl			;25a3   ; el puntero
	inc hl			;25a4   ; siguiente
	ld e,(hl)			;25a5   ; el origen
	inc hl			;25a6   ; siguiente
	ld d,(hl)			;25a7   ; alta
	ld (025f7h),de		;25a8   ; guardado en 0x25F7
	xor a			;25ac
	ld (025f9h),a		;25ad   ; en 0x25F9
	ei			;25b0   ; interrupciones de nuevo
	ret			;25b1
para_animador:		; Para el animador A (0xFF)
	or a			;25b2
	or a			;25b3
	jr z,para0		;25b4   ; el 0
	cp 001h		;25b6
	jr z,para1		;25b8   ; el 1
	cp 002h		;25ba
	jr z,para2		;25bc   ; el 2
	cp 003h		;25be
	jr z,para3		;25c0   ; el 3
	ret			;25c2
para0:
	ld a,0ffh		;25c3   ; parado
	ld (025dbh),a		;25c5
	ret			;25c8
para1:
	ld a,0ffh		;25c9   ; parado
	ld (025e3h),a		;25cb
	ret			;25ce
para2:
	ld a,0ffh		;25cf   ; parado
	ld (025ebh),a		;25d1
	ret			;25d4
para3:
	ld a,0ffh		;25d5   ; parado
	ld (025f3h),a		;25d7
	ret			;25da

; ----------------------------------------------------------------------
; DATOS sin identificar  0x25db..0x25fb  (32 bytes)

; ----------------------------------------------------------------------
; Los cuatro animadores (8 bytes: espera, cuantos, patron x 8, origen, cuadro, cuenta; 0xFF = parado)
; ----------------------------------------------------------------------
DATA_25DB:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; 25db  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; 25eb  ................

; ======================================================================
; CODIGO 0x25fb..0x2764  (361 bytes)
; ======================================================================


animadores:		; Gancho: cada animador, al acabar su espera, copia su cuadro (8 bytes) al patron en los tres tercios y pasa al siguiente
	ld a,(025dbh)		;25fb   ; el 0
	inc a			;25fe   ; parado
	jr z,animador_1		;25ff
	ld hl,025e2h		;2601   ; la cuenta
	dec (hl)			;2604
	jr nz,animador_1		;2605
	dec a			;2607   ; de nuevo la espera
	ld (hl),a			;2608
	ld a,(025e1h)		;2609   ; el cuadro
	add a,a			;260c   ; x16
	add a,a			;260d
	add a,a			;260e
	add a,a			;260f
	ld e,a			;2610
	ld d,000h		;2611
	ld hl,(025dfh)		;2613   ; el origen
	add hl,de			;2616
	ld de,(025ddh)		;2617   ; el patron
	push hl			;261b   ; guardado
	ld bc,00008h		;261c   ; 8 bytes
	xor a			;261f
	call a_vram		;2620   ; tercio 1
	ld de,(025ddh)		;2623
	ld hl,00800h		;2627   ; + 0x800
	add hl,de			;262a
	ex de,hl			;262b
	pop hl			;262c
	push hl			;262d
	ld bc,00008h		;262e
	xor a			;2631
	call a_vram		;2632   ; tercio 2
	ld de,(025ddh)		;2635
	ld hl,01000h		;2639   ; + 0x1000
	add hl,de			;263c
	ex de,hl			;263d
	pop hl			;263e
	ld bc,00008h		;263f
	xor a			;2642
	call a_vram		;2643   ; tercio 3
	ld a,(025dch)		;2646   ; cuantos
	ld b,a			;2649
	ld a,(025e1h)		;264a   ; el cuadro
	inc a			;264d   ; el siguiente
	cp b			;264e   ; ultimo?
	jr nz,animador0_cuadro		;264f
	xor a			;2651
animador0_cuadro:
	ld (025e1h),a		;2652   ; el cuadro
animador_1:		; El animador 1
	ld a,(025e3h)		;2655   ; parado
	inc a			;2658
	jr z,animador_2		;2659
	ld hl,025eah		;265b   ; la cuenta
	dec (hl)			;265e
	jr nz,animador_2		;265f
	dec a			;2661
	ld (hl),a			;2662
	ld a,(025e9h)		;2663   ; el cuadro
	add a,a			;2666   ; x16
	add a,a			;2667
	add a,a			;2668
	add a,a			;2669
	ld e,a			;266a
	ld d,000h		;266b
	ld hl,(025e7h)		;266d   ; el origen
	add hl,de			;2670
	ld de,(025e5h)		;2671   ; el patron
	push hl			;2675
	ld bc,00008h		;2676   ; 8 bytes
	xor a			;2679
	call a_vram		;267a   ; tercio 1
	ld de,(025e5h)		;267d   ; + 0x800
	ld hl,00800h		;2681
	add hl,de			;2684
	ex de,hl			;2685
	pop hl			;2686
	push hl			;2687
	ld bc,00008h		;2688
	xor a			;268b
	call a_vram		;268c   ; tercio 2
	ld de,(025e5h)		;268f   ; + 0x1000
	ld hl,01000h		;2693
	add hl,de			;2696
	ex de,hl			;2697
	pop hl			;2698
	ld bc,00008h		;2699
	xor a			;269c
	call a_vram		;269d   ; tercio 3
	ld a,(025e4h)		;26a0   ; cuantos
	ld b,a			;26a3
	ld a,(025e9h)		;26a4   ; el siguiente
	inc a			;26a7
	cp b			;26a8
	jr nz,animador1_cuadro		;26a9
	xor a			;26ab   ; vuelta al 0
animador1_cuadro:
	ld (025e9h),a		;26ac   ; el cuadro
animador_2:		; El animador 2
	ld a,(025ebh)		;26af   ; parado
	inc a			;26b2   ; 0xFF?
	jr z,animador_3		;26b3
	ld hl,025f2h		;26b5   ; la cuenta
	dec (hl)			;26b8
	jr nz,animador_3		;26b9
	dec a			;26bb
	ld (hl),a			;26bc
	ld a,(025f1h)		;26bd   ; el cuadro
	add a,a			;26c0
	add a,a			;26c1
	add a,a			;26c2
	add a,a			;26c3
	ld e,a			;26c4
	ld d,000h		;26c5
	ld hl,(025efh)		;26c7   ; el origen
	add hl,de			;26ca
	ld de,(025edh)		;26cb   ; el patron
	push hl			;26cf   ; guardado
	ld bc,00008h		;26d0   ; 8 bytes
	xor a			;26d3
	call a_vram		;26d4   ; tercio 1
	ld de,(025edh)		;26d7
	ld hl,00800h		;26db   ; + 0x800
	add hl,de			;26de
	ex de,hl			;26df
	pop hl			;26e0
	push hl			;26e1
	ld bc,00008h		;26e2
	xor a			;26e5
	call a_vram		;26e6   ; tercio 2
	ld de,(025edh)		;26e9
	ld hl,01000h		;26ed   ; + 0x1000
	add hl,de			;26f0
	ex de,hl			;26f1
	pop hl			;26f2
	ld bc,00008h		;26f3
	xor a			;26f6
	call a_vram		;26f7   ; tercio 3
	ld a,(025ech)		;26fa   ; cuantos
	ld b,a			;26fd
	ld a,(025f1h)		;26fe
	inc a			;2701
	cp b			;2702
	jr nz,animador2_cuadro		;2703
	xor a			;2705   ; vuelta al 0
animador2_cuadro:
	ld (025f1h),a		;2706   ; el cuadro
animador_3:		; El animador 3
	ld a,(025f3h)		;2709   ; parado
	inc a			;270c   ; 0xFF?
	jr z,L_2763		;270d
	ld hl,025fah		;270f   ; la cuenta
	dec (hl)			;2712
	jr nz,L_2763		;2713
	dec a			;2715
	ld (hl),a			;2716
	ld a,(025f9h)		;2717   ; el cuadro
	add a,a			;271a
	add a,a			;271b
	add a,a			;271c
	add a,a			;271d
	ld e,a			;271e
	ld d,000h		;271f
	ld hl,(025f7h)		;2721   ; el origen
	add hl,de			;2724
	ld de,(025f5h)		;2725   ; el patron
	push hl			;2729   ; guardado
	ld bc,00008h		;272a   ; 8 bytes
	xor a			;272d
	call a_vram		;272e   ; tercio 1
	ld de,(025f5h)		;2731
	ld hl,00800h		;2735   ; + 0x800
	add hl,de			;2738
	ex de,hl			;2739
	pop hl			;273a
	push hl			;273b
	ld bc,00008h		;273c
	xor a			;273f
	call a_vram		;2740   ; tercio 2
	ld de,(025f5h)		;2743
	ld hl,01000h		;2747   ; + 0x1000
	add hl,de			;274a
	ex de,hl			;274b
	pop hl			;274c
	ld bc,00008h		;274d
	xor a			;2750
	call a_vram		;2751   ; tercio 3
	ld a,(025f4h)		;2754   ; cuantos
	ld b,a			;2757
	ld a,(025f9h)		;2758
	inc a			;275b
	cp b			;275c
	jr nz,animador3_cuadro		;275d
	xor a			;275f   ; vuelta al 0
animador3_cuadro:
	ld (025f9h),a		;2760   ; el cuadro
L_2763:
	ret			;2763   ; hecho

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2764..0x2b9b  (1079 bytes)

; ----------------------------------------------------------------------
; Datos de los guiones y de los objetos (tablas)
; ----------------------------------------------------------------------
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


color_sprite:		; Los 16 colores del sprite B a 0x1C00 + B x 16
	push hl			;2b9b
	ld l,b			;2b9c   ; el sprite
	ld h,000h		;2b9d
	add hl,hl			;2b9f   ; x16
	add hl,hl			;2ba0
	add hl,hl			;2ba1
	add hl,hl			;2ba2
	ld bc,01c00h		;2ba3   ; colores de sprite
	add hl,bc			;2ba6
	ex de,hl			;2ba7
	pop hl			;2ba8
	ld bc,00010h		;2ba9   ; 16
	xor a			;2bac
	call a_vram		;2bad
	ret			;2bb0
sprite_libre:		; Busca un sprite libre en la SAT (Y = 0xFF) desde el 4; acarreo si no hay
	ld b,004h		;2bb1   ; desde el 4
	ld hl,06409h		;2bb3   ; la SAT
	ld de,00012h		;2bb6
	add hl,de			;2bb9
	ld de,00004h		;2bba   ; de 4 en 4
sprite_libre_bucle:
	ld a,(hl)			;2bbd
	inc a			;2bbe   ; 0xFF: libre
	ret z			;2bbf
	inc b			;2bc0
	add hl,de			;2bc1
	ld a,020h		;2bc2   ; hasta el 31
	cp b			;2bc4
	jr nz,sprite_libre_bucle		;2bc5
	scf			;2bc7   ; no hay
	ret			;2bc8
sprites_fuera_desde:		; Los sprites desde A hasta el 31 fuera
	push af			;2bc9
	call sprite_fuera		;2bca   ; uno
	pop af			;2bcd
	inc a			;2bce   ; el siguiente
	cp 020h		;2bcf
	jr nz,sprites_fuera_desde		;2bd1
	ret			;2bd3
sprite_fuera:		; El sprite A: Y y X 0xD9, patron 0xFF, color 0
	call sat_de		;2bd4   ; en la SAT
	ld a,0d9h		;2bd7   ; 0xD9: fuera
	ld (hl),a			;2bd9
	inc hl			;2bda
	ld (hl),a			;2bdb
	inc hl			;2bdc
	ld (hl),0ffh		;2bdd   ; patron libre
	inc hl			;2bdf
	ld (hl),000h		;2be0
	ret			;2be2
sat_de:		; HL = la entrada A de la SAT
	push de			;2be3
	ld l,a			;2be4   ; el sprite
	ld h,000h		;2be5
	add hl,hl			;2be7   ; x4
	add hl,hl			;2be8
	ld de,06409h		;2be9   ; la SAT
	add hl,de			;2bec
	pop de			;2bed   ; HL = su entrada
	ret			;2bee
sat_color:		; HL = el byte 3 de la entrada A
	push de			;2bef
	add a,a			;2bf0   ; x4 + 3
	add a,a			;2bf1
	add a,003h		;2bf2   ; el byte de color
	ld l,a			;2bf4   ; en HL
	ld h,000h		;2bf5
	ld de,06409h		;2bf7   ; la SAT
	add hl,de			;2bfa   ; la entrada
	pop de			;2bfb
	ret			;2bfc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2bfd..0x2c0c  (15 bytes)

; ----------------------------------------------------------------------
; Sin uso: copiaba a la SAT
; ----------------------------------------------------------------------
DATA_2BFD:
	defb 0e5h,021h,009h,064h,019h,0ebh,0e1h,0edh,0b0h,0c9h,0afh,0cdh,05eh,022h,0c9h	; 2bfd  .!.d........^".

; ======================================================================
; CODIGO 0x2c0c..0x2c7a  (110 bytes)
; ======================================================================


sat_a_cero:		; La SAT con todo fuera (0xD9 y patron 0xFF), y la nave: patrones 8 y 0x0C con colores 1 y 0x0E
	ld hl,06409h		;2c0c   ; la SAT
	ld de,0640ah		;2c0f
	ld (hl),0d9h		;2c12   ; todo 0xD9
	ld bc,0007fh		;2c14
	ldir		;2c17
	ld hl,0640bh		;2c19   ; los patrones
	ld de,00004h		;2c1c
	ld b,020h		;2c1f   ; 32 sprites
sat_patron:
	ld (hl),0ffh		;2c21   ; 0xFF
	add hl,de			;2c23
	djnz sat_patron		;2c24
	ld a,008h		;2c26   ; sprite 2: patron 8
	ld (06413h),a		;2c28
	ld a,001h		;2c2b   ; color 1
	ld (06414h),a		;2c2d
	ld a,00ch		;2c30   ; sprite 3: patron 0x0C
	ld (06417h),a		;2c32
	ld a,00eh		;2c35   ; color 0x0E
	ld (06418h),a		;2c37
	ret			;2c3a
colores_a_cero:		; 0x6BC0..0x6FFF a cero
	ld hl,06bc0h		;2c3b
	ld (hl),000h		;2c3e   ; cero
	ld d,h			;2c40
	ld e,l			;2c41
	inc de			;2c42
	ld bc,0043eh		;2c43   ; 0x43F bytes
	ldir		;2c46
	ret			;2c48
paleta_a_vdp:		; Los 16 colores de HL (32 bytes) al VDP (R16 = 0 y el puerto 0x9A)
	push bc			;2c49
	ld b,000h		;2c4a   ; color 0
	ld a,(0d035h)		;2c4c
	ld c,a			;2c4f
	out (c),b		;2c50
	ld a,080h		;2c52   ; R16
	or 010h		;2c54
	out (c),a		;2c56
	pop bc			;2c58
	ld b,020h		;2c59   ; 32 bytes
	ld a,(0d036h)		;2c5b   ; puerto 0x9A
	ld c,a			;2c5e
paleta_bucle:
	outi		;2c5f   ; un byte
	nop			;2c61
	nop			;2c62
	jr nz,paleta_bucle		;2c63
	ret			;2c65
paleta_poco_a_poco:		; La paleta de HL (32 bytes a 0x648D) se alcanza poco a poco, un paso cada A cuadros (con A = 0, de golpe); la interrupcion llama a 0x010C
	ld (02c7ah),a		;2c66   ; cada cuantos cuadros
	ld (02c7bh),a		;2c69   ; la cuenta
	ld de,0648dh		;2c6c   ; la paleta a la que ir
	ld bc,00020h		;2c6f
	ldir		;2c72
	ld a,001h		;2c74   ; la interrupcion: 0x010C
	ld (0c03eh),a		;2c76
	ret			;2c79

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2c7a..0x2c7c  (2 bytes)

; ----------------------------------------------------------------------
; Cada cuantos cuadros y la cuenta
; ----------------------------------------------------------------------
DATA_2C7A:
	defb 000h,000h	; 2c7a

; ======================================================================
; CODIGO 0x2c7c..0x2d39  (189 bytes)
; ======================================================================


paleta_paso:		; Desde la interrupcion: un paso de la paleta actual (0x64AD) hacia la pedida (0x648D); cuando son iguales, se acaba
	ld a,(02c7ah)		;2c7c   ; de golpe
	or a			;2c7f
	jr z,paleta_golpe		;2c80
	ld hl,02c7bh		;2c82   ; la cuenta
	dec (hl)			;2c85
	ret nz			;2c86
	ld (hl),a			;2c87   ; de nuevo
	call paleta_acerca		;2c88   ; un paso
	ld hl,064adh		;2c8b   ; la actual al VDP
	call paleta_a_vdp		;2c8e
	ld a,i		;2c91   ; I = 1: ya iguales
	ret z			;2c93
	xor a			;2c94   ; se acabo
	ld (0c03eh),a		;2c95
	ret			;2c98
paleta_acerca:		; Cada color de 0x64AD un paso hacia 0x648D (rojo, azul y verde por separado); I = 0 si algo cambio
	ld a,001h		;2c99   ; I = 1: nada cambio
	ld i,a		;2c9b
	ld hl,064adh		;2c9d   ; la actual
	ld de,0648dh		;2ca0   ; la pedida
	ld b,010h		;2ca3   ; 16 colores
paleta_color:
	ld a,(de)			;2ca5   ; rojo y azul
	cp (hl)			;2ca6
	jr z,verde		;2ca7   ; iguales
	and 070h		;2ca9   ; rojo
	ld c,a			;2cab
	ld a,(hl)			;2cac
	and 070h		;2cad
	cp c			;2caf   ; igual
	jr z,azul		;2cb0
	jr c,rojo_arriba		;2cb2   ; mas bajo
	sub 010h		;2cb4   ; un paso abajo
	jr rojo_pon		;2cb6
rojo_arriba:		; Un paso arriba
	add a,010h		;2cb8   ; un paso arriba
rojo_pon:
	ld c,a			;2cba
	ld a,007h		;2cbb   ; el azul se queda
	and (hl)			;2cbd
	or c			;2cbe
	ld (hl),a			;2cbf
	xor a			;2cc0   ; cambio
	ld i,a		;2cc1
azul:
	ld a,(de)			;2cc3   ; azul
	and 007h		;2cc4
	ld c,a			;2cc6
	ld a,(hl)			;2cc7
	and 007h		;2cc8
	cp c			;2cca
	jr z,verde		;2ccb   ; igual
	jr c,azul_arriba		;2ccd
	dec a			;2ccf   ; un paso abajo
	jr azul_pon		;2cd0
azul_arriba:		; Un paso arriba
	inc a			;2cd2   ; un paso arriba
azul_pon:
	ld c,a			;2cd3
	ld a,070h		;2cd4   ; el rojo se queda
	and (hl)			;2cd6
	or c			;2cd7
	ld (hl),a			;2cd8
	xor a			;2cd9   ; cambio
	ld i,a		;2cda
verde:
	inc hl			;2cdc   ; el segundo byte: verde
	inc de			;2cdd
	ld a,(de)			;2cde
	cp (hl)			;2cdf   ; igual
	jr z,color_siguiente		;2ce0
	jr nc,verde_arriba		;2ce2
	dec (hl)			;2ce4   ; abajo
	jr verde_cambio		;2ce5
verde_arriba:		; Un paso arriba
	inc (hl)			;2ce7   ; un paso arriba
	jr verde_cambio		;2ce8
verde_cambio:
	xor a			;2cea   ; cambio
	ld i,a		;2ceb
color_siguiente:
	inc hl			;2ced
	inc de			;2cee
	djnz paleta_color		;2cef   ; 16 colores
	ret			;2cf1
paleta_golpe:		; De golpe: la pedida al VDP y a la actual
	ld hl,0648dh		;2cf2   ; la pedida
	call paleta_a_vdp		;2cf5   ; al VDP
	ld hl,0648dh		;2cf8   ; tambien la actual
	ld de,064adh		;2cfb
	ld bc,00020h		;2cfe
	ldir		;2d01
	xor a			;2d03
	ld (0c03eh),a		;2d04   ; se acabo
	ret			;2d07
paleta_ya:		; La paleta de HL de golpe
	xor a			;2d08   ; de golpe
	call paleta_poco_a_poco		;2d09   ; la paleta
	ret			;2d0c
azar:		; A = numero al azar menor que A (R, una cuenta y los bytes de SF)
	push bc			;2d0d
	push de			;2d0e
	ld e,a			;2d0f   ; el tope
	ld a,r		;2d10   ; R
	ld d,a			;2d12
	ld a,(02d3bh)		;2d13   ; la semilla
	add a,d			;2d16
	ld d,a			;2d17
	ld bc,(02d39h)		;2d18   ; el puntero por SF
	inc bc			;2d1c
	ld (02d39h),bc		;2d1d
	ld a,(bc)			;2d21   ; un byte de SF
	add a,d			;2d22
	ld d,a			;2d23
	ld (02d3bh),a		;2d24   ; la semilla nueva
	xor a			;2d27
	ld b,008h		;2d28   ; 8 bits
azar_bucle:		; Division de D entre E, resto en A
	sla d		;2d2a   ; un bit
	adc a,a			;2d2c
	sub e			;2d2d   ; menos el tope
	jp c,L_2D33		;2d2e
	inc d			;2d31
	cp 083h		;2d32
	djnz azar_bucle		;2d34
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


multiplica:		; HL = D x E
	push af			;2d3c
	push bc			;2d3d
	push de			;2d3e
	ld l,000h		;2d3f   ; HL = 0
	ld h,000h		;2d41
	ld c,e			;2d43   ; BC = E
	ld b,000h		;2d44
multiplica_bucle:
	srl d		;2d46   ; un bit de D
	call c,suma		;2d48
	sla c		;2d4b   ; BC x 2
	rl b		;2d4d
	ld a,d			;2d4f   ; D acabado
	or a			;2d50
	jr z,multiplica_fin		;2d51
	jr multiplica_bucle		;2d53
suma:		; HL + BC
	add hl,bc			;2d55   ; suma
	ret			;2d56
multiplica_fin:
	pop de			;2d57   ; devuelve los registros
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


multiplica16:		; HL = DE x BC
	ld hl,00000h		;2d68   ; HL = 0
multiplica16_bucle:
	ld a,c			;2d6b   ; acabado
	or b			;2d6c
	ret z			;2d6d
	srl b		;2d6e   ; un bit de BC
	rr c		;2d70
	jr nc,multiplica16_doble		;2d72
	add hl,de			;2d74   ; suma
multiplica16_doble:
	sla e		;2d75   ; DE x 2
	rl d		;2d77
	jr multiplica16_bucle		;2d79

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2d7b..0x2d89  (14 bytes)
DATA_2D7B:
	defb 026h,000h,006h,008h,029h,07ch,091h,038h,002h,02ch,067h,010h,0f7h,0c9h	; 2d7b  &...)|.8.,g...

; ======================================================================
; CODIGO 0x2d89..0x2da0  (23 bytes)
; ======================================================================


divide:		; DE = DE / BC, resto en HL
	ld hl,00000h		;2d89
	ld a,010h		;2d8c   ; 16 bits
divide_bucle:
	sla e		;2d8e   ; un bit
	rl d		;2d90
	adc hl,hl		;2d92
	sbc hl,bc		;2d94   ; cabe
	jr c,divide_no		;2d96
	inc e			;2d98   ; bit a 1
	jr divide_sigue		;2d99
divide_no:
	add hl,bc			;2d9b   ; no cabe
divide_sigue:
	dec a			;2d9c   ; 16 bits
	jr nz,divide_bucle		;2d9d
	ret			;2d9f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2da0..0x2dd4  (52 bytes)

; ----------------------------------------------------------------------
; Sin uso: cuentas de 0xCFFF y ganchos viejos de 0x0038
; ----------------------------------------------------------------------
DATA_2DA0:
	defb 0c9h,0e5h,0d5h,0f5h,021h,0ffh,0cfh,05fh,016h,000h,0b7h,0edh,052h,07eh,0b8h,038h	; 2da0  ....!.._....R~.8
	defb 0fch,0afh,077h,0f1h,0d1h,0e1h,0c9h,0f3h,021h,044h,0c0h,022h,039h,000h,0fbh,0c9h	; 2db0  ..w.....!D."9...
	defb 0f3h,021h,000h,0c0h,022h,039h,000h,0fbh,0c9h,0fbh,0afh,021h,0ffh,0cfh,077h,07eh	; 2dc0  .!.."9.....!..w~
	defb 0b7h,028h,0fch,0c9h	; 2dd0

; ======================================================================
; CODIGO 0x2dd4..0x2dde  (10 bytes)
; ======================================================================


salta_tabla:		; Salta a la palabra A de la tabla DE
	ld h,000h		;2dd4
	ld l,a			;2dd6
	add hl,hl			;2dd7   ; x2
	add hl,de			;2dd8   ; la tabla
	ld e,(hl)			;2dd9
	inc hl			;2dda
	ld d,(hl)			;2ddb
	ex de,hl			;2ddc   ; salta
	jp (hl)			;2ddd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2dde..0x2de3  (5 bytes)
DATA_2DDE:
	defb 0fbh,0cdh,0a1h,02dh,0f3h	; 2dde

; ======================================================================
; CODIGO 0x2de3..0x2de8  (5 bytes)
; ======================================================================


llama_bios:		; CALSLT al slot 0x2DE4 y la direccion 0x2DE5
	rst 30h			;2de3   ; CALSLT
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


fila_teclado:		; A = la fila A del teclado (PPI: 0xAA y 0xA9)
	ld c,a			;2dfb
	in a,(0aah)		;2dfc   ; el puerto C
	and 0f0h		;2dfe
	or c			;2e00
	out (0aah),a		;2e01   ; la fila
	in a,(0a9h)		;2e03   ; las teclas
	ret			;2e05
palanca:		; 0x010F: la palanca 1 por la BIOS: A = direccion (GTSTCK) + 0x80 gatillo A + 0x40 gatillo B; acarreo si hay algo
	push hl			;2e06
	ld hl,02e2fh		;2e07   ; el resultado
	ld (hl),000h		;2e0a
	ld a,001h		;2e0c   ; palanca 1
	call gtstck		;2e0e   ; GTSTCK
	or (hl)			;2e11
	ld (hl),a			;2e12
	ld a,001h		;2e13   ; gatillo A de la 1
	call gttrig		;2e15   ; GTTRIG
	cp 0ffh		;2e18
	jr nz,gatillo_b		;2e1a
	set 7,(hl)		;2e1c   ; bit 7
gatillo_b:
	ld a,003h		;2e1e   ; gatillo B de la 1
	call gttrig		;2e20
	cp 0ffh		;2e23
	jr nz,palanca_fin		;2e25
	set 6,(hl)		;2e27   ; bit 6
palanca_fin:
	ld a,(hl)			;2e29
	pop hl			;2e2a
	or a			;2e2b   ; nada
	ret z			;2e2c
	scf			;2e2d   ; algo
	ret			;2e2e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2e2f..0x2e30  (1 bytes)
DATA_2E2F:
	defb 000h	; 2e2f

; ======================================================================
; CODIGO 0x2e30..0x2eac  (124 bytes)
; ======================================================================


gtstck:		; GTSTCK (0x00D5)
	push hl			;2e30   ; guarda HL
	ld hl,000d5h		;2e31   ; GTSTCK
	ld (02de5h),hl		;2e34   ; la direccion de la BIOS
	call llama_bios		;2e37   ; llamada
	pop hl			;2e3a
	ret			;2e3b
gttrig:		; GTTRIG (0x00D8)
	push hl			;2e3c   ; guarda HL
	ld hl,000d8h		;2e3d   ; GTTRIG
	ld (02de5h),hl		;2e40   ; la direccion de la BIOS
	call llama_bios		;2e43   ; llamada
	pop hl			;2e46
	ret			;2e47
teclado:		; 0x0112: el teclado: cursores (fila 8) a direccion 1..8, Z (fila 5) = 0x80, mayusculas (fila 6) = 0x40; BC = filas 0 y 5 (para la pausa y las teclas de prueba)
	xor a			;2e48
	call fila_teclado		;2e49   ; fila 0 (las cifras)
	ld (02eadh),a		;2e4c
	ld a,005h		;2e4f   ; fila 5
	call fila_teclado		;2e51
	ld (02eaeh),a		;2e54
	ld b,000h		;2e57
	bit 7,a		;2e59   ; Z
	jr nz,mayusculas		;2e5b
	ld b,080h		;2e5d   ; 0x80
mayusculas:
	ld a,006h		;2e5f   ; fila 6
	call fila_teclado		;2e61
	ld (02eb0h),a		;2e64
	bit 0,a		;2e67   ; mayusculas
	jr nz,cursores		;2e69
	set 6,b		;2e6b   ; 0x40
cursores:
	ld a,008h		;2e6d   ; fila 8
	call fila_teclado		;2e6f
	ld (02each),a		;2e72
	ld a,(02each)		;2e75
	and 0f0h		;2e78   ; los cuatro cursores
	jr z,sin_cursor		;2e7a   ; los cuatro a la vez: nada
	cp 0e0h		;2e7c   ; solo izquierda
	jp z,dir_7		;2e7e
	cp 0d0h		;2e81   ; solo arriba
	jp z,dir_1		;2e83
	cp 0b0h		;2e86
	jp z,dir_5		;2e88
	cp 070h		;2e8b
	jp z,dir_3		;2e8d
	cp 030h		;2e90
	jp z,dir_4		;2e92
	cp 050h		;2e95
	jp z,dir_2		;2e97
	cp 0c0h		;2e9a
	jp z,dir_8		;2e9c
	cp 0a0h		;2e9f
	jp z,dir_6		;2ea1
sin_cursor:		; Sin direccion
	xor a			;2ea4
	or b			;2ea5
	scf			;2ea6
	ld bc,(02eadh)		;2ea7   ; las dos filas
	ret			;2eab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2eac..0x2eb1  (5 bytes)
DATA_2EAC:
	defb 000h,000h,000h,000h,000h	; 2eac

; ======================================================================
; CODIGO 0x2eb1..0x2f44  (147 bytes)
; ======================================================================


dir_7:		; Izquierda: 7
	ld a,007h		;2eb1   ; izquierda
	or b			;2eb3   ; con los botones
	ld bc,(02eadh)		;2eb4   ; las filas
	ret			;2eb8
dir_1:		; Arriba: 1
	ld a,001h		;2eb9   ; arriba
	or b			;2ebb   ; con los botones
	ld bc,(02eadh)		;2ebc   ; las filas
	ret			;2ec0
dir_5:		; Abajo: 5
	ld a,005h		;2ec1   ; abajo
	or b			;2ec3   ; con los botones
	ld bc,(02eadh)		;2ec4   ; las filas
	ret			;2ec8
dir_3:		; Derecha: 3
	ld a,003h		;2ec9   ; derecha
	or b			;2ecb   ; con los botones
	ld bc,(02eadh)		;2ecc   ; las filas
	ret			;2ed0
dir_4:		; Abajo y derecha: 4
	ld a,004h		;2ed1   ; abajo y derecha
	or b			;2ed3   ; con los botones
	ld bc,(02eadh)		;2ed4   ; las filas
	ret			;2ed8
dir_2:		; Arriba y derecha: 2
	ld a,002h		;2ed9   ; arriba y derecha
	or b			;2edb   ; con los botones
	ld bc,(02eadh)		;2edc   ; las filas
	ret			;2ee0
dir_8:		; Arriba e izquierda: 8
	ld a,008h		;2ee1   ; arriba e izquierda
	or b			;2ee3   ; con los botones
	ld bc,(02eadh)		;2ee4   ; las filas
	ret			;2ee8
dir_6:		; Abajo e izquierda: 6
	ld a,006h		;2ee9   ; abajo e izquierda
	or b			;2eeb   ; con los botones
	ld bc,(02eadh)		;2eec   ; las filas
	ret			;2ef0
nave:		; Gancho: los companeros (0x6A44, 2) con su guion y la nave: con guion (0x6992 bit 4) el guion; si no, cada 0x6985 cuadros se mueve con la palanca
	ld ix,06a44h		;2ef1   ; los companeros
	ld a,002h		;2ef5   ; dos
	ld de,00028h		;2ef7
	call guiones		;2efa   ; sus guiones
	ld ix,0697ch		;2efd   ; la nave
	ld a,(06992h)		;2f01   ; con guion
	and 010h		;2f04
	jr z,nave_mano		;2f06
	ld a,001h		;2f08   ; uno
	ld de,00028h		;2f0a
	jp guiones		;2f0d   ; su guion
nave_mano:		; La nave con la palanca
	ld iy,06409h		;2f10   ; la SAT
	ld a,(ix+017h)		;2f14   ; la cuenta
	cp (ix+009h)		;2f17   ; cada cuantos cuadros
	ret c			;2f1a
	ld (ix+017h),000h		;2f1b   ; de nuevo
	call mueve_nave		;2f1f   ; se mueve
	ret			;2f22
mueve_nave:		; Mueve, mira el borde y los choques con el fondo, y la pone en la SAT
	call palanca_nave		;2f23   ; con la palanca
	call borde		;2f26   ; dentro de la pantalla
	or a			;2f29
	jr nz,nave_borde		;2f2a
	call choques_mapa		;2f2c   ; choques con el fondo
	call nave_sat		;2f2f   ; a la SAT
	ret			;2f32
nave_borde:		; Fuera de la pantalla: se deshace el paso
	call nave_atras		;2f33   ; vuelve atras
	call choques_mapa		;2f36   ; choques
	call nave_sat		;2f39   ; a la SAT
	ret			;2f3c
nave_atras:		; Segun el borde (tabla 0x2F44)
	ld de,02f44h		;2f3d   ; la tabla
	call salta_tabla		;2f40   ; segun el borde
	ret			;2f43

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2f44..0x2f54  (16 bytes)

; ----------------------------------------------------------------------
; Tabla: 0 nada, 1 vuelve X, 2 vuelve Y, 3 las dos
; ----------------------------------------------------------------------
DATA_2F44:
	defb 04ch,02fh,04dh,02fh,054h,02fh,05bh,02fh,0c9h,0ddh,07eh,006h,0ddh,077h,004h,0c9h	; 2f44  L/M/T/[/..~..w..

; ======================================================================
; CODIGO 0x2f54..0x2f5b  (7 bytes)
; ======================================================================


	ld a,(ix+005h)		;2f54   ; X de antes
	ld (ix+003h),a		;2f57   ; a X
	ret			;2f5a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2f5b..0x2f68  (13 bytes)
DATA_2F5B:
	defb 0ddh,07eh,006h,0ddh,077h,004h,0ddh,07eh,005h,0ddh,077h,003h,0c9h	; 2f5b  .~..w..~..w..

; ======================================================================
; CODIGO 0x2f68..0x2fea  (130 bytes)
; ======================================================================


palanca_nave:		; La direccion (0..8) de la entrada y el paso de la tabla 0x64DD (x2): Y en +4 y X en +3; guarda las de antes en +6 y +5
	ld a,(0c03ch)		;2f68   ; la entrada
	and 00fh		;2f6b   ; direccion
	cp 009h		;2f6d   ; 0..8
	jr c,palanca_paso		;2f6f
	xor a			;2f71   ; otra: 0
palanca_paso:
	ld (064dbh),a		;2f72   ; la direccion
	add a,a			;2f75
	ld e,a			;2f76
	ld d,000h		;2f77
	ld hl,(064ddh)		;2f79   ; la tabla de pasos
	add hl,de			;2f7c
	ld d,(hl)			;2f7d   ; paso Y
	inc hl			;2f7e
	ld e,(hl)			;2f7f   ; paso X
	sla d		;2f80   ; x2
	sla e		;2f82
	ld a,(ix+004h)		;2f84   ; Y
	ld (ix+006h),a		;2f87   ; la de antes
	add a,d			;2f8a   ; + paso
	ld (ix+004h),a		;2f8b
	add a,a			;2f8e
	ld a,(ix+003h)		;2f8f   ; X
	ld (ix+005h),a		;2f92   ; la de antes
	add a,e			;2f95   ; + paso
	ld (ix+003h),a		;2f96
	ret			;2f99
nave_sat:		; La nave a la SAT (sprites 2 y 3): con +0 bit 5 parpadea; su posicion mas el desplazamiento de su cuadro, y el patron segun la palanca (tabla 0x2FEB)
	bit 5,(ix+000h)		;2f9a   ; parpadea
	jr z,nave_x		;2f9e
	ld a,(02feah)		;2fa0   ; la cuenta
	inc a			;2fa3
	ld (02feah),a		;2fa4
	and 001h		;2fa7   ; un cuadro si, otro no
	jr z,nave_x		;2fa9
	ld a,0c8h		;2fab   ; fuera
	ld (iy+008h),a		;2fad
	ld (iy+00ch),a		;2fb0
	jr nave_y		;2fb3
nave_x:		; X
	ld hl,(06983h)		;2fb5   ; el cuadro
	ld de,00006h		;2fb8   ; +6: desplazamiento
	add hl,de			;2fbb
	ld e,(hl)			;2fbc
	inc hl			;2fbd
	ld d,(hl)			;2fbe
	ld a,(ix+003h)		;2fbf   ; X
	add a,e			;2fc2
	ld (iy+008h),a		;2fc3   ; sprite 2
	ld (iy+00ch),a		;2fc6   ; sprite 3
nave_y:		; Y
	ld a,(ix+004h)		;2fc9   ; Y
	add a,d			;2fcc
	ld (iy+009h),a		;2fcd   ; sprite 2
	ld (iy+00dh),a		;2fd0   ; sprite 3
	ld a,(0c03ch)		;2fd3   ; la direccion
	and 00fh		;2fd6
	add a,a			;2fd8
	ld e,a			;2fd9
	ld d,000h		;2fda
	ld hl,02febh		;2fdc   ; la tabla de patrones
	add hl,de			;2fdf
	ld a,(hl)			;2fe0   ; patron de arriba
	ld (iy+00ah),a		;2fe1
	inc hl			;2fe4
	ld a,(hl)			;2fe5   ; patron de abajo
	ld (iy+00eh),a		;2fe6
	ret			;2fe9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x2fea..0x3018  (46 bytes)

; ----------------------------------------------------------------------
; Cuenta del parpadeo; patrones de la nave por direccion (0x2FEB)
; ----------------------------------------------------------------------
DATA_2FEA:
	defb 000h,000h,004h,010h,014h,010h,014h,000h,004h,008h,00ch,008h,00ch,008h,00ch,000h	; 2fea  ................
	defb 004h,010h,014h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0fdh,02fh,0feh,02fh	; 2ffa  ............././
	defb 0ffh,02fh,000h,030h,001h,030h,002h,030h,003h,030h,004h,030h,005h,030h	; 300a  ./.0.0.0.0.0.0

; ======================================================================
; CODIGO 0x3018..0x3125  (269 bytes)
; ======================================================================


vars_partida:		; La partida: la nave (17 bytes de 0x59FD), arma 0, direccion 0, velocidad 5, 0x6538 = 6, contadores y los companeros fuera
	ld hl,059fdh		;3018   ; la plantilla de la nave
	ld de,0697ch		;301b   ; la nave
	ld bc,00011h		;301e
	ldir		;3021
	ld a,002h		;3023   ; 0x6995 = 2
	ld (06995h),a		;3025
	ld a,002h		;3028   ; 0x699B = 2
	ld (0699bh),a		;302a
	ld a,003h		;302d   ; 0x699C = 3
	ld (0699ch),a		;302f
	xor a			;3032   ; arma 0
	ld (0699ah),a		;3033
	ld (064d8h),a		;3036
	ld (064d9h),a		;3039
	ld (064dah),a		;303c   ; direccion 0
	ld (06992h),a		;303f   ; sin guion
	ld (06996h),a		;3042
	ld a,008h		;3045   ; 0x6999 = 8
	ld (06999h),a		;3047
	ld a,005h		;304a   ; velocidad 5
	ld (064dch),a		;304c
	ld hl,06ab7h		;304f   ; su tabla de pasos
	ld (064ddh),hl		;3052
	ld a,003h		;3055   ; 0x6537 = 3
	ld (06537h),a		;3057
	ld a,006h		;305a   ; barra 6
	ld (06538h),a		;305c
	ld a,003h		;305f   ; 0x6536 = 3
	ld (06536h),a		;3061
	ld a,0ffh		;3064   ; 0x6539 = 255
	ld (06539h),a		;3066
	ld a,05ah		;3069   ; 90 segundos
	ld (0653ah),a		;306b
	call companeros_cero		;306e   ; companeros fuera
	ret			;3071
nave_inicio:		; La nave en (0x78, 0x64) sin guion
	xor a			;3072
	ld (06992h),a		;3073   ; sin guion
	ld (06991h),a		;3076
	ld (06996h),a		;3079
	ld h,078h		;307c   ; Y 0x78
	ld l,064h		;307e   ; X 0x64
	ld (0697fh),hl		;3080   ; posicion
	ld (06981h),hl		;3083   ; y la de antes
	ret			;3086
guiones_fase:		; Gancho: los 10 objetos de 0x66D4 con su guion
	ld ix,066d4h		;3087   ; la tabla
	ld a,00ah		;308b   ; 10
	ld de,00028h		;308d   ; de 40 bytes
	jp guiones		;3090   ; los guiones
objetos_cero:		; Los 10 objetos de 0x66D4 a cero
	ld bc,0000ah		;3093   ; 10 x 40
	ld de,00028h		;3096
	call multiplica16		;3099
	dec hl			;309c
	dec hl			;309d
	ld b,h			;309e
	ld c,l			;309f
	ld hl,066d4h		;30a0   ; a cero
	ld de,066d5h		;30a3
	ld (hl),000h		;30a6
	ldir		;30a8
	ret			;30aa
cronologia:		; La cronologia de la fase (0x6542): entradas de 8 bytes (Y, X del mapa, plantilla, cuantos, posicion); cuando el scroll llega a su Y y X, nace el objeto. Y = 0xFFFF acaba
	di			;30ab
	ld hl,(06542h)		;30ac   ; la entrada
	ld e,(hl)			;30af   ; Y del mapa
	inc hl			;30b0
	ld d,(hl)			;30b1
	inc hl			;30b2
	ld c,(hl)			;30b3   ; X del mapa
	inc hl			;30b4
	ld b,(hl)			;30b5
	inc hl			;30b6
	ld (03125h),hl		;30b7   ; el resto
	ld hl,0ffffh		;30ba   ; 0xFFFF: se acabo
	or a			;30bd
	sbc hl,de		;30be
	ret z			;30c0
	ld hl,(0fb1ch)		;30c1   ; el scroll en Y
	or a			;30c4
	sbc hl,de		;30c5
	ret nz			;30c7   ; aun no
	ld hl,(0fb1ah)		;30c8   ; en X
	or a			;30cb
	sbc hl,bc		;30cc
	ret nz			;30ce   ; aun no
	ld hl,(03125h)		;30cf   ; la plantilla
	ld a,(hl)			;30d2
	inc hl			;30d3
	push hl			;30d4
	ld l,a			;30d5   ; x2
	ld h,000h		;30d6
	add hl,hl			;30d8
	ld de,07080h		;30d9   ; tabla de plantillas del STG
	add hl,de			;30dc
	ld e,(hl)			;30dd
	inc hl			;30de
	ld d,(hl)			;30df
	pop hl			;30e0
	ld a,(hl)			;30e1   ; cuantos
	inc hl			;30e2
	inc a			;30e3   ; 0xFF: uno suelto
	jr nz,cronologia_grupo		;30e4
	ld c,(hl)			;30e6   ; la posicion
	inc hl			;30e7
	ld b,(hl)			;30e8
	inc hl			;30e9
	ld (06542h),hl		;30ea   ; la entrada siguiente
	ex de,hl			;30ed   ; la plantilla
	call nace_libre		;30ee   ; nace
	ei			;30f1
	ld b,000h		;30f2
cronologia_espera:		; Una espera y la entrada siguiente
	nop			;30f4   ; espera
	nop			;30f5
	nop			;30f6
	nop			;30f7
	nop			;30f8
	djnz cronologia_espera		;30f9   ; 256 vueltas
	nop			;30fb
	jr cronologia		;30fc   ; la entrada siguiente
cronologia_grupo:		; Un grupo: A objetos ligados (0x3972), posicion, y si es de tipo 2 su forma
	push de			;30fe
	push hl			;30ff
	dec a			;3100   ; cuantos
	call objeto_ligado		;3101   ; los liga
	pop hl			;3104
	ld c,(hl)			;3105   ; la posicion
	inc hl			;3106
	ld b,(hl)			;3107
	inc hl			;3108
	ld (06542h),hl		;3109   ; la entrada siguiente
	pop hl			;310c
	ld a,(de)			;310d   ; el tipo
	and 003h		;310e
	cp 002h		;3110   ; tipo 2
	jr nz,cronologia_nace		;3112
	push hl			;3114
	push de			;3115
	push bc			;3116
	push de			;3117
	pop ix		;3118   ; el objeto
	call sprites_fuera		;311a   ; su forma
	pop bc			;311d
	pop de			;311e
	pop hl			;311f
cronologia_nace:
	call nace		;3120   ; nace
	jr cronologia		;3123   ; la entrada siguiente

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3125..0x3128  (3 bytes)

; ----------------------------------------------------------------------
; La entrada que se lee
; ----------------------------------------------------------------------
DATA_3125:
	defb 000h,000h,0c9h	; 3125

; ======================================================================
; CODIGO 0x3128..0x31c7  (159 bytes)
; ======================================================================


nace_libre:		; Busca un hueco en 0x66D4 y nace alli
	push hl			;3128
	push bc			;3129
	call hueco_guion		;312a   ; hueco
	jr c,nace_no		;312d   ; no hay
	ex de,hl			;312f
	pop bc			;3130
	pop hl			;3131
nace:		; Copia la plantilla (17 bytes) al objeto DE, pone X = C e Y = B, cuentas a 0 y +1D = 0x80; si es de tipo 2 su forma. IY = el objeto
	push ix		;3132
	push de			;3134
	pop ix		;3135   ; el objeto
	push bc			;3137
	ld bc,00011h		;3138   ; 17 bytes
	ldir		;313b
	pop bc			;313d
	ld (ix+004h),b		;313e   ; Y
	ld (ix+003h),c		;3141   ; X
	ld (ix+015h),000h		;3144   ; +15 = 0
	ld (ix+010h),000h		;3148   ; +10 = 0
	ld (ix+017h),000h		;314c   ; +17 = 0
	ld (ix+016h),000h		;3150   ; +16 = 0
	ld (ix+01ah),000h		;3154   ; +1A = 0
	ld (ix+01dh),080h		;3158   ; +1D = 0x80
	ld a,(ix+000h)		;315c   ; el tipo
	and 002h		;315f
	call nz,da_sprites		;3161   ; tipo 2: su forma
	push ix		;3164   ; IY = el objeto
	pop iy		;3166
	pop ix		;3168
	or a			;316a
	ret			;316b
nace_no:		; No hay hueco: acarreo
	pop bc			;316c   ; acarreo
	pop hl			;316d
	scf			;316e
	ret			;316f
hueco_guion:		; HL = un objeto libre de los 10 de 0x66D4; acarreo si no hay
	ld hl,066d4h		;3170   ; la tabla
	ld de,00028h		;3173
	ld b,00ah		;3176   ; 10
hueco_guion_bucle:
	ld a,(hl)			;3178   ; libre
	or a			;3179
	ret z			;317a
	add hl,de			;317b   ; el siguiente
	djnz hueco_guion_bucle		;317c
	scf			;317e   ; no hay
	ret			;317f
balas_guion:		; Gancho: las 4 balas de 0x69A4
	ld ix,069a4h		;3180   ; las balas
	ld a,004h		;3184   ; 4
	ld de,00028h		;3186
	jp guiones		;3189   ; sus guiones
enemigos_guion:		; Gancho: los 10 objetos de 0x6544
	ld ix,06544h		;318c   ; la tabla
	ld a,00ah		;3190   ; 10
	ld de,00028h		;3192
	jp guiones		;3195   ; sus guiones
disparo:		; Gancho: cada 0x64D4 cuadros, el disparo del arma 0x699A: las tres primeras disparan al pulsar el boton B; la 3 y la 4 son otras
	ld a,(0cff8h)		;3198   ; la cuenta
	ld hl,064d4h		;319b   ; la cadencia
	cp (hl)			;319e
	ret c			;319f   ; aun no
	xor a			;31a0   ; de nuevo
	ld (0cff8h),a		;31a1
	ld hl,0324fh		;31a4   ; la fuerza del disparo
	ld a,(0699ah)		;31a7   ; el arma
	or a			;31aa
	jp z,disparo_boton		;31ab   ; arma 0
	cp 001h		;31ae
	jp z,disparo_boton		;31b0   ; arma 1
	cp 002h		;31b3
	jp z,disparo_boton		;31b5   ; arma 2
	ld (hl),002h		;31b8   ; fuerza 2
	cp 003h		;31ba   ; arma 3
	jp z,disparo_rayo		;31bc
	ld (hl),002h		;31bf
	cp 004h		;31c1   ; arma 4
	jp z,disparo_rayo		;31c3
	ret			;31c6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x31c7..0x31c8  (1 bytes)
DATA_31C7:
	defb 000h	; 31c7

; ======================================================================
; CODIGO 0x31c8..0x324f  (135 bytes)
; ======================================================================


disparo_boton:		; Al pulsar el boton B (bit 6): la casilla de la nave y el disparo del arma
	ld a,(0c03ch)		;31c8   ; la entrada
	and 040h		;31cb   ; boton B
	ld hl,031c7h		;31cd   ; lo de antes
	cp (hl)			;31d0
	ret z			;31d1   ; sin cambio
	ld (031c7h),a		;31d2
	cp 040h		;31d5   ; soltado
	ret nz			;31d7
	ld bc,(0697fh)		;31d8   ; la nave
	srl b		;31dc   ; en casillas de 8
	srl b		;31de
	srl b		;31e0
	srl c		;31e2
	srl c		;31e4
	srl c		;31e6
	ld (06489h),bc		;31e8   ; la casilla
	ld a,(0699ah)		;31ec   ; el arma
	or a			;31ef
	jr z,arma0		;31f0
	cp 001h		;31f2
	jr z,arma1		;31f4
	cp 002h		;31f6
	jr z,arma2		;31f8
	ret			;31fa
arma0:		; Arma 0, fuerza 1: segun la direccion de disparo
	ld a,001h		;31fb   ; fuerza 1
	ld (0324fh),a		;31fd
	ld a,(064dah)		;3200   ; la direccion
	or a			;3203
	jp z,disparo_d0_0		;3204
	cp 001h		;3207
	jp z,disparo_d0_1		;3209
	cp 002h		;320c
	jp z,disparo_d0_2		;320e
	cp 003h		;3211
	jp z,disparo_d0_3		;3213
	ret			;3216
arma1:		; Arma 1, fuerza 1
	ld a,001h		;3217   ; fuerza 1
	ld (0324fh),a		;3219
	ld a,(064dah)		;321c   ; la direccion
	or a			;321f
	jp z,disparo_d1_0		;3220
	cp 001h		;3223
	jp z,disparo_d1_1		;3225
	cp 002h		;3228
	jp z,disparo_d1_2		;322a
	cp 003h		;322d
	jp z,disparo_d1_3		;322f
	ret			;3232
arma2:		; Arma 2, fuerza 2
	ld a,002h		;3233   ; fuerza 2
	ld (0324fh),a		;3235
	ld a,(064dah)		;3238   ; la direccion
	or a			;323b
	jp z,disparo_d1_0		;323c
	cp 001h		;323f
	jp z,disparo_d1_1		;3241
	cp 002h		;3244
	jp z,disparo_d1_2		;3246
	cp 003h		;3249
	jp z,disparo_d1_3		;324b
	ret			;324e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x324f..0x3250  (1 bytes)
DATA_324F:
	defb 000h	; 324f

; ======================================================================
; CODIGO 0x3250..0x349e  (590 bytes)
; ======================================================================


disparo_d0_0:		; Arma 0, direccion 0: una bala (direccion 2) en la primera o la segunda bala libre
	ld hl,05a1dh		;3250   ; la plantilla de la bala
	ld a,000h		;3253   ; la bala 0
	call bala_nace		;3255
	jr nc,bala_d2		;3258   ; libre
	ld a,001h		;325a   ; la 1
	call bala_nace		;325c
	jr c,disparo_fin		;325f
bala_d2:
	ld a,002h		;3261   ; direccion 2
	call bala		;3263
disparo_fin:
	ret			;3266   ; nada
disparo_d0_1:		; Arma 0, direccion 1: una bala (6)
	ld hl,05a1dh		;3267
	ld a,000h		;326a   ; la bala 0
	call bala_nace		;326c
	jr nc,bala_d6		;326f
	ld a,001h		;3271   ; la 1
	call bala_nace		;3273
	jr c,disparo_fin2		;3276
bala_d6:
	ld a,006h		;3278   ; direccion 6
	call bala		;327a
disparo_fin2:
	ret			;327d   ; nada
disparo_d0_2:		; Arma 0, direccion 2: dos balas (0 y 4)
	ld hl,05a1dh		;327e
	dec c			;3281
	ld a,001h		;3282   ; la bala 1
	call bala_nace		;3284
	jr c,L_328E		;3287
	ld a,000h		;3289   ; direccion 0
	call bala		;328b
L_328E:
	ld hl,05a1dh		;328e   ; la otra
	ld bc,(06489h)		;3291
	inc c			;3295
	ld a,003h		;3296   ; la bala 3
	call bala_nace		;3298
	ret c			;329b
	ld a,004h		;329c   ; direccion 4
	call bala		;329e
	ret			;32a1
disparo_d0_3:		; Arma 0, direccion 3: cuatro balas (7, 1, 3 y 5)
	ld hl,05a1dh		;32a2   ; la plantilla
	ld a,000h		;32a5
	call bala_nace		;32a7   ; la bala 0
	jr c,bala_d1		;32aa
	ld a,007h		;32ac   ; direccion 7
	call bala		;32ae
bala_d1:
	ld hl,05a1dh		;32b1
	ld bc,(06489h)		;32b4
	inc b			;32b8
	ld a,001h		;32b9   ; la bala 1
	call bala_nace		;32bb
	jr c,bala_d3		;32be
	ld a,001h		;32c0   ; direccion 1
	call bala		;32c2
bala_d3:
	ld hl,05a1dh		;32c5
	ld bc,(06489h)		;32c8
	inc b			;32cc
	inc c			;32cd
	ld a,002h		;32ce   ; la bala 2
	call bala_nace		;32d0
	jr c,bala_d5		;32d3
	ld a,003h		;32d5   ; direccion 3
	call bala		;32d7
bala_d5:
	ld hl,05a1dh		;32da
	ld bc,(06489h)		;32dd
	inc c			;32e1
	ld a,003h		;32e2   ; la bala 3
	call bala_nace		;32e4
	ret c			;32e7
	ld a,005h		;32e8   ; direccion 5
	call bala		;32ea
	ret			;32ed
disparo_d1_0:		; Armas 1 y 2, direccion 0: dos balas (2)
	ld hl,05a1dh		;32ee
	dec c			;32f1
	ld a,000h		;32f2   ; la bala 0
	call bala_nace		;32f4
	jr nc,bala_d2b		;32f7
	ld a,001h		;32f9   ; o la 1
	call bala_nace		;32fb
	jr c,bala_d2c		;32fe
bala_d2b:
	ld a,002h		;3300   ; direccion 2
	call bala		;3302
bala_d2c:
	ld hl,05a1dh		;3305
	ld bc,(06489h)		;3308
	inc c			;330c
	ld a,002h		;330d   ; la bala 2
	call bala_nace		;330f
	jr nc,bala_d2d		;3312
	ld a,003h		;3314   ; o la 3
	call bala_nace		;3316
	ret c			;3319
bala_d2d:
	ld a,002h		;331a   ; direccion 2
	call bala		;331c
	ret			;331f
disparo_d1_1:		; Armas 1 y 2, direccion 1: dos balas (6)
	ld hl,05a1dh		;3320
	dec c			;3323
	ld a,000h		;3324   ; la bala 0
	call bala_nace		;3326
	jr nc,bala_d6b		;3329
	ld a,001h		;332b   ; o la 1
	call bala_nace		;332d
	jr c,bala_d6c		;3330
bala_d6b:
	ld a,006h		;3332   ; direccion 6
	call bala		;3334
bala_d6c:
	ld hl,05a1dh		;3337
	ld bc,(06489h)		;333a
	inc c			;333e
	ld a,002h		;333f   ; la bala 2
	call bala_nace		;3341
	jr nc,bala_d6d		;3344
	ld a,003h		;3346   ; o la 3
	call bala_nace		;3348
	ret c			;334b
bala_d6d:
	ld a,006h		;334c   ; direccion 6
	call bala		;334e
	ret			;3351
disparo_d1_2:		; Armas 1 y 2, direccion 2: cuatro balas (0, 0, 4, 4)
	ld hl,05a1dh		;3352
	ld a,000h		;3355   ; la bala 0
	call bala_nace		;3357
	jr c,bala_d0b		;335a
	ld a,000h		;335c   ; direccion 0
	call bala		;335e
bala_d0b:
	ld hl,05a1dh		;3361
	ld bc,(06489h)		;3364
	inc b			;3368
	ld a,001h		;3369   ; la bala 1
	call bala_nace		;336b
	jr c,bala_d4		;336e
	ld a,000h		;3370   ; direccion 0
	call bala		;3372
bala_d4:
	ld hl,05a1dh		;3375
	ld bc,(06489h)		;3378
	inc b			;337c
	inc c			;337d
	ld a,002h		;337e   ; la bala 2
	call bala_nace		;3380
	jr c,bala_d4b		;3383
	ld a,004h		;3385   ; direccion 4
	call bala		;3387
bala_d4b:
	ld hl,05a1dh		;338a
	ld bc,(06489h)		;338d
	inc c			;3391
	ld a,003h		;3392   ; la bala 3
	call bala_nace		;3394
	ret c			;3397
	ld a,004h		;3398   ; direccion 4
	call bala		;339a
	ret			;339d
disparo_d1_3:		; Armas 1 y 2, direccion 3: cuatro balas (7, 1, 3, 5)
	ld hl,05a1dh		;339e
	ld a,000h		;33a1   ; la bala 0
	call bala_nace		;33a3
	jr c,bala_d1b		;33a6
	ld a,007h		;33a8   ; direccion 7
	call bala		;33aa
bala_d1b:
	ld hl,05a1dh		;33ad
	ld bc,(06489h)		;33b0
	inc b			;33b4
	ld a,001h		;33b5   ; la bala 1
	call bala_nace		;33b7
	jr c,bala_d3b		;33ba
	ld a,001h		;33bc   ; direccion 1
	call bala		;33be
bala_d3b:
	ld hl,05a1dh		;33c1
	ld bc,(06489h)		;33c4
	inc b			;33c8
	inc c			;33c9
	ld a,002h		;33ca   ; la bala 2
	call bala_nace		;33cc
	jr c,bala_d5b		;33cf
	ld a,003h		;33d1   ; direccion 3
	call bala		;33d3
bala_d5b:
	ld hl,05a1dh		;33d6
	ld bc,(06489h)		;33d9
	inc c			;33dd
	ld a,003h		;33de   ; la bala 3
	call bala_nace		;33e0
	ret c			;33e3
	ld a,005h		;33e4   ; direccion 5
	call bala		;33e6
	ret			;33e9
bala:		; La bala IY va en la direccion A: su guion de la tabla 0x5BB2, fuerza, efecto 0x0C y el reloj del arma
	ld l,a			;33ea
	ld h,000h		;33eb
	add hl,hl			;33ed   ; x2
	ld de,05bb2h		;33ee   ; la tabla de guiones de bala
	add hl,de			;33f1
	ld e,(hl)			;33f2   ; el guion
	inc hl			;33f3
	ld d,(hl)			;33f4
	ld (iy+001h),e		;33f5   ; a la bala
	ld (iy+002h),d		;33f8
	ld (iy+01dh),000h		;33fb   ; +1D = 0
	ld a,(0324fh)		;33ff   ; la fuerza
	ld (iy+00eh),a		;3402   ; en +0E
	ld a,00ch		;3405   ; efecto 0x0C
	call toca_efecto		;3407
	call baja_arma		;340a   ; el reloj del arma
	ret			;340d
disparo_rayo:		; Armas 3 y 4: con el boton B mantenido, rayos desde la nave y los companeros (con el arma 3 sin el segundo companero), uno cada vez
	ld a,(064d5h)		;340e   ; ya hay uno
	or a			;3411
	ret nz			;3412
	ld a,(0c03ch)		;3413   ; la entrada
	and 040h		;3416   ; boton B
	cp 040h		;3418
	ret nz			;341a
	xor a			;341b   ; a cero
	ld (064d5h),a		;341c
	ld hl,(0697fh)		;341f   ; la nave
	srl h		;3422   ; en casillas
	srl h		;3424
	srl h		;3426
	srl l		;3428
	srl l		;342a
	srl l		;342c
	ld (03688h),hl		;342e   ; guardada
	ld (0368ah),hl		;3431
	ld a,(064dah)		;3434   ; la direccion
	cp 001h		;3437
	jp z,rayo_d1		;3439   ; direccion 1
	cp 002h		;343c
	jp z,rayo_d2		;343e   ; direccion 2
	cp 003h		;3441
	jp z,rayo_d3		;3443   ; direccion 3
	ld a,002h		;3446   ; direccion 0: el rayo 2 de la nave
	call rayo_nave		;3448
	ld a,002h		;344b   ; el del companero 1
	call rayo_comp1		;344d
	ld a,(0699ah)		;3450   ; el arma
	cp 003h		;3453   ; arma 3: solo dos
	ret z			;3455
	ld a,002h		;3456   ; el del companero 2
	call rayo_comp2		;3458
	ret			;345b
rayo_d1:		; Direccion 1: los rayos 6
	ld a,006h		;345c
	call rayo_nave		;345e
	ld a,006h		;3461   ; companero 1
	call rayo_comp1		;3463
	ld a,(0699ah)		;3466
	cp 003h		;3469   ; arma 3
	ret z			;346b
	ld a,006h		;346c   ; companero 2
	call rayo_comp2		;346e
	ret			;3471
rayo_d2:		; Direccion 2: 6 la nave, 2 los companeros
	ld a,006h		;3472
	call rayo_nave		;3474
	ld a,002h		;3477   ; companero 1
	call rayo_comp1		;3479
	ld a,(0699ah)		;347c
	cp 003h		;347f   ; arma 3
	ret z			;3481
	ld a,002h		;3482   ; companero 2
	call rayo_comp2		;3484
	ret			;3487
rayo_d3:		; Direccion 3: 2 la nave, 6 los companeros
	ld a,002h		;3488
	call rayo_nave		;348a
	ld a,006h		;348d   ; companero 1
	call rayo_comp1		;348f
	ld a,(0699ah)		;3492
	cp 003h		;3495   ; arma 3
	ret z			;3497
	ld a,006h		;3498   ; companero 2
	call rayo_comp2		;349a
	ret			;349d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x349e..0x34a0  (2 bytes)

; ----------------------------------------------------------------------
; La direccion del rayo y de quien es (0 nave, 1 y 2 companeros)
; ----------------------------------------------------------------------
DATA_349E:
	defb 000h,000h	; 349e

; ======================================================================
; CODIGO 0x34a0..0x35cc  (300 bytes)
; ======================================================================


rayo_nave:		; El rayo A desde la nave
	ld (0349eh),a		;34a0   ; la direccion
	xor a			;34a3   ; de la nave
	ld (0349fh),a		;34a4
	ld hl,05a2dh		;34a7   ; la plantilla
	ld bc,(0697fh)		;34aa   ; la posicion de la nave
	call rayo		;34ae   ; nace
	ld hl,0697fh		;34b1   ; sigue a la nave
	ld (iy+026h),l		;34b4
	ld (iy+027h),h		;34b7
	ret			;34ba
rayo_comp1:		; El rayo A desde el companero 1 (0x6A47)
	ld (0349eh),a		;34bb   ; la direccion
	ld a,001h		;34be   ; del companero 1
	ld (0349fh),a		;34c0
	ld hl,05a2dh		;34c3   ; la plantilla
	ld bc,(06a47h)		;34c6   ; su posicion
	call rayo		;34ca   ; nace
	ld hl,06a47h		;34cd   ; lo sigue
	ld (iy+026h),l		;34d0
	ld (iy+027h),h		;34d3
	ret			;34d6
rayo_comp2:		; Desde el companero 2 (0x6A6F)
	ld (0349eh),a		;34d7   ; la direccion
	ld a,002h		;34da   ; del companero 2
	ld (0349fh),a		;34dc
	ld hl,05a2dh		;34df   ; la plantilla
	ld bc,(06a6fh)		;34e2   ; su posicion
	call rayo		;34e6   ; nace
	ld hl,06a6fh		;34e9   ; lo sigue
	ld (iy+026h),l		;34ec
	ld (iy+027h),h		;34ef
	ret			;34f2
rayo:		; En la casilla de BC menos 1: la bala de su dueno, guion de la tabla 0x5C3A por direccion, su forma, fuerza, efecto 5 y el reloj del arma
	srl b		;34f3   ; en casillas
	srl b		;34f5
	srl b		;34f7
	srl c		;34f9
	srl c		;34fb
	srl c		;34fd
	dec b			;34ff   ; una menos
	dec c			;3500
	ld (06489h),bc		;3501   ; la casilla
	ld a,(0349fh)		;3505   ; la bala de su dueno
	call bala_nace		;3508   ; nace
	ret c			;350b   ; ocupada
	ld hl,(06489h)		;350c   ; la casilla
	ld (iy+00bh),l		;350f
	ld (iy+00ch),h		;3512
	ld de,05c3ah		;3515   ; la tabla de guiones de rayo
	ld a,(0349eh)		;3518   ; la direccion
	ld (iy+023h),a		;351b   ; en +23
	add a,a			;351e
	ld l,a			;351f
	ld h,000h		;3520
	add hl,de			;3522
	ld e,(hl)			;3523   ; el guion
	inc hl			;3524
	ld d,(hl)			;3525
	ld (iy+001h),e		;3526   ; al rayo
	ld (iy+002h),d		;3529
	ld a,(0349fh)		;352c   ; el dueno
	ld b,a			;352f
	ld a,007h		;3530   ; su forma
	call forma_rayo		;3532
	ld (iy+01dh),001h		;3535   ; +1D = 1
	ld a,(0324fh)		;3539   ; la fuerza
	ld (iy+00eh),a		;353c
	ld a,005h		;353f   ; efecto 5
	call toca_efecto		;3541
	call baja_arma		;3544   ; el reloj del arma
	ld hl,064d5h		;3547   ; hay un rayo
	inc (hl)			;354a
	ret			;354b
forma_rayo:		; La forma del rayo B (0, 1 o 2) en 0x64EE, 0x6506 o 0x651E: un cuadro de 1 x 1 que crece
	inc b			;354c   ; el dueno
	dec b			;354d
	jr z,forma_rayo0		;354e   ; la nave
	dec b			;3550
	jr z,forma_rayo1		;3551   ; el companero 1
	dec b			;3553
	jr z,forma_rayo2		;3554   ; el companero 2
	ret			;3556
forma_rayo0:		; Forma 0x64EE: cuadro 1 x 1, 0x70 y los patrones (A) en 0x64F3
	ld bc,0000fh		;3557   ; 16 patrones
	ld hl,064f3h		;355a
	ld de,064f4h		;355d   ; todos A
	ld (hl),a			;3560
	ldir		;3561
	ld hl,064eeh		;3563   ; la forma
	ld a,001h		;3566   ; 1 fila
	ld (hl),a			;3568
	inc hl			;3569   ; 1 columna
	ld (hl),a			;356a
	inc hl			;356b
	xor a			;356c   ; dy 0
	ld (hl),a			;356d
	inc hl			;356e
	ld (hl),a			;356f   ; dx 0
	inc hl			;3570
	ld a,070h		;3571   ; 0x70
	ld (hl),a			;3573
	ld hl,064eeh		;3574   ; al rayo
	ld (iy+007h),l		;3577
	ld (iy+008h),h		;357a
	ret			;357d
forma_rayo1:		; Forma 0x6506
	ld bc,0000fh		;357e   ; 16 patrones
	ld hl,0650bh		;3581
	ld de,0650ch		;3584
	ld (hl),a			;3587   ; todos A
	ldir		;3588
	ld hl,06506h		;358a   ; la forma
	ld a,001h		;358d
	ld (hl),a			;358f   ; 1 x 1
	inc hl			;3590
	ld (hl),a			;3591
	inc hl			;3592
	xor a			;3593
	ld (hl),a			;3594
	inc hl			;3595
	ld (hl),a			;3596
	inc hl			;3597
	ld a,070h		;3598   ; 0x70
	ld (hl),a			;359a
	ld hl,06506h		;359b   ; al rayo
	ld (iy+007h),l		;359e
	ld (iy+008h),h		;35a1
	ret			;35a4
forma_rayo2:		; Forma 0x651E
	ld bc,0000fh		;35a5   ; 16 patrones
	ld hl,06523h		;35a8
	ld de,06524h		;35ab
	ld (hl),a			;35ae   ; todos A
	ldir		;35af
	ld hl,0651eh		;35b1   ; la forma
	ld a,001h		;35b4
	ld (hl),a			;35b6   ; 1 x 1
	inc hl			;35b7
	ld (hl),a			;35b8
	inc hl			;35b9
	xor a			;35ba
	ld (hl),a			;35bb
	inc hl			;35bc
	ld (hl),a			;35bd
	inc hl			;35be
	ld a,070h		;35bf   ; 0x70
	ld (hl),a			;35c1
	ld hl,0651eh		;35c2   ; al rayo
	ld (iy+007h),l		;35c5
	ld (iy+008h),h		;35c8
	ret			;35cb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x35cc..0x36aa  (222 bytes)

; ----------------------------------------------------------------------
; El crecer del rayo (lo llama su guion por JUMP)
; ----------------------------------------------------------------------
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


nace_en:		; Copia la plantilla HL (17 bytes) al objeto IX en la posicion DE (y la de antes) y su forma
	push de			;36aa
	push ix		;36ab   ; el objeto
	pop de			;36ad
	ld bc,00011h		;36ae   ; 17 bytes
	ldir		;36b1
	pop de			;36b3
	ld (ix+003h),e		;36b4   ; Y
	ld (ix+004h),d		;36b7   ; X
	ld (ix+005h),e		;36ba   ; la de antes
	ld (ix+006h),d		;36bd
	call da_sprites		;36c0   ; su forma
	ret			;36c3
nace_en2:		; Copia la plantilla al objeto DE en BC, +1D = 0x40, la espera 0x64E6 en +9 y el guion de la direccion 0x64E5 (tablas 0x5F36 o 0x5BDA)
	push bc			;36c4
	push de			;36c5
	pop ix		;36c6   ; IX = el objeto
	ld bc,00011h		;36c8   ; 17 bytes
	ldir		;36cb
	pop bc			;36cd
	ld (ix+004h),b		;36ce   ; Y
	ld (ix+003h),c		;36d1   ; X
	ld (ix+006h),b		;36d4   ; las de antes
	ld (ix+005h),c		;36d7
	ld (ix+01ah),000h		;36da   ; +1A = 0
	ld (ix+01dh),040h		;36de   ; +1D = 0x40
	ld a,(ix+000h)		;36e2   ; tipo 2: su forma
	and 002h		;36e5
	call nz,da_sprites		;36e7
	ld a,(064e6h)		;36ea   ; la espera
	cp 0ffh		;36ed
	jr z,tabla_5bda		;36ef   ; ninguna
	ld (ix+009h),a		;36f1   ; en +9
	ld a,(ix+000h)		;36f4   ; el tipo
	and 002h		;36f7
	jr nz,tabla_5bda		;36f9
	ld hl,05f36h		;36fb   ; tabla para los que no son de tipo 2
	jr guion_por_direccion		;36fe
tabla_5bda:		; La otra tabla
	ld hl,05bdah		;3700   ; tabla de los de sprites
guion_por_direccion:
	ld a,(064e5h)		;3703   ; la direccion
	cp 0ffh		;3706
	ret z			;3708   ; ninguna
	ld (ix+023h),a		;3709   ; en +23
	add a,a			;370c   ; x2
	ld e,a			;370d
	ld d,000h		;370e
	add hl,de			;3710
	ld e,(hl)			;3711   ; el guion
	inc hl			;3712
	ld d,(hl)			;3713
	ld (ix+001h),e		;3714   ; al objeto
	ld (ix+002h),d		;3717
	ret			;371a
bala_nace:		; La bala A (0..3) libre: copia la plantilla HL y la pone en la casilla BC (+0x20 x 8 pixeles... BC + 0x2020); IY = la bala; acarreo si esta ocupada
	ex de,hl			;371b   ; la plantilla
	call bala_de		;371c   ; la bala A
	ret c			;371f   ; ocupada
	ex de,hl			;3720
	push ix		;3721   ; IX = la bala
	push de			;3723
	pop ix		;3724
	push bc			;3726
	ld bc,00011h		;3727   ; 17 bytes
	ldir		;372a
	pop bc			;372c
	ld hl,02020h		;372d   ; + 0x2020
	add hl,bc			;3730
	ld (ix+004h),h		;3731   ; Y
	ld (ix+003h),l		;3734   ; X
	ld (ix+015h),000h		;3737   ; cuentas a 0
	ld (ix+010h),000h		;373b
	ld (ix+017h),000h		;373f
	ld (ix+016h),000h		;3743
	push ix		;3747   ; IY = la bala
	pop iy		;3749
	pop ix		;374b
	or a			;374d
	ret			;374e
bala_de:		; HL = la bala A (0x69A4 + A x 40); acarreo si esta ocupada o no existe
	or a			;374f   ; la 0
	jr z,bala0		;3750
	cp 001h		;3752   ; la 1
	jr z,bala1		;3754
	cp 002h		;3756   ; la 2
	jr z,bala2		;3758
	cp 003h		;375a   ; la 3
	jr z,bala3		;375c
	scf			;375e   ; no existe
	ret			;375f
bala0:
	ld hl,069a4h		;3760   ; la 0
	jr bala_libre		;3763
bala1:
	ld hl,069cch		;3765   ; la 1
	jr bala_libre		;3768
bala2:
	ld hl,069f4h		;376a   ; la 2
	jr bala_libre		;376d
bala3:
	ld hl,06a1ch		;376f   ; la 3
bala_libre:
	ld a,(hl)			;3772   ; libre
	or a			;3773
	ret z			;3774
	scf			;3775   ; ocupada
	ret			;3776
companero_de:		; HL = el companero A (0x6A44 + A x 40); acarreo si esta ocupado
	or a			;3777   ; el 0
	jr z,comp0		;3778
	cp 001h		;377a   ; el 1
	jr z,comp1		;377c
	cp 002h		;377e   ; el 2
	jr z,comp2		;3780
	scf			;3782
	ret			;3783
comp0:
	ld hl,06a44h		;3784   ; el 0
	jr comp_libre		;3787
comp1:
	ld hl,06a6ch		;3789   ; el 1
	jr comp_libre		;378c
comp2:
	ld hl,06a94h		;378e   ; el 2
comp_libre:
	ld a,(hl)			;3791   ; libre
	or a			;3792
	ret z			;3793
	scf			;3794   ; ocupado
	ret			;3795
hueco_enemigo:		; HL = un objeto libre de los 10 de 0x6544; acarreo si no hay
	ld hl,06544h		;3796   ; la tabla
	ld de,00028h		;3799
	ld b,00ah		;379c   ; 10
hueco_enemigo_bucle:
	ld a,(hl)			;379e   ; libre
	or a			;379f
	ret z			;37a0
	add hl,de			;37a1   ; el siguiente
	djnz hueco_enemigo_bucle		;37a2
	scf			;37a4
	ret			;37a5
companero1:		; Si se pidio (0x64E1 = 0): el companero 1 nace en la nave con el guion 0x5D8D
	ld a,(064e1h)		;37a6   ; ya esta
	or a			;37a9
	ret nz			;37aa
	xor a			;37ab   ; el 0
	call companero_de		;37ac
	ret c			;37af   ; ocupado
	push hl			;37b0
	pop ix		;37b1
	ld hl,05d8dh		;37b3   ; su guion
	ld (05a3eh),hl		;37b6   ; en la plantilla 0x5A3D
	ld hl,05a3dh		;37b9   ; la plantilla
	ld de,(0697fh)		;37bc   ; en la nave
	call nace_en		;37c0   ; nace
	set 2,(ix+016h)		;37c3   ; +16 bit 2
	ld (ix+01dh),004h		;37c7   ; +1D = 4
	ld (ix+01ah),000h		;37cb   ; +1A = 0
	ld hl,064e3h		;37cf   ; uno mas
	inc (hl)			;37d2
	xor a			;37d3   ; hecho
	ld (064e1h),a		;37d4
	ld (064dfh),a		;37d7
	ret			;37da
companero2:		; El companero 2 con el guion 0x5D5A y la forma 0x5BA3
	ld a,(064e2h)		;37db   ; ya esta
	or a			;37de
	ret nz			;37df
	ld a,001h		;37e0   ; el 1
	call companero_de		;37e2
	ret c			;37e5   ; ocupado
	push hl			;37e6
	pop ix		;37e7
	ld hl,05d5ah		;37e9   ; su guion
	ld (05a3eh),hl		;37ec   ; en la plantilla
	ld hl,05a3dh		;37ef
	ld de,(0697fh)		;37f2   ; en la nave
	call nace_en		;37f6   ; nace
	ld hl,05ba3h		;37f9   ; su forma
	ld (ix+007h),l		;37fc
	ld (ix+008h),h		;37ff
	set 2,(ix+016h)		;3802   ; +16 bit 2
	ld (ix+01dh),004h		;3806   ; +1D = 4
	ld (ix+01ah),000h		;380a   ; +1A = 0
	ld hl,064e3h		;380e   ; uno mas
	inc (hl)			;3811
	xor a			;3812   ; hecho
	ld (064e2h),a		;3813
	ld (064e0h),a		;3816
	ret			;3819

; ----------------------------------------------------------------------
; DATOS sin identificar  0x381a..0x3828  (14 bytes)

; ----------------------------------------------------------------------
; Sin uso: los companeros a cero
; ----------------------------------------------------------------------
DATA_381A:
	defb 0afh,021h,044h,06ah,011h,028h,000h,006h,002h,077h,019h,010h,0fch,0c9h	; 381a  .!Dj.(...w....

; ======================================================================
; CODIGO 0x3828..0x3884  (92 bytes)
; ======================================================================


balas_cero:		; Las 4 balas a cero
	ld bc,00004h		;3828   ; 4 x 40
	ld de,00028h		;382b
	call multiplica16		;382e
	dec hl			;3831
	dec hl			;3832
	ld b,h			;3833
	ld c,l			;3834
	ld hl,069a4h		;3835   ; a cero
	ld de,069a5h		;3838
	ld (hl),000h		;383b
	ldir		;383d
	xor a			;383f   ; sin rayo
	ld (064d5h),a		;3840
	ld (064e3h),a		;3843   ; sin companeros
	ret			;3846
companeros_cero:		; Los companeros a cero y sin pedir
	ld bc,00002h		;3847   ; 2 x 40
	ld de,00028h		;384a
	call multiplica16		;384d
	dec hl			;3850
	dec hl			;3851
	ld b,h			;3852
	ld c,l			;3853
	ld hl,06a44h		;3854   ; a cero
	ld de,06a45h		;3857
	ld (hl),000h		;385a
	ldir		;385c
	xor a			;385e   ; sin pedir
	ld (064dfh),a		;385f
	ld (064e0h),a		;3862
	ld (064e1h),a		;3865
	ld (064e2h),a		;3868
	ret			;386b
enemigos_cero:		; Los 10 objetos de 0x6544 a cero
	ld bc,0000ah		;386c   ; 10 x 40
	ld de,00028h		;386f
	call multiplica16		;3872
	dec hl			;3875
	dec hl			;3876
	ld b,h			;3877
	ld c,l			;3878
	ld hl,06544h		;3879   ; a cero
	ld de,06545h		;387c
	ld (hl),000h		;387f
	ldir		;3881
	ret			;3883

; ----------------------------------------------------------------------
; DATOS tabla_ordenes: Las 89 rutinas del lenguaje de guiones, por codigo
;   (0x00 CC ... 0x58 CNG_CHR2)
;   0x3884..0x3936  (178 bytes)

; ----------------------------------------------------------------------
; La tabla de ordenes del guion: una palabra por codigo (0x00..0x5F)
; ----------------------------------------------------------------------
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


guiones:		; Corre el guion de A objetos desde IX, de DE en DE bytes: cada objeto vivo lee su orden (+1/+2) y salta a ella
	ld (0c063h),a		;3936   ; cuantos
	ld (0c067h),de		;3939   ; de cuanto en cuanto
guiones_bucle:
	ld a,(ix+000h)		;393d   ; vivo
	or a			;3940   ; libre: el siguiente
	jr z,guion_siguiente		;3941
	ld a,(ix+015h)		;3943   ; repeticion en marcha
	or a			;3946
	call nz,orden_rep		;3947   ; una vuelta de la repeticion
	exx			;394a
	ld l,(ix+001h)		;394b   ; el puntero del guion
	ld h,(ix+002h)		;394e
	ld a,(hl)			;3951   ; la orden
	exx			;3952
ejecuta_orden:		; Salta a la orden A (tabla 0x3884)
	ld de,03884h		;3953   ; la tabla de ordenes
	call salta_tabla		;3956
guion_siguiente:
	ld de,(0c067h)		;3959   ; el siguiente objeto
	add ix,de		;395d
	ld hl,0c063h		;395f   ; cuantos quedan
	dec (hl)			;3962
	jr nz,guiones_bucle		;3963
	ret			;3965
sigue_guion:		; Guarda el puntero HL' y hace la orden siguiente en el mismo cuadro
	ld a,(hl)			;3966   ; la orden
	ld (ix+001h),l		;3967   ; el puntero
	ld (ix+002h),h		;396a
	exx			;396d   ; vuelve a los registros normales
	pop hl			;396e   ; saca la vuelta
	jp ejecuta_orden		;396f
objeto_ligado:		; DE = el objeto ligado A (tabla 0x6A94)
	add a,a			;3972   ; x2
	ld e,a			;3973
	ld d,000h		;3974
	ld hl,06a94h		;3976   ; la tabla de ligados
	add hl,de			;3979
	ld e,(hl)			;397a   ; el objeto
	inc hl			;397b
	ld d,(hl)			;397c
	ret			;397d
orden_goto:		; Orden del guion: GOTO (codigo 0x09; nombres de EM.EXT)
	exx			;397e
	inc hl			;397f   ; la direccion
	ld e,(hl)			;3980
	inc hl			;3981
	ld d,(hl)			;3982
	ex de,hl			;3983   ; salta
	jp sigue_guion		;3984
orden_gosub:		; Orden del guion: GOSUB (codigo 0x0A; nombres de EM.EXT)
	exx			;3987
	inc hl			;3988   ; la direccion
	ld e,(hl)			;3989
	inc hl			;398a
	ld d,(hl)			;398b
	inc hl			;398c   ; detras: la vuelta
	ld (ix+001h),e		;398d   ; el puntero nuevo
	ld (ix+002h),d		;3990
	ld a,(de)			;3993   ; la orden
	ld (ix+011h),l		;3994   ; la vuelta en +11/+12
	ld (ix+012h),h		;3997
	ex de,hl			;399a   ; sigue alli
	exx			;399b
	pop hl			;399c
	jp ejecuta_orden		;399d
orden_clr:		; Orden del guion: CLR (codigo 0x0B; nombres de EM.EXT)
	ld (ix+000h),000h		;39a0   ; el objeto se acaba
	ret			;39a4
orden_return:		; Orden del guion: RETURN (codigo 0x0C; nombres de EM.EXT)
	exx			;39a5
	ld l,(ix+011h)		;39a6   ; la vuelta
	ld h,(ix+012h)		;39a9
	jp sigue_guion		;39ac   ; sigue alli
orden_non:		; Orden del guion: NON (codigo 0x28; nombres de EM.EXT)
	exx			;39af
	inc hl			;39b0   ; la orden siguiente
	ld (ix+001h),l		;39b1   ; queda para el cuadro siguiente
	ld (ix+002h),h		;39b4
	exx			;39b7
	ret			;39b8
orden_ifixi:		; Orden del guion: IFIXI (codigo 0x53; nombres de EM.EXT)
	exx			;39b9
	inc hl			;39ba   ; el objeto (0xFF = este)
	ld d,(hl)			;39bb
	inc hl			;39bc
	ld c,(hl)			;39bd   ; el campo
	inc hl			;39be
	ld a,(hl)			;39bf   ; el valor
	inc hl			;39c0
	push ix		;39c1
	bit 7,c		;39c3   ; bit 7: mayor o igual
	jr nz,ifixi_mayor		;39c5
	inc d			;39c7   ; otro objeto
	call nz,ix_ligado		;39c8
	ld b,000h		;39cb
	add ix,bc		;39cd   ; el campo
	ld b,(ix+000h)		;39cf
	pop ix		;39d2
	cp b			;39d4   ; igual
	jp z,salta_si		;39d5   ; si: salta
	jp sigue_no		;39d8   ; no: sigue
ifixi_mayor:		; Si el valor >= el campo
	res 7,c		;39db   ; el campo
	inc d			;39dd   ; otro objeto
	call nz,ix_ligado		;39de
	ld b,000h		;39e1
	add ix,bc		;39e3
	ld b,(ix+000h)		;39e5
	pop ix		;39e8
	cp b			;39ea   ; mayor o igual
	jp nc,salta_si		;39eb   ; si: salta
	jp sigue_no		;39ee
orden_add_ixb:		; Orden del guion: ADD_IXB (codigo 0x54; nombres de EM.EXT)
	exx			;39f1
	inc hl			;39f2
	ld d,(hl)			;39f3   ; el objeto
	inc hl			;39f4
	ld c,(hl)			;39f5   ; el campo
	inc hl			;39f6
	ld a,(hl)			;39f7   ; el valor
	inc hl			;39f8
	push ix		;39f9
	inc d			;39fb   ; otro objeto
	call nz,ix_ligado		;39fc
	ld b,000h		;39ff
	add ix,bc		;3a01
	add a,(ix+000h)		;3a03   ; + valor
	ld (ix+000h),a		;3a06   ; guardado
	pop ix		;3a09
	jp sigue_guion		;3a0b
orden_sub_ixb:		; Orden del guion: SUB_IXB (codigo 0x55; nombres de EM.EXT)
	exx			;3a0e
	inc hl			;3a0f
	ld d,(hl)			;3a10   ; el objeto
	inc hl			;3a11
	ld c,(hl)			;3a12   ; el campo
	inc hl			;3a13
	ld a,(hl)			;3a14   ; el valor
	inc hl			;3a15
	push ix		;3a16
	inc d			;3a18   ; otro objeto
	call nz,ix_ligado		;3a19
	ld b,000h		;3a1c
	add ix,bc		;3a1e
	ld b,a			;3a20
	ld a,(ix+000h)		;3a21   ; campo - valor
	sub b			;3a24
	ld (ix+000h),a		;3a25   ; guardado
	pop ix		;3a28
	jp sigue_guion		;3a2a
orden_ld_ixb:		; Orden del guion: LD_IXB (codigo 0x26; nombres de EM.EXT)
	exx			;3a2d
	inc hl			;3a2e
	ld d,(hl)			;3a2f   ; el objeto
	inc hl			;3a30
	ld c,(hl)			;3a31   ; el campo
	inc hl			;3a32
	ld a,(hl)			;3a33   ; el valor
	inc hl			;3a34
	push ix		;3a35
	inc d			;3a37   ; otro objeto
	call nz,ix_ligado		;3a38
	ld b,000h		;3a3b
	add ix,bc		;3a3d
	ld (ix+000h),a		;3a3f   ; guardado
	pop ix		;3a42
	jp sigue_guion		;3a44
ix_ligado:		; IX = el objeto ligado D - 1
	ex af,af'			;3a47
	push hl			;3a48
	ld a,d			;3a49   ; el numero
	dec a			;3a4a
	call objeto_ligado		;3a4b   ; de la tabla
	push de			;3a4e
	pop ix		;3a4f
	pop hl			;3a51
	ex af,af'			;3a52
	ret			;3a53
orden_ld_ixw:		; Orden del guion: LD_IXW (codigo 0x27; nombres de EM.EXT)
	exx			;3a54
	inc hl			;3a55
	ld a,(hl)			;3a56   ; el objeto
	inc hl			;3a57
	ld e,(hl)			;3a58   ; el campo
	inc hl			;3a59
	ld c,(hl)			;3a5a   ; la palabra
	inc hl			;3a5b
	ld b,(hl)			;3a5c
	inc hl			;3a5d
	push ix		;3a5e
	inc a			;3a60   ; 0xFF: este
	jr nz,ld_ixw_otro		;3a61
ld_ixw_pon:
	ld d,000h		;3a63
	add ix,de		;3a65   ; el campo
	ld (ix+000h),c		;3a67   ; la palabra
	ld (ix+001h),b		;3a6a
	pop ix		;3a6d
	jp sigue_guion		;3a6f   ; sigue
ld_ixw_otro:		; Otro objeto
	exx			;3a72
	dec a			;3a73
	call objeto_ligado		;3a74   ; de la tabla
	push de			;3a77
	pop ix		;3a78
	exx			;3a7a
	jr ld_ixw_pon		;3a7b
orden_set_ixb:		; Orden del guion: SET_IXB (codigo 0x46; nombres de EM.EXT)
	ld hl,03b16h		;3a7d   ; tabla de SET
	ld (03a8dh),hl		;3a80
	jr $+12		;3a83
orden_res_ixb:		; Orden del guion: RES_IXB (codigo 0x47; nombres de EM.EXT)
	ld hl,03b3eh		;3a85   ; tabla de RES
	ld (03a8dh),hl		;3a88
	jr $+4		;3a8b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3a8d..0x3a8f  (2 bytes)
DATA_3A8D:
	defb 000h,000h	; 3a8d

; ======================================================================
; CODIGO 0x3a8f..0x3b16  (135 bytes)
; ======================================================================


bit_ixb:		; SET/RES del bit A del campo E del objeto D
	exx			;3a8f
	inc hl			;3a90
	ld d,(hl)			;3a91   ; el objeto
	inc hl			;3a92
	ld e,(hl)			;3a93   ; el campo
	inc hl			;3a94
	ld a,(hl)			;3a95   ; el bit
	inc hl			;3a96
	push hl			;3a97
	inc d			;3a98   ; 0xFF: este
	jr nz,bit_ixb_otro		;3a99
	push ix		;3a9b
	pop hl			;3a9d
bit_ixb_pon:
	ld d,000h		;3a9e
	add hl,de			;3aa0
	ld b,(hl)			;3aa1   ; el byte
	push hl			;3aa2
	ld de,(03a8dh)		;3aa3   ; SET o RES
	call salta_tabla		;3aa7   ; el bit A
	pop hl			;3aaa
	ld (hl),b			;3aab   ; guardado
	pop hl			;3aac
	jp sigue_guion		;3aad
bit_ixb_otro:		; Otro objeto (tabla 0x6A94)
	dec d			;3ab0   ; el numero
	ld l,d			;3ab1
	ld h,000h		;3ab2
	add hl,hl			;3ab4   ; x2
	ld bc,06a94h		;3ab5   ; la tabla de ligados
	add hl,bc			;3ab8
	ld c,(hl)			;3ab9   ; el objeto
	inc hl			;3aba
	ld b,(hl)			;3abb
	ld h,b			;3abc
	ld l,c			;3abd
	jr bit_ixb_pon		;3abe   ; pone el bit
orden_jump:		; Orden del guion: JUMP (codigo 0x25; nombres de EM.EXT)
	ld hl,jump_vuelta		;3ac0   ; vuelve aqui
	push hl			;3ac3
	exx			;3ac4
	inc hl			;3ac5
	ld e,(hl)			;3ac6   ; la rutina Z80
	inc hl			;3ac7
	ld d,(hl)			;3ac8
	inc hl			;3ac9
	ld (ix+001h),l		;3aca   ; el guion sigue detras
	ld (ix+002h),h		;3acd
	push de			;3ad0
	exx			;3ad1
	pop hl			;3ad2
	jp (hl)			;3ad3   ; a la rutina
jump_vuelta:		; Vuelta de la rutina: la orden siguiente en el mismo cuadro
	exx			;3ad4
	ld l,(ix+001h)		;3ad5   ; el puntero
	ld h,(ix+002h)		;3ad8
	ld a,(hl)			;3adb   ; la orden
	exx			;3adc
	pop hl			;3add
	jp ejecuta_orden		;3ade   ; sigue
orden_incw_decw:		; Ordenes del guion: INCW, DECW (codigos 0x2A, 0x2B; nombres de EM.EXT)
	exx			;3ae1
	inc hl			;3ae2
	ld e,(hl)			;3ae3   ; la direccion
	inc hl			;3ae4
	ld d,(hl)			;3ae5
	inc hl			;3ae6
	ex de,hl			;3ae7
	dec (hl)			;3ae8   ; - 1
	ex de,hl			;3ae9
	jp sigue_guion		;3aea
orden_addww_addwi_subww_etc:		; Ordenes del guion: ADDWW, ADDWI, SUBWW, SUBWI, SETW (codigos 0x2C, 0x2D, 0x2E, 0x2F, 0x30; nombres de EM.EXT)
	ld hl,03b16h		;3aed   ; tabla de SET
	ld (03a8dh),hl		;3af0
	jr bit_w		;3af3
orden_resw:		; Orden del guion: RESW (codigo 0x31; nombres de EM.EXT)
	ld hl,03b3eh		;3af5   ; tabla de RES
	ld (03a8dh),hl		;3af8
	jr bit_w		;3afb
bit_w:		; SET/RES del bit A de la direccion
	exx			;3afd
	inc hl			;3afe
	ld a,(hl)			;3aff   ; el bit
	inc hl			;3b00
	ld e,(hl)			;3b01   ; la direccion
	inc hl			;3b02
	ld d,(hl)			;3b03
	inc hl			;3b04
	push hl			;3b05
	ex de,hl			;3b06
	ld b,(hl)			;3b07   ; el byte
	push hl			;3b08
	ld de,(03a8dh)		;3b09   ; SET o RES
	call salta_tabla		;3b0d
	pop hl			;3b10
	ld (hl),b			;3b11   ; guardado
	pop hl			;3b12
	jp sigue_guion		;3b13

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3b16..0x3b2f  (25 bytes)

; ----------------------------------------------------------------------
; Tablas SET 0..7 y RES 0..7 (8 rutinas de 2 bytes cada una)
; ----------------------------------------------------------------------
DATA_3B16:
	defb 026h,03bh,029h,03bh,02ch,03bh,02fh,03bh,032h,03bh,035h,03bh,038h,03bh,03bh,03bh	; 3b16  &.).,./.2.5.8...
	defb 0cbh,0c0h,0c9h,0cbh,0c8h,0c9h,0cbh,0d0h,0c9h	; 3b26  .........

; ======================================================================
; CODIGO 0x3b2f..0x3b32  (3 bytes)
; ======================================================================


	set 3,b		;3b2f   ; SET 3
	ret			;3b31

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3b32..0x3b38  (6 bytes)
DATA_3B32:
	defb 0cbh,0e0h,0c9h,0cbh,0e8h,0c9h	; 3b32

; ======================================================================
; CODIGO 0x3b38..0x3b3e  (6 bytes)
; ======================================================================


	set 6,b		;3b38   ; SET 6
	ret			;3b3a
	set 7,b		;3b3b   ; SET 7
	ret			;3b3d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3b3e..0x3b5a  (28 bytes)
DATA_3B3E:
	defb 04eh,03bh,051h,03bh,054h,03bh,057h,03bh,05ah,03bh,05dh,03bh,060h,03bh,063h,03bh	; 3b3e  N.Q.T.W.Z.].`.c.
	defb 0cbh,080h,0c9h,0cbh,088h,0c9h,0cbh,090h,0c9h,0cbh,098h,0c9h	; 3b4e  ............

; ======================================================================
; CODIGO 0x3b5a..0x3c1b  (193 bytes)
; ======================================================================


	res 4,b		;3b5a   ; RES 4
	ret			;3b5c
	res 5,b		;3b5d   ; RES 5
	ret			;3b5f
	res 6,b		;3b60   ; RES 6
	ret			;3b62
	res 7,b		;3b63   ; RES 7
	ret			;3b65
orden_if_hrds:		; Orden del guion: IF_HRDS (codigo 0x52; nombres de EM.EXT)
	exx			;3b66
	inc hl			;3b67
	ld a,(hl)			;3b68   ; el objeto (0xFF = este)
	inc hl			;3b69
	ld c,(hl)			;3b6a   ; desplazamiento Y X
	inc hl			;3b6b
	ld b,(hl)			;3b6c
	inc hl			;3b6d
	ex af,af'			;3b6e
	ld a,(hl)			;3b6f   ; la distancia
	ex af,af'			;3b70
	inc hl			;3b71
	ld e,(hl)			;3b72   ; a donde saltar
	inc hl			;3b73
	ld d,(hl)			;3b74
	inc hl			;3b75
	exx			;3b76
	cp 0ffh		;3b77   ; este
	jr nz,hrds_otro		;3b79
	ld a,(ix+000h)		;3b7b   ; su tipo
	ld b,(ix+004h)		;3b7e   ; su posicion
	ld c,(ix+003h)		;3b81
	jr hrds_mide		;3b84
hrds_otro:		; Otro objeto: su tipo y posicion
	call objeto_ligado		;3b86   ; el ligado
	ld a,(hl)			;3b89
	ld hl,00003h		;3b8a
	add hl,de			;3b8d
	ld c,(hl)			;3b8e   ; su posicion
	inc hl			;3b8f
	ld b,(hl)			;3b90
hrds_mide:		; Distancia (en casillas, X + Y) entre la nave y el objeto mas su desplazamiento; si es menor que la pedida, salta
	ld hl,(0697fh)		;3b91   ; la nave
	srl h		;3b94   ; en casillas
	srl h		;3b96
	srl h		;3b98
	srl l		;3b9a
	srl l		;3b9c
	srl l		;3b9e
	and 003h		;3ba0   ; el tipo
	cp 001h		;3ba2   ; tipo 1: en casillas ya
	jr z,hrds_tipo1		;3ba4
	srl b		;3ba6   ; en casillas
	srl b		;3ba8
	srl b		;3baa
	srl c		;3bac
	srl c		;3bae
	srl c		;3bb0
	jr hrds_y		;3bb2
hrds_tipo1:		; Tipo 1: menos 0x20 (fuera por arriba o la izquierda: no)
	ld a,b			;3bb4
	sub 020h		;3bb5   ; Y - 0x20
	jr c,hrds_fuera		;3bb7
	ld b,a			;3bb9
	ld a,c			;3bba
	sub 020h		;3bbb   ; X - 0x20
	jr c,hrds_fuera		;3bbd
	ld c,a			;3bbf
hrds_y:
	ld a,b			;3bc0
	exx			;3bc1
	add a,b			;3bc2   ; + desplazamiento
	exx			;3bc3
	sub h			;3bc4   ; - la nave
	jr nc,hrds_x		;3bc5
	neg		;3bc7   ; absoluto
hrds_x:
	ld d,a			;3bc9
	ld a,c			;3bca
	exx			;3bcb
	add a,c			;3bcc   ; + desplazamiento
	exx			;3bcd
	sub l			;3bce   ; - la nave
	jr nc,hrds_suma		;3bcf
	neg		;3bd1   ; absoluto
hrds_suma:
	add a,d			;3bd3   ; X + Y
	exx			;3bd4
	ex af,af'			;3bd5
	ld b,a			;3bd6   ; la pedida
	ex af,af'			;3bd7
	cp b			;3bd8   ; menor
	jr c,hrds_salta		;3bd9
	jp sigue_guion		;3bdb   ; no: sigue
hrds_salta:		; Si: salta
	ex de,hl			;3bde   ; a donde
	jp sigue_guion		;3bdf   ; salta
hrds_fuera:		; Fuera: sigue
	exx			;3be2
	jp sigue_guion		;3be3   ; sigue
orden_if_bufnc:		; Orden del guion: IF_BUFNC (codigo 0x50; nombres de EM.EXT)
	exx			;3be6
	inc hl			;3be7
	ld a,(hl)			;3be8   ; el objeto
	inc hl			;3be9
	ld e,(hl)			;3bea   ; a donde
	inc hl			;3beb
	ld d,(hl)			;3bec
	inc hl			;3bed
	exx			;3bee
	call objeto_ligado		;3bef   ; el ligado
	ld a,(de)			;3bf2   ; vivo
	or a			;3bf3
	jr nz,bufnc_salta		;3bf4   ; si: salta
	exx			;3bf6   ; no: sigue
	jp sigue_guion		;3bf7
bufnc_salta:
	exx			;3bfa
	ex de,hl			;3bfb   ; a donde
	jp sigue_guion		;3bfc   ; salta
orden_ifwi:		; Orden del guion: IFWI (codigo 0x32; nombres de EM.EXT)
	exx			;3bff
	inc hl			;3c00
	ld e,(hl)			;3c01   ; la direccion
	inc hl			;3c02
	ld d,(hl)			;3c03
	ld a,(de)			;3c04   ; el byte
	inc hl			;3c05
	ld b,(hl)			;3c06   ; el valor
	inc hl			;3c07
	cp b			;3c08   ; igual
	jp z,salta_si		;3c09   ; si: salta
	jp sigue_no		;3c0c   ; no: sigue
salta_si:		; El IF se cumple: salta a la palabra
	ld e,(hl)			;3c0f   ; la direccion
	inc hl			;3c10
	ld d,(hl)			;3c11
	ex de,hl			;3c12   ; alli
	jp sigue_guion		;3c13
sigue_no:		; No se cumple: salta la palabra
	inc hl			;3c16
	inc hl			;3c17
	jp sigue_guion		;3c18   ; la orden siguiente

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3c1b..0x3c1f  (4 bytes)

; ----------------------------------------------------------------------
; Lo que guarda LDWC
; ----------------------------------------------------------------------
DATA_3C1B:
	defb 000h,000h,000h,000h	; 3c1b

; ======================================================================
; CODIGO 0x3c1f..0x3c62  (67 bytes)
; ======================================================================


orden_ifci_ifcw_ifww_etc:		; Ordenes del guion: IFCI, IFCW, IFWW, IFCC, ON_JMPW (codigos 0x33, 0x34, 0x35, 0x36, 0x37; nombres de EM.EXT)
	exx			;3c1f
	inc hl			;3c20
	ld e,(hl)			;3c21   ; la direccion del indice
	inc hl			;3c22
	ld d,(hl)			;3c23
	ld a,(de)			;3c24   ; el indice
	inc hl			;3c25
	ld e,(hl)			;3c26   ; la tabla
	inc hl			;3c27
	ld d,(hl)			;3c28
	ld l,a			;3c29
	ld h,000h		;3c2a
	add hl,hl			;3c2c   ; x2
	add hl,de			;3c2d
	ld e,(hl)			;3c2e   ; la entrada
	inc hl			;3c2f
	ld d,(hl)			;3c30
	ex de,hl			;3c31   ; alli
	jp sigue_guion		;3c32
orden_on_jmpc:		; Orden del guion: ON_JMPC (codigo 0x38; nombres de EM.EXT)
	jp orden_fetch		;3c35   ; lo mismo que FETCH
orden_on_calw:		; Orden del guion: ON_CALW (codigo 0x39; nombres de EM.EXT)
	exx			;3c38
	inc hl			;3c39
	ld e,(hl)			;3c3a   ; el indice
	inc hl			;3c3b
	ld d,(hl)			;3c3c
	ld a,(de)			;3c3d
	inc hl			;3c3e
	ld e,(hl)			;3c3f   ; la tabla
	inc hl			;3c40
	ld d,(hl)			;3c41
	inc hl			;3c42
	ld (ix+011h),l		;3c43   ; la vuelta
	ld (ix+012h),h		;3c46
	ld l,a			;3c49   ; x2
	ld h,000h		;3c4a
	add hl,hl			;3c4c
	add hl,de			;3c4d
	ld e,(hl)			;3c4e   ; la entrada
	inc hl			;3c4f
	ld d,(hl)			;3c50
	ex de,hl			;3c51   ; alli
	jp sigue_guion		;3c52
orden_on_calc:		; Orden del guion: ON_CALC (codigo 0x3A; nombres de EM.EXT)
	ld hl,03c62h		;3c55   ; vuelve a 0x3C62
	push hl			;3c58
	exx			;3c59
	inc hl			;3c5a
	ld e,(hl)			;3c5b   ; la rutina Z80
	inc hl			;3c5c
	ld d,(hl)			;3c5d
	push de			;3c5e
	exx			;3c5f
	pop hl			;3c60
	jp (hl)			;3c61   ; a ella

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3c62..0x3c7a  (24 bytes)

; ----------------------------------------------------------------------
; Vuelta de ON_CALC: segun A, la entrada de la tabla, guardando la vuelta
; ----------------------------------------------------------------------
DATA_3C62:
	defb 0d9h,023h,05eh,023h,056h,023h,0ddh,075h,011h,0ddh,074h,012h,06fh,026h,000h,029h	; 3c62  .#^#V#.u..t.o&.)
	defb 019h,05eh,023h,056h,0ebh,0c3h,066h,039h	; 3c72  .^#V..f9

; ======================================================================
; CODIGO 0x3c7a..0x3c90  (22 bytes)
; ======================================================================


orden_ldwc:		; Orden del guion: LDWC (codigo 0x3B; nombres de EM.EXT)
	ld hl,03c90h		;3c7a   ; vuelve a 0x3C90
	push hl			;3c7d
	exx			;3c7e
	inc hl			;3c7f
	ld e,(hl)			;3c80   ; donde guardar
	inc hl			;3c81
	ld d,(hl)			;3c82
	ld (03c1dh),de		;3c83
	inc hl			;3c87
	ld e,(hl)			;3c88   ; la rutina Z80
	inc hl			;3c89
	ld d,(hl)			;3c8a
	inc hl			;3c8b
	push de			;3c8c
	exx			;3c8d
	pop hl			;3c8e
	jp (hl)			;3c8f   ; a ella

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3c90..0x3c99  (9 bytes)

; ----------------------------------------------------------------------
; Vuelta de LDWC: guarda A
; ----------------------------------------------------------------------
DATA_3C90:
	defb 0d9h,0edh,05bh,01dh,03ch,012h,0c3h,066h,039h	; 3c90  ..[.<..f9

; ======================================================================
; CODIGO 0x3c99..0x3e4e  (437 bytes)
; ======================================================================


orden_ldww:		; Orden del guion: LDWW (codigo 0x3C; nombres de EM.EXT)
	exx			;3c99
	inc hl			;3c9a
	ld c,(hl)			;3c9b   ; el destino
	inc hl			;3c9c
	ld b,(hl)			;3c9d
	inc hl			;3c9e
	ld e,(hl)			;3c9f   ; el origen
	inc hl			;3ca0
	ld d,(hl)			;3ca1
	ld a,(de)			;3ca2
	ld (bc),a			;3ca3   ; copia
	inc hl			;3ca4
	jp sigue_guion		;3ca5
orden_ldwi:		; Orden del guion: LDWI (codigo 0x3D; nombres de EM.EXT)
	exx			;3ca8
	inc hl			;3ca9
	ld e,(hl)			;3caa   ; el destino
	inc hl			;3cab
	ld d,(hl)			;3cac
	inc hl			;3cad
	ld a,(hl)			;3cae   ; el valor
	ld (de),a			;3caf   ; guardado
	inc hl			;3cb0
	jp sigue_guion		;3cb1
orden_bg2spr:		; Orden del guion: BG2SPR (codigo 0x4A; nombres de EM.EXT)
	exx			;3cb4
	inc hl			;3cb5
	set 1,(ix+000h)		;3cb6   ; ahora es sprite
	res 0,(ix+000h)		;3cba   ; no fondo
	ld a,(ix+004h)		;3cbe   ; Y en casillas
	sub 020h		;3cc1   ; - 0x20
	add a,a			;3cc3   ; x8: pixeles
	add a,a			;3cc4
	add a,a			;3cc5
	ld (ix+004h),a		;3cc6   ; Y
	ld (ix+006h),a		;3cc9
	ld a,(ix+003h)		;3ccc   ; X
	sub 020h		;3ccf   ; - 0x20
	add a,a			;3cd1   ; x8
	add a,a			;3cd2
	add a,a			;3cd3
	ld (ix+003h),a		;3cd4   ; X
	ld (ix+005h),a		;3cd7
	jp sigue_guion		;3cda
orden_spr2bg:		; Orden del guion: SPR2BG (codigo 0x4B; nombres de EM.EXT)
	exx			;3cdd
	inc hl			;3cde
	res 1,(ix+000h)		;3cdf   ; ahora es fondo
	set 0,(ix+000h)		;3ce3   ; no sprite
	ld a,(ix+004h)		;3ce7   ; Y en pixeles
	srl a		;3cea   ; /8: casillas
	srl a		;3cec
	srl a		;3cee
	add a,020h		;3cf0   ; + 0x20
	ld (ix+004h),a		;3cf2   ; Y
	ld (ix+006h),a		;3cf5
	ld a,(ix+003h)		;3cf8   ; X
	srl a		;3cfb   ; /8
	srl a		;3cfd
	srl a		;3cff
	add a,020h		;3d01   ; + 0x20
	ld (ix+003h),a		;3d03   ; X
	ld (ix+005h),a		;3d06
	jp sigue_guion		;3d09
orden_dl_spr:		; Orden del guion: DL_SPR (codigo 0x49; nombres de EM.EXT)
	exx			;3d0c
	inc hl			;3d0d
	exx			;3d0e
	call sprites_fuera		;3d0f   ; borra el sprite
	exx			;3d12
	jp sigue_guion		;3d13
orden_st_spr:		; Orden del guion: ST_SPR (codigo 0x48; nombres de EM.EXT)
	ret			;3d16   ; sin hacer
orden_cgtrsf:		; Orden del guion: CGTRSF (codigo 0x0D; nombres de EM.EXT)
	exx			;3d17
	inc hl			;3d18
	ld a,(hl)			;3d19   ; el juego de enemigos
	ld (064e9h),a		;3d1a   ; a cargar
	inc hl			;3d1d
	ld a,001h		;3d1e   ; pedido
	ld (064e8h),a		;3d20
	ld (0c06bh),a		;3d23   ; la interrupcion solo musica
	jp sigue_guion		;3d26
orden_cgtrsfv:		; Orden del guion: CGTRSFV (codigo 0x57; nombres de EM.EXT)
	exx			;3d29
	inc hl			;3d2a
	ld a,(hl)			;3d2b   ; la forma
	or a			;3d2c
	jr z,L_3D31		;3d2d   ; 0: 1
	ld a,002h		;3d2f   ; otra: 3
L_3D31:
	inc a			;3d31
	ld (064eah),a		;3d32   ; pedido
	inc hl			;3d35
	ld a,(hl)			;3d36   ; la parte
	ld (064ebh),a		;3d37
	inc hl			;3d3a
	ld e,(hl)			;3d3b   ; de donde
	inc hl			;3d3c
	ld d,(hl)			;3d3d
	ld (064ech),de		;3d3e
	inc hl			;3d42
	ld a,001h		;3d43   ; la interrupcion solo musica
	ld (0c06bh),a		;3d45
	jp sigue_guion		;3d48
orden_put_cgen:		; Orden del guion: PUT_CGEN (codigo 0x1A; nombres de EM.EXT)
	exx			;3d4b
	inc hl			;3d4c
	push hl			;3d4d
	ld de,00006h		;3d4e   ; 6 bytes de parametros
	add hl,de			;3d51
	exx			;3d52
	pop hl			;3d53
	call animador		;3d54   ; el animador
	exx			;3d57
	jp sigue_guion		;3d58
orden_off_cgen:		; Orden del guion: OFF_CGEN (codigo 0x13; nombres de EM.EXT)
	exx			;3d5b
	inc hl			;3d5c
	ld a,(hl)			;3d5d   ; cual
	exx			;3d5e
	call para_animador		;3d5f   ; lo para
	exx			;3d62
	jp sigue_guion		;3d63
orden_cng_chr:		; Orden del guion: CNG_CHR (codigo 0x20; nombres de EM.EXT)
	exx			;3d66
	inc hl			;3d67
	ld e,(hl)			;3d68   ; el cuadro
	inc hl			;3d69
	ld d,(hl)			;3d6a
	inc hl			;3d6b
	ld (ix+007h),e		;3d6c   ; al objeto
	ld (ix+008h),d		;3d6f
	ld a,(ix+000h)		;3d72   ; de fondo
	and 002h		;3d75
	call nz,redibuja		;3d77   ; lo redibuja
	jp sigue_guion		;3d7a
redibuja:		; Redibuja el cuadro del objeto de fondo
	push hl			;3d7d
	call cambia_cuadro		;3d7e   ; redibuja
	pop hl			;3d81
	ret			;3d82
orden_cng_chr2:		; Orden del guion: CNG_CHR2 (codigo 0x58; nombres de EM.EXT)
	exx			;3d83
	inc hl			;3d84
	ld e,(hl)			;3d85   ; el cuadro
	inc hl			;3d86
	ld d,(hl)			;3d87
	inc hl			;3d88
	ld (ix+007h),e		;3d89   ; al objeto
	ld (ix+008h),d		;3d8c
	push hl			;3d8f
	call cambia_patrones		;3d90   ; lo redibuja
	pop hl			;3d93
	jp sigue_guion		;3d94
orden_fetch:		; Orden del guion: FETCH (codigo 0x0E; nombres de EM.EXT)
	ld hl,fetch_vuelta		;3d97   ; vuelve a 0x3DA4
	push hl			;3d9a
	exx			;3d9b
	inc hl			;3d9c
	ld e,(hl)			;3d9d   ; la rutina Z80
	inc hl			;3d9e
	ld d,(hl)			;3d9f
	push de			;3da0
	exx			;3da1
	pop hl			;3da2
	jp (hl)			;3da3   ; a ella
fetch_vuelta:		; Vuelta: A elige la entrada de la tabla que sigue a la orden
	exx			;3da4
	inc hl			;3da5
	ld e,(hl)			;3da6   ; la tabla
	inc hl			;3da7
	ld d,(hl)			;3da8
	ld l,a			;3da9
	ld h,000h		;3daa
	add hl,hl			;3dac   ; x2
	add hl,de			;3dad
	ld e,(hl)			;3dae   ; la entrada
	inc hl			;3daf
	ld d,(hl)			;3db0
	ex de,hl			;3db1   ; alli
	jp sigue_guion		;3db2
orden_ifc_ifz_add_etc:		; Ordenes del guion: IFC, IFZ, ADD, SET (codigos 0x0F, 0x10, 0x11, 0x12; nombres de EM.EXT)
	ret			;3db5   ; sin hacer
orden_ldb:		; Orden del guion: LDB (codigo 0x14; nombres de EM.EXT)
	exx			;3db6
	inc hl			;3db7
	ld e,(hl)			;3db8   ; la direccion
	inc hl			;3db9
	ld d,(hl)			;3dba
	inc hl			;3dbb
	ld a,(hl)			;3dbc   ; el valor
	inc hl			;3dbd
	ld (de),a			;3dbe   ; guardado
	jp sigue_guion		;3dbf
orden_se:		; Orden del guion: SE (codigo 0x15; nombres de EM.EXT)
	exx			;3dc2
	inc hl			;3dc3
	ld a,(hl)			;3dc4   ; el efecto
	inc hl			;3dc5
	push ix		;3dc6
	push hl			;3dc8
	exx			;3dc9
	call toca_efecto		;3dca   ; lo toca
	exx			;3dcd
	pop hl			;3dce
	pop ix		;3dcf
	jp sigue_guion		;3dd1
orden_bm:		; Orden del guion: BM (codigo 0x16; nombres de EM.EXT)
	ld a,(0fb18h)		;3dd4   ; musica bloqueada
	or a			;3dd7   ; 0xFB18
	jr nz,bm_no		;3dd8
	ld hl,00000h		;3dda   ; sin fundido
	ld (0c01eh),hl		;3ddd
	ld (0c020h),hl		;3de0   ; volumen general 0
	exx			;3de3
	inc hl			;3de4
	ld a,(hl)			;3de5   ; la pieza
	inc hl			;3de6
	push ix		;3de7
	push hl			;3de9
	exx			;3dea
	call toca_musica		;3deb   ; la toca
	exx			;3dee
	pop hl			;3def
	pop ix		;3df0
	jp sigue_guion		;3df2
bm_no:		; Bloqueada: salta el parametro
	exx			;3df5
	inc hl			;3df6   ; salta el parametro
	inc hl			;3df7
	jp sigue_guion		;3df8
orden_stop_bm:		; Orden del guion: STOP_BM (codigo 0x18; nombres de EM.EXT)
	ld a,(0fb18h)		;3dfb   ; bloqueada
	or a			;3dfe
	jr nz,stop_bm_no		;3dff
	exx			;3e01
	inc hl			;3e02
	push ix		;3e03
	push hl			;3e05
	exx			;3e06
	call 0c006h		;3e07   ; PSG: calla
	xor a			;3e0a
	ld (0fb18h),a		;3e0b
	exx			;3e0e
	pop hl			;3e0f
	pop ix		;3e10
	jp sigue_guion		;3e12
stop_bm_no:
	exx			;3e15
	inc hl			;3e16   ; la orden siguiente
	jp sigue_guion		;3e17
orden_stop_se:		; Orden del guion: STOP_SE (codigo 0x17; nombres de EM.EXT)
	ret			;3e1a   ; sin hacer
orden_fdout_bm:		; Orden del guion: FDOUT_BM (codigo 0x19; nombres de EM.EXT)
	ld a,(0fb18h)		;3e1b   ; bloqueada
	or a			;3e1e
	jr nz,fdout_no		;3e1f
	exx			;3e21
	inc hl			;3e22
	ld e,(hl)			;3e23   ; el paso del fundido
	inc hl			;3e24
	ld d,(hl)			;3e25
	inc hl			;3e26
	ld (0c01eh),de		;3e27   ; al PSG
	jp sigue_guion		;3e2b
fdout_no:
	exx			;3e2e
	inc hl			;3e2f   ; salta el parametro
	inc hl			;3e30
	inc hl			;3e31
	ret			;3e32   ; espera
orden_w_fdout:		; Orden del guion: W_FDOUT (codigo 0x4F; nombres de EM.EXT)
	call 0c01bh		;3e33   ; PSG: han acabado
	ret z			;3e36   ; aun no: espera
	exx			;3e37
	inc hl			;3e38   ; si: sigue
	jp sigue_guion		;3e39
orden_fdin_bm:		; Orden del guion: FDIN_BM (codigo 0x4E; nombres de EM.EXT)
	exx			;3e3c
	inc hl			;3e3d
	ld c,(hl)			;3e3e   ; el paso
	inc hl			;3e3f
	ld b,(hl)			;3e40
	inc hl			;3e41
	ld a,(hl)			;3e42   ; la pieza
	inc hl			;3e43
	push bc			;3e44
	exx			;3e45
	pop bc			;3e46
	call musica_fundida		;3e47   ; fundido de entrada
	exx			;3e4a
	jp sigue_guion		;3e4b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3e4e..0x3e53  (5 bytes)

; ----------------------------------------------------------------------
; Sin uso: ld (ix+0),2; ret
; ----------------------------------------------------------------------
DATA_3E4E:
	defb 0ddh,036h,000h,002h,0c9h	; 3e4e

; ======================================================================
; CODIGO 0x3e53..0x3fda  (391 bytes)
; ======================================================================


orden_wait:		; Orden del guion: WAIT (codigo 0x1B; nombres de EM.EXT)
	ld a,(ix+010h)		;3e53   ; la cuenta
	or a			;3e56
	jr z,wait_empieza		;3e57   ; 0: empieza
	dec a			;3e59
	jr z,wait_fin		;3e5a   ; se acaba
	ld (ix+010h),a		;3e5c   ; uno menos
	ret			;3e5f
wait_fin:		; Se acabo: sigue
	exx			;3e60
	ld (ix+010h),a		;3e61   ; cuenta a 0
	inc hl			;3e64   ; salta el parametro
	inc hl			;3e65
	jp sigue_guion		;3e66
wait_empieza:		; Empieza la espera
	exx			;3e69
	inc hl			;3e6a
	ld a,(hl)			;3e6b   ; los cuadros
	ld (ix+010h),a		;3e6c
	exx			;3e6f
	ret			;3e70
orden_fora:		; Orden del guion: FORA (codigo 0x3E; nombres de EM.EXT)
	exx			;3e71
	inc hl			;3e72
	ld a,(hl)			;3e73   ; la cuenta A
	ld (ix+024h),a		;3e74
	inc hl			;3e77
	jp sigue_guion		;3e78
orden_forb:		; Orden del guion: FORB (codigo 0x3F; nombres de EM.EXT)
	exx			;3e7b
	inc hl			;3e7c
	ld a,(hl)			;3e7d   ; la cuenta B
	ld (ix+025h),a		;3e7e
	inc hl			;3e81
	jp sigue_guion		;3e82
orden_nexta:		; Orden del guion: NEXTA (codigo 0x40; nombres de EM.EXT)
	exx			;3e85
	inc hl			;3e86
	dec (ix+024h)		;3e87   ; una menos
	jr z,nexta_fin		;3e8a   ; acabada
	ld e,(hl)			;3e8c   ; vuelve
	inc hl			;3e8d
	ld d,(hl)			;3e8e
	ex de,hl			;3e8f
	jp sigue_guion		;3e90
nexta_fin:
	inc hl			;3e93   ; salta la direccion
	inc hl			;3e94
	jp sigue_guion		;3e95
orden_nextb:		; Orden del guion: NEXTB (codigo 0x41; nombres de EM.EXT)
	exx			;3e98
	inc hl			;3e99
	dec (ix+025h)		;3e9a   ; una menos
	jr z,nextb_fin		;3e9d   ; acabada
	ld e,(hl)			;3e9f   ; vuelve
	inc hl			;3ea0
	ld d,(hl)			;3ea1
	ex de,hl			;3ea2
	jp sigue_guion		;3ea3
nextb_fin:
	inc hl			;3ea6   ; salta la direccion
	inc hl			;3ea7
	jp sigue_guion		;3ea8
orden_rep:		; Orden del guion: REP (codigo 0x1C; nombres de EM.EXT)
	exx			;3eab
	ld a,(ix+015h)		;3eac   ; la cuenta
	or a			;3eaf
	jr z,rep_empieza		;3eb0   ; 0: empieza
	dec a			;3eb2
	jr z,rep_ultima		;3eb3   ; la ultima
	ld (ix+015h),a		;3eb5   ; una menos
	ld l,(ix+013h)		;3eb8   ; vuelve al principio
	ld h,(ix+014h)		;3ebb
	ld (ix+001h),l		;3ebe
	ld (ix+002h),h		;3ec1
	ld a,(hl)			;3ec4   ; la orden
	exx			;3ec5
	ret			;3ec6
rep_ultima:		; La ultima vuelta: desde el principio, sin repetir
	ld (ix+015h),a		;3ec7   ; cuenta 0
	ld l,(ix+013h)		;3eca   ; el principio
	ld h,(ix+014h)		;3ecd
	ld (ix+001h),l		;3ed0   ; al puntero
	ld (ix+002h),h		;3ed3
	jp sigue_guion		;3ed6   ; sigue
rep_empieza:		; Empieza: las veces (+1) y el principio
	ld l,(ix+001h)		;3ed9
	ld h,(ix+002h)		;3edc
	inc hl			;3edf   ; las veces
	ld a,(hl)			;3ee0
	inc a			;3ee1
	ld (ix+015h),a		;3ee2   ; + 1
	inc hl			;3ee5
	ld (ix+013h),l		;3ee6   ; el principio
	ld (ix+014h),h		;3ee9
	jp sigue_guion		;3eec
orden_cc:		; Orden del guion: CC (codigo 0x00; nombres de EM.EXT)
	ld a,(ix+017h)		;3eef   ; la cuenta
	cp (ix+009h)		;3ef2   ; cada cuantos cuadros
	ret c			;3ef5
	ld (ix+017h),000h		;3ef6   ; de nuevo
	exx			;3efa
	inc hl			;3efb
	ld (ix+001h),l		;3efc   ; sigue en el cuadro siguiente
	ld (ix+002h),h		;3eff
	exx			;3f02
	ld a,(ix+01dh)		;3f03   ; estado
	and 0e8h		;3f06   ; choca o algo
	jr z,cc_normal		;3f08
	call en_area		;3f0a   ; mira los choques
	jr cc_muere		;3f0d
cc_normal:		; Choques con la nave y las balas, y a la pantalla
	call choques		;3f0f   ; choques
	call choque_fondo		;3f12   ; a la pantalla
	ret			;3f15
cc_muere:		; Si murio: libre
	or a			;3f16
	ret z			;3f17
	ld (ix+000h),000h		;3f18   ; libre
	ld (ix+015h),000h		;3f1c
	ld (ix+010h),000h		;3f20
	ld (ix+017h),000h		;3f24
	ret			;3f28
orden_uu_ru_rr_etc:		; Ordenes del guion: UU, RU, RR, RD, DD, LD, LL, LU (codigos 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08; nombres de EM.EXT)
	ld a,(ix+017h)		;3f29   ; la cuenta
	cp (ix+009h)		;3f2c   ; cada cuantos cuadros
	ret c			;3f2f
	ld (ix+017h),000h		;3f30   ; de nuevo
	exx			;3f34
	ld a,(hl)			;3f35   ; la direccion
	inc hl			;3f36
	ld (ix+001h),l		;3f37   ; sigue en el cuadro siguiente
	ld (ix+002h),h		;3f3a
	exx			;3f3d
	call paso_direccion		;3f3e   ; paso en esa direccion
	ld a,(ix+01dh)		;3f41   ; estado
	and 0e8h		;3f44
	jr z,uu_normal		;3f46
	call choques_especial		;3f48   ; choques especiales
	call choque_fondo		;3f4b   ; a la pantalla
	ret			;3f4e
uu_normal:
	call choques		;3f4f   ; choques
	call choque_fondo		;3f52   ; a la pantalla
	ret			;3f55
orden_iborn:		; Orden del guion: IBORN (codigo 0x4C; nombres de EM.EXT)
	exx			;3f56
	inc hl			;3f57
	ld a,(hl)			;3f58   ; la plantilla
	inc hl			;3f59
	exx			;3f5a
	ex af,af'			;3f5b
	ld b,(ix+004h)		;3f5c   ; la posicion
	ld c,(ix+003h)		;3f5f
	ld a,(ix+000h)		;3f62   ; de fondo
	and 002h		;3f65
	jr z,iborn_nace		;3f67
	srl b		;3f69   ; en casillas
	srl b		;3f6b
	srl b		;3f6d
	srl c		;3f6f
	srl c		;3f71
	srl c		;3f73
iborn_nace:
	ex af,af'			;3f75
	call suelta_objeto		;3f76   ; nace
	exx			;3f79
	jp sigue_guion		;3f7a
orden_app:		; Orden del guion: APP (codigo 0x1D; nombres de EM.EXT)
	exx			;3f7d
	inc hl			;3f7e
	ld a,(hl)			;3f7f   ; la probabilidad
	cp 0ffh		;3f80   ; 0xFF: siempre
	jr z,app_nace		;3f82
	or a			;3f84
	jr z,app_no		;3f85   ; 0: nunca
	ld b,a			;3f87
	ld a,064h		;3f88   ; al azar de 100
	call azar		;3f8a
	cp b			;3f8d
	jr nc,app_no		;3f8e   ; no toca
app_nace:		; Nace la plantilla: relativa al objeto (en casillas o pixeles segun su tipo) o en el sitio dado
	inc hl			;3f90
	ld a,(hl)			;3f91   ; relativa o no
	ld (03fdah),a		;3f92
	inc hl			;3f95
	ld c,(hl)			;3f96   ; el sitio
	inc hl			;3f97
	ld b,(hl)			;3f98
	inc hl			;3f99
	ld e,(hl)			;3f9a   ; la plantilla
	inc hl			;3f9b
	ld d,(hl)			;3f9c
	inc hl			;3f9d
	push ix		;3f9e
	push hl			;3fa0
	or a			;3fa1   ; fijo
	jr z,app_pon		;3fa2
	ld a,(ix+000h)		;3fa4   ; el tipo
	and 003h		;3fa7
	cp 002h		;3fa9   ; tipo 2
	jr z,app_pixeles		;3fab
	ld a,(ix+004h)		;3fad   ; Y x 8
	add a,a			;3fb0
	add a,a			;3fb1
	add a,a			;3fb2
	add a,b			;3fb3   ; + desplazamiento
	ld b,a			;3fb4
	ld a,(ix+003h)		;3fb5   ; X x 8
	add a,a			;3fb8
	add a,a			;3fb9
	add a,a			;3fba
	add a,c			;3fbb
	ld c,a			;3fbc
	jr app_pon		;3fbd
app_pixeles:		; Tipo 2: ya en pixeles
	ld a,(ix+004h)		;3fbf   ; Y + dy
	add a,b			;3fc2
	ld b,a			;3fc3
	ld a,(ix+003h)		;3fc4   ; X + dx
	add a,c			;3fc7
	ld c,a			;3fc8
app_pon:
	ex de,hl			;3fc9
	call nace_libre		;3fca   ; nace
	pop hl			;3fcd
	pop ix		;3fce
	jp sigue_guion		;3fd0
app_no:		; No toca: salta los 6 bytes
	ld de,00006h		;3fd3   ; 6 bytes
	add hl,de			;3fd6
	jp sigue_guion		;3fd7   ; sigue

; ----------------------------------------------------------------------
; DATOS sin identificar  0x3fda..0x3fdb  (1 bytes)
DATA_3FDA:
	defb 000h	; 3fda

; ======================================================================
; CODIGO 0x3fdb..0x40c9  (238 bytes)
; ======================================================================


orden_del_estop:		; Ordenes del guion: DEL, ESTOP (codigos 0x1E, 0x45; nombres de EM.EXT)
	call libera		;3fdb   ; fuera
	ld a,(ix+016h)		;3fde   ; jefe de la fase
	and 080h		;3fe1
	jp nz,jefe_muerto		;3fe3   ; si
	ld a,(ix+01dh)		;3fe6   ; estado 4
	cp 004h		;3fe9
	call z,borra		;3feb   ; un companero
	ret			;3fee
jefe_muerto:		; El jefe de la fase: la fase siguiente (0x653F) o, tras la 5, el final (0x6540)
	ld a,(06362h)		;3fef   ; la fase
	inc a			;3ff2   ; la siguiente
	cp 006h		;3ff3   ; tras la 5
	jr z,juego_acabado		;3ff5
	ld (06362h),a		;3ff7   ; la nueva
	ld a,001h		;3ffa
	ld (0653fh),a		;3ffc   ; fase acabada
	ret			;3fff
juego_acabado:		; El final
	ld a,001h		;4000
	ld (06540h),a		;4002   ; al final
	ret			;4005
orden_mvt:		; Orden del guion: MVT (codigo 0x56; nombres de EM.EXT)
	ld a,(ix+017h)		;4006   ; la cuenta
	cp (ix+009h)		;4009   ; cada cuantos cuadros
	ret c			;400c
	ld (ix+017h),000h		;400d   ; de nuevo
	exx			;4011
	inc hl			;4012
	ld a,(hl)			;4013   ; el objeto (0xFF = este)
	inc hl			;4014
	ld c,(hl)			;4015   ; el campo
	inc hl			;4016
	ld e,(hl)			;4017   ; la tabla de pasos
	inc hl			;4018
	ld d,(hl)			;4019
	inc hl			;401a
	ld b,(hl)			;401b   ; el giro
	push bc			;401c
	inc hl			;401d
	ld (ix+001h),l		;401e   ; sigue en el cuadro siguiente
	ld (ix+002h),h		;4021
	push de			;4024
	cp 0ffh		;4025   ; este
	jr z,mvt_este		;4027
	call objeto_ligado		;4029   ; otro
	ex de,hl			;402c
	jr mvt_paso		;402d
mvt_este:
	push ix		;402f   ; este objeto
	pop hl			;4031
mvt_paso:		; El paso de la tabla segun el campo, girado
	ld b,000h		;4032
	add hl,bc			;4034   ; el campo
	ld a,(hl)			;4035
	add a,a			;4036   ; x2
	ld e,a			;4037
	ld d,000h		;4038
	pop hl			;403a
	add hl,de			;403b   ; el paso
	ld d,(hl)			;403c
	inc hl			;403d
	ld e,(hl)			;403e
	pop af			;403f   ; el giro
	or a			;4040
	jp z,mueve		;4041   ; 0: tal cual
	dec a			;4044
	jr z,mvt_y		;4045   ; 1: Y al reves
	dec a			;4047
	jr z,mvt_x		;4048   ; 2: X al reves
	dec a			;404a
	jr z,mvt_xy		;404b   ; 3: los dos
	ret			;404d
mvt_y:		; Y al reves
	ld a,d			;404e   ; dy al reves
	neg		;404f
	ld d,a			;4051
	jp mueve		;4052   ; se mueve
mvt_x:		; X al reves
	ld a,e			;4055   ; dx al reves
	neg		;4056
	ld e,a			;4058
	jp mueve		;4059   ; se mueve
mvt_xy:		; Los dos
	ld a,d			;405c   ; dy al reves
	neg		;405d
	ld d,a			;405f
	ld a,e			;4060   ; dx al reves
	neg		;4061
	ld e,a			;4063
	jp mueve		;4064   ; se mueve
orden_mv:		; Orden del guion: MV (codigo 0x1F; nombres de EM.EXT)
	ld a,(ix+017h)		;4067   ; la cuenta
	cp (ix+009h)		;406a   ; cada cuantos cuadros
	ret c			;406d
	ld (ix+017h),000h		;406e   ; de nuevo
	exx			;4072
	inc hl			;4073
	ld e,(hl)			;4074   ; el paso
	inc hl			;4075
	ld d,(hl)			;4076
	inc hl			;4077
	ld (ix+001h),l		;4078   ; sigue en el cuadro siguiente
	ld (ix+002h),h		;407b
mueve:		; Y + D y X + E (guarda las de antes) y despues los choques y la pantalla; los de fondo (tipo 2) miran el mapa
	ld a,(ix+004h)		;407e   ; Y
	ld (ix+006h),a		;4081   ; la de antes
	add a,d			;4084   ; + D
	ld (ix+004h),a		;4085
	ld a,(ix+003h)		;4088   ; X
	ld (ix+005h),a		;408b   ; la de antes
	add a,e			;408e   ; + E
	ld (ix+003h),a		;408f
	exx			;4092
	ld a,(ix+000h)		;4093   ; el tipo
	and 003h		;4096
	cp 002h		;4098   ; de fondo
	jr z,mueve_fondo		;409a
	call bala_fondo		;409c   ; a la pantalla
	ld a,(ix+01dh)		;409f   ; estado
	and 0e8h		;40a2
	jp z,choques		;40a4   ; normal
	jp choques_especial		;40a7
mueve_fondo:		; De fondo: dentro de la pantalla y los choques con el mapa (0x422A = 1 si choca)
	xor a			;40aa   ; no choca
	ld (0422ah),a		;40ab
	ld a,(ix+01dh)		;40ae   ; estado
	cp 004h		;40b1
	jr z,$+51		;40b3
	ld a,(ix+01ah)		;40b5   ; ya dentro
	cp 002h		;40b8
	jr z,$+19		;40ba
	call borde_objeto		;40bc   ; dentro de la pantalla
	or a			;40bf
	jp nz,libera		;40c0   ; fuera: borrado
	ld (ix+01ah),000h		;40c3
	jr $+6		;40c7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x40c9..0x40cd  (4 bytes)
DATA_40C9:
	defb 0ddh,036h,01ah,001h	; 40c9

; ======================================================================
; CODIGO 0x40cd..0x422a  (349 bytes)
; ======================================================================


fondo_mira:		; La casilla que pisa
	call sprite_fondo		;40cd   ; el mapa
	ret c			;40d0   ; fuera
	ld b,a			;40d1
	ld a,(ix+000h)		;40d2   ; el tipo
	and 010h		;40d5   ; choca con el fondo duro
	jr z,fondo_otro		;40d7
	ld a,(0fb12h)		;40d9   ; el limite duro
	cp b			;40dc   ; no
	jr c,fondo_otro		;40dd
	ld a,001h		;40df   ; choca
	ld (0422ah),a		;40e1
	jr pinta_sprites		;40e4
fondo_otro:
	ld a,(ix+01ah)		;40e6   ; ya chocaba
	or a			;40e9
	jr z,fondo_en		;40ea
	ld a,001h		;40ec   ; choca
	ld (0422ah),a		;40ee
	jr pinta_sprites		;40f1
fondo_en:
	ld a,(ix+000h)		;40f3   ; choca con enemigos de fondo
	and 008h		;40f6
	jr z,pinta_sprites		;40f8
	res 2,d		;40fa   ; la casilla
	ld a,(de)			;40fc
	or a			;40fd
	jr z,pinta_sprites		;40fe
	ld b,a			;4100   ; el patron
	ld a,(0fb10h)		;4101   ; el limite de EN
	dec a			;4104
	cp b			;4105   ; es de EN
	jr c,pinta_sprites		;4106
	ld a,001h		;4108   ; choca
	ld (0422ah),a		;410a
pinta_sprites:		; El cuadro de sprites del objeto (+7/+8: tras 6 bytes, ternas dy, dx, patron) en sus sprites de la SAT (+1F..+22, +19 cuantos), con el color de 0x6BC0 [patron / 4]; con 0x422A, Y = 0xC8 (escondido); +0 bit 5 parpadea
	ld a,(ix+019h)		;410d   ; cuantos sprites
	ld (0422dh),a		;4110
	ld l,(ix+007h)		;4113   ; el cuadro
	ld h,(ix+008h)		;4116
	ld de,00006h		;4119   ; tras la cabecera
	add hl,de			;411c
	ld (0422bh),hl		;411d
	bit 5,(ix+000h)		;4120   ; parpadea
	jr z,sprite1		;4124
	inc (ix+01bh)		;4126   ; la cuenta
	ld a,001h		;4129
	and (ix+01bh)		;412b   ; un cuadro si, otro no
	jr z,sprite1		;412e
	ld a,001h		;4130   ; escondido
	ld (0422ah),a		;4132
sprite1:		; El primer sprite
	ld hl,(0422bh)		;4135   ; la terna
	ld c,(hl)			;4138   ; dy
	inc hl			;4139
	ld b,(hl)			;413a   ; dx
	inc hl			;413b
	ld d,(hl)			;413c   ; patron
	inc hl			;413d
	ld (0422bh),hl		;413e
	ld a,c			;4141   ; + Y del objeto
	add a,(ix+003h)		;4142
	ld c,a			;4145
	ld a,b			;4146   ; + X
	add a,(ix+004h)		;4147
	ld b,a			;414a
	ld a,(ix+01fh)		;414b   ; su sprite
	call sat_de		;414e   ; en la SAT
	ld a,(0422ah)		;4151   ; escondido
	or a			;4154
	jr z,sprite1_pon		;4155
	ld c,0c8h		;4157   ; Y fuera
sprite1_pon:
	ld (hl),c			;4159   ; Y
	inc hl			;415a
	ld (hl),b			;415b   ; X
	inc hl			;415c
	ld (hl),d			;415d   ; patron
	inc hl			;415e
	srl d		;415f   ; /4
	srl d		;4161
	ld c,d			;4163
	ld b,000h		;4164
	ex de,hl			;4166
	ld hl,06bc0h		;4167   ; colores de sprite
	add hl,bc			;416a
	ld a,(hl)			;416b   ; su color
	ld (de),a			;416c   ; en la SAT
	ld hl,0422dh		;416d   ; quedan
	dec (hl)			;4170
	ret z			;4171
	ld hl,(0422bh)		;4172   ; el segundo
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
	ld a,(ix+020h)		;4188   ; su sprite
	call sat_de		;418b
	ld a,(0422ah)		;418e
	or a			;4191
	jr z,sprite2_pon		;4192
	ld c,0c8h		;4194   ; Y fuera
sprite2_pon:
	ld (hl),c			;4196   ; Y, X, patron
	inc hl			;4197
	ld (hl),b			;4198
	inc hl			;4199
	ld (hl),d			;419a
	inc hl			;419b
	srl d		;419c   ; /4
	srl d		;419e
	ld c,d			;41a0
	ld b,000h		;41a1
	ex de,hl			;41a3
	ld hl,06bc0h		;41a4   ; colores de sprite
	add hl,bc			;41a7
	ld a,(hl)			;41a8
	ld (de),a			;41a9   ; su color
	ld hl,0422dh		;41aa   ; quedan
	dec (hl)			;41ad
	ret z			;41ae
	ld hl,(0422bh)		;41af   ; el tercero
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
	ld a,(ix+021h)		;41c5   ; su sprite
	call sat_de		;41c8
	ld a,(0422ah)		;41cb
	or a			;41ce
	jr z,sprite3_pon		;41cf
	ld c,0c8h		;41d1   ; Y fuera
sprite3_pon:
	ld (hl),c			;41d3   ; Y, X, patron
	inc hl			;41d4
	ld (hl),b			;41d5
	inc hl			;41d6
	ld (hl),d			;41d7
	inc hl			;41d8
	srl d		;41d9   ; /4
	srl d		;41db
	ld c,d			;41dd
	ld b,000h		;41de
	ex de,hl			;41e0
	ld hl,06bc0h		;41e1   ; colores de sprite
	add hl,bc			;41e4
	ld a,(hl)			;41e5
	ld (de),a			;41e6   ; su color
	ld hl,0422dh		;41e7   ; quedan
	dec (hl)			;41ea
	ret z			;41eb
	ld hl,(0422bh)		;41ec   ; el cuarto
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
	ld a,(ix+022h)		;4202   ; su sprite
	call sat_de		;4205
	ld a,(0422ah)		;4208
	or a			;420b
	jr z,sprite4_pon		;420c
	ld c,0c8h		;420e   ; Y fuera
sprite4_pon:
	ld (hl),c			;4210   ; Y, X, patron
	inc hl			;4211
	ld (hl),b			;4212
	inc hl			;4213
	ld (hl),d			;4214
	inc hl			;4215
	srl d		;4216   ; /4
	srl d		;4218
	ld c,d			;421a
	ld b,000h		;421b
	ex de,hl			;421d
	ld hl,06bc0h		;421e   ; colores de sprite
	add hl,bc			;4221
	ld a,(hl)			;4222
	ld (de),a			;4223   ; su color
	ld hl,0422dh		;4224
	dec (hl)			;4227
	ret z			;4228
	ret			;4229

; ----------------------------------------------------------------------
; DATOS sin identificar  0x422a..0x422e  (4 bytes)

; ----------------------------------------------------------------------
; 0x422A escondido, 0x422B el puntero de la terna, 0x422D cuantos quedan
; ----------------------------------------------------------------------
DATA_422A:
	defb 000h,000h,000h,000h	; 422a

; ======================================================================
; CODIGO 0x422e..0x43c2  (404 bytes)
; ======================================================================


orden_fh:		; Orden del guion: FH (codigo 0x29; nombres de EM.EXT)
	ld a,(ix+017h)		;422e   ; la cuenta
	cp (ix+009h)		;4231   ; cada cuantos cuadros
	ret c			;4234
	ld (ix+017h),000h		;4235   ; de nuevo
	exx			;4239
	inc hl			;423a
	ld e,(hl)			;423b   ; el desplazamiento
	inc hl			;423c
	ld d,(hl)			;423d
	inc hl			;423e
	ld (ix+001h),l		;423f   ; sigue en el cuadro siguiente
	ld (ix+002h),h		;4242
	ld a,(ix+004h)		;4245   ; Y
	ld (ix+006h),a		;4248   ; la de antes
	ld a,(06980h)		;424b   ; Y de la nave
	add a,d			;424e   ; + dy
	ld (ix+004h),a		;424f
	ld a,(ix+003h)		;4252   ; X
	ld (ix+005h),a		;4255   ; la de antes
	ld a,(0697fh)		;4258   ; X de la nave
	add a,e			;425b   ; + dx
	ld (ix+003h),a		;425c
	exx			;425f
	ld a,(ix+01ah)		;4260   ; escondido
	or a			;4263
	jr z,fh_pinta		;4264
	ld a,001h		;4266
fh_pinta:
	ld (0422ah),a		;4268   ; escondido o no
	jp pinta_sprites		;426b   ; a la SAT
orden_shot:		; Orden del guion: SHOT (codigo 0x42; nombres de EM.EXT)
	ld a,(ix+000h)		;426e   ; el tipo
	and 002h		;4271
	jr nz,shot_dispara		;4273   ; de fondo
	call en_pantalla		;4275   ; en la pantalla
	or a			;4278
	jr nz,shot_fuera		;4279   ; fuera: no dispara
shot_dispara:		; La probabilidad (de 128), la direccion (0x64E5), la espera (0x64E6), el sitio y la plantilla: nace un objeto en un hueco de 0x6544
	exx			;427b
	inc hl			;427c
	ld a,(hl)			;427d   ; la probabilidad
	cp 0ffh		;427e   ; 0xFF: siempre
	jr z,shot_nace		;4280
	or a			;4282
	jr z,shot_no		;4283   ; 0: nunca
	ld b,a			;4285
	ld a,r		;4286   ; al azar
	and 07fh		;4288
	cp b			;428a
	jr nc,shot_no		;428b   ; no toca
shot_nace:
	inc hl			;428d
	ld a,(hl)			;428e   ; la direccion
	ld (064e5h),a		;428f
	inc hl			;4292
	ld a,(hl)			;4293   ; la espera
	ld (064e6h),a		;4294
	inc hl			;4297
	ld c,(hl)			;4298   ; el sitio
	inc hl			;4299
	ld b,(hl)			;429a
	inc hl			;429b
	ld e,(hl)			;429c   ; la plantilla
	inc hl			;429d
	ld d,(hl)			;429e
	inc hl			;429f
	ld a,(de)			;42a0   ; su tipo
	and 003h		;42a1
	cp 001h		;42a3   ; tipo 1: en casillas
	jr z,shot_casillas		;42a5
	push ix		;42a7
	push hl			;42a9
	ld a,(ix+000h)		;42aa   ; el tipo de este
	and 003h		;42ad
	cp 002h		;42af   ; de fondo
	jr z,shot_pixeles		;42b1
	ld a,(ix+004h)		;42b3   ; Y x 8 + dy
	add a,a			;42b6
	add a,a			;42b7
	add a,a			;42b8
	add a,b			;42b9
	ld b,a			;42ba
	ld a,(ix+003h)		;42bb   ; X x 8 + dx
	add a,a			;42be
	add a,a			;42bf
	add a,a			;42c0
	add a,c			;42c1
	ld c,a			;42c2
	jr shot_hueco		;42c3
shot_pixeles:		; Este en pixeles
	ld a,(ix+004h)		;42c5   ; Y + dy
	add a,b			;42c8
	ld b,a			;42c9
	ld a,(ix+003h)		;42ca   ; X + dx
	add a,c			;42cd
	ld c,a			;42ce
shot_hueco:
	push bc			;42cf
	push de			;42d0
	call hueco_enemigo		;42d1   ; un hueco
	jr c,shot_lleno		;42d4   ; no hay
	ex de,hl			;42d6
	pop hl			;42d7
	pop bc			;42d8
	call nace_en2		;42d9   ; nace
	pop hl			;42dc
	pop ix		;42dd
	jp sigue_guion		;42df
shot_no:		; No toca: salta los 7 bytes
	ld de,00007h		;42e2   ; 7 bytes
	add hl,de			;42e5
	jp sigue_guion		;42e6   ; sigue
shot_lleno:		; Sin hueco
	pop hl			;42e9   ; deshace la pila
	pop bc			;42ea
	pop hl			;42eb
	pop ix		;42ec
	jp sigue_guion		;42ee   ; sigue
shot_fuera:		; Fuera de la pantalla: salta la orden
	exx			;42f1
	ld de,00008h		;42f2   ; 8 bytes
	add hl,de			;42f5
	jp sigue_guion		;42f6   ; sigue
shot_casillas:		; Plantilla de tipo 1 (en casillas)
	push ix		;42f9
	push hl			;42fb
	ld a,(ix+000h)		;42fc   ; el tipo de este
	and 003h		;42ff
	cp 001h		;4301
	jr z,shot_casillas2		;4303   ; tipo 1
	ld a,(ix+004h)		;4305   ; Y / 8 + dy
	srl a		;4308
	srl a		;430a
	srl a		;430c
	add a,b			;430e
	ld b,a			;430f
	ld a,(ix+003h)		;4310   ; X / 8 + dx
	srl a		;4313
	srl a		;4315
	srl a		;4317
	add a,c			;4319
	ld c,a			;431a
	jr shot_hueco2		;431b
shot_casillas2:		; Este tambien en casillas
	ld a,(ix+004h)		;431d   ; Y + dy
	add a,b			;4320
	ld b,a			;4321
	ld a,(ix+003h)		;4322   ; X + dx
	add a,c			;4325
	ld c,a			;4326
shot_hueco2:
	push bc			;4327
	push de			;4328
	call hueco_enemigo		;4329   ; un hueco
	jr c,shot_lleno		;432c
	ex de,hl			;432e
	pop hl			;432f
	pop bc			;4330
	call nace_en2		;4331   ; nace
	pop hl			;4334
	pop ix		;4335
	jp sigue_guion		;4337
orden_shot2_shot5_shot8_etc:		; Ordenes del guion: SHOT2, SHOT5, SHOT8, SHOT0, SCRSTR (codigos 0x21, 0x22, 0x23, 0x24, 0x43; nombres de EM.EXT)
	ld a,001h		;433a   ; scroll en marcha (SCRSTR)
	ld (064e7h),a		;433c
	exx			;433f
	inc hl			;4340
	jp sigue_guion		;4341
orden_scrstp:		; Orden del guion: SCRSTP (codigo 0x44; nombres de EM.EXT)
	xor a			;4344   ; scroll parado
	ld (064e7h),a		;4345
	ld (06377h),a		;4348   ; 0x6377 = 0
	exx			;434b
	inc hl			;434c
	jp sigue_guion		;434d
orden_dspstp:		; Orden del guion: DSPSTP (codigo 0x4D; nombres de EM.EXT)
	ld a,0ffh		;4350   ; 0xFF: ni avanza ni se redibuja
	ld (064e7h),a		;4352
	xor a			;4355
	ld (06377h),a		;4356
	exx			;4359
	inc hl			;435a
	jp sigue_guion		;435b
orden_allcrash:		; Orden del guion: ALLCRASH (codigo 0x51; nombres de EM.EXT)
	exx			;435e
	push ix		;435f
	push hl			;4361
	call explotan_todos		;4362   ; todos los enemigos explotan
	pop hl			;4365
	pop ix		;4366
	inc hl			;4368
	jp sigue_guion		;4369
paso_direccion:		; Un paso en la direccion A (tabla de la nave 0x6AB7): Y + dy, X + dx
	add a,a			;436c   ; x2
	ld e,a			;436d
	ld d,000h		;436e
	ld hl,06ab7h		;4370   ; la tabla
	add hl,de			;4373
	ld d,(hl)			;4374   ; dy
	inc hl			;4375
	ld e,(hl)			;4376   ; dx
	ld a,(ix+004h)		;4377   ; Y
	ld (ix+006h),a		;437a   ; la de antes
	add a,d			;437d   ; + dy
	ld (ix+004h),a		;437e
	ld a,(ix+003h)		;4381   ; X
	ld (ix+005h),a		;4384   ; la de antes
	add a,e			;4387   ; + dx
	ld (ix+003h),a		;4388
	ret			;438b
choques_especial:		; Choques del objeto con estado; si muere, borrado
	call en_area		;438c   ; choca
	or a			;438f
	ret z			;4390
	jr borra		;4391
choques:		; Choques con la nave y las balas; si muere, borrado
	call en_pantalla_spr		;4393   ; choca
	or a			;4396
	ret z			;4397
	jr borra		;4398
borra:		; El objeto se acaba
	ld (ix+000h),000h		;439a   ; libre
	ld (ix+015h),000h		;439e   ; sin repeticion
	ld (ix+010h),000h		;43a2   ; sin espera
	ld (ix+017h),000h		;43a6   ; sin cuenta
	ld a,(ix+01dh)		;43aa   ; su estado
	cp 001h		;43ad   ; bala
	jr z,$+24		;43af
	cp 002h		;43b1   ; bala
	jr z,$+20		;43b3
	cp 003h		;43b5   ; bala
	jr z,$+16		;43b7
	cp 004h		;43b9   ; companero
	jr z,$+12		;43bb
	cp 005h		;43bd   ; rayo
	jr z,$+8		;43bf
	ret			;43c1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x43c2..0x43c7  (5 bytes)

; ----------------------------------------------------------------------
; (cola de borra: rayo menos)
; ----------------------------------------------------------------------
DATA_43C2:
	defb 0afh,032h,0d5h,064h,0c9h	; 43c2

; ======================================================================
; CODIGO 0x43c7..0x43de  (23 bytes)
; ======================================================================


rayo_menos:		; 0x64D5 - 1
	ld a,(064d5h)		;43c7   ; rayos
	or a			;43ca
	ret z			;43cb
	dec a			;43cc
	ld (064d5h),a		;43cd
	ret			;43d0
hacia_nave:		; 0x0139: A = direccion (0..15) del objeto a la nave
	ld d,(ix+004h)		;43d1   ; el objeto
	ld e,(ix+003h)		;43d4
	ld hl,(0697fh)		;43d7   ; la nave
	call direccion		;43da
	ret			;43dd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x43de..0x4437  (89 bytes)

; ----------------------------------------------------------------------
; Sin uso: direccion de los companeros a la nave
; ----------------------------------------------------------------------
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


nada3:		; ret
	ret			;4437   ; nada
direccion:		; A = direccion de DE a HL en 16 pasos (por cuadrantes y la proporcion entre X e Y)
	ld b,d			;4438
	ld c,e			;4439
	ld a,c			;443a   ; X
	sub l			;443b   ; - X destino
	jr nc,dir_y		;443c
	neg		;443e   ; absoluto
dir_y:
	ld e,a			;4440   ; dx
	ld a,b			;4441   ; Y
	sub h			;4442   ; - Y destino
	jr nc,dir_abajo		;4443
	neg		;4445   ; absoluto
	ld d,a			;4447
	jr dir_arriba		;4448
dir_abajo:		; El destino por debajo
	ld d,a			;444a
	ld a,d			;444b   ; dy / 4
	srl a		;444c
	srl a		;444e
	cp e			;4450   ; dx mayor
	jr nc,angulo_12		;4451
	ld a,l			;4453   ; a la izquierda o la derecha
	cp c			;4454
	jr c,dir_cuadrante1		;4455
	jr dir_cuadrante2		;4457
angulo_12:		; Casi horizontal: 12
	ld a,00ch		;4459   ; 12
	ret			;445b
dir_arriba:		; El destino por encima
	ld a,d			;445c
	srl a		;445d   ; dy / 4
	srl a		;445f
	cp e			;4461   ; dx mayor
	jr nc,angulo_horizontal		;4462
	ld a,l			;4464   ; a la izquierda o la derecha
	cp c			;4465
	jr c,dir_cuadrante3		;4466
	jr dir_cuadrante4		;4468
angulo_horizontal:		; Casi horizontal: 4
	ld a,004h		;446a   ; 4
	ret			;446c
dir_cuadrante1:
	ld a,e			;446d
	srl a		;446e   ; dx / 4
	srl a		;4470
	cp d			;4472   ; dy mayor: vertical
	jr nc,angulo_0		;4473
	ld a,e			;4475
	srl a		;4476   ; dx x 1,5
	add a,e			;4478
	cp d			;4479
	jr c,angulo_13		;447a
	ld a,d			;447c
	srl a		;447d   ; dy x 1,5
	add a,d			;447f
	cp e			;4480
	jr c,angulo_15		;4481
	ld a,00eh		;4483
	ret			;4485
angulo_0:		; 0
	ld a,000h		;4486   ; 0
	ret			;4488
angulo_13:		; 13
	ld a,00dh		;4489   ; 13
	ret			;448b
angulo_15:		; 15
	ld a,00fh		;448c   ; 15
	ret			;448e
dir_cuadrante2:
	ld a,e			;448f
	srl a		;4490   ; dx / 4
	srl a		;4492
	cp d			;4494   ; vertical
	jr nc,angulo_8		;4495
	ld a,e			;4497
	srl a		;4498   ; dx x 1,5
	add a,e			;449a
	cp d			;449b
	jr c,angulo_11		;449c
	ld a,d			;449e
	srl a		;449f   ; dy x 1,5
	add a,d			;44a1
	cp e			;44a2
	jr c,angulo_9		;44a3
	ld a,00ah		;44a5
	ret			;44a7
angulo_8:		; 8
	ld a,008h		;44a8   ; 8
	ret			;44aa
angulo_11:		; 11
	ld a,00bh		;44ab   ; 11
	ret			;44ad
angulo_9:		; 9
	ld a,009h		;44ae   ; 9
	ret			;44b0
dir_cuadrante3:
	ld e,a			;44b1
	srl a		;44b2   ; dx / 4
	srl a		;44b4
	cp d			;44b6   ; vertical
	jr nc,angulo_0_b		;44b7
	ld a,e			;44b9
	srl a		;44ba   ; dx x 1,5
	add a,e			;44bc
	cp d			;44bd
	jr c,angulo_3		;44be
	ld a,d			;44c0
	srl a		;44c1   ; dy x 1,5
	add a,d			;44c3
	cp e			;44c4
	jr c,angulo_1		;44c5
	ld a,002h		;44c7
	ret			;44c9
angulo_0_b:		; 0
	ld a,000h		;44ca   ; 0
	ret			;44cc
angulo_3:		; 3
	ld a,003h		;44cd   ; 3
	ret			;44cf
angulo_1:		; 1
	ld a,001h		;44d0   ; 1
	ret			;44d2
dir_cuadrante4:
	ld a,e			;44d3
	srl a		;44d4   ; dx / 4
	srl a		;44d6
	cp d			;44d8   ; vertical
	jr nc,angulo_8_b		;44d9
	ld a,e			;44db
	srl a		;44dc   ; dx x 1,5
	add a,e			;44de
	cp d			;44df
	jr c,angulo_5		;44e0
	ld a,d			;44e2
	srl a		;44e3   ; dy x 1,5
	add a,d			;44e5
	cp e			;44e6
	jr c,angulo_7		;44e7
	ld a,006h		;44e9
	ret			;44eb
angulo_8_b:		; 8
	ld a,008h		;44ec   ; 8
	ret			;44ee
angulo_5:		; 5
	ld a,005h		;44ef   ; 5
	ret			;44f1
angulo_7:		; 7
	ld a,007h		;44f2   ; 7
	ret			;44f4
borde:		; A = 0 dentro; 1 fuera por Y, 2 por X, 3 por los dos (la nave contra los bordes de la pantalla)
	ld l,(ix+003h)		;44f5   ; X e Y
	ld h,(ix+004h)		;44f8
	ld e,(ix+005h)		;44fb   ; las de antes
	ld d,(ix+006h)		;44fe
	ld b,000h		;4501
	ld c,0b0h		;4503   ; tope 0xB0
	ex af,af'			;4505
	xor a			;4506   ; A' = 0
	ex af,af'			;4507
	ld a,h			;4508   ; Y
	cp d			;4509   ; subiendo o bajando
	jr nc,borde_abajo		;450a
	cp 008h		;450c   ; por arriba
	jr nc,borde_x		;450e
	ex af,af'			;4510   ; fuera por Y
	or 001h		;4511
	ex af,af'			;4513
	jr borde_x		;4514
borde_abajo:
	cp 0d7h		;4516   ; por abajo
	jr c,borde_x		;4518
	ex af,af'			;451a   ; fuera por Y
	or 001h		;451b
	ex af,af'			;451d
borde_x:
	ld a,008h		;451e   ; por la izquierda
	cp l			;4520
	jr nc,borde_fuera_x		;4521
	ld a,0a8h		;4523   ; por la derecha
	cp l			;4525
	jr nc,borde_resultado		;4526
borde_fuera_x:		; Fuera por X
	ex af,af'			;4528
	or 002h		;4529   ; fuera por X
	ex af,af'			;452b
	jr borde_resultado		;452c
borde_objeto:		; Lo mismo para un objeto de fondo (en casillas)
	ld l,(ix+003h)		;452e   ; X e Y
	ld h,(ix+004h)		;4531
	ld e,(ix+005h)		;4534   ; las de antes
	ld d,(ix+006h)		;4537
	ld b,000h		;453a
	ld c,0b0h		;453c
	ex af,af'			;453e
	xor a			;453f
	ex af,af'			;4540
	ld a,d			;4541   ; Y de antes - Y
	sub h			;4542
	jr c,borde_objeto_sube		;4543   ; bajando
	cp 080h		;4545   ; salto grande: fuera
	jr c,borde_objeto_x		;4547
	ex af,af'			;4549
	or 001h		;454a
	ex af,af'			;454c
	jr borde_objeto_x		;454d
borde_objeto_sube:
	ld a,h			;454f   ; Y - la de antes
	sub d			;4550
	cp 0c8h		;4551   ; salto grande: fuera
	jr c,borde_objeto_x		;4553
	ex af,af'			;4555
	or 001h		;4556
	ex af,af'			;4558
borde_objeto_x:
	ld a,0a8h		;4559   ; por la derecha
	cp l			;455b
	jr nc,borde_resultado		;455c
	ex af,af'			;455e
	or 002h		;455f
	ex af,af'			;4561
	jr borde_resultado		;4562
borde_resultado:		; A = lo que se junto en A'
	ex af,af'			;4564
	ld b,a			;4565   ; lo juntado
	ex af,af'			;4566
	ld a,b			;4567
	ret			;4568
en_pantalla:		; A = 0 si el objeto de fondo esta dentro (Y 0x20..0x3E, X 0x20..0x35 en casillas); 1 fuera por Y, 2 por X
	ld l,(ix+003h)		;4569   ; X e Y
	ld h,(ix+004h)		;456c
	ex af,af'			;456f
	xor a			;4570
	ex af,af'			;4571
	ld a,h			;4572   ; Y
	cp 03fh		;4573   ; por abajo
	jr nc,en_pantalla_y		;4575
	cp 020h		;4577   ; por arriba
	jr nc,en_pantalla_x		;4579
en_pantalla_y:		; Fuera por Y
	ex af,af'			;457b
	or 001h		;457c   ; fuera por Y
	ex af,af'			;457e
en_pantalla_x:
	ld a,l			;457f   ; X
	cp 036h		;4580   ; por la derecha
	jr nc,en_pantalla_fx		;4582
	cp 020h		;4584   ; por la izquierda
	jr nc,en_pantalla_fin		;4586
en_pantalla_fx:		; Fuera por X
	ex af,af'			;4588
	or 002h		;4589   ; fuera por X
	ex af,af'			;458b
en_pantalla_fin:
	ex af,af'			;458c
	ld b,a			;458d   ; lo juntado
	ex af,af'			;458e
	ld a,b			;458f
	ret			;4590
en_area:		; Lo mismo para un sprite con margen grande (Y < 0x60, X < 0x58)
	ld l,(ix+003h)		;4591   ; X e Y
	ld h,(ix+004h)		;4594
	ex af,af'			;4597
	xor a			;4598
	ex af,af'			;4599
	ld a,h			;459a   ; Y
	cp 060h		;459b   ; fuera
	jr nc,en_area_y		;459d
	cp 000h		;459f
	jr nc,en_area_x		;45a1
en_area_y:
	ex af,af'			;45a3
	or 001h		;45a4   ; fuera por Y
	ex af,af'			;45a6
en_area_x:
	ld a,l			;45a7   ; X
	cp 058h		;45a8   ; fuera
	jr nc,en_area_fx		;45aa
	cp 000h		;45ac
	jr nc,en_area_fin		;45ae
en_area_fx:
	ex af,af'			;45b0
	or 002h		;45b1   ; fuera por X
	ex af,af'			;45b3
en_area_fin:
	ex af,af'			;45b4
	ld b,a			;45b5   ; lo juntado
	ex af,af'			;45b6
	ld a,b			;45b7
	ret			;45b8
en_pantalla_spr:		; Un sprite (en pixeles / 4): Y 0x18..0x47, X 0x18..0x3F
	ld l,(ix+003h)		;45b9   ; X e Y
	ld h,(ix+004h)		;45bc
	ex af,af'			;45bf
	xor a			;45c0
	ex af,af'			;45c1
	ld a,h			;45c2   ; Y
	cp 048h		;45c3   ; por abajo
	jr nc,en_pantalla_spr_y		;45c5
	cp 018h		;45c7   ; por arriba
	jr nc,en_pantalla_spr_x		;45c9
en_pantalla_spr_y:
	ex af,af'			;45cb
	or 001h		;45cc   ; fuera por Y
	ex af,af'			;45ce
en_pantalla_spr_x:
	ld a,l			;45cf   ; X
	cp 040h		;45d0   ; por la derecha
	jr nc,en_pantalla_spr_fx		;45d2
	cp 018h		;45d4   ; por la izquierda
	jr nc,en_pantalla_spr_fin		;45d6
en_pantalla_spr_fx:
	ex af,af'			;45d8
	or 002h		;45d9   ; fuera por X
	ex af,af'			;45db
en_pantalla_spr_fin:
	ex af,af'			;45dc
	ld b,a			;45dd   ; lo juntado
	ex af,af'			;45de
	ld a,b			;45df
	ret			;45e0
libera:		; El objeto queda libre; si era de sprites (tipo 2), sus sprites fuera
	ld a,(ix+000h)		;45e1   ; el tipo
	ld (ix+000h),000h		;45e4   ; libre
	and 003h		;45e8
	cp 002h		;45ea   ; tipo 2
	ret nz			;45ec
sprites_fuera:		; Los sprites del objeto (+19 cuantos, +1F..+22) fuera
	ld a,(ix+019h)		;45ed   ; cuantos
	ld (04620h),a		;45f0
	ld a,(ix+01fh)		;45f3   ; el primero
	call sprite_fuera		;45f6
	ld hl,04620h		;45f9   ; quedan
	dec (hl)			;45fc
	ret z			;45fd
	ld a,(ix+020h)		;45fe   ; el segundo
	call sprite_fuera		;4601
	ld hl,04620h		;4604
	dec (hl)			;4607
	ret z			;4608
	ld a,(ix+021h)		;4609   ; el tercero
	call sprite_fuera		;460c
	ld hl,04620h		;460f
	dec (hl)			;4612
	ret z			;4613
	ld a,(ix+022h)		;4614   ; el cuarto
	call sprite_fuera		;4617
	ld hl,04620h		;461a
	dec (hl)			;461d
	ret z			;461e
	ret			;461f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4620..0x4621  (1 bytes)

; ----------------------------------------------------------------------
; Cuantos quedan
; ----------------------------------------------------------------------
DATA_4620:
	defb 000h	; 4620

; ======================================================================
; CODIGO 0x4621..0x48ec  (715 bytes)
; ======================================================================


da_sprites:		; Busca sprites libres para el objeto (+19 = cuantos de su cuadro, en +1F..+22) con su patron y sus colores (0x6C00 + patron x 4); sin sprites libres el objeto no nace
	ld l,(ix+007h)		;4621   ; el cuadro
	ld h,(ix+008h)		;4624
	ld de,00005h		;4627   ; +5: cuantos
	add hl,de			;462a
	ld a,(hl)			;462b
	ld (ix+019h),a		;462c   ; en +19
	ld (0c069h),a		;462f   ; la cuenta
	inc hl			;4632   ; las ternas
	ld (0422bh),hl		;4633
	call sprite_libre		;4636   ; uno libre
	jp c,no_nace		;4639   ; ninguno
	ex de,hl			;463c
	ld (ix+01fh),b		;463d   ; su numero
	ld hl,(0422bh)		;4640
	inc hl			;4643   ; el patron de la terna
	inc hl			;4644
	ld a,(hl)			;4645
	inc hl			;4646
	ld (0422bh),hl		;4647
	ld (de),a			;464a   ; en la SAT
	ld l,a			;464b   ; x4
	ld h,000h		;464c
	add hl,hl			;464e
	add hl,hl			;464f
	ld de,06c00h		;4650   ; sus colores
	add hl,de			;4653
	call color_sprite		;4654   ; a 0x1C00
	ld hl,0c069h		;4657   ; quedan
	dec (hl)			;465a
	ret z			;465b
	call sprite_libre		;465c   ; otro libre
	jr c,no_nace		;465f
	ex de,hl			;4661
	ld (ix+020h),b		;4662   ; su numero
	ld hl,(0422bh)		;4665
	inc hl			;4668
	inc hl			;4669
	ld a,(hl)			;466a
	inc hl			;466b
	ld (0422bh),hl		;466c
	ld (de),a			;466f   ; en la SAT
	ld l,a			;4670
	ld h,000h		;4671
	add hl,hl			;4673
	add hl,hl			;4674
	ld de,06c00h		;4675   ; sus colores
	add hl,de			;4678
	call color_sprite		;4679   ; a 0x1C00
	ld hl,0c069h		;467c   ; quedan
	dec (hl)			;467f
	ret z			;4680
	call sprite_libre		;4681
	jr c,no_nace		;4684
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
	call color_sprite		;469e
	ld hl,0c069h		;46a1
	dec (hl)			;46a4
	ret z			;46a5
	call sprite_libre		;46a6
	jr c,no_nace		;46a9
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
	call color_sprite		;46c3
	ld hl,0c069h		;46c6
	dec (hl)			;46c9
	ret			;46ca
no_nace:		; Sin sprites: el objeto se borra
	ld (ix+000h),000h		;46cb   ; borrado
	ret			;46cf
cambia_cuadro:		; El cuadro nuevo: los patrones y los colores de cada sprite
	call lee_cuadro		;46d0   ; el cuadro
	ld a,(ix+01fh)		;46d3   ; el primero
	call patron_y_color		;46d6
	ret z			;46d9
	ld a,(ix+020h)		;46da   ; el segundo
	call patron_y_color		;46dd
	ret z			;46e0
	ld a,(ix+021h)		;46e1   ; el tercero
	call patron_y_color		;46e4
	ret z			;46e7
	ld a,(ix+022h)		;46e8   ; el cuarto
	call patron_y_color		;46eb
	ret			;46ee
cambia_patrones:		; El cuadro nuevo: solo los patrones
	call lee_cuadro		;46ef   ; el cuadro
	ld a,(ix+01fh)		;46f2   ; el primero
	call patron_sprite		;46f5
	ld hl,0c069h		;46f8   ; quedan
	dec (hl)			;46fb
	ret z			;46fc
	ld a,(ix+020h)		;46fd   ; el segundo
	call patron_sprite		;4700
	ld hl,0c069h		;4703
	dec (hl)			;4706
	ret z			;4707
	ld a,(ix+021h)		;4708   ; el tercero
	call patron_sprite		;470b
	ld hl,0c069h		;470e
	dec (hl)			;4711
	ret z			;4712
	ld a,(ix+022h)		;4713   ; el cuarto
	call patron_sprite		;4716
	ld hl,0c069h		;4719
	dec (hl)			;471c
	ret			;471d
lee_cuadro:		; +19 y la cuenta = cuantos sprites del cuadro; 0x422B = sus ternas
	ld l,(ix+007h)		;471e   ; el cuadro
	ld h,(ix+008h)		;4721
	ld de,00005h		;4724   ; +5
	add hl,de			;4727
	ld a,(hl)			;4728
	ld (ix+019h),a		;4729   ; cuantos
	ld (0c069h),a		;472c
	inc hl			;472f   ; las ternas
	ld (0422bh),hl		;4730
	ret			;4733
patron_y_color:		; El patron del sprite A y sus colores
	call patron_sprite		;4734   ; el patron
	ld l,a			;4737
	ld h,000h		;4738
	add hl,hl			;473a   ; x4
	add hl,hl			;473b
	ld de,06c00h		;473c   ; colores
	add hl,de			;473f
	call color_sprite		;4740   ; a 0x1C00
	ld hl,0c069h		;4743   ; quedan
	dec (hl)			;4746
	ret			;4747
patron_sprite:		; El patron de la terna siguiente al sprite A
	ld b,a			;4748
	call sat_color		;4749   ; su byte de patron
	ex de,hl			;474c
	ld hl,(0422bh)		;474d   ; la terna
	inc hl			;4750
	inc hl			;4751
	ld a,(hl)			;4752
	inc hl			;4753
	ld (0422bh),hl		;4754
	ld (de),a			;4757   ; el patron
	ret			;4758
objetos_guion:		; Gancho: los 7 objetos de 0x6864 (explosiones y objetos) con su guion
	ld ix,06864h		;4759   ; la tabla
	ld a,007h		;475d   ; 7
	ld de,00028h		;475f
	jp guiones		;4762   ; sus guiones
coge_objeto:		; La nave coge un objeto (+1D): 0 velocidad, 1 arma, 2 energia, 3 bomba, 4 todo a como al empezar
	ld (ix+000h),000h		;4765   ; el objeto se acaba
	ld a,(ix+01dh)		;4769   ; que es
	and 007h		;476c
	or a			;476e   ; 0
	jr z,coge_velocidad		;476f
	cp 001h		;4771   ; 1
	jr z,coge_arma		;4773
	cp 002h		;4775   ; 2
	jr z,coge_energia		;4777
	cp 003h		;4779   ; 3
	jp z,coge_bomba		;477b
	cp 004h		;477e   ; 4
	jp z,coge_nada		;4780
	ret			;4783
coge_velocidad:		; Velocidad: cada tres, la nave una mas rapida (0x64DC - 1) y otros 90 segundos
	ld a,030h		;4784   ; efecto 0x30
	call toca_efecto		;4786
	ei			;4789
	ld a,(064dch)		;478a   ; la velocidad
	cp 001h		;478d   ; ya la mas rapida
	ret z			;478f
	ld hl,06537h		;4790   ; de tres en tres
	dec (hl)			;4793
	ret nz			;4794
	ld (hl),003h		;4795   ; otra vez tres
	ld a,05ah		;4797   ; 90 segundos
	ld (0653ah),a		;4799
	ld hl,064dch		;479c   ; mas rapida
	dec (hl)			;479f
	ld a,001h		;47a0   ; al marcador
	ld (0653ch),a		;47a2
	ld a,03eh		;47a5   ; efecto 0x3E
	call toca_efecto		;47a7
	ret			;47aa
coge_arma:		; Arma: la barra 0x6538 baja 2; a 0, el arma sube un nivel (hasta 4): con la 3 sale el primer companero y con la 4 el segundo
	ld a,030h		;47ab   ; efecto 0x30
	call toca_efecto		;47ad
	ei			;47b0
	ld a,(0699ah)		;47b1   ; el arma
	cp 004h		;47b4   ; ya la 4
	ret z			;47b6
	ld a,001h		;47b7   ; al marcador
	ld (0653bh),a		;47b9
	ld hl,06538h		;47bc   ; la barra
	dec (hl)			;47bf
	jr z,sube_arma		;47c0   ; llena
	dec (hl)			;47c2   ; - 2
	ret nz			;47c3
sube_arma:		; El arma siguiente
	ld (hl),006h		;47c4   ; la barra de nuevo
	ld a,0ffh		;47c6   ; 255 disparos
	ld (06539h),a		;47c8
	ld hl,0699ah		;47cb   ; el arma
	inc (hl)			;47ce
	ld a,(hl)			;47cf   ; cual
	cp 003h		;47d0   ; la 3
	jr nz,arma4		;47d2
	ld a,001h		;47d4   ; el primer companero
	ld (064dfh),a		;47d6
	jr arma_pide_marcador		;47d9
arma4:
	cp 004h		;47db   ; la 4
	jr nz,arma_pide_marcador		;47dd
	ld a,001h		;47df   ; el segundo companero
	ld (064e0h),a		;47e1
arma_pide_marcador:
	ld a,001h		;47e4   ; al marcador
	ld (0653eh),a		;47e6
	ld a,035h		;47e9   ; efecto 0x35
	call toca_efecto		;47eb
	ret			;47ee
coge_energia:		; Energia: cada tres, la energia 0x6989 + 1 (hasta 5)
	ld a,030h		;47ef   ; efecto 0x30
	call toca_efecto		;47f1
	ei			;47f4
	ld a,(06989h)		;47f5   ; la energia
	cp 005h		;47f8   ; llena
	ret z			;47fa
	ld hl,06536h		;47fb   ; de tres en tres
	dec (hl)			;47fe
	ret nz			;47ff
	ld a,003h		;4800
	ld (hl),a			;4802
	ld hl,06989h		;4803   ; + 1
	inc (hl)			;4806
	ld a,001h		;4807   ; al marcador
	ld (0653dh),a		;4809
	ld a,038h		;480c   ; efecto 0x38
	call toca_efecto		;480e
	ret			;4811
coge_bomba:		; Bomba: todos los enemigos explotan
	call explotan_todos		;4812   ; todos
	ret			;4815
explotan_todos:		; Los 20 objetos desde 0x6544 que no esten muriendo ni sean jefes mueren
	ld ix,06544h		;4816   ; los enemigos
	ld b,014h		;481a   ; 20
	ld de,00028h		;481c
explotan_bucle:
	push de			;481f
	push bc			;4820
	ld a,(ix+000h)		;4821   ; vivo
	or a			;4824
	jr z,explotan_siguiente		;4825
	and 044h		;4827   ; ya muriendo o especial
	jr nz,explotan_siguiente		;4829
	ld a,(ix+016h)		;482b   ; jefe o duro
	and 0c0h		;482e
	jr nz,explotan_siguiente		;4830
	call muere		;4832   ; muere
explotan_siguiente:
	pop bc			;4835   ; el siguiente
	pop de			;4836
	add ix,de		;4837
	djnz explotan_bucle		;4839   ; 20
	ret			;483b
coge_nada:		; Todo como al empezar: velocidad 5, arma 0, barras llenas, sin companeros
	ld a,005h		;483c   ; la mas lenta
	ld (064dch),a		;483e
	xor a			;4841   ; arma 0
	ld (0699ah),a		;4842
	ld a,003h		;4845   ; cuenta de velocidad
	ld (06537h),a		;4847
	ld a,006h		;484a   ; barra
	ld (06538h),a		;484c
	ld a,001h		;484f   ; todo al marcador
	ld (0653ch),a		;4851
	ld (0653eh),a		;4854
	ld (0653bh),a		;4857
	ld (064e1h),a		;485a   ; companeros fuera
	ld (064e2h),a		;485d
	ld a,002h		;4860   ; efecto 2
	call toca_efecto		;4862
	ret			;4865
suelta_objeto:		; Un objeto para coger nace en BC (plantilla 0x5A0D): el tipo A: 0-2 al azar, 3 (cuadro 0x0F) o 4 (0x14)
	push af			;4866
	push bc			;4867
	call hueco_objeto		;4868   ; hueco
	jr c,suelta_no		;486b   ; no hay
	push hl			;486d   ; IY = el objeto
	pop iy		;486e
	ex de,hl			;4870
	ld hl,05a0dh		;4871   ; la plantilla
	ld bc,00011h		;4874
	ldir		;4877   ; copiada
	pop bc			;4879
	call pon_sitio		;487a   ; la posicion
	pop af			;487d
	ld b,a			;487e
	or a			;487f   ; 0, 1 o 2: al azar
	jr z,objeto_azar		;4880
	cp 001h		;4882
	jr z,objeto_azar		;4884
	cp 002h		;4886
	jr z,objeto_azar		;4888
	ld e,00fh		;488a   ; el 3
	cp 003h		;488c
	jr z,objeto_tipo		;488e
	ld e,014h		;4890   ; el 4
	cp 004h		;4892
	jr z,objeto_tipo		;4894
	ret			;4896
suelta_no:		; Sin hueco
	pop bc			;4897
	pop af			;4898
	scf			;4899   ; acarreo
	ret			;489a
hueco_objeto:		; HL = un hueco de los 7 de 0x6864; acarreo si no hay
	ld hl,06864h		;489b   ; la tabla
	ld de,00028h		;489e
	ld b,007h		;48a1   ; 7
hueco_objeto_bucle:
	ld a,(hl)			;48a3   ; libre
	or a			;48a4
	ret z			;48a5
	add hl,de			;48a6
	djnz hueco_objeto_bucle		;48a7
	scf			;48a9
	ret			;48aa
objeto_azar:		; Al azar de 100: 3 % bomba (0x0F), 3 % nada (0x14), 34 % velocidad (0), 30 % arma (5), 30 % energia (0x0A)
	ld a,064h		;48ab   ; de 100
	call azar		;48ad
	ld e,00fh		;48b0   ; bomba
	cp 003h		;48b2   ; menos de 3
	jr c,objeto_tipo		;48b4
	ld e,014h		;48b6   ; todo como al empezar
	cp 006h		;48b8   ; menos de 6
	jr c,objeto_tipo		;48ba
	ld e,000h		;48bc   ; velocidad
	cp 028h		;48be   ; menos de 40
	jr c,objeto_tipo		;48c0
	ld e,005h		;48c2   ; arma
	cp 046h		;48c4   ; menos de 70
	jr c,objeto_tipo		;48c6
	ld e,00ah		;48c8   ; energia
	jr objeto_tipo		;48ca
objeto_tipo:		; La entrada E de la tabla 0x48EC: cuadro, guion y tipo
	ld d,000h		;48cc
	ld hl,048ech		;48ce   ; la tabla
	add hl,de			;48d1
	ld e,(hl)			;48d2   ; el cuadro
	inc hl			;48d3
	ld d,(hl)			;48d4
	inc hl			;48d5
	ld (iy+007h),e		;48d6
	ld (iy+008h),d		;48d9
	ld e,(hl)			;48dc   ; el guion
	inc hl			;48dd
	ld d,(hl)			;48de
	inc hl			;48df
	ld (iy+001h),e		;48e0
	ld (iy+002h),d		;48e3
	ld a,(hl)			;48e6   ; el tipo
	ld (iy+01dh),a		;48e7
	or a			;48ea
	ret			;48eb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x48ec..0x4905  (25 bytes)

; ----------------------------------------------------------------------
; Los cinco objetos: cuadro, guion y tipo (0..4)
; ----------------------------------------------------------------------
DATA_48EC:
	defb 03dh,05bh,062h,05ch,020h,04fh,05bh,07ah,05ch,021h,046h,05bh,06eh,05ch,022h,058h	; 48ec  =[b\ O[z\!F[n\"X
	defb 05bh,089h,05ch,023h,061h,05bh,089h,05ch,024h	; 48fc  [.\#a[.\$

; ======================================================================
; CODIGO 0x4905..0x49f8  (243 bytes)
; ======================================================================


pon_sitio:		; Posicion BC (y la de antes) y las cuentas a 0
	ld (iy+004h),b		;4905   ; Y
	ld (iy+003h),c		;4908   ; X
	ld (iy+006h),b		;490b   ; las de antes
	ld (iy+005h),c		;490e
	ld (iy+015h),000h		;4911   ; cuentas a 0
	ld (iy+010h),000h		;4915
	ld (iy+017h),000h		;4919
	ld (iy+016h),000h		;491d
	ret			;4921
objetos_cero2:		; Los 7 objetos de 0x6864 a cero
	ld bc,00007h		;4922   ; 7 x 40
	ld de,00028h		;4925
	call multiplica16		;4928
	dec hl			;492b
	dec hl			;492c
	ld b,h			;492d
	ld c,l			;492e
	ld hl,06864h		;492f   ; a cero
	ld de,06865h		;4932
	ld (hl),000h		;4935
	ldir		;4937
	ret			;4939
dano:		; La bala IY toca al objeto IX: si no es invulnerable (+0 bit 6), la fuerza de la bala (+0E) menos su blindaje (+0F) se resta de su vida (+0D); a 0, muere
	ld a,(ix+000h)		;493a   ; invulnerable
	and 040h		;493d
	ret nz			;493f
	ld a,(iy+01dh)		;4940   ; la bala
	cp 004h		;4943
	jr z,dano_resta		;4945   ; (sin efecto)
dano_resta:
	ld a,(iy+00eh)		;4947   ; la fuerza
	sub (ix+00fh)		;494a   ; - blindaje
	ret c			;494d   ; nada
	ret z			;494e
	ld b,a			;494f
	ld a,(ix+00dh)		;4950   ; la vida
	sub b			;4953   ; - dano
	jp z,muere		;4954   ; muerto
	jp c,muere		;4957
	jr dano_vive		;495a
dano_vive:		; Herido: parpadea y efecto 0x2D
	ld (ix+00dh),a		;495c   ; la vida
	xor a			;495f   ; la cuenta del parpadeo
	ld (ix+018h),a		;4960
	set 5,(ix+000h)		;4963   ; parpadea
	ld a,02dh		;4967   ; efecto 0x2D
	call toca_efecto		;4969
	ei			;496c
	ret			;496d
muere:		; El objeto muere: su guion de muerte (tabla 0x7002 del STG por +0A), estado de muerte y cuentas a 0
	ld a,(ix+00ah)		;496e   ; su tipo de muerte
	add a,a			;4971
	ld e,a			;4972
	ld d,000h		;4973
	ld hl,07002h		;4975   ; la tabla del STG
	add hl,de			;4978
	ld e,(hl)			;4979   ; su guion
	inc hl			;497a
	ld d,(hl)			;497b
	di			;497c
	ld (ix+001h),e		;497d   ; al objeto
	ld (ix+002h),d		;4980
	set 2,(ix+000h)		;4983   ; muriendo
	res 5,(ix+000h)		;4987   ; sin parpadeo
	ld (ix+015h),000h		;498b   ; cuentas a 0
	ld (ix+010h),000h		;498f
	ld (ix+009h),001h		;4993   ; cada cuadro
	ld (ix+017h),000h		;4997
	ret			;499b
parpadeo_fin:		; Tras 10 cuadros deja de parpadear
	ld a,(ix+018h)		;499c   ; la cuenta
	cp 00ah		;499f
	ret c			;49a1
	res 5,(ix+000h)		;49a2   ; se acabo
	ret			;49a6
nave_tocada:		; La nave IY tocada por el objeto IX: su energia (+0D) menos la fuerza del objeto (+0E); a 0, muere (nadie llama aqui por nombre: va por tabla)
	ld a,(iy+00dh)		;49a7   ; la energia
	sub (ix+00eh)		;49aa   ; - la fuerza
	jr z,nave_muere		;49ad   ; muere
	jr c,nave_muere		;49af
	ld (iy+00dh),a		;49b1   ; la energia
	xor a			;49b4   ; la cuenta del parpadeo
	ld (iy+018h),a		;49b5
	set 5,(iy+000h)		;49b8   ; parpadea
	ld a,001h		;49bc   ; al marcador
	ld (0653dh),a		;49be
	ld a,028h		;49c1   ; efecto 0x28
	call toca_efecto		;49c3
	ei			;49c6
	ret			;49c7
nave_muere:		; La nave muere: energia 0, calla la musica, su guion de explosion (0x5CA8), y la partida acaba (0x6541; 8 segundos hasta continuar)
	xor a			;49c8   ; energia 0
	ld (iy+00dh),a		;49c9
	set 2,(iy+000h)		;49cc   ; muriendo
	ld a,001h		;49d0   ; al marcador
	ld (0653dh),a		;49d2
	call 0c006h		;49d5   ; PSG: calla
	di			;49d8
	set 4,(iy+016h)		;49d9   ; con guion
	ld hl,05ca8h		;49dd   ; el guion de explosion
	ld (0697dh),hl		;49e0
	ei			;49e3
	ld a,001h		;49e4   ; se acabo la partida
	ld (06541h),a		;49e6
	ld a,008h		;49e9   ; 8 segundos
	ld (064d3h),a		;49eb
	xor a			;49ee   ; la cuenta
	ld (0cffbh),a		;49ef
	ld a,0c9h		;49f2   ; el gancho 0x3198 (disparo) fuera
	ld (0c030h),a		;49f4
	ret			;49f7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x49f8..0x49fc  (4 bytes)

; ----------------------------------------------------------------------
; Sin uso: call 0x3018; ret
; ----------------------------------------------------------------------
DATA_49F8:
	defb 0cdh,018h,030h,0c9h	; 49f8

; ======================================================================
; CODIGO 0x49fc..0x4a53  (87 bytes)
; ======================================================================


fin_parpadeo_nave:		; Con la nave +18 >= 0x80, deja de parpadear
	ld a,(06994h)		;49fc   ; la cuenta
	cp 080h		;49ff
	ret c			;4a01
	ld hl,0697ch		;4a02   ; la nave
	res 5,(hl)		;4a05   ; sin parpadeo
	ret			;4a07
choques_todos:		; Cada 3 cuadros: los objetos para coger contra la nave, y los 20 objetos de 0x6544 contra la nave y sus balas (de fondo o de sprites)
	ld a,(0697ch)		;4a08   ; la nave
	and 004h		;4a0b   ; muriendo: nada
	ret nz			;4a0d
	call fin_parpadeo_nave		;4a0e   ; fin del parpadeo
	call choques_coger		;4a11   ; los objetos para coger
	ld ix,06544h		;4a14   ; los enemigos
	ld a,014h		;4a18   ; 20
	ld de,00028h		;4a1a
	ld (04a55h),a		;4a1d   ; cuenta
	ld (04a53h),de		;4a20
choques_bucle:
	ld a,(ix+000h)		;4a24   ; vivo
	or a			;4a27   ; libre
	jr z,choques_siguiente		;4a28
	ld b,a			;4a2a
	and 004h		;4a2b   ; muriendo
	jr nz,choques_siguiente		;4a2d
	ld hl,choques_siguiente		;4a2f   ; vuelve a 0x4A46
	push hl			;4a32
	ld a,b			;4a33
	bit 5,a		;4a34   ; parpadeando
	jp nz,parpadeo_fin		;4a36
	and 003h		;4a39   ; el tipo
	cp 001h		;4a3b   ; de fondo
	jp z,choques_fondo		;4a3d
	cp 002h		;4a40   ; de sprites
	jp z,choques_sprite		;4a42
	pop hl			;4a45
choques_siguiente:
	ld de,(04a53h)		;4a46   ; el siguiente
	add ix,de		;4a4a
	ld hl,04a55h		;4a4c   ; cuantos quedan
	dec (hl)			;4a4f
	jr nz,choques_bucle		;4a50
	ret			;4a52

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4a53..0x4a56  (3 bytes)

; ----------------------------------------------------------------------
; El paso y la cuenta
; ----------------------------------------------------------------------
DATA_4A53:
	defb 000h,000h,000h	; 4a53

; ======================================================================
; CODIGO 0x4a56..0x4a73  (29 bytes)
; ======================================================================


choques_coger:		; Los 7 objetos de 0x6864 contra la nave
	ld ix,06864h		;4a56   ; la tabla
	ld a,007h		;4a5a   ; 7
	ld de,00028h		;4a5c
	ld (04a55h),a		;4a5f
	ld (04a53h),de		;4a62
L_4A66:
	ld a,(ix+000h)		;4a66   ; vivo
	or a			;4a69
	jr z,$+10		;4a6a
	ld hl,04a74h		;4a6c   ; vuelve a 0x4A74
	push hl			;4a6f
	jp coger_nave		;4a70   ; contra la nave

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4a73..0x4a74  (1 bytes)
DATA_4A73:
	defb 0e1h	; 4a73

; ======================================================================
; CODIGO 0x4a74..0x4a9f  (43 bytes)
; ======================================================================


choques_coger_sig:
	ld de,(04a53h)		;4a74   ; el siguiente
	add ix,de		;4a78
	ld hl,04a55h		;4a7a   ; cuantos quedan
	dec (hl)			;4a7d
	jr nz,$-24		;4a7e
	ret			;4a80
coger_nave:		; Contra la nave (IY)
	ld iy,0697ch		;4a81   ; la nave
	ld a,001h		;4a85   ; una
	ld de,00028h		;4a87
	ld (04af9h),a		;4a8a
	ld (04af7h),de		;4a8d
coger_nave_bucle:
	di			;4a91
	ld a,(iy+000h)		;4a92   ; viva
	or a			;4a95
	jr z,$+10		;4a96
	ld hl,04aa0h		;4a98   ; vuelve a 0x4AA0
	push hl			;4a9b
	jp choque_coger		;4a9c   ; la toca

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4a9f..0x4aa0  (1 bytes)

; ----------------------------------------------------------------------
; (pop de la vuelta)
; ----------------------------------------------------------------------
DATA_4A9F:
	defb 0e1h	; 4a9f

; ======================================================================
; CODIGO 0x4aa0..0x4af7  (87 bytes)
; ======================================================================


coger_nave_sig:
	ei			;4aa0
	ld de,(04af7h)		;4aa1   ; el siguiente
	add iy,de		;4aa5
	ld hl,04af9h		;4aa7   ; cuantos
	dec (hl)			;4aaa
	jr nz,$-26		;4aab
	ret			;4aad
choques_fondo:		; Un objeto de fondo contra la nave y las 4 balas (si la nave parpadea, solo las balas)
	or a			;4aae
	ld a,(0697ch)		;4aaf   ; la nave
	bit 5,a		;4ab2   ; parpadeando
	call nz,fin_parpadeo_nave		;4ab4
	jr c,choques_fondo_balas		;4ab7   ; solo las balas
	ld iy,0697ch		;4ab9   ; la nave
	ld a,005h		;4abd   ; y las 4 balas
	jr choques_fondo_cuenta		;4abf
choques_fondo_balas:
	ld iy,069a4h		;4ac1   ; las balas
	ld a,004h		;4ac5   ; 4
choques_fondo_cuenta:
	ld de,00028h		;4ac7   ; de 40 en 40
	ld (04af9h),a		;4aca   ; cuantos
	ld (04af7h),de		;4acd
choques_fondo_bucle:
	di			;4ad1
	ld a,(iy+000h)		;4ad2   ; viva
	or a			;4ad5
	jr z,choques_fondo_sig		;4ad6
	ld hl,choques_fondo_sig		;4ad8   ; vuelve a 0x4AE9
	push hl			;4adb
	and 003h		;4adc   ; su tipo
	cp 001h		;4ade   ; de fondo
	jp z,choque_ff		;4ae0
	cp 002h		;4ae3   ; de sprites
	jp z,choque_sf		;4ae5
	pop hl			;4ae8
choques_fondo_sig:
	ei			;4ae9
	ld de,(04af7h)		;4aea   ; la siguiente
	add iy,de		;4aee
	ld hl,04af9h		;4af0   ; cuantas
	dec (hl)			;4af3
	jr nz,choques_fondo_bucle		;4af4
	ret			;4af6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4af7..0x4afa  (3 bytes)

; ----------------------------------------------------------------------
; El paso y la cuenta
; ----------------------------------------------------------------------
DATA_4AF7:
	defb 000h,000h,000h	; 4af7

; ======================================================================
; CODIGO 0x4afa..0x4b43  (73 bytes)
; ======================================================================


choques_sprite:		; Un objeto de sprites contra la nave y las balas
	or a			;4afa
	ld a,(0697ch)		;4afb   ; la nave
	bit 5,a		;4afe   ; parpadeando
	call nz,fin_parpadeo_nave		;4b00
	jr c,choques_sprite_balas		;4b03   ; solo las balas
	ld iy,0697ch		;4b05   ; la nave
	ld a,005h		;4b09   ; y las 4 balas
	jr choques_sprite_cuenta		;4b0b
choques_sprite_balas:
	ld iy,069a4h		;4b0d   ; las balas
	ld a,004h		;4b11
choques_sprite_cuenta:
	ld de,00028h		;4b13   ; de 40 en 40
	ld (04b45h),a		;4b16   ; cuantos
	ld (04b43h),de		;4b19
choques_sprite_bucle:
	di			;4b1d
	ld a,(iy+000h)		;4b1e   ; viva
	or a			;4b21
	jr z,choques_sprite_sig		;4b22
	ld hl,choques_sprite_sig		;4b24   ; vuelve a 0x4B35
	push hl			;4b27
	and 003h		;4b28   ; su tipo
	cp 001h		;4b2a   ; de fondo
	jp z,choque_fs		;4b2c
	cp 002h		;4b2f   ; de sprites
	jp z,choque_ss		;4b31
	pop hl			;4b34
choques_sprite_sig:
	ei			;4b35
	ld de,(04b43h)		;4b36   ; la siguiente
	add iy,de		;4b3a
	ld hl,04b45h		;4b3c   ; cuantas
	dec (hl)			;4b3f
	jr nz,choques_sprite_bucle		;4b40
	ret			;4b42

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4b43..0x4b47  (4 bytes)

; ----------------------------------------------------------------------
; El paso y la cuenta
; ----------------------------------------------------------------------
DATA_4B43:
	defb 000h,000h,000h,0c9h	; 4b43

; ======================================================================
; CODIGO 0x4b47..0x4d4d  (518 bytes)
; ======================================================================


caja:		; La caja de choque del cuadro HL (byte +4 -> tabla 0x61A0): DE = centro (dy, dx), BC = medio alto y ancho
	ld de,00004h		;4b47   ; +4
	add hl,de			;4b4a
	ld a,(hl)			;4b4b   ; la caja
	add a,a			;4b4c
	ld e,a			;4b4d
	ld d,000h		;4b4e
	ld hl,061a0h		;4b50   ; tabla de cajas
	add hl,de			;4b53
	ld e,(hl)			;4b54
	inc hl			;4b55
	ld d,(hl)			;4b56
	ex de,hl			;4b57
	ld e,(hl)			;4b58   ; el centro
	inc hl			;4b59
	ld d,(hl)			;4b5a
	inc hl			;4b5b
	ld c,(hl)			;4b5c   ; la mitad
	inc hl			;4b5d
	ld b,(hl)			;4b5e
	ret			;4b5f
choque_ss:		; Sprites contra sprites: las dos cajas en pixeles; si se tocan, el golpe y el dano
	ld l,(ix+007h)		;4b60   ; la caja del objeto
	ld h,(ix+008h)		;4b63
	call caja		;4b66
	ld a,(ix+004h)		;4b69   ; Y + dy - alto
	add a,d			;4b6c
	sub b			;4b6d
	ld h,a			;4b6e
	ld a,(ix+003h)		;4b6f   ; X + dx - ancho
	add a,e			;4b72
	sub c			;4b73
	ld l,a			;4b74
	sla b		;4b75   ; x2: el tamano entero
	sla c		;4b77
	exx			;4b79
	ld l,(iy+007h)		;4b7a   ; la caja de la nave o la bala
	ld h,(iy+008h)		;4b7d
	call caja		;4b80
	ld a,(iy+004h)		;4b83   ; Y
	add a,d			;4b86
	sub b			;4b87
	ld d,a			;4b88
	ld a,(iy+003h)		;4b89   ; X
	add a,e			;4b8c
	sub c			;4b8d
	ld e,a			;4b8e
	sla b		;4b8f   ; tamano
	sla c		;4b91
	push de			;4b93
	exx			;4b94
	pop de			;4b95
	call se_tocan		;4b96   ; se tocan
	ret nc			;4b99   ; no
	call golpe		;4b9a   ; el golpe segun quien
	call dano		;4b9d   ; el dano
	ret			;4ba0
choque_fs:		; Fondo (casillas x 8) contra sprite, en 16 bits
	ld l,(ix+007h)		;4ba1   ; la caja del objeto
	ld h,(ix+008h)		;4ba4
	call caja		;4ba7
	ld h,000h		;4baa
	ld a,(ix+004h)		;4bac   ; Y
	add a,d			;4baf   ; + dy
	jr nc,choque_fs_y		;4bb0
	inc h			;4bb2
choque_fs_y:
	sub b			;4bb3   ; - alto
	jr nc,choque_fs_y2		;4bb4
	dec h			;4bb6
choque_fs_y2:
	ld l,a			;4bb7
	inc h			;4bb8
	push hl			;4bb9
	ld h,000h		;4bba
	ld a,(ix+003h)		;4bbc   ; X
	add a,e			;4bbf   ; + dx
	jr nc,choque_fs_x		;4bc0
	inc h			;4bc2
choque_fs_x:
	sub c			;4bc3   ; - ancho
	jr nc,choque_fs_x2		;4bc4
	dec h			;4bc6
choque_fs_x2:
	ld l,a			;4bc7
	inc h			;4bc8
	push hl			;4bc9
	sla b		;4bca   ; tamano
	sla c		;4bcc
	exx			;4bce
	ld l,(iy+007h)		;4bcf   ; la caja de la bala
	ld h,(iy+008h)		;4bd2
	call caja		;4bd5
	ld h,000h		;4bd8
	ld l,(iy+004h)		;4bda   ; Y en casillas
	add hl,hl			;4bdd   ; x8
	add hl,hl			;4bde
	add hl,hl			;4bdf
	ld a,l			;4be0
	add a,d			;4be1   ; + dy
	jr nc,choque_fs_by		;4be2
	inc h			;4be4
choque_fs_by:
	sub b			;4be5   ; - alto
	jr nc,choque_fs_by2		;4be6
	dec h			;4be8
choque_fs_by2:
	ld l,a			;4be9
	push hl			;4bea
	ld h,000h		;4beb
	ld l,(iy+003h)		;4bed   ; X en casillas
	add hl,hl			;4bf0   ; x8
	add hl,hl			;4bf1
	add hl,hl			;4bf2
	ld a,l			;4bf3
	add a,e			;4bf4   ; + dx
	jr nc,choque_fs_bx		;4bf5
	inc h			;4bf7
choque_fs_bx:
	sub c			;4bf8   ; - ancho
	jr nc,choque_fs_bx2		;4bf9
	dec h			;4bfb
choque_fs_bx2:
	ld l,a			;4bfc
	ex de,hl			;4bfd
	sla b		;4bfe   ; tamano
	sla c		;4c00
	exx			;4c02
	pop de			;4c03
	exx			;4c04
	pop hl			;4c05
	exx			;4c06
	pop hl			;4c07
	call se_tocan16		;4c08   ; se tocan
	ret nc			;4c0b   ; no
	call golpe		;4c0c   ; el golpe
	call dano		;4c0f   ; el dano
	ret			;4c12
choque_sf:		; Sprite (objeto) contra fondo (bala), en 16 bits
	ld l,(ix+007h)		;4c13   ; la caja del objeto
	ld h,(ix+008h)		;4c16
	call caja		;4c19
	ld h,000h		;4c1c
	ld l,(ix+004h)		;4c1e   ; Y x 8
	add hl,hl			;4c21
	add hl,hl			;4c22
	add hl,hl			;4c23
	ld a,l			;4c24
	add a,d			;4c25   ; + dy
	jr nc,choque_sf_y		;4c26
	inc h			;4c28
choque_sf_y:
	sub b			;4c29   ; - alto
	jr nc,choque_sf_y2		;4c2a
	dec h			;4c2c
choque_sf_y2:
	ld l,a			;4c2d
	push hl			;4c2e
	ld h,000h		;4c2f
	ld l,(ix+003h)		;4c31   ; X x 8
	add hl,hl			;4c34
	add hl,hl			;4c35
	add hl,hl			;4c36
	ld a,l			;4c37
	add a,e			;4c38   ; + dx
	jr nc,choque_sf_x		;4c39
	inc h			;4c3b
choque_sf_x:
	sub c			;4c3c   ; - ancho
	jr nc,choque_sf_x2		;4c3d
	dec h			;4c3f
choque_sf_x2:
	ld l,a			;4c40
	push hl			;4c41
	sla b		;4c42   ; tamano
	sla c		;4c44
	exx			;4c46
	ld l,(iy+007h)		;4c47   ; la caja de la bala
	ld h,(iy+008h)		;4c4a
	call caja		;4c4d
	ld h,000h		;4c50
	ld a,(iy+004h)		;4c52   ; Y
	add a,d			;4c55   ; + dy
	jr nc,choque_sf_by		;4c56
	inc h			;4c58
choque_sf_by:
	sub b			;4c59   ; - alto
	jr nc,choque_sf_by2		;4c5a
	dec h			;4c5c
choque_sf_by2:
	ld l,a			;4c5d
	inc h			;4c5e
	push hl			;4c5f
	ld h,000h		;4c60
	ld a,(iy+003h)		;4c62   ; X
	add a,e			;4c65   ; + dx
	jr nc,choque_sf_bx		;4c66
	inc h			;4c68
choque_sf_bx:
	sub c			;4c69   ; - ancho
	jr nc,choque_sf_bx2		;4c6a
	dec h			;4c6c
choque_sf_bx2:
	ld l,a			;4c6d
	inc h			;4c6e
	ex de,hl			;4c6f
	sla b		;4c70   ; tamano
	sla c		;4c72
	exx			;4c74
	pop de			;4c75
	exx			;4c76
	pop hl			;4c77
	exx			;4c78
	pop hl			;4c79
	call se_tocan16		;4c7a   ; se tocan
	ret nc			;4c7d   ; no
	call golpe		;4c7e   ; el golpe
	call dano		;4c81   ; el dano
	ret			;4c84
choque_ff:		; Fondo contra fondo (los dos en casillas x 8)
	ld l,(ix+007h)		;4c85   ; la caja del objeto
	ld h,(ix+008h)		;4c88
	call caja		;4c8b
	ld h,000h		;4c8e
	ld l,(ix+004h)		;4c90   ; Y x 8
	add hl,hl			;4c93
	add hl,hl			;4c94
	add hl,hl			;4c95
	ld a,l			;4c96
	add a,d			;4c97   ; + dy
	jr nc,choque_ff_y		;4c98
	inc h			;4c9a
choque_ff_y:
	sub b			;4c9b   ; - alto
	jr nc,choque_ff_y2		;4c9c
	dec h			;4c9e
choque_ff_y2:
	ld l,a			;4c9f
	push hl			;4ca0
	ld h,000h		;4ca1
	ld l,(ix+003h)		;4ca3   ; X x 8
	add hl,hl			;4ca6
	add hl,hl			;4ca7
	add hl,hl			;4ca8
	ld a,l			;4ca9
	add a,e			;4caa   ; + dx
	jr nc,choque_ff_x		;4cab
	inc h			;4cad
choque_ff_x:
	sub c			;4cae   ; - ancho
	jr nc,choque_ff_x2		;4caf
	dec h			;4cb1
choque_ff_x2:
	ld l,a			;4cb2
	push hl			;4cb3
	sla b		;4cb4   ; tamano
	sla c		;4cb6
	exx			;4cb8
	ld l,(iy+007h)		;4cb9   ; la otra caja
	ld h,(iy+008h)		;4cbc
	call caja		;4cbf
	ld h,000h		;4cc2
	ld l,(iy+004h)		;4cc4   ; Y x 8
	add hl,hl			;4cc7
	add hl,hl			;4cc8
	add hl,hl			;4cc9
	ld a,l			;4cca
	add a,d			;4ccb   ; + dy
	jr nc,choque_ff_by		;4ccc
	inc h			;4cce
choque_ff_by:
	sub b			;4ccf   ; - alto
	jr nc,choque_ff_by2		;4cd0
	dec h			;4cd2
choque_ff_by2:
	ld l,a			;4cd3
	push hl			;4cd4
	ld h,000h		;4cd5
	ld l,(iy+003h)		;4cd7   ; X x 8
	add hl,hl			;4cda
	add hl,hl			;4cdb
	add hl,hl			;4cdc
	ld a,l			;4cdd
	add a,e			;4cde   ; + dx
	jr nc,choque_ff_bx		;4cdf
	inc h			;4ce1
choque_ff_bx:
	sub c			;4ce2   ; - ancho
	jr nc,choque_ff_bx2		;4ce3
	dec h			;4ce5
choque_ff_bx2:
	ld l,a			;4ce6
	ex de,hl			;4ce7
	sla b		;4ce8   ; tamano
	sla c		;4cea
	exx			;4cec
	pop de			;4ced
	exx			;4cee
	pop hl			;4cef
	exx			;4cf0
	pop hl			;4cf1
	call se_tocan16		;4cf2   ; se tocan
	ret nc			;4cf5   ; no
	call golpe		;4cf6   ; el golpe
	call dano		;4cf9   ; el dano
	ret			;4cfc
choque_coger:		; Un objeto para coger (en casillas, dentro de la pantalla) contra la nave: si se tocan, lo coge
	ld l,(ix+007h)		;4cfd   ; su caja
	ld h,(ix+008h)		;4d00
	call caja		;4d03
	ld a,(ix+004h)		;4d06   ; Y
	cp 020h		;4d09   ; fuera por arriba
	ret c			;4d0b
	cp 040h		;4d0c   ; fuera por abajo
	ret nc			;4d0e
	add a,a			;4d0f   ; x8
	add a,a			;4d10
	add a,a			;4d11
	add a,d			;4d12   ; + dy - alto
	sub b			;4d13
	ld h,a			;4d14
	ld a,(ix+003h)		;4d15   ; X
	cp 020h		;4d18   ; fuera por la izquierda
	ret c			;4d1a
	cp 038h		;4d1b   ; fuera por la derecha
	ret nc			;4d1d
	add a,a			;4d1e   ; x8
	add a,a			;4d1f
	add a,a			;4d20
	add a,e			;4d21   ; + dx - ancho
	sub c			;4d22
	ld l,a			;4d23
	sla b		;4d24   ; tamano
	sla c		;4d26
	exx			;4d28
	ld l,(iy+007h)		;4d29   ; la caja de la nave
	ld h,(iy+008h)		;4d2c
	call caja		;4d2f
	ld a,(iy+004h)		;4d32   ; Y
	add a,d			;4d35
	sub b			;4d36
	ld d,a			;4d37
	ld a,(iy+003h)		;4d38   ; X
	add a,e			;4d3b
	sub c			;4d3c
	ld e,a			;4d3d
	sla b		;4d3e   ; tamano
	sla c		;4d40
	push de			;4d42
	exx			;4d43
	pop de			;4d44
	call se_tocan		;4d45   ; se tocan
	ret nc			;4d48   ; no
	call coge_objeto		;4d49   ; lo coge
	ret			;4d4c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4d4d..0x4d51  (4 bytes)

; ----------------------------------------------------------------------
; Sin uso
; ----------------------------------------------------------------------
DATA_4D4D:
	defb 000h,000h,000h,000h	; 4d4d

; ======================================================================
; CODIGO 0x4d51..0x4d5b  (10 bytes)
; ======================================================================


golpe:		; Lo que pasa a quien golpea segun su estado (+1D, tabla 0x4D5B): la nave pierde energia, la bala se acaba...
	ld a,(iy+01dh)		;4d51   ; el estado
	ld de,04d5bh		;4d54   ; la tabla
	call salta_tabla		;4d57
	ret			;4d5a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4d5b..0x4d9e  (67 bytes)

; ----------------------------------------------------------------------
; Tabla del golpe y sus rutinas (la bala desaparece si no atraviesa: +1D bit 6)
; ----------------------------------------------------------------------
DATA_4D5B:
	defb 06dh,04dh,078h,04dh,07fh,04dh,086h,04dh,08dh,04dh,094h,04dh,028h,000h,028h,000h	; 4d5b  mMxM.M.M.M.M(.(.
	defb 0a7h,049h,0ddh,0cbh,01dh,076h,020h,028h,0fdh,036h,000h,000h,0c9h,0ddh,0cbh,01dh	; 4d6b  .I...v (.6......
	defb 076h,020h,01dh,0c9h,0ddh,0cbh,01dh,076h,020h,016h,0c9h,0ddh,0cbh,01dh,076h,020h	; 4d7b  v .....v .....v
	defb 00fh,0c9h,0ddh,0cbh,01dh,076h,020h,008h,0c9h,0ddh,0cbh,01dh,076h,020h,001h,0c9h	; 4d8b  .....v .....v ..
	defb 0e1h,0e1h,0c9h	; 4d9b

; ======================================================================
; CODIGO 0x4d9e..0x4e2b  (141 bytes)
; ======================================================================


se_tocan:		; Acarreo si las cajas (H, L, B', C') y (D, E, B, C) se solapan, en 8 bits
	ld a,h			;4d9e   ; Y1 - Y2
	sub d			;4d9f
	jr c,se_tocan_y		;4da0   ; Y2 mas abajo
	exx			;4da2
	sub b			;4da3   ; - alto 2
	exx			;4da4
	jr nc,no_tocan		;4da5   ; lejos
	jr se_tocan_x		;4da7
se_tocan_y:
	neg		;4da9   ; Y2 - Y1
	sub b			;4dab   ; - alto 1
	jr nc,no_tocan		;4dac   ; lejos
	jr se_tocan_x		;4dae
se_tocan_x:
	ld a,l			;4db0   ; X1 - X2
	sub e			;4db1
	jr c,se_tocan_x2		;4db2   ; X2 a la derecha
	exx			;4db4
	sub c			;4db5   ; - ancho 2
	exx			;4db6
	jr nc,no_tocan		;4db7   ; lejos
	jr si_tocan		;4db9
se_tocan_x2:
	neg		;4dbb   ; X2 - X1
	sub c			;4dbd   ; - ancho 1
	jr nc,no_tocan		;4dbe   ; lejos
si_tocan:		; Acarreo: se tocan
	scf			;4dc0   ; se tocan
	ret			;4dc1
no_tocan:		; Sin acarreo
	or a			;4dc2   ; no
	ret			;4dc3
se_tocan16:		; Lo mismo en 16 bits (HL/DE las Y, HL'/DE' las X)
	or a			;4dc4
	sbc hl,de		;4dc5   ; Y1 - Y2
	jr c,se_tocan16_y		;4dc7   ; negativo
	inc h			;4dc9   ; mas de 255: lejos
	dec h			;4dca
	jr nz,no_tocan16b		;4dcb
	exx			;4dcd
	ld a,b			;4dce   ; alto 2
	exx			;4dcf
	sub l			;4dd0   ; - distancia
	jr c,no_tocan16b		;4dd1   ; lejos
	jr se_tocan16_x		;4dd3
se_tocan16_y:
	add hl,de			;4dd5
	ex de,hl			;4dd6
	or a			;4dd7
	sbc hl,de		;4dd8   ; Y2 - Y1
	inc h			;4dda   ; mas de 255: lejos
	dec h			;4ddb
	jr nz,no_tocan16b		;4ddc
	ld a,b			;4dde   ; alto 1
	sub l			;4ddf
	jr c,no_tocan16b		;4de0   ; lejos
	jr se_tocan16_x		;4de2
se_tocan16_x:
	exx			;4de4
	or a			;4de5
	sbc hl,de		;4de6   ; X1 - X2
	jr c,se_tocan16_x2		;4de8   ; negativo
	inc h			;4dea   ; mas de 255: lejos
	dec h			;4deb
	jr nz,no_tocan16		;4dec
	ld a,c			;4dee   ; ancho 2
	sub l			;4def
	jr c,no_tocan16		;4df0   ; lejos
	jr si_tocan16		;4df2
se_tocan16_x2:
	add hl,de			;4df4
	ex de,hl			;4df5
	or a			;4df6
	sbc hl,de		;4df7   ; X2 - X1
	inc h			;4df9   ; mas de 255
	dec h			;4dfa
	jr nz,no_tocan16		;4dfb
	exx			;4dfd
	ld a,c			;4dfe   ; ancho 1
	exx			;4dff
	sub l			;4e00
	jr c,no_tocan16		;4e01   ; lejos
	jr si_tocan16		;4e03
si_tocan16:		; Se tocan
	exx			;4e05
	scf			;4e06   ; se tocan
	ret			;4e07
no_tocan16:		; No
	exx			;4e08
	or a			;4e09   ; no
	ret			;4e0a
no_tocan16b:		; No
	or a			;4e0b   ; no
	ret			;4e0c
choques_mapa:		; La nave contra el mapa: su casilla y, segun la direccion de la palanca (0x64DB, tabla 0x4FF8), las casillas de delante
	ld de,(0697fh)		;4e0d   ; la nave
	srl e		;4e11   ; en casillas
	srl e		;4e13
	srl e		;4e15
	srl d		;4e17
	srl d		;4e19
	srl d		;4e1b
	ld (050ech),de		;4e1d   ; la casilla
	ld a,(064dbh)		;4e21   ; la direccion
	ld de,04ff8h		;4e24   ; la tabla por direccion
	call salta_tabla		;4e27
	ret			;4e2a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4e2b..0x4e48  (29 bytes)

; ----------------------------------------------------------------------
; Las comprobaciones por direccion
; ----------------------------------------------------------------------
DATA_4E2B:
	defb 016h,000h,01eh,0ffh,0c3h,00ah,050h,016h,001h,01eh,000h,0c3h,00ah,050h,016h,000h	; 4e2b  ......P......P..
	defb 01eh,001h,0c3h,00ah,050h,016h,0ffh,01eh,000h,0c3h,00ah,050h,0c9h	; 4e3b  ....P......P.

; ======================================================================
; CODIGO 0x4e48..0x4e78  (48 bytes)
; ======================================================================


	ld de,(050ech)		;4e48   ; la casilla de la nave
	dec d			;4e4c   ; arriba a la izquierda
	dec e			;4e4d
	call casilla		;4e4e   ; del mapa
	or a			;4e51
	jr z,choque_arriba		;4e52   ; vacia
	ld hl,0fb12h		;4e54   ; el limite duro
	cp (hl)			;4e57
	jr nc,choque_arriba		;4e58
	ld de,00000h		;4e5a   ; sin moverse
	jp nave_vuelve		;4e5d
choque_arriba:		; La casilla de encima de la nave: si es dura (no 0 y menor que 0xFB12), la nave vuelve a donde estaba
	ld de,(050ech)		;4e60   ; la casilla de la nave
	dec e			;4e64   ; la de encima
	call casilla		;4e65   ; del mapa
	or a			;4e68   ; vacia
	jr z,choque_no		;4e69
	ld hl,0fb12h		;4e6b   ; el limite duro
	cp (hl)			;4e6e
	jr nc,choque_no		;4e6f   ; blanda
	ld de,00000h		;4e71   ; sin moverse
	jp nave_vuelve		;4e74
choque_no:		; ret
	ret			;4e77   ; nada

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4e78..0x500a  (402 bytes)

; ----------------------------------------------------------------------
; Las otras direcciones (casillas de delante segun la palanca)
; ----------------------------------------------------------------------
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


nave_vuelve:		; La nave en su posicion de antes + DE; si queda fuera, el borde
	ld a,(ix+005h)		;500a   ; X de antes
	add a,e			;500d   ; + paso
	ld (ix+003h),a		;500e
	ld a,(ix+006h)		;5011   ; Y de antes
	add a,d			;5014   ; + paso
	ld (ix+004h),a		;5015
	call borde		;5018   ; dentro
	or a			;501b
	ret z			;501c
	jp nave_atras		;501d
aplastada:		; El scroll empuja a la nave: si esta metida en el fondo, el scroll la arrastra; si con eso sale de la pantalla, muere aplastada (y el scroll se para)
	ld a,(0697ch)		;5020   ; la nave
	or a			;5023   ; no esta
	ret z			;5024
	and 004h		;5025   ; muriendo
	ret nz			;5027
	call metida		;5028   ; metida en el fondo
	ret nc			;502b   ; no
	call arrastra		;502c   ; arrastrada por el scroll
	push ix		;502f
	ld ix,0697ch		;5031   ; la nave
	call borde		;5035   ; dentro
	pop ix		;5038
	or a			;503a
	ret z			;503b   ; si: nada
	ld a,(06377h)		;503c   ; la direccion del scroll
	add a,a			;503f
	ld e,a			;5040
	ld d,000h		;5041
	ld hl,0506bh		;5043   ; la tabla de empujes
	add hl,de			;5046
	ld e,(hl)			;5047
	inc hl			;5048
	ld d,(hl)			;5049
	ld a,(ix+006h)		;504a   ; Y de antes
	add a,d			;504d   ; + empuje
	ld (ix+004h),a		;504e
	ld a,(ix+005h)		;5051   ; X de antes
	add a,e			;5054   ; + empuje
	ld (ix+003h),a		;5055
	push iy		;5058
	ld iy,0697ch		;505a
	xor a			;505e   ; scroll parado
	ld (064e7h),a		;505f
	ld (0fb18h),a		;5062   ; musica libre
	call nave_muere		;5065   ; muere
	pop iy		;5068
	ret			;506a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x506b..0x507d  (18 bytes)

; ----------------------------------------------------------------------
; Empuje por direccion del scroll (dy, dx)
; ----------------------------------------------------------------------
DATA_506B:
	defb 000h,000h,0f8h,000h,0f8h,008h,000h,008h,008h,008h,008h,000h,008h,0f8h,000h,0f8h	; 506b  ................
	defb 0f8h,0f8h	; 507b

; ======================================================================
; CODIGO 0x507d..0x50ec  (111 bytes)
; ======================================================================


arrastra:		; La nave se mueve con el scroll (tabla 0x6B11 por la direccion 0x6377)
	ld a,(06377h)		;507d   ; la direccion del scroll
	add a,a			;5080
	ld e,a			;5081
	ld d,000h		;5082
	ld hl,06b11h		;5084   ; la tabla
	add hl,de			;5087
	ld d,(hl)			;5088   ; dy
	inc hl			;5089
	ld e,(hl)			;508a   ; dx
	ld a,(0697fh)		;508b   ; X
	add a,e			;508e   ; + dx
	ld (0697fh),a		;508f
	ld a,(06980h)		;5092   ; Y
	add a,d			;5095   ; + dy
	ld (06980h),a		;5096
	ret			;5099
metida:		; Acarreo si alguna de las cuatro casillas de la nave es dura
	ld de,(0697fh)		;509a   ; la nave
	srl e		;509e   ; en casillas
	srl e		;50a0
	srl e		;50a2
	srl d		;50a4
	srl d		;50a6
	srl d		;50a8
	ld (050ech),de		;50aa   ; la casilla
	dec d			;50ae   ; arriba a la izquierda
	dec e			;50af
	call casilla		;50b0   ; del mapa
	or a			;50b3   ; vacia
	jr z,metida2		;50b4
	ld hl,0fb12h		;50b6   ; el limite duro
	cp (hl)			;50b9
	ret c			;50ba   ; dura
metida2:
	ld de,(050ech)		;50bb
	dec e			;50bf   ; arriba
	call casilla		;50c0   ; del mapa
	or a			;50c3
	jr z,metida3		;50c4
	ld hl,0fb12h		;50c6   ; el limite
	cp (hl)			;50c9
	ret c			;50ca   ; dura
metida3:
	ld de,(050ech)		;50cb
	dec d			;50cf   ; a la izquierda
	call casilla		;50d0   ; del mapa
	or a			;50d3
	jr z,metida4		;50d4
	ld hl,0fb12h		;50d6   ; el limite
	cp (hl)			;50d9
	ret c			;50da   ; dura
metida4:
	ld de,(050ech)		;50db
	call casilla		;50df   ; la suya
	or a			;50e2
	jr z,libre_fondo		;50e3
	ld hl,0fb12h		;50e5   ; el limite
	cp (hl)			;50e8
	ret c			;50e9   ; dura
libre_fondo:		; Sin acarreo
	or a			;50ea   ; no
	ret			;50eb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x50ec..0x50ee  (2 bytes)

; ----------------------------------------------------------------------
; La casilla de la nave
; ----------------------------------------------------------------------
DATA_50EC:
	defb 000h,000h	; 50ec

; ======================================================================
; CODIGO 0x50ee..0x5172  (132 bytes)
; ======================================================================


choque_fondo:		; El objeto contra el mapa segun su tipo
	xor a			;50ee   ; no choca
	ld (064e4h),a		;50ef
	ld a,(ix+000h)		;50f2   ; el tipo
	and 003h		;50f5
	cp 001h		;50f7   ; de fondo
	jp z,bala_fondo		;50f9
	cp 002h		;50fc   ; de sprites
	jp z,sprite_fondo		;50fe
	ret			;5101
bala_fondo:		; Bala de fondo segun su estado (+1D): 0 la bala rompe, 1 nada, 2 mira, 3 nada
	ld a,(ix+01dh)		;5102   ; el estado
	cp 002h		;5105   ; 2
	jr z,bala_mira		;5107
	cp 003h		;5109   ; 3
	ret z			;510b
	cp 001h		;510c   ; 1
	jr z,nada4		;510e
	cp 000h		;5110   ; 0
	jr z,bala_rompe		;5112
	ret			;5114
bala_mira:		; La casilla de delante: A = la casilla si es dura
	ld e,(ix+003h)		;5115   ; X + 1
	inc e			;5118
	ld d,(ix+004h)		;5119   ; Y + 1
	inc d			;511c
	call casilla		;511d   ; del mapa
	or a			;5120   ; vacia
	ret z			;5121
	ld hl,0fb12h		;5122   ; el limite duro
	cp (hl)			;5125
	ret nc			;5126
	ret			;5127
bala_rompe:		; La bala en el mapa: si da en una casilla dura, la bala se acaba; si la casilla es rompible (menor que 0xFB13), se borra del mapa
	ld a,(ix+003h)		;5128   ; X - 0x1F
	sub 01fh		;512b
	ld e,a			;512d
	ld a,(ix+004h)		;512e   ; Y - 0x1F
	sub 01fh		;5131
	ld d,a			;5133
	call casilla		;5134   ; del mapa
	or a			;5137   ; vacia
	ret z			;5138
	ld hl,0fb12h		;5139   ; el limite duro
	cp (hl)			;513c
	ret nc			;513d   ; blanda
	ld hl,0fb13h		;513e   ; el de rompibles
	cp (hl)			;5141
	jr nc,bala_acaba		;5142   ; no se rompe
	ex de,hl			;5144   ; la casilla
	ld (hl),000h		;5145   ; a 0: rota
bala_acaba:		; La bala se acaba
	xor a			;5147
	ld (ix+000h),a		;5148   ; libre
	ld (064d5h),a		;514b   ; sin rayo
	ret			;514e
nada4:		; ret
	ret			;514f   ; nada
sprite_fondo:		; Un objeto de sprites contra el mapa: acarreo si toca una casilla dura (si es una bala, +1D 0x40, se acaba)
	ld e,(ix+003h)		;5150   ; la posicion
	ld d,(ix+004h)		;5153
	call casilla_pixeles		;5156   ; la casilla
	ld a,(de)			;5159   ; del mapa
	or a			;515a   ; vacia
	ret z			;515b
	ld hl,0fb12h		;515c   ; el limite duro
	cp (hl)			;515f
	ret nc			;5160   ; blanda
	push af			;5161
	ld a,(ix+01dh)		;5162   ; el estado
	cp 040h		;5165   ; bala
	jr nz,sprite_fondo_no		;5167
	call libera		;5169   ; se acaba
	pop af			;516c
	scf			;516d   ; choca
	ret			;516e
sprite_fondo_no:
	pop af			;516f   ; no choca
	or a			;5170
	ret			;5171

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5172..0x51b0  (62 bytes)

; ----------------------------------------------------------------------
; Tabla de rutinas del scroll por direccion
; ----------------------------------------------------------------------
DATA_5172:
	defb 003h,053h,003h,053h,003h,053h,003h,053h,003h,053h,003h,053h,003h,053h,003h,053h	; 5172  .S.S.S.S.S.S.S.S
	defb 003h,053h,0bbh,052h,007h,053h,007h,053h,007h,053h,031h,053h,007h,053h,007h,053h	; 5182  .S.R.S.S.S1S.S.S
	defb 007h,053h,007h,053h,007h,053h,055h,053h,007h,053h,007h,053h,007h,053h,007h,053h	; 5192  .S.S.SUS.S.S.S.S
	defb 007h,053h,007h,053h,041h,053h,007h,053h,0cah,052h,008h,053h,021h,053h	; 51a2  .S.SAS.S.R.S!S

; ======================================================================
; CODIGO 0x51b0..0x51c5  (21 bytes)
; ======================================================================


scroll_paso:		; Con A distinto de 0, avanza el scroll (0xFB1E), la nave aplastada o no; y siempre lo redibuja
	or a			;51b0
	jr z,scroll_dibuja		;51b1   ; sin avanzar
	ld (0fb1eh),a		;51b3   ; cuanto
	call avanza_scroll		;51b6   ; avanza
	call aplastada		;51b9   ; la nave
scroll_dibuja:
	call scroll_vram		;51bc   ; el mapa a la pantalla
	call objetos_fondo		;51bf   ; los objetos de fondo
	ret			;51c2
objetos_fondo:		; Salta a 0x51E3 (lo de 0x51C5 no se usa)
	jr $+32		;51c3   ; a 0x51E3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x51c5..0x51e3  (30 bytes)

; ----------------------------------------------------------------------
; Sin uso: copiaba la pantalla por filas
; ----------------------------------------------------------------------
DATA_51C5:
	defb 02ah,071h,063h,0edh,05bh,075h,063h,03ah,06ch,063h,04fh,006h,000h,03ah,06bh,063h	; 51c5  *qc.[uc:lcO..:kc
	defb 0c5h,0e5h,0edh,0b0h,0e1h,0edh,04bh,067h,063h,009h,0c1h,03dh,020h,0f2h	; 51d5  ......Kgc..= .

; ======================================================================
; CODIGO 0x51e3..0x5252  (111 bytes)
; ======================================================================


objetos_fondo2:		; Copia el mapa visible (0xA400) a la pantalla de trabajo (0xA000) y encima pinta los objetos de fondo (los 32 desde 0x6544)
	ld hl,(06375h)		;51e3   ; de 0xA400
	ld de,(06373h)		;51e6   ; a 0xA000
	ld bc,(0636dh)		;51ea   ; 0x2C0 bytes
	ldir		;51ee
	ld ix,06544h		;51f0   ; los objetos
	ld a,020h		;51f4   ; 32
	ld (05252h),a		;51f6
objetos_fondo_bucle:
	ld a,(ix+000h)		;51f9   ; el tipo
	and 003h		;51fc
	cp 001h		;51fe   ; de fondo
	jr nz,objetos_fondo_sig		;5200
	bit 3,(ix+016h)		;5202   ; siempre se ve
	jr nz,L_5214		;5206
	bit 5,(ix+000h)		;5208   ; parpadea
	jr z,L_5214		;520c
	bit 0,(ix+018h)		;520e   ; un cuadro si, otro no
	jr z,objetos_fondo_sig		;5212
L_5214:
	di			;5214   ; la posicion en casillas
	ld a,(ix+004h)		;5215   ; Y - 0x20
	sub 020h		;5218
	ld d,a			;521a
	ld a,(ix+003h)		;521b   ; X - 0x20
	sub 020h		;521e
	ld e,a			;5220
	ld l,(ix+007h)		;5221   ; el cuadro
	ld h,(ix+008h)		;5224
	ei			;5227
	ld a,(ix+000h)		;5228   ; el tipo
	and 010h		;522b   ; por detras del fondo
	jr nz,pinta_detras		;522d
	call pinta_cuadro		;522f   ; pinta encima
	jr objetos_fondo_sig		;5232
pinta_detras:		; Pinta detras (solo donde el fondo esta vacio o es blando)
	call pinta_detras_cuadro		;5234   ; por detras
objetos_fondo_sig:		; El siguiente; al acabar, la pantalla de trabajo a la VRAM (nombres en 0x1800)
	ld de,00028h		;5237   ; el siguiente
	add ix,de		;523a
	ld hl,05252h		;523c   ; cuantos
	dec (hl)			;523f
	jr nz,objetos_fondo_bucle		;5240
	ld hl,(06373h)		;5242   ; la pantalla de trabajo
	ld de,01800h		;5245   ; a los nombres
	ld bc,(0636dh)		;5248   ; 0x2C0 bytes
	xor a			;524c
	call a_vram		;524d
	ei			;5250
	ret			;5251

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5252..0x5253  (1 bytes)

; ----------------------------------------------------------------------
; Cuantos quedan
; ----------------------------------------------------------------------
DATA_5252:
	defb 000h	; 5252

; ======================================================================
; CODIGO 0x5253..0x5264  (17 bytes)
; ======================================================================


paso_scroll:		; BC, DE = el paso de la direccion A (tabla 0x5264: X e Y, -1, 0 o 1)
	ld hl,05264h		;5253   ; la tabla
	add a,a			;5256   ; x4
	add a,a			;5257
	ld e,a			;5258
	ld d,000h		;5259
	add hl,de			;525b
	ld c,(hl)			;525c   ; dx
	inc hl			;525d
	ld b,(hl)			;525e
	inc hl			;525f
	ld e,(hl)			;5260   ; dy
	inc hl			;5261
	ld d,(hl)			;5262
	ret			;5263

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5264..0x5288  (36 bytes)

; ----------------------------------------------------------------------
; Pasos del scroll por direccion (0 parado, luego las ocho)
; ----------------------------------------------------------------------
DATA_5264:
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,001h,000h,0ffh,0ffh,001h,000h,000h,000h	; 5264  ................
	defb 001h,000h,001h,000h,000h,000h,001h,000h,0ffh,0ffh,001h,000h,0ffh,0ffh,000h,000h	; 5274  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 5284

; ======================================================================
; CODIGO 0x5288..0x5301  (121 bytes)
; ======================================================================


mueve_scroll:		; La posicion del scroll en el mapa: 0xFB1A + BC (X) y 0xFB1C + DE (Y)
	ld hl,(0fb1ah)		;5288   ; X
	add hl,bc			;528b   ; + dx
	ld (0fb1ah),hl		;528c
	ld hl,(0fb1ch)		;528f   ; Y
	add hl,de			;5292   ; + dy
	ld (0fb1ch),hl		;5293
	ret			;5296
avanza_scroll:		; Un paso del scroll: lee la orden del guion de scroll (0x6364; repeticiones con 0x6366), mueve la ventana, redibuja lo que entra, arrastra los objetos pegados al mapa y mira la cronologia
	ld a,(06366h)		;5297   ; repitiendo
	or a			;529a   ; la repeticion
	call nz,scroll_repite		;529b
scroll_orden:
	ld hl,(06364h)		;529e   ; el guion de scroll
	ld a,(hl)			;52a1   ; la orden
	ld de,05172h		;52a2   ; tabla de ordenes de scroll
	call salta_tabla		;52a5
	ld (06377h),a		;52a8   ; la direccion que devuelve
	call paso_scroll		;52ab   ; su paso
	call mueve_scroll		;52ae   ; la posicion
	ld a,(06377h)		;52b1   ; la direccion
	call corre_ventana		;52b4   ; corre la ventana y pinta lo nuevo
	call cronologia		;52b7   ; la cronologia
	ret			;52ba
	ld hl,(06364h)		;52bb   ; orden de salto: la direccion nueva del guion
	inc hl			;52be
	ld e,(hl)			;52bf
	inc hl			;52c0
	ld d,(hl)			;52c1
	ld (06364h),de		;52c2   ; alli
	pop hl			;52c6
	jp avanza_scroll		;52c7   ; la orden de alli
scroll_repite:		; Repeticion del guion de scroll: 0x6366 vueltas desde 0x5301
	ld a,(06366h)		;52ca   ; cuantas quedan
	or a			;52cd   ; empieza
	jr z,scroll_repite_empieza		;52ce
	dec a			;52d0   ; la ultima
	jr z,scroll_repite_fin		;52d1
	ld (06366h),a		;52d3   ; una menos
	ld hl,(05301h)		;52d6   ; vuelve al principio
	ld (06364h),hl		;52d9
	pop hl			;52dc
	jp scroll_orden		;52dd
scroll_repite_fin:		; La ultima: sigue detras
	ld (06366h),a		;52e0
	ld hl,(05301h)		;52e3   ; el principio
	inc hl			;52e6   ; + 1
	ld (06364h),hl		;52e7
	pop hl			;52ea
	jp scroll_orden		;52eb
scroll_repite_empieza:		; Empieza: las veces y el principio
	ld hl,(06364h)		;52ee   ; la orden
	inc hl			;52f1
	ld a,(hl)			;52f2   ; las veces
	ld (06366h),a		;52f3
	inc hl			;52f6
	ld (06364h),hl		;52f7   ; sigue
	ld (05301h),hl		;52fa   ; el principio
	pop hl			;52fd
	jp scroll_orden		;52fe

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5301..0x5303  (2 bytes)

; ----------------------------------------------------------------------
; El principio de la repeticion. Detras, las ordenes de scroll (direcciones, salto, repeticion, nacer, animar)
; ----------------------------------------------------------------------
DATA_5301:
	defb 000h,000h	; 5301

; ======================================================================
; CODIGO 0x5303..0x5307  (4 bytes)
; ======================================================================


	call scroll_siguiente		;5303   ; la siguiente orden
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


	ld hl,(06364h)		;5341   ; la orden de animar
	inc hl			;5344
	push hl			;5345
	ld de,00006h		;5346   ; 6 bytes
	add hl,de			;5349
	ld (06364h),hl		;534a
	pop hl			;534d
	call animador		;534e   ; el animador
	pop hl			;5351
	jp avanza_scroll		;5352   ; la siguiente orden

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5355..0x5365  (16 bytes)
DATA_5355:
	defb 02ah,064h,063h,023h,07eh,023h,022h,064h,063h,0cdh,0b2h,025h,0e1h,0c3h,097h,052h	; 5355  *dc#~#"dc..%...R

; ======================================================================
; CODIGO 0x5365..0x5377  (18 bytes)
; ======================================================================


scroll_siguiente:		; 0x6364 + 1
	ld hl,(06364h)		;5365   ; el guion de scroll
	inc hl			;5368   ; + 1
	ld (06364h),hl		;5369
	ret			;536c
corre_ventana:		; La ventana visible (0xA400, 32 x 22) se corre segun la direccion (tabla 0x5377) y se pinta la fila o columna que entra; los objetos pegados se mueven
	ld de,05377h		;536d   ; la tabla por direccion
	call salta_tabla		;5370   ; corre y pinta
	call pegados		;5373   ; los objetos pegados
	ret			;5376

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5377..0x5389  (18 bytes)

; ----------------------------------------------------------------------
; Tabla por direccion y sus rutinas: corre 0xA400 con ldir/lddr y pinta la fila de abajo (0x5496), de arriba (0x54E9), la columna de la izquierda (0x5530) o de la derecha (0x5582)
; ----------------------------------------------------------------------
DATA_5377:
	defb 089h,053h,0edh,053h,007h,054h,024h,054h,035h,054h,08ah,053h,09eh,053h,0b6h,053h	; 5377  .S.S.T$T5T.S.S.S
	defb 0d0h,053h	; 5387

; ======================================================================
; CODIGO 0x5389..0x53d0  (71 bytes)
; ======================================================================


	ret			;5389   ; parado
	ld hl,(06375h)		;538a   ; arriba: la ventana sube
	ld de,00020h		;538d
	add hl,de			;5390
	ld de,(06375h)		;5391
	ld bc,002a0h		;5395
	ldir		;5398
	call fila_abajo		;539a   ; la fila de abajo
	ret			;539d
	ld hl,(06375h)		;539e   ; arriba e izquierda
	ld de,00020h		;53a1
	add hl,de			;53a4
	ld de,(06375h)		;53a5
	inc de			;53a9
	ld bc,0029fh		;53aa
	ldir		;53ad
	call fila_abajo		;53af   ; la fila de abajo
	call columna_izquierda		;53b2   ; la columna de la izquierda
	ret			;53b5
	ld hl,(06375h)		;53b6   ; a la izquierda: la ventana se corre
	ld de,002beh		;53b9
	add hl,de			;53bc
	push hl			;53bd
	ld hl,(06375h)		;53be
	ld de,002bfh		;53c1
	add hl,de			;53c4
	ex de,hl			;53c5
	pop hl			;53c6
	ld bc,002bfh		;53c7
	lddr		;53ca   ; hacia atras
	call columna_izquierda		;53cc   ; la columna de la izquierda
	ret			;53cf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x53d0..0x53ed  (29 bytes)
DATA_53D0:
	defb 02ah,075h,063h,011h,09eh,002h,019h,0e5h,02ah,075h,063h,011h,0bfh,002h,019h,0ebh	; 53d0  *uc.....*uc.....
	defb 0e1h,001h,09fh,002h,0edh,0b8h,0cdh,0e9h,054h,0cdh,030h,055h,0c9h	; 53e0  ........T.0U.

; ======================================================================
; CODIGO 0x53ed..0x5471  (132 bytes)
; ======================================================================


	ld hl,(06375h)		;53ed   ; abajo: la ventana baja
	ld de,0029fh		;53f0
	add hl,de			;53f3
	push hl			;53f4
	ld hl,(06375h)		;53f5
	ld de,002bfh		;53f8
	add hl,de			;53fb
	ex de,hl			;53fc
	pop hl			;53fd
	ld bc,002a0h		;53fe
	lddr		;5401   ; hacia atras
	call fila_arriba		;5403   ; la fila de arriba
	ret			;5406
	ld hl,(06375h)		;5407   ; abajo y derecha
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
	call fila_arriba		;541d   ; la fila de arriba
	call columna_derecha		;5420   ; la columna de la derecha
	ret			;5423
	ld hl,(06375h)		;5424   ; a la derecha
	inc hl			;5427
	ld de,(06375h)		;5428
	ld bc,002bfh		;542c
	ldir		;542f   ; corre
	call columna_derecha		;5431   ; la columna de la derecha
	ret			;5434
	ld hl,(06375h)		;5435   ; arriba y derecha
	ld de,00021h		;5438
	add hl,de			;543b
	ld de,(06375h)		;543c
	ld bc,0029fh		;5440
	ldir		;5443
	call fila_abajo		;5445   ; la fila de abajo
	call columna_derecha		;5448   ; la columna de la derecha
	ret			;544b
pegados:		; Los objetos con +0 bit 7 (pegados al mapa, 27 desde 0x6544) se mueven al reves que el scroll
	ld ix,06544h		;544c   ; los objetos
	ld a,01bh		;5450   ; 27
	ld de,00028h		;5452
	ld (05473h),a		;5455
	ld (05471h),de		;5458
pegados_bucle:
	ld a,(ix+000h)		;545c   ; pegado al mapa
	and 080h		;545f
	call nz,pegado		;5461   ; se mueve
	ld de,(05471h)		;5464   ; el siguiente
	add ix,de		;5468
	ld hl,05473h		;546a
	dec (hl)			;546d   ; cuantos
	jr nz,pegados_bucle		;546e
	ret			;5470

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5471..0x5474  (3 bytes)

; ----------------------------------------------------------------------
; El paso y la cuenta
; ----------------------------------------------------------------------
DATA_5471:
	defb 000h,000h,000h	; 5471

; ======================================================================
; CODIGO 0x5474..0x55e5  (369 bytes)
; ======================================================================


pegado:		; El paso contrario al scroll: en casillas (tabla 0x6AFF) o en pixeles (0x6B11)
	ld a,(ix+000h)		;5474   ; el tipo
	and 003h		;5477
	cp 001h		;5479   ; de fondo
	jr z,pegado_casillas		;547b
	ld hl,06b11h		;547d   ; pixeles
	jr pegado_paso		;5480
pegado_casillas:		; En casillas
	ld hl,06affh		;5482   ; la tabla en casillas
pegado_paso:
	ld a,(06377h)		;5485   ; la direccion del scroll
	add a,a			;5488
	ld e,a			;5489
	ld d,000h		;548a
	add hl,de			;548c   ; el paso
	ld d,(hl)			;548d   ; dy
	inc hl			;548e
	ld e,(hl)			;548f   ; dx
	di			;5490
	call mueve		;5491   ; se mueve
	ei			;5494
	ret			;5495
fila_abajo:		; Pinta en la ventana la fila de abajo, leyendo el mapa en la posicion del scroll
	exx			;5496
	ld hl,(06375h)		;5497   ; la ventana
	ld de,002a0h		;549a   ; + 0x2A0: la fila 21
	add hl,de			;549d
	ld b,020h		;549e   ; 32 casillas
	exx			;54a0
	ld bc,(0fb1ah)		;54a1   ; la posicion del scroll
	ld de,(0fb1ch)		;54a5
	ld hl,(0636bh)		;54a9   ; 22 filas
	ld h,000h		;54ac
	dec l			;54ae   ; - 1
	add hl,de			;54af   ; + Y
	ex de,hl			;54b0
	ld hl,(0565ch)		;54b1   ; tamano del bloque
	call en_bloques		;54b4   ; en bloques y dentro del bloque
	ld (055e5h),de		;54b7   ; el bloque
	ld (055e7h),bc		;54bb   ; y dentro
fila_abajo_bloque:
	ld hl,(055e5h)		;54bf   ; el bloque del mapa
	call bloque_en		;54c2   ; su numero
	ld bc,(055e7h)		;54c5   ; dentro
	call casilla_en		;54c9   ; la casilla del bloque
	ld bc,(055e7h)		;54cc
	ld a,(0565dh)		;54d0   ; ancho del bloque
	sub b			;54d3   ; - columna
	ld b,a			;54d4
fila_abajo_casilla:
	ld a,(hl)			;54d5   ; la casilla
	inc hl			;54d6
	exx			;54d7
	ld (hl),a			;54d8   ; a la ventana
	inc hl			;54d9
	dec b			;54da   ; cuantas faltan
	exx			;54db
	ret z			;54dc   ; hecha
	djnz fila_abajo_casilla		;54dd   ; hasta el final del bloque
	ld hl,055e6h		;54df   ; el bloque siguiente
	inc (hl)			;54e2
	xor a			;54e3   ; columna 0
	ld (055e8h),a		;54e4
	jr fila_abajo_bloque		;54e7
fila_arriba:		; La fila de arriba
	exx			;54e9
	ld hl,(06375h)		;54ea   ; la ventana
	ld b,020h		;54ed   ; 32 casillas
	exx			;54ef
	ld bc,(0fb1ah)		;54f0   ; la posicion del scroll
	ld de,(0fb1ch)		;54f4
	ld hl,(0565ch)		;54f8   ; tamano del bloque
	call en_bloques		;54fb   ; en bloques
	ld (055e5h),de		;54fe
	ld (055e7h),bc		;5502
fila_arriba_bloque:
	ld hl,(055e5h)		;5506   ; el bloque
	call bloque_en		;5509   ; su numero
	ld bc,(055e7h)		;550c   ; dentro
	call casilla_en		;5510
	ld bc,(055e7h)		;5513   ; ancho
	ld a,(0565dh)		;5517
	sub b			;551a
	ld b,a			;551b
fila_arriba_casilla:
	ld a,(hl)			;551c   ; la casilla
	inc hl			;551d
	exx			;551e
	ld (hl),a			;551f   ; a la ventana
	inc hl			;5520
	dec b			;5521
	exx			;5522
	ret z			;5523   ; hecha
	djnz fila_arriba_casilla		;5524   ; hasta el final del bloque
	ld hl,055e6h		;5526   ; el siguiente
	inc (hl)			;5529
	xor a			;552a
	ld (055e8h),a		;552b
	jr fila_arriba_bloque		;552e
columna_izquierda:		; La columna de la izquierda
	exx			;5530
	ld hl,(06375h)		;5531   ; la ventana
	ld bc,(0636bh)		;5534   ; 32 de paso
	ld d,000h		;5538
	ld e,b			;553a
	exx			;553b
	ld bc,(0fb1ah)		;553c   ; la posicion
	ld de,(0fb1ch)		;5540
	ld hl,(0565ch)		;5544   ; tamano del bloque
	call en_bloques		;5547   ; en bloques
	ld (055e5h),de		;554a
	ld (055e7h),bc		;554e
columna_izq_bloque:
	ld hl,(055e5h)		;5552   ; el bloque
	call bloque_en		;5555   ; su numero
	ld bc,(055e7h)		;5558   ; dentro
	call casilla_en		;555c
	ld bc,(055e7h)		;555f
	ld a,(0565ch)		;5563   ; alto
	sub c			;5566
	ld b,a			;5567
columna_izq_casilla:
	ld a,(hl)			;5568   ; la casilla
	ld de,(0565dh)		;5569   ; la de abajo en el bloque
	ld d,000h		;556d
	add hl,de			;556f
	exx			;5570   ; a la ventana
	ld (hl),a			;5571
	add hl,de			;5572   ; la de abajo
	dec b			;5573
	exx			;5574
	ret z			;5575   ; hecha
	djnz columna_izq_casilla		;5576   ; hasta el final del bloque
	ld hl,055e5h		;5578   ; el siguiente hacia abajo
	inc (hl)			;557b
	xor a			;557c
	ld (055e7h),a		;557d
	jr columna_izq_bloque		;5580
columna_derecha:		; La columna de la derecha
	exx			;5582
	ld hl,(06375h)		;5583   ; la ventana
	ld de,(0636ch)		;5586
	ld d,000h		;558a
	dec e			;558c   ; - 1: la ultima columna
	add hl,de			;558d
	ld bc,(0636bh)		;558e   ; 32 de paso
	ld d,000h		;5592
	ld e,b			;5594
	exx			;5595
	ld bc,(0fb1ah)		;5596   ; la posicion
	ld hl,(0636ch)		;559a   ; 32 columnas
	ld h,000h		;559d
	dec l			;559f
	add hl,bc			;55a0   ; + X
	ld b,h			;55a1
	ld c,l			;55a2
	ld de,(0fb1ch)		;55a3
	ld hl,(0565ch)		;55a7   ; tamano del bloque
	call en_bloques		;55aa   ; en bloques
	ld (055e5h),de		;55ad
	ld (055e7h),bc		;55b1
columna_der_bloque:
	ld hl,(055e5h)		;55b5   ; el bloque
	call bloque_en		;55b8   ; su numero
	ld bc,(055e7h)		;55bb   ; dentro
	call casilla_en		;55bf
	ld bc,(055e7h)		;55c2
	ld a,(0565ch)		;55c6   ; alto
	sub c			;55c9
	ld b,a			;55ca
columna_der_casilla:
	ld a,(hl)			;55cb   ; la casilla
	ld de,(0565dh)		;55cc   ; la de abajo
	ld d,000h		;55d0
	add hl,de			;55d2
	exx			;55d3
	ld (hl),a			;55d4   ; a la ventana
	add hl,de			;55d5
	dec b			;55d6
	exx			;55d7
	ret z			;55d8   ; hecha
	djnz columna_der_casilla		;55d9   ; hasta el final del bloque
	ld hl,055e5h		;55db   ; el siguiente
	inc (hl)			;55de
	xor a			;55df
	ld (055e7h),a		;55e0
	jr columna_der_bloque		;55e3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x55e5..0x55e9  (4 bytes)

; ----------------------------------------------------------------------
; El bloque (0x55E5) y la casilla dentro (0x55E7)
; ----------------------------------------------------------------------
DATA_55E5:
	defb 000h,000h,000h,000h	; 55e5

; ======================================================================
; CODIGO 0x55e9..0x5656  (109 bytes)
; ======================================================================


mapa_fase:		; 0x0121: lee la cabecera del STG (0x7000), el tamano de un bloque y pinta la ventana entera
	call cabecera		;55e9   ; la cabecera
	ld hl,(0565ch)		;55ec   ; ancho x alto del bloque
	ex de,hl			;55ef
	call multiplica		;55f0   ; = bytes por bloque
	ld (0565ah),hl		;55f3   ; 0x565A
	xor a			;55f6
	ld (06366h),a		;55f7   ; sin repeticion de scroll
	call ventana_entera		;55fa   ; la ventana entera
	ret			;55fd
cabecera:		; La cabecera del STG ([0x7000]): 0x5656, cronologia (0x6542), guion de scroll (0x6364), disposicion del mapa (0x5660), bloques (0x5658), posicion de salida en bloques (0x5662), alto y ancho del mapa (0x565E), tamano del bloque (0x565C); la posicion del scroll y el scroll en marcha
	ld hl,07000h		;55fe   ; el puntero a la cabecera
	ld e,(hl)			;5601
	inc hl			;5602
	ld d,(hl)			;5603
	ex de,hl			;5604
	ld e,(hl)			;5605   ; 1: 0x5656
	inc hl			;5606
	ld d,(hl)			;5607
	inc hl			;5608
	ld (05656h),de		;5609
	ld e,(hl)			;560d   ; 2: la cronologia
	inc hl			;560e
	ld d,(hl)			;560f
	inc hl			;5610
	ld (06542h),de		;5611
	ld e,(hl)			;5615   ; 3: el guion de scroll
	inc hl			;5616
	ld d,(hl)			;5617
	inc hl			;5618
	ld (06364h),de		;5619
	ld e,(hl)			;561d   ; 4: la disposicion del mapa
	inc hl			;561e
	ld d,(hl)			;561f
	inc hl			;5620
	ld (05660h),de		;5621
	ld e,(hl)			;5625   ; 5: los bloques (MAPn)
	inc hl			;5626
	ld d,(hl)			;5627
	inc hl			;5628
	ld (05658h),de		;5629
	ld e,(hl)			;562d   ; 6: el bloque de salida
	inc hl			;562e
	ld d,(hl)			;562f
	inc hl			;5630
	ld (05662h),de		;5631
	ld c,(hl)			;5635   ; 7: alto y ancho en bloques
	inc hl			;5636
	ld b,(hl)			;5637
	inc hl			;5638
	ld (0565eh),bc		;5639
	ld c,(hl)			;563d   ; 8: alto y ancho de un bloque
	inc hl			;563e
	ld b,(hl)			;563f
	inc hl			;5640
	ld (0565ch),bc		;5641
	call salida		;5645   ; la posicion en casillas
	ld (0fb1ah),bc		;5648   ; X
	ld (0fb1ch),de		;564c   ; Y
	ld a,001h		;5650
	ld (064e7h),a		;5652
	ret			;5655

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5656..0x566b  (21 bytes)

; ----------------------------------------------------------------------
; Lo que se lee de la cabecera, y el recorrido de la ventana
; ----------------------------------------------------------------------
DATA_5656:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5656  ................
	defb 000h,000h,000h,000h,000h	; 5666

; ======================================================================
; CODIGO 0x566b..0x579b  (304 bytes)
; ======================================================================


salida:		; BC = X y DE = Y de salida en casillas (bloque x tamano)
	push bc			;566b
	push de			;566c
	ld e,b			;566d   ; columna del bloque
	call multiplica		;566e   ; x ancho
	ld (0c05fh),hl		;5671
	pop de			;5674
	pop bc			;5675
	ld d,c			;5676   ; fila del bloque
	call multiplica		;5677   ; x alto
	ex de,hl			;567a
	ld bc,(0c05fh)		;567b
	ret			;567f
en_bloques:		; La posicion BC, DE (casillas) partida en bloque (D, E) y dentro del bloque (B, C)
	push de			;5680
	push hl			;5681
	ld d,b			;5682
	ld e,c			;5683
	ld b,000h		;5684   ; X
	ld c,h			;5686   ; / ancho del bloque
	call divide		;5687
	ld a,e			;568a   ; bloque
	ld (0c05fh),a		;568b
	ld a,l			;568e   ; dentro
	ld (0c061h),a		;568f
	pop hl			;5692
	pop de			;5693
	ld b,000h		;5694   ; Y
	ld c,l			;5696
	call divide		;5697   ; / alto
	ld c,l			;569a   ; dentro
	ld a,(0c05fh)		;569b
	ld d,a			;569e
	ld a,(0c061h)		;569f
	ld b,a			;56a2
	ret			;56a3
ventana_entera:		; Pinta la ventana 32 x 22 entera desde el bloque de salida
	ld hl,00000h		;56a4   ; casilla de la ventana
	ld (05664h),hl		;56a7
	exx			;56aa
	ld de,00000h		;56ab
	exx			;56ae
	ld hl,(05662h)		;56af   ; el bloque
	ld (05666h),hl		;56b2
	ld hl,(0636bh)		;56b5   ; hasta 31, 21
	dec h			;56b8
	dec l			;56b9
	ld (05668h),hl		;56ba
	xor a			;56bd   ; sin cambio de bloque
	ld (0566ah),a		;56be
ventana_bloque:
	ld hl,(05666h)		;56c1   ; el bloque
	call bloque_en		;56c4   ; su numero
	ld bc,00000h		;56c7   ; desde 0, 0
	call casilla_en		;56ca   ; su casilla
	ld bc,(0565ch)		;56cd   ; ancho y alto
ventana_fila:
	exx			;56d1
	push de			;56d2
	exx			;56d3
	pop de			;56d4
	call ventana_de		;56d5   ; en la ventana
ventana_casilla:
	ldi		;56d8   ; copia
	inc bc			;56da
	exx			;56db
	ld hl,(05668h)		;56dc   ; la ultima
	or a			;56df
	sbc hl,de		;56e0
	ret z			;56e2   ; hecho
	inc d			;56e3   ; la columna siguiente
	ld a,(0636ch)		;56e4   ; 32
	cp d			;56e7
	exx			;56e8
	jr nz,ventana_columna		;56e9
	ld a,001h		;56eb   ; salta de bloque
	ld (0566ah),a		;56ed
	jr ventana_bajar		;56f0
ventana_columna:
	dec b			;56f2   ; hasta el final del bloque
	jr nz,ventana_casilla		;56f3
ventana_bajar:
	exx			;56f5
	ld a,(05665h)		;56f6
	ld d,a			;56f9
	inc e			;56fa   ; la fila siguiente
	ld a,(0636bh)		;56fb   ; 22
	cp e			;56fe
	exx			;56ff
	jr z,ventana_otro_bloque		;5700   ; acabado
	ld a,(0565dh)		;5702   ; ancho del bloque
	ld b,a			;5705
	dec c			;5706   ; filas del bloque
	jr nz,ventana_fila		;5707
ventana_otro_bloque:
	ld a,(0566ah)		;5709   ; bloque a la derecha
	or a			;570c
	jr z,ventana_derecha		;570d
	ld a,(05663h)		;570f   ; el de abajo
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
	jr ventana_bloque		;572e
ventana_derecha:		; El bloque de la derecha
	ld hl,05667h		;5730   ; el bloque siguiente
	inc (hl)			;5733
	ld hl,05665h		;5734   ; la columna
	ld a,(0565dh)		;5737
	add a,(hl)			;573a
	ld (hl),a			;573b
	exx			;573c
	ld de,(05664h)		;573d   ; de nuevo
	exx			;5741
	jp ventana_bloque		;5742   ; sigue
bloque_en:		; A = el bloque de la fila L, columna H de la disposicion (fila x ancho + columna + 0x5660)
	push hl			;5745
	ld e,l			;5746   ; fila
	ld d,000h		;5747
	ld bc,(0565fh)		;5749   ; ancho del mapa
	ld b,000h		;574d
	call multiplica16		;574f   ; x fila
	pop de			;5752
	ld e,d			;5753   ; + columna
	ld d,000h		;5754
	add hl,de			;5756
	ld de,(05660h)		;5757   ; la disposicion
	add hl,de			;575b
	ld a,(hl)			;575c   ; el bloque
	ret			;575d
casilla_en:		; HL = la casilla de la fila B, columna C del bloque A (bloques en 0x5658, 0x565A bytes cada uno)
	push bc			;575e
	ld e,a			;575f   ; el bloque
	ld d,000h		;5760
	ld bc,(0565ah)		;5762   ; x bytes por bloque
	call multiplica16		;5766
	ld de,(05658h)		;5769   ; los bloques
	add hl,de			;576d
	pop bc			;576e
	ld e,b			;576f   ; + columna
	ld d,000h		;5770
	add hl,de			;5772
	push hl			;5773
	ld de,(0565dh)		;5774   ; ancho del bloque
	ld d,000h		;5778
	ld b,000h		;577a
	call multiplica16		;577c   ; x fila
	pop de			;577f
	add hl,de			;5780
	ret			;5781
scroll_vram:		; 0x6371 = posicion del scroll en la VRAM (Y x ancho + X + base)
	ld bc,(0fb1ch)		;5782   ; Y
	ld de,(06367h)		;5786   ; ancho
	call multiplica16		;578a
	ld de,(0fb1ah)		;578d   ; + X
	add hl,de			;5791
	ld de,(0636fh)		;5792   ; + base
	add hl,de			;5796
	ld (06371h),hl		;5797
	ret			;579a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x579b..0x57cb  (48 bytes)

; ----------------------------------------------------------------------
; Sin uso: otras conversiones casilla -> direccion
; ----------------------------------------------------------------------
DATA_579B:
	defb 03eh,0f8h,0a3h,06fh,026h,000h,029h,029h,0cbh,03ah,0cbh,03ah,0cbh,03ah,05ah,016h	; 579b  >..o&.)).:.:.:Z.
	defb 000h,019h,011h,000h,018h,019h,0ebh,0c9h,03eh,0f8h,0a3h,06fh,026h,000h,029h,029h	; 57ab  ........>..o&.))
	defb 0cbh,03ah,0cbh,03ah,0cbh,03ah,05ah,016h,000h,019h,011h,000h,0a0h,019h,0ebh,0c9h	; 57bb  .:.:.:Z.........

; ======================================================================
; CODIGO 0x57cb..0x581f  (84 bytes)
; ======================================================================


casilla_pixeles:		; DE = la casilla de la ventana (0xA400) en los pixeles E (Y) y D (X)
	ld a,0f8h		;57cb   ; Y / 8 x 32
	and e			;57cd
	ld l,a			;57ce
	ld h,000h		;57cf
	add hl,hl			;57d1
	add hl,hl			;57d2
	srl d		;57d3   ; X / 8
	srl d		;57d5
	srl d		;57d7
	ld e,d			;57d9
	ld d,000h		;57da
	add hl,de			;57dc
	ld de,0a400h		;57dd   ; la ventana
	add hl,de			;57e0
	ex de,hl			;57e1
	ret			;57e2
vram_de:		; DE = 0x1800 (nombres) + fila E x 32 + columna D (tabla 0x6378)
	push hl			;57e3
	ld a,d			;57e4
	ld l,e			;57e5
	ld h,000h		;57e6
	add hl,hl			;57e8   ; x2
	ld de,06378h		;57e9   ; tabla de filas
	add hl,de			;57ec
	ld e,(hl)			;57ed   ; la fila
	inc hl			;57ee
	ld d,(hl)			;57ef
	ld l,a			;57f0
	ld h,000h		;57f1
	add hl,de			;57f3   ; + columna
	ex de,hl			;57f4
	pop hl			;57f5
	ret			;57f6
trabajo_de:		; DE = la casilla de la pantalla de trabajo 0xA000 (tabla 0x63A8)
	push hl			;57f7
	ld a,d			;57f8
	ld l,e			;57f9
	ld h,000h		;57fa
	add hl,hl			;57fc   ; x2
	ld de,063a8h		;57fd   ; tabla de filas
	add hl,de			;5800
	ld e,(hl)			;5801
	inc hl			;5802
	ld d,(hl)			;5803
	ld l,a			;5804
	ld h,000h		;5805
	add hl,de			;5807   ; + columna
	ex de,hl			;5808
	pop hl			;5809
	ret			;580a
ventana_de:		; DE = la casilla de la ventana 0xA400 (tabla 0x63D8)
	push hl			;580b
	ld a,d			;580c
	ld l,e			;580d
	ld h,000h		;580e
	add hl,hl			;5810   ; x2
	ld de,063d8h		;5811   ; tabla de filas
	add hl,de			;5814
	ld e,(hl)			;5815
	inc hl			;5816
	ld d,(hl)			;5817
	ld l,a			;5818
	ld h,000h		;5819
	add hl,de			;581b   ; + columna
	ex de,hl			;581c
	pop hl			;581d
	ret			;581e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x581f..0x585d  (62 bytes)

; ----------------------------------------------------------------------
; Sin uso: copiaba un cuadro a la ventana
; ----------------------------------------------------------------------
DATA_581F:
	defb 0cdh,00bh,058h,0edh,053h,0cfh,064h,056h,023h,05eh,023h,0edh,053h,0d1h,064h,022h	; 581f  ..X.S.dV#^#.S.d"
	defb 0cdh,064h,02ah,0cdh,064h,0edh,05bh,0cfh,064h,006h,000h,03ah,0d2h,064h,04fh,0edh	; 582f  .d*.d.[.d..:.dO.
	defb 0b0h,022h,0cdh,064h,021h,0d1h,064h,035h,0c8h,0edh,05bh,0cfh,064h,03ah,06ch,063h	; 583f  .".d!.d5..[.d:lc
	defb 026h,000h,06fh,019h,022h,0cfh,064h,018h,0d9h,0cdh,0f7h,057h,01ah,0c9h	; 584f  &.o.".d....W..

; ======================================================================
; CODIGO 0x585d..0x5872  (21 bytes)
; ======================================================================


casilla:		; A = la casilla de la ventana en la columna D, fila E (fuera: 1, dura)
	ld a,d			;585d   ; columna
	cp 020h		;585e   ; fuera por la derecha
	jr nc,casilla_fuera		;5860
	ld a,e			;5862   ; fila
	cp 016h		;5863   ; fuera por abajo
	jr nc,casilla_fuera		;5865
	call ventana_de		;5867   ; la direccion
	ld a,(de)			;586a   ; la casilla
	ret			;586b
casilla_fuera:		; Fuera: 1
	ld de,05872h		;586c   ; un 1
	ld a,001h		;586f   ; dura
	ret			;5871

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5872..0x5873  (1 bytes)
DATA_5872:
	defb 001h	; 5872

; ======================================================================
; CODIGO 0x5873..0x5966  (243 bytes)
; ======================================================================


pinta_cuadro:		; Pinta un cuadro de patrones (filas, columnas, dy, dx, -, patrones; 0 transparente) en la pantalla de trabajo, en la casilla E, D; recorta por debajo de la fila 24 y la columna 32
	ld c,(hl)			;5873   ; filas y columnas
	inc hl			;5874
	ld b,(hl)			;5875
	inc hl			;5876
	ld (064d1h),bc		;5877   ; guardadas
	ld a,(hl)			;587b   ; dy
	inc hl			;587c
	add a,e			;587d   ; + fila
	ld (05966h),a		;587e
	ld a,(hl)			;5881   ; dx
	inc hl			;5882
	add a,d			;5883   ; + columna
	ld (05967h),a		;5884
	inc hl			;5887   ; los patrones
	ld (064cdh),hl		;5888
	ex af,af'			;588b   ; primera casilla por calcular
	xor a			;588c
	ex af,af'			;588d
	exx			;588e   ; la casilla
	ld hl,(05966h)		;588f
	exx			;5892
pinta_fila:
	ld hl,(064cdh)		;5893   ; los patrones
	ld bc,(064d1h)		;5896   ; filas y columnas
	ld a,(0596bh)		;589a   ; columnas
	ld c,a			;589d
	exx			;589e   ; la fila
	ld a,l			;589f
	exx			;58a0
	cp 018h		;58a1   ; fuera por abajo
	jr c,pinta_columna		;58a3
	ld c,b			;58a5   ; se salta la fila
	ld b,000h		;58a6
	add hl,bc			;58a8
	jr pinta_fila_fin		;58a9
pinta_columna:
	exx			;58ab
	ld a,h			;58ac   ; la columna
	exx			;58ad
	cp 020h		;58ae   ; fuera por la derecha
	jr nc,pinta_siguiente		;58b0
	ex af,af'			;58b2   ; ya calculada
	or a			;58b3
	jr nz,pinta_patron		;58b4
	ex af,af'			;58b6
	exx			;58b7   ; la direccion en la pantalla de trabajo
	ld d,h			;58b8
	ld e,l			;58b9
	call trabajo_de		;58ba
	push de			;58bd
	exx			;58be
	pop de			;58bf
	ex af,af'			;58c0
	ld a,001h		;58c1   ; calculada
pinta_patron:
	ex af,af'			;58c3
	ld a,(hl)			;58c4   ; el patron
	or a			;58c5   ; 0: transparente
	jr z,pinta_siguiente		;58c6
	ld i,a		;58c8   ; Pasa el patron por el registro I (ld i,a ; ld a,i): el objeto de fondo se pinta solo donde no es 0
	ld a,i		;58ca
	ld (de),a			;58cc   ; pintado
pinta_siguiente:
	inc de			;58cd   ; la siguiente
	inc hl			;58ce
	exx			;58cf
	inc h			;58d0   ; columna + 1
	exx			;58d1
	djnz pinta_columna		;58d2   ; columnas
pinta_fila_fin:
	ex af,af'			;58d4
	xor a			;58d5
	ex af,af'			;58d6
	ld (064cdh),hl		;58d7   ; guardado
	ld hl,064d1h		;58da   ; filas
	dec (hl)			;58dd
	ret z			;58de
	exx			;58df
	ld a,(05967h)		;58e0   ; la columna de nuevo
	ld h,a			;58e3
	inc l			;58e4   ; la fila siguiente
	exx			;58e5
	jr pinta_fila		;58e6
pinta_detras_cuadro:		; Igual, pero por detras: solo pinta donde la ventana tiene 0 o una casilla por encima de 0xFB11 (las de delante quedan)
	ld c,(hl)			;58e8   ; filas y columnas
	inc hl			;58e9
	ld b,(hl)			;58ea
	inc hl			;58eb
	ld (064d1h),bc		;58ec
	ld a,(hl)			;58f0   ; dy
	inc hl			;58f1
	add a,d			;58f2
	ld (05967h),a		;58f3
	ld a,(hl)			;58f6   ; dx
	inc hl			;58f7
	add a,e			;58f8
	ld (05966h),a		;58f9
	inc hl			;58fc   ; los patrones
	ld (064cdh),hl		;58fd
	ex af,af'			;5900
	xor a			;5901
	ex af,af'			;5902
	exx			;5903
	ld hl,(05966h)		;5904
	exx			;5907
detras_fila:
	ld hl,(064cdh)		;5908
	ld bc,(064d1h)		;590b
	ld a,(0fb11h)		;590f   ; el limite de delante
	ld c,a			;5912
	exx			;5913
	inc l			;5914   ; la fila
	ld a,l			;5915
	exx			;5916
	cp 018h		;5917   ; fuera por abajo
	jr c,detras_columna		;5919
	ld c,b			;591b
	ld b,000h		;591c
	add hl,bc			;591e
	jr detras_fila_fin		;591f
detras_columna:
	exx			;5921
	inc h			;5922   ; la columna
	ld a,h			;5923
	exx			;5924
	cp 020h		;5925   ; fuera
	jr nc,detras_siguiente		;5927
	ex af,af'			;5929
	or a			;592a   ; ya calculada
	jr nz,detras_patron		;592b
	ex af,af'			;592d
	exx			;592e
	ld d,h			;592f
	ld e,l			;5930
	call trabajo_de		;5931   ; la direccion
	push de			;5934
	exx			;5935
	pop de			;5936
	ex af,af'			;5937
	ld a,001h		;5938
detras_patron:
	ex af,af'			;593a
	ld a,(hl)			;593b   ; el patron
	or a			;593c   ; transparente
	jr z,detras_siguiente		;593d
	ld i,a		;593f
	set 2,d		;5941   ; la ventana (0x400 mas alla)
	ld a,(de)			;5943   ; lo que hay
	res 2,d		;5944
	or a			;5946   ; vacio: se pinta
	jr z,detras_pinta		;5947
	cp c			;5949   ; delante: no
	jr c,detras_siguiente		;594a
detras_pinta:
	ld a,i		;594c   ; el patron
	ld (de),a			;594e   ; pintado
detras_siguiente:
	inc de			;594f   ; el siguiente
	inc hl			;5950
	djnz detras_columna		;5951   ; columnas
detras_fila_fin:
	ex af,af'			;5953   ; primera casilla por calcular
	xor a			;5954
	ex af,af'			;5955
	ld (064cdh),hl		;5956   ; guardado
	ld hl,064d1h		;5959   ; filas
	dec (hl)			;595c
	ret z			;595d
	exx			;595e
	ld a,(05967h)		;595f   ; la columna de nuevo
	ld h,a			;5962
	exx			;5963
	jr detras_fila		;5964   ; la fila siguiente

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5966..0x596c  (6 bytes)

; ----------------------------------------------------------------------
; Fila y columna de pintado
; ----------------------------------------------------------------------
DATA_5966:
	defb 000h,000h,000h,000h,000h,000h	; 5966

; ======================================================================
; CODIGO 0x596c..0x59af  (67 bytes)
; ======================================================================


limites_fase:		; Los limites de la fase: 0xFB11 (delante), 0xFB12 (duro) y 0xFB13 (rompible) de las tablas 0x59AF/0x59B4/0x59B9; y las tres tablas de filas (nombres, trabajo y ventana)
	ld a,(06362h)		;596c   ; la fase
	dec a			;596f
	ld e,a			;5970
	ld d,000h		;5971
	ld hl,059afh		;5973   ; delante
	add hl,de			;5976
	ld a,(hl)			;5977
	ld (0fb11h),a		;5978
	ld hl,059b4h		;597b   ; duro
	add hl,de			;597e
	ld a,(hl)			;597f
	ld (0fb12h),a		;5980
	ld hl,059b9h		;5983   ; rompible (0 en las cinco: nada se rompe)
	add hl,de			;5986
	ld a,(hl)			;5987
	ld (0fb13h),a		;5988
	ld b,018h		;598b   ; 24 filas
	ld de,01800h		;598d   ; los nombres
	ld hl,06378h		;5990   ; tabla 0x6378
	call tabla_filas		;5993
	ld b,018h		;5996   ; 24 filas
	ld de,(06373h)		;5998   ; la pantalla de trabajo
	ld hl,063a8h		;599c   ; tabla 0x63A8
	call tabla_filas		;599f
	ld b,018h		;59a2   ; 24 filas
	ld de,(06375h)		;59a4   ; la ventana
	ld hl,063d8h		;59a8   ; tabla 0x63D8
	call tabla_filas		;59ab
	ret			;59ae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x59af..0x59be  (15 bytes)

; ----------------------------------------------------------------------
; Limites por fase: delante (0xE9, 0xEC, 0xEC, 0xF6, 0xF7), duro (lo mismo) y rompible (todo 0)
; ----------------------------------------------------------------------
DATA_59AF:
	defb 0e9h,0ech,0ech,0f6h,0f7h,0e9h,0ech,0ech,0f6h,0f7h,000h,000h,000h,000h,000h	; 59af  ...............

; ======================================================================
; CODIGO 0x59be..0x59fd  (63 bytes)
; ======================================================================


pantalla_limpia:		; 0x011B: la pantalla de trabajo (0x300 bytes) a 0 y a los nombres
	ld hl,(06373h)		;59be   ; la pantalla de trabajo
	ld (hl),000h		;59c1
	ld bc,00300h		;59c3   ; 0x300 bytes
	ld d,h			;59c6
	ld e,l			;59c7
	inc de			;59c8
	ldir		;59c9
	ld hl,(06373h)		;59cb   ; y a la VRAM
	ld de,01800h		;59ce   ; los nombres
	ld bc,00300h		;59d1
	xor a			;59d4
	call a_vram		;59d5
	ei			;59d8
	ret			;59d9
tabla_filas:		; B direcciones de fila (cada 32) desde DE en la tabla HL
	ld (0c069h),de		;59da   ; la base
	ld (0c05fh),hl		;59de   ; la tabla
	ld hl,00000h		;59e1   ; fila 0
tabla_filas_bucle:
	push hl			;59e4
	ld de,(0c069h)		;59e5   ; + base
	add hl,de			;59e9
	ex de,hl			;59ea
	ld hl,(0c05fh)		;59eb
	ld (hl),e			;59ee   ; guardada
	inc hl			;59ef
	ld (hl),d			;59f0
	inc hl			;59f1
	ld (0c05fh),hl		;59f2
	pop hl			;59f5
	ld de,00020h		;59f6   ; 32 mas
	add hl,de			;59f9
	djnz tabla_filas_bucle		;59fa
	ret			;59fc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x59fd..0x5cd6  (729 bytes)

; ----------------------------------------------------------------------
; Plantillas de objetos (17 bytes: tipo, guion, X, Y, ..., cuadro, espera...) y guiones de SF (la nave, balas, companeros, explosiones, objetos)
; ----------------------------------------------------------------------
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


	ld hl,05d58h		;5cd6   ; el guion de los companeros
	ld (06a45h),hl		;5cd9   ; companero 1
	ld (06a6dh),hl		;5cdc   ; companero 2
	ld a,002h		;5cdf   ; estado 2
	ld (06a5eh),a		;5ce1
	ld (06a86h),a		;5ce4
	xor a			;5ce7   ; cuentas a 0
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
