#!/usr/bin/env python3
"""Cada clase de objeto de una fase dibujada desde el disco con su animacion, a partir de lo grabado por
tools/registro.py (que cuadro ensena cada objeto, cuadro a cuadro de la partida, y con que banco se pinto).

  bestiario.py <fase>   -> work/bestiario/fase<N>_<cuadro>.gif (una por clase), work/bestiario/fase<N>.png
                           (la hoja: de cada clase, su imagen mas grande) y jefe<N>.gif/.png (el jefe montado
                           con sus piezas en su sitio, de las escenas de tools/registro.py)

Una clase = los objetos que nacen ensenando el mismo cuadro (el de su plantilla). De cada clase se toma la vida
que mas cuadros distintos ensena y se dibuja entera, de nacer a desaparecer (con su explosion), quieta en su
sitio: cada cuadro se coloca con su dy/dx respecto al objeto, como lo hacen SF 0x5873 (patrones: casillas de 8
puntos) y 0x410D (sprites: puntos). Los de patrones con el banco que midio el registro en la VRAM al pintarlos
(el que mas veces; si no se midio, el de tools/figuras.py); los de sprites con SPPn/SPCn (dibuja_sprites). El 0
de los patrones es transparente: aqui, lo que se ve detras en la partida, el cielo en la fase 1 y negro en las
demas. Las vidas de antes de cargar la fase
(el titulo) no cuentan.
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D      # noqa: E402
import figuras as F    # noqa: E402
import gif             # noqa: E402

TOPE = 900             # cuadros como mucho por GIF (15 s)


def con_signo(b):
    return (b ^ 0x80) - 0x80


class Dibujo:
    def __init__(self, fase, fs=None):
        self.fase = fase
        self.fs = fs or D.ficheros()
        self.stg = self.fs["STG%d.COM" % fase]
        self.R = json.load(open(os.path.join(AQUI, "..", "work", "registro_%d.json" % fase), encoding="utf-8"))
        self.jpc = F.juegos_por_cuadro(self.stg, fase, self.fs)
        self.spp, self.spc = self.fs["SPP%d.COM" % fase], self.fs["SPC%d.COM" % fase]
        self.cache = {}
        self.fondo = F.PALETA[7] if fase == 1 else F.PALETA[0]      # el cielo en la 1, negro en las demas

    def banco_de(self, a):
        medido = self.R["pintado"].get("%04X" % a, {})
        medido = {k: v for k, v in medido.items() if k != "ninguno"}
        if medido:
            j, lim = map(int, max(medido, key=medido.get).split(","))
            return j, lim, "medido"
        j, lim = sorted(self.jpc.get(a, {(self.fase - 1, F.limite_inicial(self.fase, self.fs))}))[0]
        return j, lim, "figuras.py"

    def es_de_la_fase(self, a):
        return 0x7000 <= a < 0x7000 + len(self.stg) and F.lee(self.stg, a)[0] in ("patrones", "sprites")

    def cuadro(self, a):
        """(imagen RGBA, x0, y0): el cuadro con su esquina respecto al punto del objeto, en puntos."""
        if a in self.cache:
            return self.cache[a]
        c = F.lee(self.stg, a)
        if c[0] == "patrones":
            j, lim, _ = self.banco_de(a)
            im = F.dibuja_patrones(c, F.banco(self.fase, j, lim, self.fs))
            out = (im, con_signo(c[4]) * 8, con_signo(c[3]) * 8)
        else:
            im = F.dibuja_sprites(c, self.spp, self.spc)
            lista = [(con_signo(dy), con_signo(dx)) for dy, dx, _p in c[1]] or [(0, 0)]
            out = (im, min(d[1] for d in lista), min(d[0] for d in lista))
        self.cache[a] = out
        return out

    def clases(self):
        inicio = min((c for c, k in self.R["piezas"] if k == 0), default=0)
        grupos = {}
        for v in self.R["vidas"]:
            if v["nace"] < inicio or not self.es_de_la_fase(v["cambios"][0][1]):
                continue
            grupos.setdefault(v["cambios"][0][1], []).append(v)
        return grupos

    def animacion(self, vida):
        """[(cuadro, veces)]: lo que ensena la vida cuadro a cuadro (solo cuadros de la fase)."""
        cambios = [c for c in vida["cambios"] if self.es_de_la_fase(c[1])]
        out = []
        for k, c in enumerate(cambios):
            fin = cambios[k + 1][0] if k + 1 < len(cambios) else vida["muere"] + 1
            if c[4] & 4 and k + 1 == len(cambios):
                fin = min(fin, c[0] + 30)         # explosion acabada que se queda en la tabla sin verse
            if out and out[-1][0] == c[1]:
                out[-1][1] += fin - c[0]
            else:
                out.append([c[1], max(1, fin - c[0])])
        return out

    def pon(self, lienzo, cu, y, x, r23=0, e=0):
        """Pinta en lienzo (RGBA, 256 x 192) el cuadro cu de un objeto en +3 = y, +4 = x, +0 = e: los de patrones
        en la casilla (columna +4 - 0x20 + dx, fila +3 - 0x20 + dy), como SF 0x5214 -> pinta_cuadro 0x5873; con
        +0 bit 4 (por detras, pinta_detras_cuadro 0x58E8) en (columna +4 - 0x20 + dy + 1, fila +3 - 0x20 + dx + 1):
        esa rutina suma dy a la columna y dx a la fila, y adelanta las dos antes de pintar (inc l / inc h). Los de
        sprites en el punto (+4 + dx, +3 + dy + 1), como SF 0x410D (el VDP los baja una linea). R#23 sube todo."""
        if not self.es_de_la_fase(cu):
            return
        im, x0, y0 = self.cuadro(cu)
        c = F.lee(self.stg, cu)
        if c[0] == "patrones" and e & 0x10:
            px, py = (x - 0x20 + con_signo(c[3]) + 1) * 8, (y - 0x20 + con_signo(c[4]) + 1) * 8 - r23
        elif c[0] == "patrones":
            px, py = (x - 0x20) * 8 + x0, ((y - 0x20) * 8 + y0 - r23)
        else:
            px, py = x + x0, y + y0 + 1
        lienzo.paste(im, (px, py), im)

    def escena(self, esc, huecos=None, fondo=None, rgba=False):
        """La imagen (RGB 256 x 192, sobre el fondo de la fase) de un cuadro grabado [cuadro, R#23, objetos]: los
        de patrones primero y los sprites encima, como en la pantalla. huecos: solo esos objetos; rgba: sin fondo
        (transparente donde no hay objeto)."""
        from PIL import Image
        _c, r23, objs = esc
        fondo = fondo or self.fondo
        lienzo = Image.new("RGBA", (256, 192), fondo + (0 if rgba else 255,))
        for sprites in (False, True):
            for k, _t, cu, y, x, e in objs:
                if huecos is not None and k not in huecos:
                    continue
                if self.es_de_la_fase(cu) and (F.lee(self.stg, cu)[0] == "sprites") == sprites:
                    self.pon(lienzo, cu, y, x, r23, e)
        return lienzo if rgba else lienzo.convert("RGB")

    def imagenes(self, anim, escala=2):
        """Las imagenes de una animacion [(cuadro, veces)], sobre el fondo de la fase, y ese color."""
        from PIL import Image
        fondo = self.fondo
        cajas = [self.cuadro(a) for a, _n in anim]
        x0 = min(x for _im, x, _y in cajas)
        y0 = min(y for _im, _x, y in cajas)
        x1 = max(x + im.width for im, x, _y in cajas)
        y1 = max(y + im.height for im, _x, y in cajas)
        ims, total = [], 0
        for (a, n), (im, x, y) in zip(anim, cajas):
            lienzo = Image.new("RGB", (x1 - x0 + 4, y1 - y0 + 4), fondo)
            lienzo.paste(im, (x - x0 + 2, y - y0 + 2), im)
            if escala != 1:
                lienzo = lienzo.resize((lienzo.width * escala, lienzo.height * escala), Image.NEAREST)
            n = min(n, TOPE - total)
            if n <= 0:
                break
            ims += [lienzo] * n
            total += n
        return ims, fondo


def jefe(d, sal, desde=None, nombre=None):
    """El jefe de la fase montado con sus piezas: los objetos que viven 300 cuadros o mas de las escenas
    grabadas desde su musica (lo que vive poco son disparos y enemigos que pasan; lo que solo esta muriendo,
    +0 bit 2, son explosiones que se quedan en la tabla). El jefe de la fase 4 son dos objetos de sprites en espejo
    delante de su mapa: no se monta (se ve en el GIF jugado de tools/graba_gif.py). El final, en jefe_final(). jefe<N>.gif (todas las
    escenas, recortadas a lo que ocupa el jefe, a 2:1) y jefe<N>.png (la escena en que mas se ve)."""
    from collections import Counter
    from PIL import Image
    E = d.R["escenas"]
    if desde is not None:
        E = [e for e in E if desde <= e[0] < desde + 1200]
    nombre = nombre or "jefe%d" % d.fase
    a, b = E[0][0], E[-1][0]
    vidas = [v for v in d.R["vidas"] if min(b, v["muere"]) - max(a, v["nace"]) >= 300
             and not all(c[4] & 4 for c in v["cambios"] if a <= c[0] <= b)]       # +0 bit 2: muriendo
    piezas = sorted({v["hueco"] for v in vidas})

    def de_pieza(c):
        return [o[0] for o in E[c][2] if any(v["hueco"] == o[0] and v["nace"] <= E[c][0] <= v["muere"] for v in vidas)
                and not (o[5] & 4 and c >= 30 and any(p[0] == o[0] and p[2] == o[2] and p[5] & 4 for p in E[c - 30][2]))]
    fondo = d.fondo
    ims = [d.escena(e, huecos=de_pieza(c), fondo=fondo) for c, e in enumerate(E)]
    while len(ims) > 60 and ims[-1].tobytes() == ims[-60].tobytes() and not pintados(ims[-1], fondo):
        ims.pop()                                 # ya no queda nada del jefe
    from PIL import ImageChops
    caja = None
    for im in ims[::10]:
        b = ImageChops.difference(im, Image.new("RGB", im.size, fondo)).getbbox()
        if b:
            caja = b if caja is None else (min(caja[0], b[0]), min(caja[1], b[1]), max(caja[2], b[2]), max(caja[3], b[3]))
    x0, y0, x1, y1 = caja
    caja = (max(0, x0 - 4), max(0, y0 - 4), min(256, x1 + 4), min(192, y1 + 4))
    ims = [im.crop(caja).resize(((caja[2] - caja[0]) * 2, (caja[3] - caja[1]) * 2), Image.NEAREST) for im in ims]
    gif.guarda(ims, os.path.join(sal, nombre + ".gif"))
    mejor = max(range(len(ims)), key=lambda i: pintados(ims[i], fondo))
    recorta(ims[mejor], fondo, 8).save(os.path.join(sal, nombre + ".png"))
    print("%s (fase %d): huecos %s, cuadros %s, %d imagenes, la fija la %d" % (
        nombre, d.fase, piezas, sorted({"%04X" % o[2] for c, e in enumerate(E) for o in e[2] if o[0] in de_pieza(c)}), len(ims), mejor))


TORRE = (4261, 72, 408)        # desde este cuadro el scroll esta parado: la pantalla es el mapa 5 desde (fila, columna)


def jefe_final(d, sal):
    """El jefe final (fase 5, pieza 9): la torre es del mapa 5 (pintada con el juego de patrones del jefe,
    tools/mapas.py ZONA_JEFE) y encima van sus objetos (el brazo 7A37 y la bola 7A69). Solo con el scroll ya parado.
    En esos 600 cuadros no se mueve: solo jefe_final.png, a 2:1."""
    from PIL import Image
    import mapas as MP
    desde, f, c = TORRE
    vidas = [v for v in d.R["vidas"] if v["nace"] < desde and v["muere"] - desde >= 300]
    mapa = MP.imagen(5, d.fs).crop((c * 8, f * 8, c * 8 + 256, f * 8 + 176)).convert("RGBA")
    ims = []
    for e in d.R["escenas"]:
        if e[0] < desde:
            continue
        huecos = [o[0] for o in e[2] if not o[5] & 0x10
                  and any(v["hueco"] == o[0] and v["nace"] <= e[0] <= v["muere"] for v in vidas)]
        im = mapa.copy()
        im.alpha_composite(d.escena(e, huecos=huecos, rgba=True).crop((0, 0, 256, 176)))
        ims.append(im.convert("RGB"))
    ims = [im.crop((104, 0, 256, 176)).resize((304, 352), Image.NEAREST) for im in ims]
    ims[-1].save(os.path.join(sal, "jefe_final.png"))
    print("jefe_final: %d cuadros, %d distintos" % (len(ims), len({im.tobytes() for im in ims})))


def pintados(im, fondo):
    """Cuantos puntos no son del fondo."""
    return sum(n for n, c in im.getcolors(1 << 16) if c != fondo)


def recorta(im, fondo, margen=4):
    """La imagen recortada a lo que no es fondo, con un margen."""
    from PIL import Image, ImageChops
    caja = ImageChops.difference(im, Image.new("RGB", im.size, fondo)).getbbox()
    if not caja:
        return im
    x0, y0, x1, y1 = caja
    return im.crop((max(0, x0 - margen), max(0, y0 - margen), min(im.width, x1 + margen), min(im.height, y1 + margen)))


def main():
    from PIL import Image
    fase = int(sys.argv[1])
    d = Dibujo(fase)
    sal = os.path.join(AQUI, "..", "work", "bestiario")
    os.makedirs(sal, exist_ok=True)
    if fase in (1, 2, 3, 5):          # el de la 4 son dos sprites; el final, jefe_final()
        jefe(d, sal, (d.R.get("jefes") or [None])[0])
    if fase == 5:
        jefe_final(d, sal)
    primeras = []
    for c0, vidas in sorted(d.clases().items(), key=lambda kv: (kv[1][0]["nace"])):
        mejor = max(vidas, key=lambda v: (len({c[1] for c in v["cambios"]}), v["muere"] - v["nace"]))
        anim = d.animacion(mejor)
        ims, fondo = d.imagenes(anim)
        gif.guarda(ims, os.path.join(sal, "fase%d_%04X.gif" % (fase, c0)))
        primeras.append(recorta(max({id(i): i for i in ims}.values(), key=lambda im: pintados(im, fondo)), fondo))
        bancos = {d.banco_de(a)[2] for a, _ in anim if F.lee(d.stg, a)[0] == "patrones"}
        print("%04X %-8s x%-3d tipo %02X  %d cuadros distintos, %d imagenes  bancos %s" % (
            c0, F.lee(d.stg, c0)[0], len(vidas), vidas[0]["tipo"], len({a for a, _ in anim}), len(ims),
            ",".join(sorted(bancos)) or "-"))
    ancho = 1024
    filas, fila, x, alto = [], [], 0, 0
    for im in primeras:
        if x + im.width > ancho and fila:
            filas.append((fila, alto))
            fila, x, alto = [], 0, 0
        fila.append((x, im))
        x += im.width + 8
        alto = max(alto, im.height)
    if fila:
        filas.append((fila, alto))
    hoja = Image.new("RGB", (ancho, sum(a + 8 for _f, a in filas)), d.fondo)
    y = 0
    for fila, alto in filas:
        for x, im in fila:
            hoja.paste(im, (x, y + (alto - im.height) // 2))
        y += alto + 8
    hoja.save(os.path.join(sal, "fase%d.png" % fase))


if __name__ == "__main__":
    main()
