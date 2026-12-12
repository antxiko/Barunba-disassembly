# The game

*Barunba* is a shoot'em up by Namcot for the MSX2 (1990), on one disk. The ship is a round pod with its gun on a
turret: it flies in any direction while the scroll carries it through five stages, and the gun only fires the
way the turret points.

Everything on this page comes from the code (SF.COM and the STG scripts) and has been checked by running the
game in our own emulator (tools/maquina.py). The GIFs are games running in that emulator, with a blind joystick
(random directions and shots, always the same seed) and the ship made immortal so that the stage keeps going.

## The title

<img src="imagenes/titulo.gif" alt="The title screen" width="512">

The title is a script (STG7) and has no music. Nothing happens if no key is pressed: after 1,567 frames the
title is loaded again (there is no demo). The space bar or the button starts.

## The controls

The cursors or the joystick move the ship. **Button A** (Z or trigger A) turns the turret to the next of its four
directions (SF 0x031B) and **button B** (SHIFT or trigger B) fires that way (0x31C8). The **0** key pauses the
game.

## The status bar

<img src="imagenes/marcador1.png" alt="The status bar of stage 1" width="512">

Two rows at the bottom, drawn here from the disk the same way the game does (tools/figuras.py; 0 pixels
different from the game's): the weapon bar, the direction of the turret, the weapon, the **energy** (up to 5)
and the **speed** (1 is the fastest, 8 pixels a frame; 5 the slowest, 2 pixels every 2 frames).

The ship has a single life: each hit takes away energy and, at 0, the ship falls (SF 0x49C8). Two things wear
out on their own: every 90 seconds the ship loses one speed (0x046B), and every 255 shots the weapon goes down a
level (0x0460).

## The items

Some enemies drop an item. Which one is decided with a random number from 0 to 99 (SF 0x48AB): below 3, bomb;
below 6, the bad one; below 40, speed; below 70, weapon; the rest, energy. But that number is a byte (0 to 255)
modulo 100 (SF 0x2D0D), so 0 to 55 come up more often than 56 to 99 (3 bytes against 2), and the chances are not
those of the ranges. Measured in our emulator, 20,000 times (tools/sonda_v1.py objetos):

| Item | Chance | What it does (SF) |
|---|---|---|
| Speed | 40 % (102 of 256) | every three, the ship is one speed faster and the 90 seconds start again (0x4784) |
| Weapon | 30 % (76 of 256) | the bar goes down by 2; at 0, the weapon goes up a level, up to 4 (0x47AB) |
| Energy | 23 % (60 of 256) | every three, one more point of energy, up to 5 (0x47EF) |
| Bomb | 3.5 % (9 of 256) | every enemy on screen explodes, but not the boss (0x4812) |
| The bad one | 3.5 % (9 of 256) | everything back as at the start: speed 5, weapon 0, full bars, no companions (0x483C) |

The weapon has five levels (0 to 4). Levels 0 to 2 fire when button B is pressed; levels 3 and 4 fire in their
own way (SF 0x3198) and each brings a companion that flies with the ship (0x47AB, 0x06ED).

## The five stages

Each stage is a script (STG1-5), a map (MAP1-5 and PAT1-5), its enemy sets (EN1A-EN5C), its sprites (SPP1-5,
SPC1-5) and its music (BGM1-5). The scroll follows a path through the map and stops for the bosses. The maps,
drawn whole from the disk, are on The pictures page.

<img src="imagenes/fase1.gif" alt="Stage 1" width="512">
<img src="imagenes/fase2.gif" alt="Stage 2" width="512">
<img src="imagenes/fase3.gif" alt="Stage 3" width="512">
<img src="imagenes/fase4.gif" alt="Stage 4" width="512">
<img src="imagenes/fase5.gif" alt="Stage 5" width="512">

## The bosses

Each stage has its boss, which comes with piece 1 of the stage's music (the BM order of the script); stage 5 also
has the last boss, with piece 9. On the way there are bosses that stop the scroll (SCRSTP) until they die, and that
load their patterns as they appear (CGTRSF, which EN.MAC says must only be used with the scroll stopped).

These GIFs start when the boss music starts. To get there sooner the scroll runs at the speed of test key 2 (see
Curiosities); the blind joystick does not kill the bosses halfway, so after 10 seconds of stopped scroll they are
killed the way SF does it (0x496E). From the music on, nothing is forced (tools/graba_gif.py jefe).

<img src="imagenes/jefe1.gif" alt="The boss of stage 1" width="512">
<img src="imagenes/jefe2.gif" alt="The boss of stage 2" width="512">
<img src="imagenes/jefe3.gif" alt="The boss of stage 3" width="512">
<img src="imagenes/jefe4.gif" alt="The boss of stage 4" width="512">

The stage 4 boss is not one big figure: it is the two red figures. Its script (STG4 0x82C5) kills everything there
is (ALLCRASH), stops the scroll, loads its patterns, plays piece 1 and starts a second, identical object (0x8309).
Both come in from below and follow the same path mirrored (MVT with the table at 0x8653, one in mode 0 and the other
in mode 2: measured, their X always add up to 184), firing the green balls.
<img src="imagenes/jefe5.gif" alt="The boss of stage 5" width="512">
<img src="imagenes/jefe_final.gif" alt="The last boss" width="512">

## Continuing

When the ship falls, 8 seconds later comes the continue screen (STG6, SF 0x13B9). It shows the stages that were
reached, and F1 to F5 start again at that stage. But it counts the stage where the ship fell (0x6362), not the
furthest one: measured, after falling in stage 3, F4 does nothing and F2 starts stage 2 (tools/sonda_continuar.py).
The button starts a new game from stage 1.

## The ending

<img src="imagenes/final.gif" alt="The ending" width="512">

After the last boss, the ending (STG8 and the EN8 files, music BGM8) shows three pictures as photographs, a night
scene with the pilot next to the ship, and the credits. The texts are in the ending's own font (EN8E), drawn here
from the disk in the same order:

| Text | In English |
|---|---|
| 一路、人々のまつ 村へ・・・。 | Straight on, to the village where the people are waiting... |
| これでまた、村にかえってくることが出来た。 | And so I could come back to the village once more. |
| よろこびを 祝って、"はい!! 記念写真。" | To celebrate: "Say cheese!! A souvenir photo." |
| そして 戦いは 終わった。 | And so the battle was over. |
| 人々を おそった "狂気"は 去って行った。 | The "madness" that struck the people has gone away. |
| 一息の深呼吸とともに、 | With one deep breath, |
| 俺の体に 生命がよみがえってくるかのようだ。 | it is as if life were coming back into my body. |
| これで 明日の太陽がおがめる・・・。 | Now I will see tomorrow's sun... |
| そう今、俺はそれを 実感している。 | Yes, right now I can really feel it. |
| 終わりだ・・・・。 | It is over.... |
| もう、終わりなのだ・・・・・・。 | Now it really is all over...... (written letter by letter: STG8 widens the frame one character at a time, 0x7FF0/0x7FF6) |

The credits: programmers H. Miyakushi and N. Nakamura; graphic designers D. Kiyasu, Makoto, M. Tamura and A.
Yamamoto; game designer T. Kajii; music director Makiko Ito; sound composer H. Nishikawa. After the ending the
game starts again from stage 1 (SF 0x049B).
