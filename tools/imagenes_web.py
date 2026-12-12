#!/usr/bin/env python3
"""Las imagenes y el audio de la web (docs/imagenes, docs/audio), todo de lo que dibuja nuestro codigo desde el
disco o de las partidas en nuestro emulador: a 1:1 y, las grandes, ademas una reducida (_peq, Image.BOX) para la
pagina, enlazada a la real. Lo pequeno (marcador, logotipo, trozos, textos) se amplia x2 con NEAREST.

Lo dibuja: tools/mapas.py (fondos), titulo.py (el titulo y su logotipo), figuras.py (sprites, marcador, IN,
trozos, EN8 y textos del final), bestiario.py (work/bestiario: cada enemigo animado, la hoja de cada fase y los
jefes montados); los GIF jugados, tools/graba_gif.py (work/gif); el audio, tools/musica.py (work/mp3).
Uso: imagenes_web.py
"""
import os
import shutil
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as Dk    # noqa: E402
import figuras as F   # noqa: E402
import mapas as M     # noqa: E402
import titulo as T    # noqa: E402

W = os.path.join(AQUI, "..", "work")
D = os.path.join(AQUI, "..", "docs", "imagenes")
A = os.path.join(AQUI, "..", "docs", "audio")


def guarda(im, nombre, ancho=512):
    """La real y la reducida (si cabe, la misma con _peq: la pagina siempre pide _peq)."""
    from PIL import Image
    im.save(os.path.join(D, nombre))
    if im.width > ancho:
        im = im.convert("RGB").resize((ancho, round(im.height * ancho / im.width)), Image.BOX)
    im.save(os.path.join(D, nombre[:-4] + "_peq.png"))


def x2(im, nombre, fondo=(96, 96, 96)):
    from PIL import Image
    if im.mode == "RGBA":
        b = Image.new("RGB", im.size, fondo)
        b.paste(im, (0, 0), im)
        im = b
    im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(D, nombre))


def main():
    from PIL import Image
    for d in (D, A, os.path.join(D, "bestiario")):
        if os.path.isdir(d):
            shutil.rmtree(d)
        os.makedirs(d, exist_ok=True)
    fs = Dk.ficheros()
    for f in (1, 2, 3, 4, 5, 6, 7):
        guarda(M.imagen(f, fs), "mapa%d.png" % f)
    for f in range(1, 6):
        shutil.copy(os.path.join(W, "bestiario", "fase%d.png" % f), os.path.join(D, "bestiario%d.png" % f))
        x2(F.hoja_sprites(f, fs), "sprites%d.png" % f)
        x2(F.marcador(f, dict(barra=6, energia=5, velocidad=5, direccion=0, arma=0), fs), "marcador%d.png" % f)
    # los de sprites que nadie carga (medido: ninguna cobertura los pide): SPR1-4, sin color (SPP.COM esta a cero)
    for k in range(1, 5):
        x2(F.hoja_sprites(0, fs, spp=fs["SPR%d.COM" % k]), "sprites_spr%d.png" % k)
    titulo = T.imagen(list(open(T.DATOS, "rb").read()[768:792]), fs)          # R#23 = 0 (medido)
    x2(titulo, "titulo.png")
    x0, y0, x1, y1 = T.LOGO_CAJA
    x2(titulo.crop((x0 * 8, y0 * 8, x1 * 8, y1 * 8)), "logotipo.png")
    for g in os.listdir(os.path.join(W, "bestiario")):
        if g.startswith("jefe"):
            shutil.copy(os.path.join(W, "bestiario", g), os.path.join(D, g.replace("jefe", "montado_jefe")))
        elif g.endswith(".gif"):
            shutil.copy(os.path.join(W, "bestiario", g), os.path.join(D, "bestiario", g))
    x2(F.comunes(fs), "in_com.png")
    x2(F.trozos_sf(fs), "trozos_sf.png")
    x2(F.textos_final(fs), "final_textos.png")
    stg8 = fs["STG8.COM"]
    for a, b in ((0x728A, "A"), (0x738B, "B"), (0x728A, "C")):     # medido: tools/coteja_final.py
        p, c = fs["EN8%sP.COM" % b], fs["EN8%sC.COM" % b]
        bco = [(p[8 * k:8 * k + 8], c[8 * k:8 * k + 8]) for k in range(256)]
        x2(F.dibuja_patrones(F.lee(stg8, a), bco, con_cero=True), "final_foto_%s.png" % b.lower())
    for k in "ABCDE":
        x2(F.hoja_en(k, fs), "en8%s.png" % k.lower())
    for g in ("titulo", "fase1", "fase2", "fase3", "fase4", "fase5", "final",
              "jefe1", "jefe2", "jefe3", "jefe4", "jefe5", "jefe_final"):
        shutil.copy(os.path.join(W, "gif", g + ".gif"), os.path.join(D, g + ".gif"))
    for m in sorted(os.listdir(os.path.join(W, "mp3"))):
        if m.endswith(".mp3"):
            shutil.copy(os.path.join(W, "mp3", m), os.path.join(A, m))
    print(len(os.listdir(D)) + len(os.listdir(os.path.join(D, "bestiario"))) - 1, "imagenes,", len(os.listdir(A)), "musicas")
    del Image


if __name__ == "__main__":
    main()
