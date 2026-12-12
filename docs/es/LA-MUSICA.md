# La música

Todas las músicas del disco, tocadas con el motor de sonido del propio disco. *Barunba* solo usa el **PSG**:
PSG.COM es el motor (BOOT.COM lo carga en 0xC000 y lo engancha a la interrupción) y cada fase tiene su fichero
BGM, que se carga en 0xB000, con una tabla de piezas al principio (una palabra por pieza, tres canales cada una).

Cómo se han hecho: tools/sonido.py ejecuta el motor en nuestro Z80 y apunta lo que escribe en el PSG en cada
cuadro (60 por segundo); tools/musica.py lo sintetiza y lo pasa a MP3. Cotejado con el juego en nuestro emulador
(tools/coteja_musica.py): en las fases 1 a 5, los primeros 1.500 cuadros de música se escriben exactamente
igual. Solo músicas, sin efectos de sonido. Las que se repiten llevan una vuelta entera tras la entrada y se
funden.

También se ha medido quién toca qué (tools/sonda_piezas.py): solo hay tres sitios que piden una pieza. SF 0x1ACB
toca la pieza 0 al empezar una fase, SF 0x1589 la pieza 4 entre fases, y los guiones tocan las demás con su orden
BM: los de los STG, las piezas 0, 1, 8 y 9, y el de la explosión de la nave, que SF lleva dentro (0x5CA8), la 3 (la
orden de 0x5CC6). La pantalla del título no tiene música.

| Pieza | Fichero | | |
|---|---|---|---|
| Fase 1 | BGM1, pieza 0 | entrada 0:04, se repite cada 0:40 | <audio controls src="../audio/bgm1_0.mp3"></audio> |
| Fase 2 | BGM2, pieza 0 | entrada 0:03, se repite cada 2:02 | <audio controls src="../audio/bgm2_0.mp3"></audio> |
| Fase 3 | BGM3, pieza 0 | entrada 0:04, se repite cada 0:29 | <audio controls src="../audio/bgm3_0.mp3"></audio> |
| Fase 4 | BGM4, pieza 0 | entrada 2:31, se repite cada 0:44 | <audio controls src="../audio/bgm4_0.mp3"></audio> |
| Fase 5 | BGM5, pieza 0 | se repite cada 0:53 | <audio controls src="../audio/bgm5_0.mp3"></audio> |
| El jefe | BGM1, pieza 1 (la misma en BGM2-5) | entrada 0:12, se repite cada 0:23 | <audio controls src="../audio/bgm1_1.mp3"></audio> |
| El jefe final | BGM5, pieza 9 | entrada 0:12, se repite cada 0:53 | <audio controls src="../audio/bgm5_9.mp3"></audio> |
| La nave cae | BGM1, pieza 3 (la misma en todos) | 0:07 | <audio controls src="../audio/bgm1_3.mp3"></audio> |
| Entre fases | BGM1, pieza 4 (la misma en todos) | se repite cada 0:07 | <audio controls src="../audio/bgm1_4.mp3"></audio> |
| El final | BGM8, pieza 8 (la misma partitura que la 0) | 1:10 | <audio controls src="../audio/bgm8_0.mp3"></audio> |
| Los créditos | BGM8, pieza 9 | 0:54 | <audio controls src="../audio/bgm8_9.mp3"></audio> |

## Las dos que nadie toca

| Pieza | Fichero | | |
|---|---|---|---|
| Pieza 2 | BGM1-4 (la misma en los cuatro) | 0:09 | <audio controls src="../audio/bgm1_2.mp3"></audio> |
| A.COM | un fichero suelto | 0:19 | <audio controls src="../audio/a_0.mp3"></audio> |

La **pieza 2** está en BGM1 a BGM4, pero ni SF ni ningún guion la piden: las órdenes BM de los guiones solo usan
la 0, la 1, la 3, la 8 y la 9, y FDIN_BM, la otra orden que podría, no está en ningún guion. También se ha medido: matar
al jefe no la toca.

**A.COM** (512 bytes) es una pieza sin tabla: tres palabras (dónde empieza cada canal) y la partitura, en el
mismo formato que los BGM. SF no la nombra en su lista de ficheros, y su partitura no está en ningún otro
fichero. Para oírla, tools/sonido.py la pone en 0xA000 y hace que la pieza 0 de la tabla apunte a ella.
