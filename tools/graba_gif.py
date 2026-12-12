#!/usr/bin/env python3
"""GIF jugados en nuestro emulador (tools/maquina.py), una imagen por cuadro (tools/gif.py), sin nada de fuera.

  graba_gif.py demo  <desde> <hasta> <salida.gif>         el titulo y su demo, sin tocar nada
  graba_gif.py fase <n> <desde> <hasta> <salida.gif>      la fase n (fuerza_fase), inmortal, mando a ciegas
  graba_gif.py final <desde> <hasta> <salida.gif>         la fase 5 y en el cuadro 3000 0x6540 = 1: el final (STG8)

El mando a ciegas es el de tools/cobertura.py: espacio para empezar y, desde el cuadro 1300, cada 8 cuadros una
direccion al azar y el disparo el 70 % de las veces (semilla fija: siempre la misma partida).
SCREEN 4 con sprites (tools/pantalla_g3.py); con la pantalla apagada (R1 bit 6 a 0), negro.
"""
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import gif                                   # noqa: E402
import pantalla_g3 as G3                     # noqa: E402
from maquina import Maquina                  # noqa: E402
from cobertura import fuerza_fase, inmortal  # noqa: E402
from foto import modo as modo_vdp            # noqa: E402

FILA, ESPACIO, IZQ, ARR, ABA, DER = 8, 0, 4, 5, 6, 7


def foto(m):
    """Lo que muestra el VDP, como tools/foto.py: SCREEN 4 (G3) con pantalla_g3; los otros, la pagina de R2."""
    from PIL import Image
    v = m.vdp
    if not v.r[1] & 0x40:
        return Image.new("RGB", (256, 192))
    if modo_vdp(v.r) == 8:
        return G3.imagen(v.vram, v.r, v.pal)
    im = v.pagina((v.r[2] >> 5) & 3, 212 if v.r[9] & 0x80 else 192)
    if not v.r[8] & 2:
        v.sprites(im)
    return im


def main():
    modo = sys.argv[1]
    if modo == "fase":
        fase, desde, hasta, ruta = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
    else:
        fase, desde, hasta, ruta = (5 if modo == "final" else 0), int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    m = Maquina()
    m.arranca()
    if fase:
        fuerza_fase(m, fase)
        inmortal(m)
    rnd = random.Random(fase or 1)
    pulsado, ims = 0, []
    while m.cuadros < hasta:
        if modo == "final" and m.cuadros == 3000:
            m._escribir(0x6540, 1)
        if modo != "demo" and m.cuadros % 8 == 0:
            pulsado = 0
            if 1300 < m.cuadros and not (modo == "final" and m.cuadros >= 3000):
                pulsado |= 1 << ESPACIO if rnd.random() < 0.7 else 0
                pulsado |= 1 << rnd.choice((IZQ, ARR, ABA, DER, ARR, ABA))
            elif m.cuadros % 400 < 8 and m.cuadros > 1200 and modo != "final":
                pulsado = 1 << ESPACIO
        m.maq.teclado[FILA] = 0xFF & ~pulsado
        if fase and 1300 < m.cuadros:
            m._escribir(0x64DC, 5)
        m.cuadro(1)
        if m.cuadros >= desde:
            ims.append(foto(m))
    n, ms = gif.guarda(ims, ruta)
    print(ruta, "imagenes", n, "ms", ms)


if __name__ == "__main__":
    main()
