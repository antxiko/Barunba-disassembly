#!/usr/bin/env python3
"""Las figuras de los objetos (enemigos, jefes, disparos), dibujadas desde el disco.

Cuadro (lo que CNG_CHR / CNG_CHR2 y la plantilla +7 dejan en ix+7):
  de patrones: +0 filas, +1 columnas, +2 dy, +3 dx (en caracteres), +4 (no se lee), y filas x columnas numeros de
     patron, 0 = transparente; se pinta en la tabla de nombres (SF 0x5873) con el banco de la fase:
       0x32..0x39  trozos de SF (0x078B, colores +0x428) de la lista SF 0x0FE8[fase - 1] (SF 0x1C00)
       0x3A..      juego EN cargado (CGTRSF n -> tabla SF 0x1E87, SF 0x1D03) hasta 0xFB10 - 1: al empezar
                   SF 0x0FDB[fase - 1] (SF 0x1B2D); un LDWI FB10H,0 antes del CGTRSF lo lleva hasta 0xFF
       resto       PATn (el del mapa)
  de sprites (0 filas, 0 columnas): +5 numero de sprites (hasta 4, planos ix+1F..ix+22) y por sprite dy, dx,
     patron (SF 0x471E / 0x4748); patrones de 16 x 16 en SPPn (VRAM 0x3800); color: 16 lineas en
     SPCn + 0x40 + patron * 4 (SF 0x4734, SPCn en 0x6BC0)

Uso: figuras.py            resumen por fase
     figuras.py hojas      work/figuras_<fase>.png
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D   # noqa: E402
import guion as G   # noqa: E402
import pantalla_g3 as P3   # noqa: E402
from maquina import Maquina   # noqa: E402

PALETA_SF = 0x6B55        # SF: la paleta que pone prepara_fase2 (0x128C) en cada fase y en continuar


def paleta_juego(fs=None):
    """La paleta de las fases, de SF 0x6B55 (32 bytes 0RRR0BBB, 00000GGG): la de la BIOS con el 7 y el 11
    cambiados. El titulo se ve con la de la BIOS (nadie la cambia antes)."""
    sf = (fs or D.ficheros())["SF.COM"]
    b = sf[PALETA_SF - 0x100:PALETA_SF - 0x100 + 32]
    return [((b[2 * i] >> 4) & 7, b[2 * i + 1] & 7, b[2 * i] & 7) for i in range(16)]


def rgb(pal):
    return [(r * 255 // 7, g * 255 // 7, b * 255 // 7) for (r, g, b) in pal]


PALETA = rgb(paleta_juego())
PALETA_BIOS = rgb(Maquina.PALETA_BIOS)
TROZOS, TROZOS_COLOR = 0x078B, 0x078B + 0x428
PRIMERO_EN = 0x3A


def _sf(fs):
    s = fs["SF.COM"]
    r = lambda a: s[a - 0x100]   # noqa: E731
    w = lambda a: r(a) | r(a + 1) << 8   # noqa: E731
    return s, r, w


def tabla_cg(fs=None):
    """CGTRSF n -> (fichero de patrones, de colores), tabla SF 0x1E87."""
    fs = fs or D.ficheros()
    s, _r, w = _sf(fs)
    nombre = lambda a: bytes(s[a - 0x100:a - 0x100 + 8]).split(b"\x00")[0].decode() + ".COM"   # noqa: E731
    return [(nombre(w(0x1E87 + 4 * n)), nombre(w(0x1E89 + 4 * n))) for n in range(16)]


def limite_inicial(fase, fs=None):
    """0xFB10 al empezar la fase: SF 0x0FDB[fase - 1]."""
    _s, r, _w = _sf(fs or D.ficheros())
    return r(0x0FDB + fase - 1)


def banco(fase, juego, limite, fs=None):
    """Los 256 patrones del banco: [(8 bytes de dibujo, 8 de color)]: 0..0x39 de IN.COM con los trozos de la fase
    encima (SF 0x1C00: 0x09, 0x1A, 0x24, 0x2A, 0x2E y 0x32), 0x3A..limite del juego EN, el resto de PATn."""
    fs = fs or D.ficheros()
    s, r, w = _sf(fs)
    pat = fs["PAT%d.COM" % fase]
    out = [(pat[n * 8:n * 8 + 8], pat[2048 + n * 8:2048 + n * 8 + 8]) for n in range(256)]
    comun = fs["IN.COM"]                   # SF 0x1BAB: IN.COM, 0x1D0 de dibujo y 0x1D0 de color a los patrones 0..0x39
    for n in range(PRIMERO_EN):
        out[n] = (comun[n * 8:n * 8 + 8], comun[0x1D0 + n * 8:0x1D0 + n * 8 + 8])
    def trozos(lista, primero, n):              # SF 0x0372 trozos_x3: n trozos de SF desde el patron
        for k in range(n):
            a = TROZOS + 8 * r(lista + k) - 0x100
            out[primero + k] = (s[a:a + 8], s[a + 0x428:a + 0x428 + 8])
    c0 = w(0x1010 + 2 * (fase - 1))                       # SF 0x1BDE: el color del patron 0 por fase (tabla 0x1010)
    out[0] = (out[0][0], s[c0 - 0x100:c0 - 0x100 + 8])
    trozos(w(0x0FE8 + 2 * (fase - 1)), 0x32, 8)           # SF 0x1C00: 8 trozos de la fase en 0x32..0x39
    cinco = w(0x0FF2 + 2 * (fase - 1))                    # y cinco grupos de 4 (tabla 0x0FF2)
    for k, primero in enumerate((0x09, 0x1A, 0x24, 0x2A, 0x2E)):
        trozos(w(cinco + 2 * k), primero, 4)
    fp, fc = tabla_cg(fs)[juego]
    for n in range(PRIMERO_EN, limite or 256):
        out[n] = (fs[fp][n * 8:n * 8 + 8], fs[fc][n * 8:n * 8 + 8])
    return out


def cuadros(stg, org=0x7000):
    """{direccion del cuadro: [quien lo pone]} desde los guiones decodificados y las plantillas."""
    hechas, _ = G.decodifica(stg, org)
    out = {}
    for a, (n, args, _t) in hechas.items():
        if n in ("CNG_CHR", "CNG_CHR2"):
            out.setdefault(args[0][1], []).append((n, a))
        elif n == "LD_IXW" and args[1][1] == 0x07:
            out.setdefault(args[2][1], []).append((n, a))
    for p in G.plantillas(stg, org):
        d = stg[p + 7 - org] | stg[p + 8 - org] << 8
        if org <= d < org + len(stg):
            out.setdefault(d, []).append(("plantilla", p))
    return out


def lee(stg, a, org=0x7000):
    """El cuadro de 0xa: ('patrones', filas, cols, dy, dx, [numeros]) o ('sprites', [(dy, dx, patron)])."""
    o = a - org
    filas, cols = stg[o], stg[o + 1]
    if filas == 0 and cols == 0:
        n = stg[o + 5]
        return ("sprites", [tuple(stg[o + 6 + 3 * k:o + 9 + 3 * k]) for k in range(n)])
    return ("patrones", filas, cols, stg[o + 2], stg[o + 3], list(stg[o + 5:o + 5 + filas * cols]))


def nacimientos(stg, org=0x7000):
    """La linea de tiempo (cabecera +2 -> 0x6542, SF 0x30AC): [(direccion, Map_Y, Map_X, Vct, Buf, App_Y, App_X)]
    en el orden en que nacen, hasta Map_Y = 0xFFFF."""
    w = lambda a: stg[a - org] | stg[a - org + 1] << 8   # noqa: E731
    a, out = w(w(org) + 2), []
    while w(a) != 0xFFFF:
        out.append((a, w(a), w(a + 2), stg[a + 4 - org], stg[a + 5 - org], stg[a + 6 - org], stg[a + 7 - org]))
        a += 8
    return out


def plantilla_de(stg, vct, org=0x7000):
    o = G.VECTORES + 2 * vct - org
    return stg[o] | stg[o + 1] << 8


def orden_de_ejecucion(hechas, entrada):
    """Las ordenes de un guion en el orden en que se ejecutan (aprox.): en secuencia; un GOSUB recorre la rutina en
    su sitio, un GOTO sigue en el destino, los demas saltos (IF*, NEXT*) se recorren despues; lo que quede (tablas
    de saltos) al final, por direccion."""
    vistas, out = set(), []

    def anda(a, pendientes):
        while a in hechas and a not in vistas:
            vistas.add(a)
            n, args, t = hechas[a]
            out.append((a, hechas[a]))
            destinos = [v for ty, v in args if ty == "L"]
            if n == "GOSUB":
                anda(destinos[0], pendientes)
            elif n == "GOTO":
                a = destinos[0]
                continue
            else:
                pendientes.extend(destinos)
            if n in G.FIN:
                return
            a += t

    pendientes = []
    anda(entrada, pendientes)
    while pendientes:
        anda(pendientes.pop(0), pendientes)
    out += [(a, h) for a, h in sorted(hechas.items()) if a not in vistas]
    return out


def secuencia(stg, plantilla, org=0x7000, vistas=None):
    """Lo que hace un objeto desde su plantilla, en orden de direccion dentro de cada guion: [('cuadro', a) |
    ('fb10', v) | ('cg', n)]; los hijos que lanza (SHOT, APP: su plantilla; IBORN: por Vct) se expanden en su
    sitio, asi lo que nace despues de un CGTRSF ya ve el juego nuevo."""
    vistas = set() if vistas is None else vistas
    w = lambda a: stg[a - org] | stg[a - org + 1] << 8   # noqa: E731
    if plantilla in vistas or not org <= plantilla < org + len(stg) - 17:
        return []
    vistas.add(plantilla)
    out = [("cuadro", w(plantilla + 7))]
    hechas, _ = G.decodifica(stg, org, [w(plantilla + 1)])
    for _a, (n, args, _t) in orden_de_ejecucion(hechas, w(plantilla + 1)):
        if n in ("CNG_CHR", "CNG_CHR2"):
            out.append(("cuadro", args[0][1]))
        elif n == "LD_IXW" and args[1][1] == 0x07:          # LD_IXW n,07H,dir: el cuadro (ix+7) de un objeto
            out.append(("cuadro", args[2][1]))
        elif n in ("SHOT", "APP"):
            out += secuencia(stg, args[-1][1], org, vistas)
        elif n == "IBORN":
            out += secuencia(stg, plantilla_de(stg, args[0][1], org), org, vistas)
        elif n == "CGTRSF":
            out.append(("cg", args[0][1]))
        elif n == "LDWI" and args[0][1] == 0xFB10:
            out.append(("fb10", args[1][1]))
    return out


def juegos_por_cuadro(stg, fase, fs=None, org=0x7000):
    """{cuadro: {(juego, limite)}}: el banco que hay cuando se pone. Empieza el de la fase (n = fase - 1, limite
    SF 0x0FDB); un CGTRSF carga el juego n hasta el 0xFB10 de ese momento (0 = hasta 0xFF)."""
    juego, fb10 = fase - 1, limite_inicial(fase, fs)
    limite, out = fb10, {}
    for e in nacimientos(stg, org):
        for k, v in secuencia(stg, plantilla_de(stg, e[3], org), org):
            if k == "cuadro":
                out.setdefault(v, set()).add((juego, limite))
            elif k == "fb10":
                fb10 = v
            else:
                juego, limite = v, fb10
    return out


def dibuja_patrones(cuadro, bco, con_cero=False):
    """Imagen RGBA de un cuadro de patrones (0 = transparente, salvo con_cero: el fondo y el marcador)."""
    from PIL import Image
    _k, filas, cols, _dy, _dx, nums = cuadro
    im = Image.new("RGBA", (cols * 8, filas * 8), (0, 0, 0, 0))
    px = im.load()
    for i, n in enumerate(nums):
        if (n == 0 and not con_cero) or bco[n] is None:
            continue
        fy, fx = divmod(i, cols)
        dib, col = bco[n]
        for ly in range(8):
            t, f = PALETA[col[ly] >> 4], PALETA[col[ly] & 15]
            for k in range(8):
                px[fx * 8 + k, fy * 8 + ly] = t + (255,) if dib[ly] & (0x80 >> k) else f + (255,)
    return im


def dibuja_sprites(cuadro, spp, spc, sin_cc=False):
    """Imagen RGBA de un cuadro de sprites (16 x 16 cada uno, dy/dx con signo, prioridad y CC como el VDP)."""
    from PIL import Image
    lista = [((dy ^ 0x80) - 0x80, (dx ^ 0x80) - 0x80, p & 0xFC) for dy, dx, p in cuadro[1]]
    if not lista:
        return Image.new("RGBA", (1, 1), (0, 0, 0, 0))
    y0, x0 = min(d[0] for d in lista), min(d[1] for d in lista)
    alto, ancho = max(d[0] for d in lista) - y0 + 16, max(d[1] for d in lista) - x0 + 16
    im = Image.new("RGBA", (ancho, alto), (0, 0, 0, 0))
    px = im.load()
    for ly in range(alto):
        linea = []
        for dy, dx, p in lista:
            fy = ly - (dy - y0)
            if 0 <= fy < 16 and p * 8 + 32 <= len(spp):
                c = spc[0x40 + p * 4 + fy] if 0x40 + p * 4 + fy < len(spc) else 0
                bits = spp[p * 8 + fy] << 8 | spp[p * 8 + 16 + fy]
                linea.append((dx - x0, c & (0x3F if sin_cc else 0x7F), bits))    # EC (bit 7) solo corre 32 puntos en pantalla
        fila = [0] * ancho
        P3.pinta_linea(fila, linea)
        for x, c in enumerate(fila):
            if c:
                px[x, ly] = PALETA[c] + (255,)
    return im


def hoja_sprites(fase, fs=None, por_fila=12, spp=None, spc=None):
    """Los sprites de 16 x 16 de SPPn con sus colores de SPCn (+0x40 + patron * 4), a 1:1, sobre gris. Con spp y spc
    dados, esos (los ficheros que nadie carga: SPP con SPC; SPR1-4, sin color, en blanco)."""
    from PIL import Image
    fs = fs or D.ficheros()
    if spp is None:
        spp, spc = fs["SPP%d.COM" % fase], fs["SPC%d.COM" % fase]
    n = len(spp) // 32
    if spc is None:
        spc = bytes([15]) * (0x40 + 16 * n)
    out = Image.new("RGB", (por_fila * 18, (n + por_fila - 1) // por_fila * 18), (96, 96, 96))
    for k in range(n):
        im = dibuja_sprites(("sprites", [(0, 0, 4 * k)]), spp, spc, sin_cc=True)   # suelto: sin juntar
        out.paste(im, (k % por_fila * 18 + 1, k // por_fila * 18 + 1), im)
    return out


def figuras(fase, fs=None):
    """[(direccion, juego, limite o None, imagen)] de los cuadros de la fase; los de patrones, una por banco."""
    fs = fs or D.ficheros()
    stg = fs["STG%d.COM" % fase]
    spp, spc = fs["SPP%d.COM" % fase], fs["SPC%d.COM" % fase]
    jpc = juegos_por_cuadro(stg, fase, fs)
    out = []
    for a in sorted(cuadros(stg)):
        c = lee(stg, a)
        if c[0] == "sprites":
            out.append((a, None, None, dibuja_sprites(c, spp, spc)))
            continue
        bancos = sorted(jpc.get(a, {(fase - 1, limite_inicial(fase, fs))}))
        vistos = []
        for j, lim in bancos:
            im = dibuja_patrones(c, banco(fase, j, lim, fs))
            if all(im.tobytes() != v.tobytes() for v in vistos):
                vistos.append(im)
                out.append((a, j, lim, im))
    return out


def hoja(fase, fs=None, ancho=512):
    """Todas las figuras de la fase en una hoja, sobre gris, a 1:1."""
    from PIL import Image
    figs = figuras(fase, fs)
    x = y = alto_fila = 0
    sitios = []
    for _a, _j, _l, im in figs:
        if x + im.width > ancho:
            x, y, alto_fila = 0, y + alto_fila + 4, 0
        sitios.append((x, y))
        x += im.width + 4
        alto_fila = max(alto_fila, im.height)
    out = Image.new("RGB", (ancho, y + alto_fila), (96, 96, 96))
    for (_a, _j, _l, im), (x, y) in zip(figs, sitios):
        out.paste(im, (x, y), im)
    return out


def marcador(fase, estado, fs=None):
    """Las filas 22 y 23 de la pantalla (256 x 16) con el estado de la partida, como las pinta SF:
    estado = dict(barra=0x6538, energia=0x6989, velocidad=0x64DC, direccion=0x64DA, arma=0x699A).
      nombres: 64 de 0x1024 (SF 0x1E50); encima la barra (SF 0x05B4: fila 22 y 23, col 3, 5 + 5 de 0x1070 +
      (6 - barra) x 10), la energia (0x05E9: col 13, 5 de 0x10F7 + energia x 10) y la velocidad (0x0608: col 24,
      5 de 0x10DE + (velocidad - 1) x 5).
      patrones del tercio 3: la direccion (0x0358: 4 trozos, tabla 0x0FE0, desde el 1), el arma (0x033E: 4 trozos,
      tabla 0x101A por fase, desde el 5) y su numero (0x0627: 2 trozos de 0x1064, en 0x11 y 0x12)."""
    fs = fs or D.ficheros()
    s, r, w = _sf(fs)
    nombres = [r(0x1024 + k) for k in range(64)]

    def pon(fila, col, desde, n):
        for k in range(n):
            nombres[fila * 32 + col + k] = r(desde + k)
    pon(0, 3, 0x1070 + (6 - estado["barra"]) * 10, 5)
    pon(1, 3, 0x1070 + (6 - estado["barra"]) * 10 + 5, 5)
    pon(0, 13, 0x10F7 + estado["energia"] * 10, 5)
    pon(0, 24, 0x10DE + (estado["velocidad"] - 1) * 5, 5)
    bco = banco(fase, fase - 1, limite_inicial(fase, fs), fs)

    def trozos(lista, primero, n):
        for k in range(n):
            a = TROZOS + 8 * r(lista + k) - 0x100
            bco[primero + k] = (s[a:a + 8], s[a + 0x428:a + 0x428 + 8])
    trozos(w(0x0FE0 + 2 * estado["direccion"]), 1, 4)
    trozos(w(w(0x101A + 2 * (fase - 1)) + 2 * estado["arma"]), 5, 4)
    trozos(0x1064 + 2 * estado["arma"], 0x11, 2)
    return dibuja_patrones(("patrones", 2, 32, 0, 0, nombres), bco, con_cero=True)


def trozos_sf(fs=None, por_fila=16):
    """Los trozos de SF (0x078B, 133 de 8 x 8; colores 0x428 mas alla), sobre gris."""
    from PIL import Image
    fs = fs or D.ficheros()
    s, _r, _w = _sf(fs)
    n = 0x428 // 8
    bco = [(s[TROZOS - 0x100 + 8 * k:TROZOS - 0x100 + 8 * k + 8],
            s[TROZOS - 0x100 + 0x428 + 8 * k:TROZOS - 0x100 + 0x428 + 8 * k + 8]) for k in range(n)]
    out = Image.new("RGB", (por_fila * 10, (n + por_fila - 1) // por_fila * 10), (96, 96, 96))
    for k in range(n):
        im = dibuja_patrones(("patrones", 1, 1, 0, 0, [k]), bco, con_cero=True)
        out.paste(im, (k % por_fila * 10 + 1, k // por_fila * 10 + 1), im)
    return out


def comunes(fs=None):
    """Los 58 patrones de IN.COM (0x1D0 de dibujo y 0x1D0 de color), tal cual, sobre gris."""
    from PIL import Image
    fs = fs or D.ficheros()
    x = fs["IN.COM"]
    bco = [(x[8 * k:8 * k + 8], x[0x1D0 + 8 * k:0x1D0 + 8 * k + 8]) for k in range(PRIMERO_EN)]
    out = Image.new("RGB", (16 * 10, 4 * 10), (96, 96, 96))
    for k in range(PRIMERO_EN):
        im = dibuja_patrones(("patrones", 1, 1, 0, 0, [k]), bco, con_cero=True)
        out.paste(im, (k % 16 * 10 + 1, k // 16 * 10 + 1), im)
    return out


def hoja_en(letra, fs=None):
    """Los 256 patrones de EN8<letra>P con sus colores de EN8<letra>C (el final, SF 0x199A), 16 x 16, sin huecos."""
    from PIL import Image
    fs = fs or D.ficheros()
    p, c = fs["EN8%sP.COM" % letra], fs["EN8%sC.COM" % letra]
    bco = [(p[8 * k:8 * k + 8], c[8 * k:8 * k + 8]) for k in range(256)]
    return dibuja_patrones(("patrones", 16, 16, 0, 0, list(range(256))), bco, con_cero=True)


EN8_EN_VRAM = {0x0000: "A", 0x1000: "B", 0x2000: "C", 0x3000: "D", 0x4000: "E"}   # SF 0x199A: EN8xP en 0x1xxxx


def figuras_final(fs=None):
    """[(direccion, banco o None, imagen)] de los cuadros que pinta el guion del final (STG8), en orden de direccion
    (una por cuadro y banco: el guion pinta el mismo cuadro con bancos distintos):
    CGTRSFV b,1,w (SF 0x3D29 -> 0x0501) pasa EN8<w> de la VRAM alta a los tercios 1-2 (b = 0) o al 3; los CNG_CHR de
    patrones que siguen se pintan con ese banco (los de los tercios 1-2 con el de alli). Los de sprites, con SPP5/SPC5
    (el final no carga otros: los de la fase 5 siguen en la VRAM)."""
    fs = fs or D.ficheros()
    stg = fs["STG8.COM"]
    spp, spc = fs["SPP5.COM"], fs["SPC5.COM"]
    hechas, _ = G.decodifica(stg)
    banco_actual, out, vistos = None, [], set()
    for a in sorted(hechas):
        n, args = hechas[a][0], hechas[a][1]
        if n == "CGTRSFV" and args[0][1] == 0:
            banco_actual = EN8_EN_VRAM[args[2][1]]
        elif n in ("CNG_CHR", "CNG_CHR2") and (args[0][1], banco_actual) not in vistos:
            c = lee(stg, args[0][1])
            vistos.add((args[0][1], banco_actual))
            if c[0] == "sprites":
                out.append((args[0][1], None, dibuja_sprites(c, spp, spc)))
            elif banco_actual:
                p, col = fs["EN8%sP.COM" % banco_actual], fs["EN8%sC.COM" % banco_actual]
                bco = [(p[8 * k:8 * k + 8], col[8 * k:8 * k + 8]) for k in range(256)]
                out.append((args[0][1], banco_actual, dibuja_patrones(c, bco, con_cero=True)))
    return out


TEXTOS_FINAL = ("7B5C 7B77 7B92 7BAD 7BC8 7BE3 7BFE 7C19 7C34 7C4F 7C6A 7C85 7C9A 7CAF 7CC4 7CD9 7CEE 7D03 7D18 "
                "7D2D 7D42 7D57 7D6C 7D81 7D96").split()


def textos_final(fs=None):
    """Los textos del final y los creditos: cuadros de una fila de STG8 con la letra EN8E (siempre en el tercio 3:
    medido con tools/coteja_final.py), uno debajo de otro, sobre gris."""
    from PIL import Image
    fs = fs or D.ficheros()
    stg = bytearray(fs["STG8.COM"])
    stg[0x7C1A - 0x7000] = 22   # 7C19, la ultima frase, se escribe letra a letra: STG8 0x7FF0 pone su ancho a 1 y
    stg = bytes(stg)            # 0x7FF6 lo sube 21 veces (FORA 15H): se dibuja con el ancho al que llega
    p, c = fs["EN8EP.COM"], fs["EN8EC.COM"]
    bco = [(p[8 * k:8 * k + 8], c[8 * k:8 * k + 8]) for k in range(256)]
    ims = [dibuja_patrones(lee(stg, int(a, 16)), bco, con_cero=True) for a in TEXTOS_FINAL
           if lee(stg, int(a, 16))[0] == "patrones" and lee(stg, int(a, 16))[1] == 1]
    out = Image.new("RGB", (max(i.width for i in ims), sum(i.height + 2 for i in ims)), (96, 96, 96))
    y = 0
    for i in ims:
        out.paste(i.convert("RGB"), (0, y))
        y += i.height + 2
    return out


def logotipo(fs=None):
    """El logotipo del titulo: los cuadros 0x72F7 (filas pares) y 0x73BC (impares) de STG7 uno encima del otro (0 =
    transparente), con PAT7 (en el titulo no hay mas: medido, los 138 patrones de la VRAM son de PAT7)."""
    from PIL import Image
    fs = fs or D.ficheros()
    stg, pat = fs["STG7.COM"], fs["PAT7.COM"]
    bco = [(pat[8 * n:8 * n + 8], pat[2048 + 8 * n:2048 + 8 * n + 8]) for n in range(256)]
    out = Image.new("RGBA", (192, 64), (0, 0, 0, 0))
    for a in (0x72F7, 0x73BC):
        im = dibuja_patrones(lee(stg, a), bco)
        out.paste(im, (0, 0), im)
    return out


def main():
    fs = D.ficheros()
    if len(sys.argv) > 1 and sys.argv[1] == "logotipo":
        logotipo(fs).save(os.path.join(AQUI, "..", "work", "logotipo.png"))
        return
    if len(sys.argv) > 1 and sys.argv[1] == "textos_final":
        textos_final(fs).save(os.path.join(AQUI, "..", "work", "final_textos.png"))
        return
    if len(sys.argv) > 1 and sys.argv[1] == "montaje_final":
        for a, b, im in figuras_final(fs):
            im.save(os.path.join(AQUI, "..", "work", "final_%04X%s.png" % (a, b or "")))
            print("%04X %s %dx%d" % (a, b, im.width, im.height))
        return
    if len(sys.argv) > 1 and sys.argv[1] == "final":
        for k in "ABCDE":
            hoja_en(k, fs).save(os.path.join(AQUI, "..", "work", "en8%s.png" % k.lower()))
        return
    if len(sys.argv) > 1 and sys.argv[1] == "trozos":
        trozos_sf(fs).save(os.path.join(AQUI, "..", "work", "trozos_sf.png"))
        comunes(fs).save(os.path.join(AQUI, "..", "work", "in_com.png"))
        for f in range(1, 6):
            marcador(f, dict(barra=6, energia=5, velocidad=5, direccion=0, arma=0), fs).save(
                os.path.join(AQUI, "..", "work", "marcador_%d.png" % f))
        return
    if len(sys.argv) > 1 and sys.argv[1] == "hojas":
        for f in range(1, 6):
            ruta = os.path.join(AQUI, "..", "work", "figuras_%d.png" % f)
            hoja(f, fs).save(ruta)
            hoja_sprites(f, fs).save(ruta.replace("figuras_", "sprites_"))
            print(ruta)
        return
    for f in range(1, 6):
        stg = fs["STG%d.COM" % f]
        cs = cuadros(stg)
        jpc = juegos_por_cuadro(stg, f, fs)
        tiles = [a for a in cs if lee(stg, a)[0] == "patrones"]
        print("fase", f, "cuadros", len(cs), "de patrones", len(tiles), "de sprites", len(cs) - len(tiles),
              "nacen", len(nacimientos(stg)), "sin banco", ["%04X" % a for a in tiles if a not in jpc])


if __name__ == "__main__":
    main()
