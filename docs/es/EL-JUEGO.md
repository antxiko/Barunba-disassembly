# El juego

*Barunba* es un matamarcianos de Namcot para MSX2 (1990), en un disco. La nave es una cápsula redonda con el
cañón en una torreta: vuela en cualquier dirección mientras el scroll la lleva por cinco fases, y el cañón solo
dispara hacia donde apunta la torreta.

Todo lo de esta página sale del código (SF.COM y los guiones STG) y se ha cotejado ejecutando el juego en nuestro
emulador (tools/maquina.py). Los GIF son partidas en ese emulador, con un mando a ciegas (direcciones y disparos al
azar, siempre con la misma semilla) y la nave inmortal para que la fase siga.

## El título

<img src="../imagenes/titulo.gif" alt="La pantalla del título" width="512">

El título es un guion (STG7) y no tiene música. Si no se pulsa nada no pasa nada: a los 1.567 cuadros se vuelve a
cargar el título (no hay demostración). La barra espaciadora o el botón empiezan.

## Los mandos

Los cursores o la palanca mueven la nave. El **botón A** (Z o el gatillo A) gira la torreta a la siguiente de sus
cuatro direcciones (SF 0x031B) y el **botón B** (MAYÚSCULAS o el gatillo B) dispara hacia allí (0x31C8). La tecla
**0** pausa el juego.

## El marcador

<img src="../imagenes/marcador1.png" alt="El marcador de la fase 1" width="512">

Dos filas abajo, pintadas aquí desde el disco igual que lo hace el juego (tools/figuras.py; 0 puntos distintos del
del juego): la barra del arma, la dirección de la torreta, el arma, la **energía** (hasta 5) y la **velocidad** (1
la más rápida, 8 puntos por cuadro; 5 la más lenta, 2 puntos cada 2 cuadros).

La nave tiene una sola vida: cada golpe le quita energía y, a 0, la nave cae (SF 0x49C8). Hay dos cosas que se
gastan solas: cada 90 segundos la nave pierde una velocidad (0x046B), y cada 255 disparos el arma baja un nivel
(0x0460).

## Los objetos

Algunos enemigos sueltan un objeto. Cuál, se decide con un número al azar de 0 a 99 (SF 0x48AB): menos de 3, bomba;
menos de 6, el malo; menos de 40, velocidad; menos de 70, arma; el resto, energía. Pero ese número es un byte (0 a
255) módulo 100 (SF 0x2D0D), así que del 0 al 55 sale más a menudo que del 56 al 99 (3 bytes frente a 2), y las
probabilidades no son las de los tramos. Medido en nuestro emulador, 20.000 veces (tools/sonda_v1.py objetos):

| Objeto | Probabilidad | Qué hace (SF) |
|---|---|---|
| Velocidad | 40 % (102 de 256) | cada tres, la nave va una velocidad más rápida y los 90 segundos vuelven a empezar (0x4784) |
| Arma | 30 % (76 de 256) | la barra baja 2; a 0, el arma sube un nivel, hasta el 4 (0x47AB) |
| Energía | 23 % (60 de 256) | cada tres, un punto más de energía, hasta 5 (0x47EF) |
| Bomba | 3,5 % (9 de 256) | explotan todos los enemigos de la pantalla, menos el jefe (0x4812) |
| El malo | 3,5 % (9 de 256) | todo como al empezar: velocidad 5, arma 0, barras llenas, sin compañeros (0x483C) |

El arma tiene cinco niveles (del 0 al 4). Los niveles 0 a 2 disparan al pulsar el botón B; el 3 y el 4 disparan a
su manera (SF 0x3198) y cada uno trae un compañero que vuela con la nave (0x47AB, 0x06ED).

## Las cinco fases

Cada fase es un guion (STG1-5), un mapa (MAP1-5 y PAT1-5), sus juegos de enemigos (EN1A-EN5C), sus sprites (SPP1-5,
SPC1-5) y su música (BGM1-5). El scroll sigue un camino por el mapa y se para con los jefes. Los mapas, dibujados
enteros desde el disco, están en la página de Los dibujos.

<img src="../imagenes/fase1.gif" alt="Fase 1" width="512">
<img src="../imagenes/fase2.gif" alt="Fase 2" width="512">
<img src="../imagenes/fase3.gif" alt="Fase 3" width="512">
<img src="../imagenes/fase4.gif" alt="Fase 4" width="512">
<img src="../imagenes/fase5.gif" alt="Fase 5" width="512">

## Los jefes

Cada fase tiene su jefe, que llega con la pieza 1 de la música de la fase (la orden BM del guion); la fase 5 tiene
además el jefe final, con la pieza 9. Por el camino hay jefes que paran el scroll (SCRSTP) hasta que mueren, y que
cargan sus patrones al aparecer (CGTRSF, que según EN.MAC solo se debe usar con el scroll parado).

Estos GIF empiezan cuando empieza la música del jefe. Para llegar antes, el scroll va a la velocidad de la tecla de
prueba 2 (ver Curiosidades); el mando a ciegas no mata a los jefes de mitad de camino, así que a los 10 segundos de
scroll parado se los mata como lo hace SF (0x496E). Desde la música no se fuerza nada (tools/graba_gif.py jefe).

<img src="../imagenes/jefe1.gif" alt="El jefe de la fase 1" width="512">
<img src="../imagenes/jefe2.gif" alt="El jefe de la fase 2" width="512">
<img src="../imagenes/jefe3.gif" alt="El jefe de la fase 3" width="512">
<img src="../imagenes/jefe4.gif" alt="El jefe de la fase 4" width="512">

El de la fase 4 no es una figura grande: son las dos figuras rojas. Su guion (STG4 0x82C5) mata todo lo que hay
(ALLCRASH), para el scroll, carga sus patrones, toca la pieza 1 y arranca un segundo objeto igual (0x8309). Los dos
entran por abajo y recorren la misma ruta en espejo (MVT con la tabla 0x8653, uno en modo 0 y otro en modo 2: medido,
sus X suman siempre 184) disparando las bolas verdes.
<img src="../imagenes/jefe5.gif" alt="El jefe de la fase 5" width="512">
<img src="../imagenes/jefe_final.gif" alt="El jefe final" width="512">

## Continuar

Cuando la nave cae, a los 8 segundos sale la pantalla de continuar (STG6, SF 0x13B9). Muestra las fases a las que
se llegó, y F1 a F5 vuelven a empezar en esa fase. Pero cuenta la fase donde cayó la nave (0x6362), no la más
lejana: medido, tras caer en la fase 3, F4 no hace nada y F2 empieza la fase 2 (tools/sonda_continuar.py). El botón
empieza una partida nueva desde la fase 1.

## El final

<img src="../imagenes/final.gif" alt="El final" width="512">

Tras el último jefe, el final (STG8 y los ficheros EN8, música BGM8) enseña tres dibujos como fotografías, una
escena de noche con el piloto junto a la nave y los créditos. Los textos van en la letra del propio final (EN8E),
pintados aquí desde el disco en el mismo orden:

| Texto | En castellano |
|---|---|
| 一路、人々のまつ 村へ・・・。 | Derechos al pueblo, donde la gente espera... |
| これでまた、村にかえってくることが出来た。 | Y así pude volver al pueblo otra vez. |
| よろこびを 祝って、"はい!! 記念写真。" | Para celebrarlo: "¡¡Patata!! Una foto de recuerdo." |
| そして 戦いは 終わった。 | Y así acabó la batalla. |
| 人々を おそった "狂気"は 去って行った。 | La "locura" que atacó a la gente se ha ido. |
| 一息の深呼吸とともに、 | Con una respiración honda, |
| 俺の体に 生命がよみがえってくるかのようだ。 | es como si la vida me volviera al cuerpo. |
| これで 明日の太陽がおがめる・・・。 | Ahora veré el sol de mañana... |
| そう今、俺はそれを 実感している。 | Sí, ahora mismo lo siento de verdad. |
| 終わりだ・・・・。 | Se acabó.... |
| もう、終わりなのだ・・・・・・。 | Ya se ha acabado todo...... (sale letra a letra: STG8 ensancha el cuadro de una en una, 0x7FF0/0x7FF6) |

Los créditos: programación, H. Miyakushi y N. Nakamura; gráficos, D. Kiyasu, Makoto, M. Tamura y A. Yamamoto;
diseño del juego, T. Kajii; dirección musical, Makiko Ito; composición del sonido, H. Nishikawa. Tras el final, el juego vuelve a empezar desde la fase 1 (SF 0x049B).
