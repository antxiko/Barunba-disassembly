# Under the hood

## The disk

A double-sided 720 KB disk (1,440 sectors of 512 bytes) with a FAT12 file system and **97 files**, but no
MSX-DOS: there is no MSXDOS.SYS and no COMMAND.COM. The disassembly splits it into **109 modules**: the boot
sector, the loader in sector 0x59E, the system area (FAT and directory), every file and the leftovers (the tail
of each file's last cluster and the free space). Together the 109 add up to the disk's 737,280 bytes: `make
verify` reassembles every listing and puts the disk back together with the same sha1 (2a86772d...).

| Files | What they are |
|---|---|
| BOOT.COM, SYS.COM | The start: the machine, the sound engine and the loader of SF |
| SF.COM | The game: 27,285 bytes at 0x0100 |
| PSG.COM | The sound engine, at 0xC000 |
| STG1-9.COM | The scripts: 1-5 the stages, 6 continuing, 7 the title, 8 the ending, 9 the step between the title and stage 1 |
| MAP1-9.COM, PAT1-9.COM | The background of each stage: its map and its patterns |
| IN.COM | The patterns shared by every stage (0x00-0x39) |
| EN1A-EN8E P/C.COM | The sets of patterns (P) and colours (C) of the enemies, the bosses and the ending |
| SPP1-5.COM, SPC1-5.COM | The sprites of each stage: patterns and colours |
| BGM1-5.COM, BGM8.COM | The music of each stage and of the ending |
| EN.MAC, EM.EXT | Two files of Namco's source code (see Curiosities) |
| BSEC.COM, MBSEC.COM | An older boot sector and the program that wrote it |
| A.COM, MAP0, PAT0, SPR1-4, SPP, SPC | Files that nobody loads (see Curiosities) |

## Booting without MSX-DOS

The disk ROM reads the boot sector to 0xC000 and calls it twice (SF is not involved yet). The boot sector uses
the ROM's own disk routines (BDOS at 0xF37D): it reads **sector 0x59E**, which belongs to no file, to 0xC200.
That is the real loader: it copies itself to 0xC01F, builds a file control block and reads **BOOT.COM** to 0x0100
with BDOS calls 0x0F, 0x1A and 0x14. If the boot sector cannot read, it writes "Boot Error!! Please Reset" and
stops.

BOOT.COM asks the BIOS for the MSX version (SCREEN 4 on an MSX2, SCREEN 2 on an MSX1: only BOOT and SF look at
it), loads PSG.COM to 0xC000 and SYS.COM to 0xD000, points the interrupt at the sound engine and jumps to SYS.
SYS loads SF.COM to 0x0100, calls its setup at 0x0100 and jumps to 0x0106, the game. Every later file is loaded
the same way, with an FCB and BDOS calls, by name: SF has its tables of names at 0x1E63 (PAT, MAP, EN, STG, SPP,
SPC and IN).

## The scripts

Everything that moves is driven by a script: the stage (when each enemy appears, when the scroll stops for a
boss, which music plays), every enemy, every shot and the screens of the title, continuing and the ending. The
STGn file is loaded at 0x7000 and SF runs it with an interpreter (table of orders at SF 0x3884). There are 89
orders, codes 0x00 to 0x58, and their names are those of **EM.EXT**, the Namco file left on the disk: CC, UU,
RU, RR... (the eight directions), GOTO, GOSUB, APP (an enemy appears), SHOT, BM (music), SCRSTP and SCRSTR (stop
and restart the scroll), CGTRSF (load a set of enemy patterns), ALLCRASH (every enemy but the boss explodes) and
the rest. **EN.MAC** has the macros that write each order, so it also gives the format of its arguments.

tools/guion.py decodes the nine STG files following the flow from their tables (0x7002: the scripts for each
kind of death; 0x7080: the templates of the objects) and writes them back with the macros of EN.MAC
(`guion.py lista <n>`): 3,708 orders, 0 that do not fit. Only 53 of the 89 kinds are used. Where the macros and
the engine disagree, the engine is right: $LDB forgets to write its own code, and $CGTRSFV writes two arguments
when the engine reads three.

## The pictures

The game runs in SCREEN 4 (patterns at 0x0000 in three thirds, colours at 0x2000, names at 0x1800, sprites at
0x1E00 with their colours at 0x1C00). The 256 patterns of each third are put together from several files: 0x00
to 0x39 come from IN.COM, with some pieces of SF on top (the stage's status bar); then come the patterns of the
enemy set the script asks for (CGTRSF), up to the limit in 0xFB10; the rest are the stage's PATn. The status bar
is two rows at the bottom, drawn from the pieces of SF with the weapon, direction, energy and speed.

The enemies and bosses are built from **frames** (the format of EN.MAC: a judge vector, the number of parts and,
for each, its offset from the centre and its pattern), made of background patterns or of 16 x 16 sprites. Each
frame is drawn by tools/figuras.py with the bank its script loads, contrasted with the patterns the game had
in VRAM while it was on screen (tools/coteja_figuras.py).

## The VRAM cache

SF checks bit 2 of MODE (0xFAFC), which the BIOS sets when the machine has **128 KB of VRAM**. With it, the
title, continuing and the step before stage 1 (STG7, STG6 and STG9) are kept in the upper VRAM the first time
they are loaded, and later they come from there instead of the disk (SF 0x1816, 0x1895, 0x1914). The ending
goes further: its graphics (the EN8 files) are loaded to VRAM 0x10000-0x14FFF, and its scripts copy them to the
screen from there with the CGTRSFV order (SF 0x3D29). Its map and patterns are those of the title's cache.

## The sound

PSG.COM is called from the interrupt (BOOT puts a jump to 0xC000 at 0x0038) and plays three channels of the PSG
for the music, sharing them with the sound effects. See The music.

## How it is checked

- `make verify`: every listing is reassembled and the disk is rebuilt byte for byte (sha1 2a86772d...).
- Our emulator (tools/maquina.py: Z80, V9938 and the BDOS calls the game makes) runs the whole disk. The game
  played in it marks the code that runs (src/*.vivo) and gives the GIFs.
- tools/coteja_mapas.py: the screen of the emulator falls on the map drawn by tools/mapas.py.
- tools/coteja_marcador.py: the status bar drawn from the disk is the same as the game's, 0 of 4,096 pixels
  different.
- tools/coteja_musica.py: the music of the engine run alone is the same as in the game.
- tools/coteja_final.py: which picture and which bank the ending uses at each moment.
- `make test`: the disk, the scripts, the maps, the music, the leftovers and the Z80.
