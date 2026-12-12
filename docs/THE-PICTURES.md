# The pictures

None of this is a screenshot: our own code draws it from the data on the disk, with the patterns, colours and
palette that the game uses. The small pictures link to the full one at 1:1 (or 2:1 when it is marked).

## The logo

<img src="imagenes/logotipo.png" alt="The logo" width="384">

The title's logo is drawn by STG7 with two frames (0x72F7 for the even rows, 0x73BC for the odd ones) using the
patterns of PAT7. Measured in our emulator: the 138 patterns of the logo in VRAM are those of PAT7, in rows 2 to
11 from column 4 (tools/figuras.py logotipo; shown at 2:1).

## The maps

Each stage's background is a map of blocks of 8 x 8 patterns, 64 x 64 pixels (MAPn), laid out by the header of its script and drawn
with the bank of patterns of the stage (IN, the pieces of SF and PATn). tools/mapas.py draws them whole;
tools/coteja_mapas.py checks that what our emulator shows falls on them.

[![Stage 1](imagenes/mapa1_peq.png)](imagenes/mapa1.png)

[![Stage 2](imagenes/mapa2_peq.png)](imagenes/mapa2.png)

[![Stage 3](imagenes/mapa3_peq.png)](imagenes/mapa3.png)

[![Stage 4](imagenes/mapa4_peq.png)](imagenes/mapa4.png)

[![Stage 5](imagenes/mapa5_peq.png)](imagenes/mapa5.png)

Map 6 is the picture of the continue screen, and map 7 the sky of the title, 21 blocks high. MAP9 (the step
before stage 1) is black: its layout is all zeros and its block 0 is empty.

<img src="imagenes/mapa6.png" alt="Map 6, continuing" width="256"> <img src="imagenes/mapa7.png" alt="Map 7, the title" width="256">

## The enemies and the bosses

Every frame that the scripts of each stage use (tools/figuras.py), built from background patterns or from 16 x
16 sprites, with the enemy set its script loads.

[![Stage 1](imagenes/figuras1_peq.png)](imagenes/figuras1.png)

[![Stage 2](imagenes/figuras2_peq.png)](imagenes/figuras2.png)

[![Stage 3](imagenes/figuras3_peq.png)](imagenes/figuras3.png)

[![Stage 4](imagenes/figuras4_peq.png)](imagenes/figuras4.png)

[![Stage 5](imagenes/figuras5_peq.png)](imagenes/figuras5.png)

## The sprites

The 16 x 16 sprites of each stage, SPPn with its colours from SPCn (one colour per line), at 2:1.

<img src="imagenes/sprites1.png" alt="Sprites of stage 1" width="432">
<img src="imagenes/sprites2.png" alt="Sprites of stage 2" width="432">
<img src="imagenes/sprites3.png" alt="Sprites of stage 3" width="432">
<img src="imagenes/sprites4.png" alt="Sprites of stage 4" width="432">
<img src="imagenes/sprites5.png" alt="Sprites of stage 5" width="432">

SPR1 to SPR4 are four more files of 16 x 16 sprites that nobody loads (see Curiosities). They have no colours and no
code uses them, so here they are in white, in the VDP's order for 16 x 16 sprites, at 2:1; how they were combined
(several sprites on top of each other, or side by side) cannot be known:

<img src="imagenes/sprites_spr1.png" alt="SPR1" width="432">
<img src="imagenes/sprites_spr2.png" alt="SPR2" width="432">
<img src="imagenes/sprites_spr3.png" alt="SPR3" width="432">
<img src="imagenes/sprites_spr4.png" alt="SPR4" width="432">

## The shared patterns and the status bar

IN.COM has the patterns 0x00 to 0x39 that every stage shares, and SF.COM 133 pieces of 8 x 8 (from 0x078B) that
go on top of them: the weapon, the direction of the turret, the bars and the decorations of each stage. Both at
2:1.

<img src="imagenes/in_com.png" alt="The patterns of IN.COM" width="320"> <img src="imagenes/trozos_sf.png" alt="The pieces of SF" width="320">

The status bar of each stage, as at the start of a game, at 2:1 (0 pixels different from the game's):

<img src="imagenes/marcador1.png" alt="Stage 1" width="512">
<img src="imagenes/marcador2.png" alt="Stage 2" width="512">
<img src="imagenes/marcador3.png" alt="Stage 3" width="512">
<img src="imagenes/marcador4.png" alt="Stage 4" width="512">
<img src="imagenes/marcador5.png" alt="Stage 5" width="512">

## The ending

The ending has its own five sets of 256 patterns (EN8A to EN8E). Measured in our emulator (tools/coteja_final.py):
the third third of the screen always has EN8E, the ending's font, with ASCII, hiragana, katakana and the kanji of
its texts; the pictures go in the other two thirds. The first and the third are the same frame of STG8 (0x728A),
first with EN8A and then with EN8C; the second is 0x738B with EN8B. Here they are drawn with those banks, at 2:1:

<img src="imagenes/final_foto_a.png" alt="First picture" width="288"> <img src="imagenes/final_foto_b.png" alt="Second picture" width="288"> <img src="imagenes/final_foto_c.png" alt="The souvenir photo" width="288">

The texts and the credits are frames of one row with EN8E (STG8 0x7B5C onwards), at 2:1:

<img src="imagenes/final_textos.png" alt="The texts of the ending" width="352">

The five sets, each with its colours, at 2:1:

<img src="imagenes/en8a.png" alt="EN8A" width="256"> <img src="imagenes/en8b.png" alt="EN8B" width="256"> <img src="imagenes/en8c.png" alt="EN8C" width="256"> <img src="imagenes/en8d.png" alt="EN8D" width="256"> <img src="imagenes/en8e.png" alt="EN8E" width="256">
