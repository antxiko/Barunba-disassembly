# Barunba - desensamblado

*(Also [in English](README.md).)*

El desensamblado de **Barunba** (Namcot, 1990) para MSX2: un disco de 720 KB sin MSX-DOS, que arranca con su
propio cargador.

- El disco se parte en **109 módulos** (el sector de arranque, el cargador del sector 0x59E, la zona del sistema,
  cada fichero y lo que sobra) que suman sus 737.280 bytes; se vuelven a ensamblar byte a byte y con ellos se rehace
  el **disco entero** (`make verify`, sha1).
- **9.774 instrucciones**, comentadas al 42,7 %; 1.033 rutinas y ninguna floja.
- Los guiones de las fases se decodifican con los nombres de la fuente de Namco que se quedó en el disco (EM.EXT y
  EN.MAC).
- Todas las imágenes las dibuja código nuestro con los datos del disco; los GIF son partidas en nuestro emulador
  (`tools/maquina.py`), que también sirve para cotejarlo todo.
- La música sale de ejecutar el motor de sonido del propio disco y está cotejada con el juego.

## Las páginas

- [El juego](docs/es/EL-JUEGO.md) · [La música](docs/es/LA-MUSICA.md) · [Los dibujos](docs/es/LOS-DIBUJOS.md)
- [Curiosidades](docs/es/CURIOSIDADES.md)
- [Por dentro](docs/es/POR-DENTRO.md)

## Rehacerlo

La imagen del disco no se distribuye. Pon la tuya en `disk/barunba.dsk` (sha1
`2a86772d933bf6f073cc9002ccfc7ed8507036a2`) y ejecuta `make`. Detalles en [Por dentro](docs/es/POR-DENTRO.md).

## Legal

El juego es de Namcot (Namco) y de sus titulares de derechos. La licencia de `LICENSE` cubre solo las herramientas,
los comentarios, el análisis y la documentación de aquí.
