#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de Barunba.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Cifras medidas sobre los listados (2026-12-12): MODULOS = tools/modulos.py (109, que suman los 737.280 bytes del
disco); CODIGO = bytes de codigo trazado (work/<m>.trace.json, report.code_bytes); DATOS = el resto; RUTINAS,
INSTRUCCIONES y COMENTARIOS = make densidad (tools/densidad.py sobre los listados).
"""

NOMBRE = "Barunba"
EDITOR = "Namcot"
ANIO = 1990
REPOSITORIO = "https://github.com/antxiko/Barunba-disassembly"
SHA1 = ("2a86772d933bf6f073cc9002ccfc7ed8507036a2",)

SECTORES = 1440
FICHEROS = 97
MODULOS = 109
CODIGO = 18945
DATOS = 718335
RUTINAS = 1033
INSTRUCCIONES = 9774
COMENTARIOS = 4169
FASES = 5


def mil(n, idioma):
    return f"{n:,}".replace(",", "." if idioma == "es" else ",")


def densidad(idioma):
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


SOPORTE = {"es": ("El disco", "del disco"), "en": ("The disk", "disk")}

CIFRAS = {
    "es": [(str(FICHEROS), "ficheros en un disco de %s sectores sin MSX-DOS, rehecho byte a byte" % mil(SECTORES, "es")),
           (str(MODULOS), "m&oacute;dulos con due&ntilde;o: cada fichero, el arranque y lo que sobra del disco"),
           (mil(CODIGO, "es"), "bytes de c&oacute;digo"),
           (mil(DATOS, "es"), "bytes de datos (gr&aacute;ficos, mapas, guiones, m&uacute;sica, lo libre)"),
           (str(FASES), "fases; los mapas, dibujados desde el disco, y el final con su foto de recuerdo"),
           (densidad("es") + " %", "del listado comentado, 0 rutinas flojas")],
    "en": [(str(FICHEROS), "files on a %s-sector disk with no MSX-DOS, rebuilt byte for byte" % mil(SECTORES, "en")),
           (str(MODULOS), "modules with an owner: every file, the boot code and what is left on the disk"),
           (mil(CODIGO, "en"), "bytes of code"),
           (mil(DATOS, "en"), "bytes of data (graphics, maps, scripts, music, the free space)"),
           (str(FASES), "stages; the maps, drawn from the disk, and the ending with its souvenir photo"),
           (densidad("en") + "%", "of the listing commented, 0 weak routines")],
}

PIE_LEGAL = {
    "es": "<em>Barunba</em> es un juego de Namcot para MSX2, de 1990, en un disco de 720 KB. Todos los derechos "
          "siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, "
          "y la imagen del disco no se distribuye.",
    "en": "<em>Barunba</em> is a Namcot game for the MSX2, from 1990, on one 720 KB disk. All rights remain "
          "with their holders. This is preservation, study and documentation work, and the disk image is not "
          "distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Barunba - desensamblado comentado",
        claim="Un matamarcianos de Namcot con una nave que lleva el ca&ntilde;&oacute;n en una torreta: un "
              "bot&oacute;n la gira y el otro dispara. Un disco sin MSX-DOS que arranca con su propio cargador, "
              "fases escritas en un lenguaje de guiones cuyos nombres est&aacute;n en una fuente de Namco que se "
              "qued&oacute; en el disco, un final guardado en la VRAM alta, teclas de prueba y m&uacute;sica "
              "que nadie toca.",
        ficha=["Namcot - <b>(c) 1990</b>", "<b>1 disco</b> de 720 KB (arranque propio)", "<b>MSX2</b> (V9938)",
               "Volcado <b>2a86772d</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Los mapas, las figuras, el marcador, el logotipo y el final los "
              "dibuja <b>c&oacute;digo nuestro</b> que lee los datos del disco (tools/mapas.py, titulo.py, figuras.py, bestiario.py). Las "
              "partidas de los GIF corren en nuestro emulador (tools/maquina.py), que tambi&eacute;n sirve para "
              "cotejar, cuadro a cuadro.",
    ),
    "en": dict(
        titulo="Barunba - commented disassembly",
        claim="A Namcot shoot'em up whose ship carries its gun on a turret: one button turns it and the other "
              "fires. A disk with no MSX-DOS that boots with its own loader, stages written in a script language "
              "whose names are in a Namco source file left on the disk, an ending kept in the upper VRAM, test keys and music that nobody plays.",
        ficha=["Namcot - <b>(c) 1990</b>", "<b>1 disk</b> of 720 KB (own boot)", "<b>MSX2</b> (V9938)",
               "Dump <b>2a86772d</b>"],
        aviso="<b>There are no screenshots here.</b> The maps, the figures, the status bar, the logo and the ending "
              "are drawn by <b>our own code</b>, which reads the data from the disk (tools/mapas.py, titulo.py, figuras.py, bestiario.py). "
              "The games in the GIFs run in our own emulator (tools/maquina.py), which is also used to check "
              "everything, frame by frame.",
    ),
}

BLOQUES = {"es": ["El juego", "Curiosidades", "Por dentro"], "en": ["The game", "Curiosities", "Under the hood"]}

PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the ship and its turret, the weapons, the items, the five stages, the bosses, continuing and the ending",
      "la nave y su torreta, las armas, los objetos, las cinco fases, los jefes, continuar y el final"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "every tune, played by the disk's own sound engine, including the two that nobody plays",
      "todas las m&uacute;sicas, con el motor del propio disco, tambi&eacute;n las dos que nadie toca"),
     ("THE-PICTURES.html", "LOS-DIBUJOS.html", "The pictures", "Los dibujos",
      "the logo, the maps of every stage, the enemies and bosses, the status bar and the ending's photo and texts",
      "el logotipo, los mapas de cada fase, los enemigos y jefes, el marcador y la foto y los textos del final")],
    [("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "the Namco source left on the disk, the test keys, the unused music, the ending kept in the upper VRAM "
      "and the directory of the development disk",
      "la fuente de Namco olvidada en el disco, las teclas de prueba, la m&uacute;sica sin usar, el final "
      "guardado en la VRAM alta y el directorio del disco de trabajo")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "the map of the disk, the boot without MSX-DOS, the script language, the graphics, the VRAM cache, the "
      "sound engine and how everything is checked",
      "el mapa del disco, el arranque sin MSX-DOS, el lenguaje de guiones, los gr&aacute;ficos, la cach&eacute; "
      "de VRAM, el motor de sonido y c&oacute;mo se coteja todo")],
]

VIEJAS = {}

LOGOTIPO = "logotipo.png"
