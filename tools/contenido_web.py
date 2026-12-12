#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de Psycho World.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Cifras medidas sobre los listados (2026-12-12): MODULOS = tools/modulos.py (76, que suman los 737.280 bytes del
disco); CODIGO = bytes de codigo trazado (work/<m>.trace.json, report.code_bytes); DATOS = el resto; RUTINAS,
INSTRUCCIONES y COMENTARIOS = make densidad (tools/densidad.py sobre los listados).
"""

NOMBRE = "Psycho World"
EDITOR = "Hertz"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/PsychoWorld-disassembly"
SHA1 = ("105317da4cad0b47b55389eba099384f39606720",)

SECTORES = 1440
FICHEROS = 73
MODULOS = 76
CODIGO = 95058
DATOS = 642222
RUTINAS = 5408
INSTRUCCIONES = 46852
COMENTARIOS = 37359
MUNDOS = 9


def mil(n, idioma):
    return f"{n:,}".replace(",", "." if idioma == "es" else ",")


def densidad(idioma):
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


SOPORTE = {"es": ("El disco", "del disco"), "en": ("The disk", "disk")}

CIFRAS = {
    "es": [(str(FICHEROS), "ficheros de MSX-DOS en un disco de %s sectores, rehecho byte a byte" % mil(SECTORES, "es")),
           (str(MODULOS), "m&oacute;dulos con due&ntilde;o: cada fichero, el sistema y lo que sobra del disco"),
           (mil(CODIGO, "es"), "bytes de c&oacute;digo"),
           (mil(DATOS, "es"), "bytes de datos (gr&aacute;ficos, mapas, m&uacute;sica, lo libre)"),
           (str(MUNDOS), "mundos; los mapas, dibujados desde el disco con sus enemigos en su sitio (el 9 usa los del 8)"),
           (densidad("es") + " %", "del listado comentado, 0 rutinas flojas")],
    "en": [(str(FICHEROS), "MSX-DOS files on a %s-sector disk, rebuilt byte for byte" % mil(SECTORES, "en")),
           (str(MODULOS), "modules with an owner: every file, the system and what is left on the disk"),
           (mil(CODIGO, "en"), "bytes of code"),
           (mil(DATOS, "en"), "bytes of data (graphics, maps, music, the free space)"),
           (str(MUNDOS), "worlds; the maps, drawn from the disk with their enemies in place (world 9 uses those of 8)"),
           (densidad("en") + "%", "of the listing commented, 0 weak routines")],
}

PIE_LEGAL = {
    "es": "<em>Psycho World</em> es un juego de Hertz para MSX2, de 1988, en un disco de 720 KB. Todos los derechos "
          "siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, "
          "y la imagen del disco no se distribuye.",
    "en": "<em>Psycho World</em> is a Hertz game for the MSX2, from 1988, on one 720 KB disk. All rights remain "
          "with their holders. This is preservation, study and documentation work, and the disk image is not "
          "distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Psycho World - desensamblado comentado",
        claim="Lucia, una chica con poderes ESP, cruza nueve mundos para rescatar a su hermana gemela Cecil y "
              "descubre que el doctor Navik, su jefe en el laboratorio, es un extraterrestre. Un disco de MSX-DOS cuyo COMMAND.COM no es el int&eacute;rprete sino el juego, mapas "
              "comprimidos en bloques de 64 bytes, m&uacute;sica para PSG y MSX-MUSIC, una protecci&oacute;n "
              "que exige un error de disco y un modo de desarrollo que se qued&oacute; dentro.",
        ficha=["Hertz - <b>(c) 1988</b>", "<b>1 disco</b> de 720 KB (MSX-DOS)", "<b>MSX2</b> (V9938)",
               "Volcado <b>105317da</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Las escenas, los mapas y los sprites los dibuja <b>c&oacute;digo "
              "nuestro</b> que lee los datos del disco (tools/escenas.py, mapas.py, sprites.py, enemigos.py). Las "
              "partidas de los GIF corren en nuestro emulador (tools/maquina.py), que tambi&eacute;n sirve para "
              "cotejar, cuadro a cuadro.",
    ),
    "en": dict(
        titulo="Psycho World - commented disassembly",
        claim="Lucia, a girl with ESP powers, crosses nine worlds to rescue her twin sister Cecil and finds out "
              "that Doctor Navik, her boss at the laboratory, is an alien. An MSX-DOS disk whose COMMAND.COM is not the command interpreter but the game, maps packed in "
              "64-byte blocks, music for PSG and MSX-MUSIC, a copy protection that demands a disk error and a "
              "development mode that was left inside.",
        ficha=["Hertz - <b>(c) 1988</b>", "<b>1 disk</b> of 720 KB (MSX-DOS)", "<b>MSX2</b> (V9938)",
               "Dump <b>105317da</b>"],
        aviso="<b>There are no screenshots here.</b> The scenes, maps and sprites are drawn by <b>our own code</b>, "
              "which reads the data from the disk (tools/escenas.py, mapas.py, sprites.py, enemigos.py). The games "
              "in the GIFs run in our own emulator (tools/maquina.py), which is also used to check everything, "
              "frame by frame.",
    ),
}

BLOQUES = {"es": ["El juego", "Curiosidades", "Por dentro"], "en": ["The game", "Curiosities", "Under the hood"]}

PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the story, the nine worlds, Lucia's ESP powers, the four modes, the bosses and the ending",
      "la historia, los nueve mundos, los poderes ESP de Lucia, los cuatro modos, los jefes y el final"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "every tune in its two versions (PSG and MSX-MUSIC), played by the disk's own sound engines",
      "todas las m&uacute;sicas en sus dos versiones (PSG y MSX-MUSIC), con los motores del propio disco"),
     ("THE-PICTURES.html", "LOS-DIBUJOS.html", "The pictures", "Los dibujos",
      "the intro scenes, the animation, the maps of every world with their enemies, Lucia and every sprite",
      "las escenas, la animaci&oacute;n, los mapas de cada mundo con sus enemigos, Lucia y todos los "
      "sprites")],
    [("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "the copy protection that wants a disk error, the hidden development mode, the X key, the power that quotes "
      "Dragon Quest and the leftovers of other disks",
      "la protecci&oacute;n que quiere un error de disco, el modo de desarrollo escondido, la tecla X, el poder "
      "que cita a Dragon Quest y los restos de otros discos")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "the map of the disk, COMMAND.COM as the game, the 64-byte blocks, the world files, the sound engines and "
      "how everything is checked",
      "el mapa del disco, COMMAND.COM como juego, los bloques de 64 bytes, los ficheros de cada mundo, los "
      "motores de sonido y c&oacute;mo se coteja todo")],
]

VIEJAS = {}

LOGOTIPO = "titulo.png"
