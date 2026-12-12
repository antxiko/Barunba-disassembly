# The music

Every tune on the disk, played by the disk's own sound engine. *Barunba* uses only the **PSG**: PSG.COM is the
engine (BOOT.COM loads it at 0xC000 and hooks it to the interrupt) and every stage has its own BGM file, loaded
at 0xB000, with a table of pieces at the start (one word per piece, three channels each).

How they were made: tools/sonido.py runs the engine on our Z80 and records what it writes to the PSG every frame
(60 per second); tools/musica.py synthesises it and turns it into MP3. Checked against the game in our emulator
(tools/coteja_musica.py): in stages 1 to 5 the first 1,500 frames of music are written exactly the same. Music
only, no sound effects. The tunes that loop carry one full loop after the intro and fade out.

Who plays what was measured too (tools/sonda_piezas.py): only three places ask for a piece. SF 0x1ACB plays
piece 0 when a stage starts, SF 0x1589 plays piece 4 between stages, and the scripts play the rest with their BM
order: the STG ones pieces 0, 1, 8 and 9, and the ship's explosion script, which SF carries inside (0x5CA8), piece 3
(the order at 0x5CC6). The title screen has no music.

| Piece | File | | |
|---|---|---|---|
| Stage 1 | BGM1, piece 0 | intro 0:04, loops every 0:40 | <audio controls src="audio/bgm1_0.mp3"></audio> |
| Stage 2 | BGM2, piece 0 | intro 0:03, loops every 2:02 | <audio controls src="audio/bgm2_0.mp3"></audio> |
| Stage 3 | BGM3, piece 0 | intro 0:04, loops every 0:29 | <audio controls src="audio/bgm3_0.mp3"></audio> |
| Stage 4 | BGM4, piece 0 | intro 2:31, loops every 0:44 | <audio controls src="audio/bgm4_0.mp3"></audio> |
| Stage 5 | BGM5, piece 0 | loops every 0:53 | <audio controls src="audio/bgm5_0.mp3"></audio> |
| The boss | BGM1, piece 1 (the same in BGM2-5) | intro 0:12, loops every 0:23 | <audio controls src="audio/bgm1_1.mp3"></audio> |
| The last boss | BGM5, piece 9 | intro 0:12, loops every 0:53 | <audio controls src="audio/bgm5_9.mp3"></audio> |
| The ship falls | BGM1, piece 3 (the same in all) | 0:07 | <audio controls src="audio/bgm1_3.mp3"></audio> |
| Between stages | BGM1, piece 4 (the same in all) | loops every 0:07 | <audio controls src="audio/bgm1_4.mp3"></audio> |
| The ending | BGM8, piece 8 (the same score as piece 0) | 1:10 | <audio controls src="audio/bgm8_0.mp3"></audio> |
| The credits | BGM8, piece 9 | 0:54 | <audio controls src="audio/bgm8_9.mp3"></audio> |

## The two that nobody plays

| Piece | File | | |
|---|---|---|---|
| Piece 2 | BGM1-4 (the same in all four) | 0:09 | <audio controls src="audio/bgm1_2.mp3"></audio> |
| A.COM | a loose file | 0:19 | <audio controls src="audio/a_0.mp3"></audio> |

**Piece 2** is in BGM1 to BGM4, but neither SF nor any script asks for it: the BM orders of the scripts only use
0, 1, 3, 8 and 9, and FDIN_BM, the other order that could, is in no script. It was also measured: killing the boss
does not play it.

**A.COM** (512 bytes) is a piece with no table: three words (where each channel starts) and the score, in the
same format as the BGM files. SF does not name it in its list of files, and its score is not in any other file.
To hear it, tools/sonido.py puts it at 0xA000 and points piece 0 of the table at it.
