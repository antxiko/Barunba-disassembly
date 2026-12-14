# Los dibujos

Nada de esto es una captura: lo dibuja código nuestro a partir de los datos del disco, con los patrones, los
colores y la paleta que usa el juego. Las imágenes pequeñas enlazan a la entera a 1:1 (o a 2:1 cuando se dice).

## El logotipo

<img src="../imagenes/logotipo.png" alt="El logotipo" width="384">

El título lo monta tools/titulo.py desde el disco, como SF (0x1473): el mapa 7 con el scroll parado en su fila
122, encima los dos cuadros del logotipo de STG7 (0x72F7 y 0x73BC, que entran uno por cada lado y se quedan en la
fila 2, columna 4) y los textos de STG7. Donde los cuadros tienen un 0 se ve el mapa: el cielo y las montañas que
asoman por los huecos de las letras. La tabla de nombres montada es igual byte a byte a la de nuestro emulador en
el cuadro 1000 (tests/test_titulo.py), y la imagen, punto a punto (tools/titulo.py captura). El título se ve con la paleta de la BIOS. A 2:1:

<img src="../imagenes/titulo.png" alt="El título" width="512">

## Los mapas

El fondo de cada fase es un mapa de bloques de 8 x 8 patrones, 64 x 64 puntos (MAPn), colocados según la cabecera
de su guion y pintados con el banco de patrones de la fase (IN, los trozos de SF y PATn). tools/mapas.py los dibuja
enteros; tools/coteja_mapas.py comprueba que lo que enseña nuestro emulador cae en ellos.

[![Fase 1](../imagenes/mapa1_peq.png)](../imagenes/mapa1.png)

[![Fase 2](../imagenes/mapa2_peq.png)](../imagenes/mapa2.png)

[![Fase 3](../imagenes/mapa3_peq.png)](../imagenes/mapa3.png)

[![Fase 4](../imagenes/mapa4_peq.png)](../imagenes/mapa4.png)

[![Fase 5](../imagenes/mapa5_peq.png)](../imagenes/mapa5.png)

Las fases no usan la paleta de la BIOS: al preparar cada fase SF pone la de 0x6B55 (0x128C), que cambia el
color 7 (el cielo, más claro) y el 11. Y al llegar al último jefe el juego carga otro juego de patrones: el final
de los mapas 1, 3 y 5 va pintado aquí con ese (el cielo del dragón, el suelo de la criatura y la torre del jefe
final). Medido con tools/coteja_mapas_jefe.py, que recorre cada fase en nuestro emulador hasta después de su jefe y
compara punto a punto cada casilla de mapa que se ve: 390 pantallas y 259.201 casillas, 0 distintas en las fases 1,
3 y 4, una en la 2 y 87 en la 5. Esas 87 son todas el patrón 0xE3, que en la fase 5 está animado: lo reescribe un
animador de SF (0x25FB, un cuadro de 8 bytes al patrón en los tres tercios). Las zonas del mapa por las que la
partida no pasa no se han podido comparar.

El mapa 6 es el dibujo de la pantalla de continuar, y el 7 el cielo del título, de 21 bloques de alto. MAP9 (el paso
antes de la fase 1) es negro: su disposición está toda a cero y su bloque 0 está vacío.

<img src="../imagenes/mapa6.png" alt="Mapa 6, continuar" width="256"> <img src="../imagenes/mapa7.png" alt="Mapa 7, el título" width="256">

## Los enemigos y los jefes

tools/registro.py juega cada fase en nuestro emulador hasta su jefe y apunta, cuadro a cuadro, qué cuadro enseña
cada uno de los 20 objetos (0x6544), dónde está y con qué juego de patrones lo pinta SF (medido en la VRAM en el
momento de pintarlo). Con eso tools/bestiario.py dibuja desde el disco cada clase de enemigo (los que nacen con el
mismo cuadro) con su animación entera, de nacer a explotar, al ritmo del juego. Los de patrones se colocan como
pinta_cuadro (SF 0x5873) y los que van por detrás del fondo como pinta_detras_cuadro (0x58E8), que suma una
casilla más y cruza dy y dx; los de sprites como SF 0x410D, con sus colores de SPCn y la mezcla CC del VDP. Cada
figura va sobre el cielo en la fase 1 y sobre negro en las demás, a 2:1.

### Los jefes, montados

Un jefe es uno o varios objetos. Aquí van juntos, cada pieza en su sitio, desde que suena su música (hasta 20
segundos), a 2:1. La torre del jefe final es parte del mapa 5, y encima van sus objetos; va
en una imagen fija porque, con el scroll ya parado, no se mueve. Cotejado con la pantalla de nuestro emulador (tools/coteja_escena.py, cinco cuadros por jefe),
los puntos de los objetos iguales son el 99,5 % en la fase 1, el 98,6 % en la 2, el 99,2 % en la 3 (va por detrás
del fondo) y el 98,6 % en la 5, con sus dos jefes. Lo que no casa no se ha mirado punto a punto.

<img src="../imagenes/montado_jefe1.gif" alt="Jefe de la fase 1"> <img src="../imagenes/montado_jefe2.gif" alt="Jefe de la fase 2">
<img src="../imagenes/montado_jefe3.gif" alt="Jefe de la fase 3"> <img src="../imagenes/montado_jefe5.gif" alt="Jefe de la fase 5">
<img src="../imagenes/montado_jefe_final.png" alt="Jefe final">

El jefe de la fase 4 son dos figuras rojas iguales en espejo, que están en la hoja de la fase 4; se ve en marcha en
El juego.

### Fase 1

<img src="../imagenes/bestiario1.png" alt="Los enemigos de la fase 1">

<img src="../imagenes/bestiario/fase1_7B46.gif" alt="7B46"> <img src="../imagenes/bestiario/fase1_7B88.gif" alt="7B88"> <img src="../imagenes/bestiario/fase1_76FA.gif" alt="76FA"> <img src="../imagenes/bestiario/fase1_7B17.gif" alt="7B17"> <img src="../imagenes/bestiario/fase1_7724.gif" alt="7724"> <img src="../imagenes/bestiario/fase1_77AC.gif" alt="77AC"> <img src="../imagenes/bestiario/fase1_7BEB.gif" alt="7BEB"> <img src="../imagenes/bestiario/fase1_7BBE.gif" alt="7BBE"> <img src="../imagenes/bestiario/fase1_7B76.gif" alt="7B76"> <img src="../imagenes/bestiario/fase1_7B9A.gif" alt="7B9A"> <img src="../imagenes/bestiario/fase1_7902.gif" alt="7902"> <img src="../imagenes/bestiario/fase1_7BFD.gif" alt="7BFD"> <img src="../imagenes/bestiario/fase1_7BF4.gif" alt="7BF4">

### Fase 2

<img src="../imagenes/bestiario2.png" alt="Los enemigos de la fase 2">

<img src="../imagenes/bestiario/fase2_7933.gif" alt="7933"> <img src="../imagenes/bestiario/fase2_799F.gif" alt="799F"> <img src="../imagenes/bestiario/fase2_762A.gif" alt="762A"> <img src="../imagenes/bestiario/fase2_7921.gif" alt="7921"> <img src="../imagenes/bestiario/fase2_7918.gif" alt="7918"> <img src="../imagenes/bestiario/fase2_768F.gif" alt="768F"> <img src="../imagenes/bestiario/fase2_79A8.gif" alt="79A8"> <img src="../imagenes/bestiario/fase2_7649.gif" alt="7649"> <img src="../imagenes/bestiario/fase2_797B.gif" alt="797B"> <img src="../imagenes/bestiario/fase2_763C.gif" alt="763C"> <img src="../imagenes/bestiario/fase2_7671.gif" alt="7671"> <img src="../imagenes/bestiario/fase2_79B1.gif" alt="79B1"> <img src="../imagenes/bestiario/fase2_79DE.gif" alt="79DE">

### Fase 3

<img src="../imagenes/bestiario3.png" alt="Los enemigos de la fase 3">

<img src="../imagenes/bestiario/fase3_7A24.gif" alt="7A24"> <img src="../imagenes/bestiario/fase3_7C1B.gif" alt="7C1B"> <img src="../imagenes/bestiario/fase3_7A0A.gif" alt="7A0A"> <img src="../imagenes/bestiario/fase3_7A9B.gif" alt="7A9B"> <img src="../imagenes/bestiario/fase3_7C78.gif" alt="7C78"> <img src="../imagenes/bestiario/fase3_7A60.gif" alt="7A60"> <img src="../imagenes/bestiario/fase3_7C45.gif" alt="7C45"> <img src="../imagenes/bestiario/fase3_7C2D.gif" alt="7C2D"> <img src="../imagenes/bestiario/fase3_7A4B.gif" alt="7A4B"> <img src="../imagenes/bestiario/fase3_7C5D.gif" alt="7C5D"> <img src="../imagenes/bestiario/fase3_7A75.gif" alt="7A75"> <img src="../imagenes/bestiario/fase3_7A36.gif" alt="7A36"> <img src="../imagenes/bestiario/fase3_7C93.gif" alt="7C93">

### Fase 4

<img src="../imagenes/bestiario4.png" alt="Los enemigos de la fase 4">

<img src="../imagenes/bestiario/fase4_7958.gif" alt="7958"> <img src="../imagenes/bestiario/fase4_79BF.gif" alt="79BF"> <img src="../imagenes/bestiario/fase4_7BC3.gif" alt="7BC3"> <img src="../imagenes/bestiario/fase4_7C14.gif" alt="7C14"> <img src="../imagenes/bestiario/fase4_79E8.gif" alt="79E8"> <img src="../imagenes/bestiario/fase4_794B.gif" alt="794B"> <img src="../imagenes/bestiario/fase4_793E.gif" alt="793E"> <img src="../imagenes/bestiario/fase4_7B9F.gif" alt="7B9F"> <img src="../imagenes/bestiario/fase4_7BB1.gif" alt="7BB1"> <img src="../imagenes/bestiario/fase4_790A.gif" alt="790A"> <img src="../imagenes/bestiario/fase4_7928.gif" alt="7928"> <img src="../imagenes/bestiario/fase4_791F.gif" alt="791F"> <img src="../imagenes/bestiario/fase4_7C0B.gif" alt="7C0B"> <img src="../imagenes/bestiario/fase4_7A3D.gif" alt="7A3D"> <img src="../imagenes/bestiario/fase4_7A52.gif" alt="7A52">

### Fase 5

<img src="../imagenes/bestiario5.png" alt="Los enemigos de la fase 5">

<img src="../imagenes/bestiario/fase5_7AAD.gif" alt="7AAD"> <img src="../imagenes/bestiario/fase5_78F5.gif" alt="78F5"> <img src="../imagenes/bestiario/fase5_790A.gif" alt="790A"> <img src="../imagenes/bestiario/fase5_7BB2.gif" alt="7BB2"> <img src="../imagenes/bestiario/fase5_794C.gif" alt="794C"> <img src="../imagenes/bestiario/fase5_7BCD.gif" alt="7BCD"> <img src="../imagenes/bestiario/fase5_7AA4.gif" alt="7AA4"> <img src="../imagenes/bestiario/fase5_7AD1.gif" alt="7AD1"> <img src="../imagenes/bestiario/fase5_7A9B.gif" alt="7A9B"> <img src="../imagenes/bestiario/fase5_78B1.gif" alt="78B1"> <img src="../imagenes/bestiario/fase5_7BC4.gif" alt="7BC4"> <img src="../imagenes/bestiario/fase5_7B8E.gif" alt="7B8E"> <img src="../imagenes/bestiario/fase5_7BBB.gif" alt="7BBB"> <img src="../imagenes/bestiario/fase5_7B97.gif" alt="7B97"> <img src="../imagenes/bestiario/fase5_7894.gif" alt="7894"> <img src="../imagenes/bestiario/fase5_791F.gif" alt="791F"> <img src="../imagenes/bestiario/fase5_7877.gif" alt="7877">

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
