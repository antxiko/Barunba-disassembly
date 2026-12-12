# Por dentro

## El disco

Un disco de doble cara de 720 KB (1.440 sectores de 512 bytes) con sistema de ficheros FAT12 y **97 ficheros**,
pero sin MSX-DOS: no hay MSXDOS.SYS ni COMMAND.COM. El desensamblado lo parte en **109 módulos**: el sector de
arranque, el cargador del sector 0x59E, la zona del sistema (FAT y directorio), cada fichero y lo que sobra (la
cola del último cluster de cada fichero y lo libre). Los 109 suman los 737.280 bytes del disco: `make verify`
vuelve a ensamblar cada listado y rehace el disco con el mismo sha1 (2a86772d...).

| Ficheros | Qué son |
|---|---|
| BOOT.COM, SYS.COM | El arranque: la máquina, el motor de sonido y el cargador de SF |
| SF.COM | El juego: 27.285 bytes en 0x0100 |
| PSG.COM | El motor de sonido, en 0xC000 |
| STG1-9.COM | Los guiones: 1-5 las fases, 6 continuar, 7 el título, 8 el final, 9 el paso del título a la fase 1 |
| MAP1-9.COM, PAT1-9.COM | El fondo de cada fase: su mapa y sus patrones |
| IN.COM | Los patrones comunes a todas las fases (0x00-0x39) |
| EN1A-EN8E P/C.COM | Los juegos de patrones (P) y colores (C) de los enemigos, los jefes y el final |
| SPP1-5.COM, SPC1-5.COM | Los sprites de cada fase: patrones y colores |
| BGM1-5.COM, BGM8.COM | La música de cada fase y la del final |
| EN.MAC, EM.EXT | Dos ficheros de la fuente de Namco (ver Curiosidades) |
| BSEC.COM, MBSEC.COM | Un sector de arranque anterior y el programa que lo escribía |
| A.COM, MAP0, PAT0, SPR1-4, SPP, SPC | Ficheros que nadie carga (ver Curiosidades) |

## Arrancar sin MSX-DOS

La ROM del disco lee el sector de arranque en 0xC000 y lo llama dos veces (SF aún no está). El sector de
arranque usa las rutinas de disco de la propia ROM (el BDOS de 0xF37D): lee el **sector 0x59E**, que no es de
ningún fichero, en 0xC200. Ese es el cargador de verdad: se copia a 0xC01F, arma un bloque de control de fichero
(FCB) y lee **BOOT.COM** en 0x0100 con las llamadas 0x0F, 0x1A y 0x14 del BDOS. Si el sector de arranque no
puede leer, escribe "Boot Error!! Please Reset" y se para.

BOOT.COM pregunta a la BIOS la versión de MSX (SCREEN 4 en un MSX2, SCREEN 2 en un MSX1: solo BOOT y SF lo
miran), carga PSG.COM en 0xC000 y SYS.COM en 0xD000, engancha la interrupción al motor de sonido y salta a SYS.
SYS carga SF.COM en 0x0100, llama a su preparación en 0x0100 y salta a 0x0106, el juego. Todos los ficheros de
después se cargan igual, con un FCB y llamadas al BDOS, por su nombre: SF tiene sus tablas de nombres en 0x1E63
(PAT, MAP, EN, STG, SPP, SPC e IN).

## Los guiones

Todo lo que se mueve lo lleva un guion: la fase (cuándo sale cada enemigo, cuándo se para el scroll para un
jefe, qué música suena), cada enemigo, cada disparo y las pantallas del título, de continuar y del final. El
fichero STGn se carga en 0x7000 y SF lo ejecuta con un intérprete (tabla de órdenes en SF 0x3884). Hay 89
órdenes, con códigos de 0x00 a 0x58, y sus nombres son los de **EM.EXT**, el fichero de Namco que se quedó en el
disco: CC, UU, RU, RR... (las ocho direcciones), GOTO, GOSUB, APP (sale un enemigo), SHOT, BM (música), SCRSTP y
SCRSTR (paran y vuelven a arrancar el scroll), CGTRSF (carga un juego de patrones de enemigos), ALLCRASH (explotan
todos los enemigos menos el jefe) y las demás. **EN.MAC** tiene las macros que escriben cada orden, así que
también da el formato de sus argumentos.

tools/guion.py decodifica los nueve STG siguiendo el flujo desde sus tablas (0x7002: los guiones de cada tipo de
muerte; 0x7080: las plantillas de los objetos) y los vuelve a escribir con las macros de EN.MAC
(`guion.py lista <n>`): 3.708 órdenes, 0 que no casen. Solo se usan 53 de los 89 tipos. Donde las macros y el
motor no coinciden, manda el motor: $LDB se olvida de escribir su propio código, y $CGTRSFV escribe dos
argumentos cuando el motor lee tres.

## Los dibujos

El juego va en SCREEN 4 (patrones en 0x0000 en tres tercios, colores en 0x2000, nombres en 0x1800, sprites en
0x1E00 con sus colores en 0x1C00). Los 256 patrones de cada tercio se juntan de varios ficheros: del 0x00 al 0x39
salen de IN.COM, con algunos trozos de SF encima (el marcador de la fase); luego van los patrones del juego de
enemigos que pide el guion (CGTRSF), hasta el límite de 0xFB10; el resto son los PATn de la fase. El marcador son
dos filas abajo, pintadas con los trozos de SF: el arma, la dirección, la energía y la velocidad.

Los enemigos y los jefes se montan con **cuadros** (el formato de EN.MAC: un vector de choque, el número de
piezas y, de cada una, su desplazamiento desde el centro y su patrón), hechos de patrones de fondo o de sprites de
16 x 16. Cada cuadro lo pinta tools/figuras.py con el banco que carga su guion, contrastado con los patrones que
el juego tenía en la VRAM mientras estaba en pantalla (tools/coteja_figuras.py).

## La caché de VRAM

SF mira el bit 2 de MODE (0xFAFC), que la BIOS pone cuando la máquina tiene **128 KB de VRAM**. Con él, el título,
continuar y el paso antes de la fase 1 (STG7, STG6 y STG9) se guardan en la VRAM alta la primera vez que se
cargan, y luego salen de allí en vez del disco (SF 0x1816, 0x1895, 0x1914). El final va más lejos: sus gráficos
(los ficheros EN8) se cargan en la VRAM 0x10000-0x14FFF, y sus guiones los copian de allí a la pantalla con la
orden CGTRSFV (SF 0x3D29). Su mapa y sus patrones son los de la caché del título.

## El sonido

PSG.COM se llama desde la interrupción (BOOT pone un salto a 0xC000 en 0x0038) y toca la música con los tres
canales del PSG, que comparte con los efectos de sonido. Ver La música.

## Cómo se coteja

- `make verify`: se vuelve a ensamblar cada listado y se rehace el disco byte a byte (sha1 2a86772d...).
- Nuestro emulador (tools/maquina.py: Z80, V9938 y las llamadas al BDOS que hace el juego) corre el disco entero.
  El juego jugado en él marca el código que se ejecuta (src/*.vivo) y da los GIF.
- tools/coteja_mapas.py: la pantalla del emulador cae en el mapa que pinta tools/mapas.py.
- tools/coteja_marcador.py: el marcador dibujado desde el disco es igual que el del juego, 0 de 4.096 puntos
  distintos.
- tools/coteja_musica.py: la música del motor ejecutado aparte es la misma que en el juego.
- tools/coteja_final.py: qué dibujo y qué banco usa el final en cada momento.
- `make test`: el disco, los guiones, los mapas, la música, los restos y el Z80.
