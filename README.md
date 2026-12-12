# Barunba - disassembly

*(También [en castellano](README.es.md).)*

The disassembly of **Barunba** (Namcot, 1990) for the MSX2: one 720 KB disk with no MSX-DOS, which boots with its
own loader.

- The disk is split into **109 modules** (the boot sector, the loader in sector 0x59E, the system area, every
  file and the leftovers) that add up to its 737,280 bytes; they reassemble byte for byte and the **whole disk**
  is rebuilt from them (`make verify`, sha1).
- **9,774 instructions**, 42.7% commented; 1,033 routines and none left thin.
- The stage scripts are decoded with the names of the Namco source left on the disk (EM.EXT and EN.MAC).
- Every picture is drawn from the disk's data by our own code; the GIFs are games running in our own emulator
  (`tools/maquina.py`), which is also used to check everything.
- The music comes from running the disk's own sound engine and is checked against the game.

## The pages

- [The game](docs/THE-GAME.md) · [The music](docs/THE-MUSIC.md) · [The pictures](docs/THE-PICTURES.md)
- [Curiosities](docs/CURIOSITIES.md)
- [Under the hood](docs/UNDER-THE-HOOD.md)

## Rebuilding it

The disk image is not distributed. Put yours in `disk/barunba.dsk` (sha1
`2a86772d933bf6f073cc9002ccfc7ed8507036a2`) and run `make`. Details in
[Under the hood](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Namcot (Namco) and its rights holders. The licence in `LICENSE` covers only the tools,
comments, analysis and documentation here.
