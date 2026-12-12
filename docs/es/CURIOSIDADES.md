# Curiosidades

Todo lo de aquí se ha leído en el código y, salvo que se diga otra cosa, medido en nuestro emulador.

## La fuente de Namco, olvidada en el disco

Dos ficheros del disco no son del juego sino del trabajo de los programadores: **EM.EXT** (2.326 bytes) y
**EN.MAC** (24.863 bytes), texto en Shift-JIS con comentarios en japonés. EM.EXT da nombre a cada una de las 89
órdenes del lenguaje de guiones (CC, UU, RU... GOTO, GOSUB, APP, SHOT, BM, CGTRSFV...) y a los bits del estado de
un objeto; EN.MAC tiene las macros que escriben cada orden. Con ellos, tools/guion.py puede volver a escribir los
nueve guiones del disco con las palabras de sus programadores (ver Por dentro). Algunos de sus comentarios,
traducidos:

| En el fichero | En castellano |
|---|---|
| `ND: EQU 01000000B ; 無敵 (non death)` | ND: invencible (no muere) |
| `NJDG: EQU 00100000B ; ジャッジ 無視` | NJDG: no mira los choques |
| `ボス以外の、全てのＥＮＥＭＹを、破壊する。` | (ALLCRASH) destruye todos los ENEMIGOS menos el jefe. |
| `prob : 発射確率（％） 0~127 % ; 0 = 絶対 出現 せず ; -1 = 絶対 出現` | (APP) probabilidad, de 0 a 127 %; 0 = no sale nunca; -1 = sale siempre |
| `FADE OUT speed (normal -8) 小さい程、速くフェードアウトする。` | cuanto más pequeño, más rápido funde |
| `ジェネレーターを 書き換える。注： スクロール ストップ後に、使用してください。` | (CGTRSF) cambia el generador de patrones. Nota: úsese después de parar el scroll. |
| `封印 Ｃｏｍｍａｎｄｓ （メモリ節約の為）` | órdenes selladas (para ahorrar memoria) |

Las fuentes no coinciden en todo con el juego: la macro $LDB se olvida de escribir su propio código, y $CGTRSFV
escribe dos argumentos cuando el motor lee tres. Solo 53 de las 89 órdenes salen en los guiones del disco.

## El directorio del disco de trabajo

Los sectores libres del disco no se limpiaron. En ellos hay **95 entradas de directorio de otro disco**, el que
usaban los programadores en una máquina MS-DOS (tools/restos.py): las fuentes (GMINIT.SRC de 38.715 bytes,
GUN.SRC, HERO.SRC, HIT.SRC, HRCALC.SRC, INIT.SRC, MACRO.SRC, FNT.SRC, CMAP.SRC), sus .EXT y .H, los ficheros por
lotes que montaban el juego (ALLASM.BAT, MKBAR.BAT, Q.BAT...), las herramientas (el editor MIFES y sus programas, el
enlazador LNK2, LIB2, CUTDSEG, TABCONV), las tablas de símbolos (GAME.SYM, SF.SYM, BOOT.MAP...) y dos SF.COM
anteriores, de 12.951 y 27.259 bytes (el del disco tiene 27.285). También hay ficheros de una fase 9 con enemigos
que el disco no tiene (MAP9.MDB, EN9A.PDB, EN9AP.DAT, EN9AC.DAT), y trozos de las propias fuentes, como la lista de
`extern` con ENEMY_WORK, HERO_WK e ITEM_WK, o SET_PAT0 y PRINT_MSG.

## Las teclas de prueba

SF lee las teclas 1, 2 y 3 durante la partida (0x0750) y cambia cada cuánto avanza el scroll (0x02D7, normalmente
cada 25 vueltas del bucle principal). Medido en la fase 1 (tools/sonda_teclas.py): con la **2** baja a 1, lo más
rápido, en menos de 100 cuadros; con la **3** vuelve a 25; con la **1** sube y, como el bucle da muchas vueltas en
cada cuadro, pasa de 255 y da la vuelta (a los 100 cuadros estaba en 0).

## Código que sobró

Tres rutinas de SF que no llama nadie: una copia del bucle principal sin su salto (0x02C5), una que leía las teclas
para subir el escudo, bajar el arma y cosas así (0x063C) y otra que subía el arma hasta la 4 y llamaba a los
compañeros (0x06B3). Parecen herramientas de prueba que se desconectaron.

## Ficheros que nadie carga

Se ha jugado en nuestro emulador por las cinco fases, los jefes, continuar, el título y el final, y estos ficheros
no se cargaron nunca; SF tampoco los nombra:

- **A.COM**: una música, que se puede oír en la página de La música, junto a la pieza 2 de BGM1-4, que está en los
  ficheros pero no la toca nadie.
- **SPR1-4.COM**: sprites de 16 x 16 sin colores, dibujados en la página de Los dibujos.
- **SPP.COM** está todo a cero, y **SPC.COM** solo tiene 64 bytes a 0xFF.
- **MAP0.COM** y **PAT0.COM**, un mapa y unos patrones sin fase.

Y al revés: SF nombra ficheros que no están en el disco, MAP8 y STGA.

## Un arranque anterior

**BSEC.COM** es un sector de arranque, con los mismos datos del disco que el de verdad, pero más sencillo: carga
BOOT.COM directamente. **MBSEC.COM** es el programita que lo escribía en el sector 0. El disco que se vendió arranca
en cambio en dos pasos, con el cargador del sector 0x59E (ver Por dentro).

## El final y la VRAM alta

El final guarda sus gráficos en la VRAM 0x10000-0x14FFF, que solo existe en una máquina con 128 KB de VRAM, y saca
su mapa y sus patrones de la caché del título, que SF solo llena si MODE dice 128 KB (ver Por dentro). En nuestro
emulador, con MODE diciendo menos, el final sale con basura. También se ha medido en openMSX
(tools/omsx_final.tcl, con la VRAM volcada y pintada con nuestro código por tools/omsx_final.py): en un Philips
NMS 8250 (128 KB de VRAM, MODE 04) el final se ve bien, y en la misma máquina con la VRAM recortada a 64 KB (MODE 02)
el mismo final, alcanzado igual, es basura roja: las fotos y los textos salen como bloques sin forma. El juego
funciona en un MSX2 de 64 KB, pero su final no.
