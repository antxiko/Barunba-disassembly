# Curiosities

Everything here has been read in the code and, unless it says otherwise, measured in our own emulator.

## Namco's source code, left on the disk

Two files on the disk are not part of the game but of the programmers' work: **EM.EXT** (2,326 bytes) and
**EN.MAC** (24,863 bytes), plain text in Shift-JIS with comments in Japanese. EM.EXT gives a name to each of the
89 orders of the script language (CC, UU, RU... GOTO, GOSUB, APP, SHOT, BM, CGTRSFV...) and to the bits of an
object's condition; EN.MAC has the macros that write each order. With them, tools/guion.py can write the nine
scripts of the disk back in the programmers' own words (see Under the hood). Some of their comments, translated:

| In the file | In English |
|---|---|
| `ND: EQU 01000000B ; 無敵 (non death)` | ND: invincible (non death) |
| `NJDG: EQU 00100000B ; ジャッジ 無視` | NJDG: ignore the collision check |
| `ボス以外の、全てのＥＮＥＭＹを、破壊する。` | (ALLCRASH) destroys every ENEMY except the boss. |
| `prob : 発射確率（％） 0~127 % ; 0 = 絶対 出現 せず ; -1 = 絶対 出現` | (APP) probability, 0 to 127 %; 0 = never appears; -1 = always appears |
| `FADE OUT speed (normal -8) 小さい程、速くフェードアウトする。` | the smaller, the faster it fades out |
| `ジェネレーターを 書き換える。注： スクロール ストップ後に、使用してください。` | (CGTRSF) rewrites the pattern generator. Note: please use it after stopping the scroll. |
| `封印 Ｃｏｍｍａｎｄｓ （メモリ節約の為）` | sealed commands (to save memory) |

The sources do not agree with the game in everything: the $LDB macro forgets to write its own code, and $CGTRSFV
writes two arguments when the engine reads three. Only 53 of the 89 orders appear in the scripts of the disk.

## The directory of the development disk

The free sectors of the disk were not cleaned. In them are **95 directory entries of another disk**, the one the
programmers worked with on an MS-DOS machine (tools/restos.py): the sources (GMINIT.SRC of 38,715 bytes,
GUN.SRC, HERO.SRC, HIT.SRC, HRCALC.SRC, INIT.SRC, MACRO.SRC, FNT.SRC, CMAP.SRC), their .EXT and .H, the batch
files that built the game (ALLASM.BAT, MKBAR.BAT, Q.BAT...), the tools (the MIFES editor and its programs, the
LNK2 linker, LIB2, CUTDSEG, TABCONV), the symbol tables (GAME.SYM, SF.SYM, BOOT.MAP...) and two older SF.COM, of
12,951 and 27,259 bytes (the one on the disk has 27,285). There are also files of a stage 9 with enemies that the
disk does not have (MAP9.MDB, EN9A.PDB, EN9AP.DAT, EN9AC.DAT), and pieces of the sources themselves, such as the
list of `extern` with ENEMY_WORK, HERO_WK and ITEM_WK, or SET_PAT0 and PRINT_MSG.

## The test keys

SF reads keys 1, 2 and 3 during the game (0x0750) and changes how often the scroll moves (0x02D7, normally every
25 turns of the main loop). Measured in stage 1 (tools/sonda_teclas.py): with **2** it goes down to 1, the
fastest, in less than 100 frames; with **3** it goes back to 25; with **1** it goes up and, as the loop runs many
times every frame, it goes past 255 and wraps round (after 100 frames it was 0).

## Leftover code

Three routines of SF that nothing calls: a copy of the main loop without its jump (0x02C5), one that read the
keys to raise the shield, lower the weapon and the like (0x063C) and one that raised the weapon up to 4 and called
the companions (0x06B3). They look like test tools that were switched off.

## Files that nobody loads

The game was played in our emulator through the five stages, the bosses, continuing, the title and the ending,
and these files were never loaded; SF does not name them either:

- **A.COM**: a piece of music, which can be heard on The music page, together with piece 2 of BGM1-4, which is
  in the files but nobody plays.
- **SPR1-4.COM**: sprites of 16 x 16 without colours, drawn on The pictures page.
- **SPP.COM** is all zeros, and **SPC.COM** only has 64 bytes at 0xFF.
- **MAP0.COM** and **PAT0.COM**, a map and patterns with no stage.

The other way round, SF names files that are not on the disk: MAP8 and STGA.

## An older boot

**BSEC.COM** is a boot sector, with the same disk data as the real one, but simpler: it loads BOOT.COM directly.
**MBSEC.COM** is the little program that wrote it to sector 0. The disk that was sold boots in two steps instead,
with the loader of sector 0x59E (see Under the hood).

## The ending and the upper VRAM

The ending keeps its graphics in VRAM 0x10000-0x14FFF, which only exists on a machine with 128 KB of VRAM, and
takes its map and patterns from the title's cache, which SF only fills if MODE says 128 KB (see Under the hood).
In our emulator, with MODE saying less, the ending comes out as garbage. It was also measured in openMSX
(tools/omsx_final.tcl, the VRAM dumped and drawn with our own code by tools/omsx_final.py): on a Philips NMS 8250
(128 KB of VRAM, MODE 04) the ending looks right, and on the same machine with its VRAM cut to 64 KB (MODE 02) the
same ending, reached the same way, is red garbage: the photos and the texts come out as shapeless blocks. The game
runs on a 64 KB MSX2, but its ending does not.
