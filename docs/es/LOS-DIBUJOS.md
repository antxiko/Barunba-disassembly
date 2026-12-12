# Los dibujos

Nada de esto es una captura: lo dibuja código nuestro a partir de los datos del disco, con los patrones, los
colores y la paleta que usa el juego. Las imágenes pequeñas enlazan a la entera a 1:1 (o a 2:1 cuando se dice).

## El logotipo

<img src="../imagenes/logotipo.png" alt="El logotipo" width="384">

El logotipo del título lo pinta STG7 con dos cuadros (0x72F7 para las filas pares, 0x73BC para las impares) con los
patrones de PAT7. Medido en nuestro emulador: los 138 patrones del logotipo en la VRAM son los de PAT7, en las filas
2 a 11 desde la columna 4 (tools/figuras.py logotipo; a 2:1).

## Los mapas

El fondo de cada fase es un mapa de bloques de 8 x 8 patrones, 64 x 64 puntos (MAPn), colocados según la cabecera
de su guion y pintados con el banco de patrones de la fase (IN, los trozos de SF y PATn). tools/mapas.py los dibuja
enteros; tools/coteja_mapas.py comprueba que lo que enseña nuestro emulador cae en ellos.

[![Fase 1](../imagenes/mapa1_peq.png)](../imagenes/mapa1.png)

[![Fase 2](../imagenes/mapa2_peq.png)](../imagenes/mapa2.png)

[![Fase 3](../imagenes/mapa3_peq.png)](../imagenes/mapa3.png)

[![Fase 4](../imagenes/mapa4_peq.png)](../imagenes/mapa4.png)

[![Fase 5](../imagenes/mapa5_peq.png)](../imagenes/mapa5.png)

El mapa 6 es el dibujo de la pantalla de continuar, y el 7 el cielo del título, de 21 bloques de alto. MAP9 (el paso
antes de la fase 1) es negro: su disposición está toda a cero y su bloque 0 está vacío.

<img src="../imagenes/mapa6.png" alt="Mapa 6, continuar" width="256"> <img src="../imagenes/mapa7.png" alt="Mapa 7, el título" width="256">

## Los enemigos y los jefes

Todos los cuadros que usan los guiones de cada fase (tools/figuras.py), hechos de patrones de fondo o de sprites de
16 x 16, con el juego de enemigos que carga su guion.

[![Fase 1](../imagenes/figuras1_peq.png)](../imagenes/figuras1.png)

[![Fase 2](../imagenes/figuras2_peq.png)](../imagenes/figuras2.png)

[![Fase 3](../imagenes/figuras3_peq.png)](../imagenes/figuras3.png)

[![Fase 4](../imagenes/figuras4_peq.png)](../imagenes/figuras4.png)

[![Fase 5](../imagenes/figuras5_peq.png)](../imagenes/figuras5.png)

## Los sprites

Los sprites de 16 x 16 de cada fase, SPPn con sus colores de SPCn (un color por línea), a 2:1.

<img src="../imagenes/sprites1.png" alt="Sprites de la fase 1" width="432">
<img src="../imagenes/sprites2.png" alt="Sprites de la fase 2" width="432">
<img src="../imagenes/sprites3.png" alt="Sprites de la fase 3" width="432">
<img src="../imagenes/sprites4.png" alt="Sprites de la fase 4" width="432">
<img src="../imagenes/sprites5.png" alt="Sprites de la fase 5" width="432">

SPR1 a SPR4 son otros cuatro ficheros de sprites de 16 x 16 que nadie carga (ver Curiosidades). No tienen colores y no los
usa ningún código, así que van en blanco, en el orden del VDP para sprites de 16 x 16, a 2:1; cómo se juntaban
(varios sprites encima unos de otros, o uno al lado de otro) no se puede saber:

<img src="../imagenes/sprites_spr1.png" alt="SPR1" width="432">
<img src="../imagenes/sprites_spr2.png" alt="SPR2" width="432">
<img src="../imagenes/sprites_spr3.png" alt="SPR3" width="432">
<img src="../imagenes/sprites_spr4.png" alt="SPR4" width="432">

## Los patrones comunes y el marcador

IN.COM tiene los patrones 0x00 a 0x39 que comparten todas las fases, y SF.COM 133 trozos de 8 x 8 (desde 0x078B)
que van encima: el arma, la dirección de la torreta, las barras y los adornos de cada fase. Los dos a 2:1.

<img src="../imagenes/in_com.png" alt="Los patrones de IN.COM" width="320"> <img src="../imagenes/trozos_sf.png" alt="Los trozos de SF" width="320">

El marcador de cada fase, como al empezar una partida, a 2:1 (0 puntos distintos del del juego):

<img src="../imagenes/marcador1.png" alt="Fase 1" width="512">
<img src="../imagenes/marcador2.png" alt="Fase 2" width="512">
<img src="../imagenes/marcador3.png" alt="Fase 3" width="512">
<img src="../imagenes/marcador4.png" alt="Fase 4" width="512">
<img src="../imagenes/marcador5.png" alt="Fase 5" width="512">

## El final

El final tiene sus propios cinco juegos de 256 patrones (EN8A a EN8E). Medido en nuestro emulador
(tools/coteja_final.py): el tercer tercio de la pantalla tiene siempre EN8E, la letra del final, con ASCII,
hiragana, katakana y los kanji de sus textos; los dibujos van en los otros dos tercios. El primero y el tercero son
el mismo cuadro de STG8 (0x728A), primero con EN8A y luego con EN8C; el segundo es 0x738B con EN8B. Aquí van
pintados con esos bancos, a 2:1:

<img src="../imagenes/final_foto_a.png" alt="Primer dibujo" width="288"> <img src="../imagenes/final_foto_b.png" alt="Segundo dibujo" width="288"> <img src="../imagenes/final_foto_c.png" alt="La foto de recuerdo" width="288">

Los textos y los créditos son cuadros de una fila con EN8E (STG8 desde 0x7B5C), a 2:1:

<img src="../imagenes/final_textos.png" alt="Los textos del final" width="352">

Los cinco juegos, cada uno con sus colores, a 2:1:

<img src="../imagenes/en8a.png" alt="EN8A" width="256"> <img src="../imagenes/en8b.png" alt="EN8B" width="256"> <img src="../imagenes/en8c.png" alt="EN8C" width="256"> <img src="../imagenes/en8d.png" alt="EN8D" width="256"> <img src="../imagenes/en8e.png" alt="EN8E" width="256">
