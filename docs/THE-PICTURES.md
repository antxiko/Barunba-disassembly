# The pictures

None of this is a screenshot: our own code draws it from the data on the disk, with the patterns, colours and
palette that the game uses. The small pictures link to the full one at 1:1 (or 2:1 when it is marked).

## The logo

<img src="imagenes/logotipo.png" alt="The logo" width="384">

tools/titulo.py builds the title from the disk the way SF does (0x1473): map 7 with the scroll stopped at its row
122, on top the two logo frames of STG7 (0x72F7 and 0x73BC, which slide in from each side and stop at row 2,
column 4) and the texts of STG7. Where the frames have a 0 the map shows through: the sky and the mountains seen
through the holes in the letters. The name table built this way is byte for byte the one in our emulator at frame
1000 (tests/test_titulo.py), and the picture pixel for pixel (tools/titulo.py captura). The title is shown with the BIOS palette. At 2:1:

<img src="imagenes/titulo.png" alt="The title" width="512">

## The maps

Each stage's background is a map of blocks of 8 x 8 patterns, 64 x 64 pixels (MAPn), laid out by the header of its script and drawn
with the bank of patterns of the stage (IN, the pieces of SF and PATn). tools/mapas.py draws them whole;
tools/coteja_mapas.py checks that what our emulator shows falls on them.

[![Stage 1](imagenes/mapa1_peq.png)](imagenes/mapa1.png)

[![Stage 2](imagenes/mapa2_peq.png)](imagenes/mapa2.png)

[![Stage 3](imagenes/mapa3_peq.png)](imagenes/mapa3.png)

[![Stage 4](imagenes/mapa4_peq.png)](imagenes/mapa4.png)

[![Stage 5](imagenes/mapa5_peq.png)](imagenes/mapa5.png)

The stages do not use the BIOS palette: when a stage is set up SF loads the one at 0x6B55 (0x128C), which changes
colour 7 (the sky, lighter) and colour 11. And on reaching the last boss the game loads another pattern set: the
end of maps 1, 3 and 5 is drawn here with it (the dragon's sky, the creature's ground and the final boss's tower).
Measured with tools/coteja_mapas_jefe.py, which goes through each stage in our emulator until after its boss and
compares every visible map cell pixel by pixel: 390 screens and 259,201 cells, 0 different in stages 1, 3 and 4,
one in stage 2 and 87 in stage 5. Those 87 are all pattern 0xE3, which is animated in stage 5: one of SF's
animators (0x25FB, an 8-byte frame copied to the pattern in the three thirds) rewrites it. The areas of the maps
that the game does not go through could not be compared.

Map 6 is the picture of the continue screen, and map 7 the sky of the title, 21 blocks high. MAP9 (the step
before stage 1) is black: its layout is all zeros and its block 0 is empty.

<img src="imagenes/mapa6.png" alt="Map 6, continuing" width="256"> <img src="imagenes/mapa7.png" alt="Map 7, the title" width="256">

## The enemies and the bosses

tools/registro.py plays each stage in our emulator up to its boss and records, frame by frame, which frame each of
the 20 objects (0x6544) shows, where it is and which pattern set SF draws it with (measured in VRAM at the moment
it is drawn). From that, tools/bestiario.py draws from the disk every class of enemy (those born with the same
frame) with its whole animation, from birth to explosion, at the game's pace. Pattern objects are placed like
pinta_cuadro (SF 0x5873), and the ones behind the background like pinta_detras_cuadro (0x58E8), which adds one
more cell and swaps dy and dx; sprite objects like SF 0x410D, with their colours from SPCn and the VDP's CC
mixing. Each figure sits on the sky in stage 1 and on black in the others, at 2:1.

### The bosses, assembled

A boss is one or several objects. Here they go together, each piece in its place, from the moment its music starts
(up to 20 seconds), at 2:1. The final boss's tower is part of map 5, with its objects on top; it is
a still picture because, once the scroll has stopped, it does not move. Checked against our emulator's screen (tools/coteja_escena.py, five frames per boss), the
pixels of the objects that are equal are 99.5 % in stage 1, 98.6 % in stage 2, 99.2 % in stage 3 (it is behind the
background) and 98.6 % in stage 5, with its two bosses. What does not match has not been looked at pixel by pixel.

<img src="imagenes/montado_jefe1.gif" alt="Stage 1 boss"> <img src="imagenes/montado_jefe2.gif" alt="Stage 2 boss">
<img src="imagenes/montado_jefe3.gif" alt="Stage 3 boss"> <img src="imagenes/montado_jefe5.gif" alt="Stage 5 boss">
<img src="imagenes/montado_jefe_final.png" alt="Final boss">

The stage 4 boss is two identical red figures, mirrored, which are in the stage 4 sheet; it can be seen in action in
The game.

### Stage 1

<img src="imagenes/bestiario1.png" alt="The enemies of stage 1">

<img src="imagenes/bestiario/fase1_7B46.gif" alt="7B46"> <img src="imagenes/bestiario/fase1_7B88.gif" alt="7B88"> <img src="imagenes/bestiario/fase1_76FA.gif" alt="76FA"> <img src="imagenes/bestiario/fase1_7B17.gif" alt="7B17"> <img src="imagenes/bestiario/fase1_7724.gif" alt="7724"> <img src="imagenes/bestiario/fase1_77AC.gif" alt="77AC"> <img src="imagenes/bestiario/fase1_7BEB.gif" alt="7BEB"> <img src="imagenes/bestiario/fase1_7BBE.gif" alt="7BBE"> <img src="imagenes/bestiario/fase1_7B76.gif" alt="7B76"> <img src="imagenes/bestiario/fase1_7B9A.gif" alt="7B9A"> <img src="imagenes/bestiario/fase1_7902.gif" alt="7902"> <img src="imagenes/bestiario/fase1_7BFD.gif" alt="7BFD"> <img src="imagenes/bestiario/fase1_7BF4.gif" alt="7BF4">

### Stage 2

<img src="imagenes/bestiario2.png" alt="The enemies of stage 2">

<img src="imagenes/bestiario/fase2_7933.gif" alt="7933"> <img src="imagenes/bestiario/fase2_799F.gif" alt="799F"> <img src="imagenes/bestiario/fase2_762A.gif" alt="762A"> <img src="imagenes/bestiario/fase2_7921.gif" alt="7921"> <img src="imagenes/bestiario/fase2_7918.gif" alt="7918"> <img src="imagenes/bestiario/fase2_768F.gif" alt="768F"> <img src="imagenes/bestiario/fase2_79A8.gif" alt="79A8"> <img src="imagenes/bestiario/fase2_7649.gif" alt="7649"> <img src="imagenes/bestiario/fase2_797B.gif" alt="797B"> <img src="imagenes/bestiario/fase2_763C.gif" alt="763C"> <img src="imagenes/bestiario/fase2_7671.gif" alt="7671"> <img src="imagenes/bestiario/fase2_79B1.gif" alt="79B1"> <img src="imagenes/bestiario/fase2_79DE.gif" alt="79DE">

### Stage 3

<img src="imagenes/bestiario3.png" alt="The enemies of stage 3">

<img src="imagenes/bestiario/fase3_7A24.gif" alt="7A24"> <img src="imagenes/bestiario/fase3_7C1B.gif" alt="7C1B"> <img src="imagenes/bestiario/fase3_7A0A.gif" alt="7A0A"> <img src="imagenes/bestiario/fase3_7A9B.gif" alt="7A9B"> <img src="imagenes/bestiario/fase3_7C78.gif" alt="7C78"> <img src="imagenes/bestiario/fase3_7A60.gif" alt="7A60"> <img src="imagenes/bestiario/fase3_7C45.gif" alt="7C45"> <img src="imagenes/bestiario/fase3_7C2D.gif" alt="7C2D"> <img src="imagenes/bestiario/fase3_7A4B.gif" alt="7A4B"> <img src="imagenes/bestiario/fase3_7C5D.gif" alt="7C5D"> <img src="imagenes/bestiario/fase3_7A75.gif" alt="7A75"> <img src="imagenes/bestiario/fase3_7A36.gif" alt="7A36"> <img src="imagenes/bestiario/fase3_7C93.gif" alt="7C93">

### Stage 4

<img src="imagenes/bestiario4.png" alt="The enemies of stage 4">

<img src="imagenes/bestiario/fase4_7958.gif" alt="7958"> <img src="imagenes/bestiario/fase4_79BF.gif" alt="79BF"> <img src="imagenes/bestiario/fase4_7BC3.gif" alt="7BC3"> <img src="imagenes/bestiario/fase4_7C14.gif" alt="7C14"> <img src="imagenes/bestiario/fase4_79E8.gif" alt="79E8"> <img src="imagenes/bestiario/fase4_794B.gif" alt="794B"> <img src="imagenes/bestiario/fase4_793E.gif" alt="793E"> <img src="imagenes/bestiario/fase4_7B9F.gif" alt="7B9F"> <img src="imagenes/bestiario/fase4_7BB1.gif" alt="7BB1"> <img src="imagenes/bestiario/fase4_790A.gif" alt="790A"> <img src="imagenes/bestiario/fase4_7928.gif" alt="7928"> <img src="imagenes/bestiario/fase4_791F.gif" alt="791F"> <img src="imagenes/bestiario/fase4_7C0B.gif" alt="7C0B"> <img src="imagenes/bestiario/fase4_7A3D.gif" alt="7A3D"> <img src="imagenes/bestiario/fase4_7A52.gif" alt="7A52">

### Stage 5

<img src="imagenes/bestiario5.png" alt="The enemies of stage 5">

<img src="imagenes/bestiario/fase5_7AAD.gif" alt="7AAD"> <img src="imagenes/bestiario/fase5_78F5.gif" alt="78F5"> <img src="imagenes/bestiario/fase5_790A.gif" alt="790A"> <img src="imagenes/bestiario/fase5_7BB2.gif" alt="7BB2"> <img src="imagenes/bestiario/fase5_794C.gif" alt="794C"> <img src="imagenes/bestiario/fase5_7BCD.gif" alt="7BCD"> <img src="imagenes/bestiario/fase5_7AA4.gif" alt="7AA4"> <img src="imagenes/bestiario/fase5_7AD1.gif" alt="7AD1"> <img src="imagenes/bestiario/fase5_7A9B.gif" alt="7A9B"> <img src="imagenes/bestiario/fase5_78B1.gif" alt="78B1"> <img src="imagenes/bestiario/fase5_7BC4.gif" alt="7BC4"> <img src="imagenes/bestiario/fase5_7B8E.gif" alt="7B8E"> <img src="imagenes/bestiario/fase5_7BBB.gif" alt="7BBB"> <img src="imagenes/bestiario/fase5_7B97.gif" alt="7B97"> <img src="imagenes/bestiario/fase5_7894.gif" alt="7894"> <img src="imagenes/bestiario/fase5_791F.gif" alt="791F"> <img src="imagenes/bestiario/fase5_7877.gif" alt="7877">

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
