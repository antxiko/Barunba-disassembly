#!/usr/bin/env python3
"""Los mapas de las fases dibujados desde el disco.

  STGn   cabecera [0x7000]: +8 (a 0x5660) la disposicion: ancho x alto bloques (+0x0E/+0x0F, a 0x565E/0x565F:
         alto, ancho), un byte por bloque (SF 0x5745: fila * ancho + columna + 0x5660)
  MAPn   (en 0x9000) los bloques: 64 bytes cada uno (0x565A), 8 x 8 patrones (0x565C/0x565D) (SF 0x575E)
  PATn   (en 0xA000) 256 patrones de 8 bytes y detras sus 256 x 8 colores (tinta arriba, fondo abajo), SCREEN 4

Uso: mapas.py <fase> [salida.png]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D   # noqa: E402
from maquina import Maquina   # noqa: E402

import figuras as F   # noqa: E402
PALETA = F.PALETA            # la de las fases (SF 0x6B55); el mapa 7, el del titulo, con la de la BIOS


def cabecera(stg, org=0x7000):
    w = lambda a: stg[a - org] | stg[a - org + 1] << 8   # noqa: E731
    h = w(org)
    campos = [w(h + 2 * k) for k in range(8)]
    disp = campos[3]                      # -> 0x5660
    alto, ancho = campos[6] & 0xFF, campos[6] >> 8     # -> 0x565E (alto), 0x565F (ancho)
    return dict(disposicion=disp, ancho=ancho, alto=alto, mapa=campos[4], tiempo=campos[1], scroll=campos[2])


def patrones(fase, fs=None):
    """Los numeros de patron del mapa entero: [fila][columna]."""
    fs = fs or D.ficheros()
    stg, mp = fs["STG%d.COM" % fase], fs["MAP%d.COM" % fase]
    c = cabecera(stg)
    o = c["disposicion"] - 0x7000
    filas = []
    for by in range(c["alto"]):
        for py in range(8):
            fila = []
            for bx in range(c["ancho"]):
                b = stg[o + by * c["ancho"] + bx]
                fila.extend(mp[b * 64 + py * 8:b * 64 + py * 8 + 8])
            filas.append(fila)
    return filas


# Donde espera el ultimo jefe el juego ya ha cambiado de juego de patrones (CGTRSF con limite 0: del 0x3A al 0xFF
# son los del EN del jefe): {fase: (juego, (fila, fila fin, columna, columna fin))}. La zona, medida con
# tools/coteja_mapas_jefe.py: lo que se ve del mapa desde ese cambio. En la 2 y la 4 el mapa no lo nota;
# en la 1 solo cambia el patron 0 (negro en el camino, cielo con el dragon): su muro no se ve con el juego del jefe.
ZONA_JEFE = {1: (6, (0, 22, 96, 208)), 3: (10, (144, 166, 264, 296)), 5: (14, (72, 94, 408, 440))}


def dibujos(fase, fs=None):
    """f(fila, columna, n) -> (8 bytes de dibujo, 8 de color) del patron n en esa casilla del mapa."""
    fs = fs or D.ficheros()
    pat = fs["PAT%d.COM" % fase]
    propio = [(pat[n * 8:n * 8 + 8], pat[2048 + n * 8:2048 + n * 8 + 8]) for n in range(256)]
    juego, (f0, f1, c0, c1) = ZONA_JEFE.get(fase, (0, (0, 0, 0, 0)))
    bj = F.banco(fase, juego, 0, fs) if f1 else None

    def de(fy, fx, n):
        return (bj if f0 <= fy < f1 and c0 <= fx < c1 and (fase != 1 or n == 0) else propio)[n]
    return de


def imagen(fase, fs=None):
    from PIL import Image
    fs = fs or D.ficheros()
    de = dibujos(fase, fs)
    nums = patrones(fase, fs)
    alto, ancho = len(nums) * 8, len(nums[0]) * 8
    im = Image.new("RGB", (ancho, alto))
    px = im.load()
    PALETA = F.PALETA_BIOS if fase == 7 else F.PALETA
    for fy, fila in enumerate(nums):
        for fx, n in enumerate(fila):
            dib, cols = de(fy, fx, n)
            for ly in range(8):
                b, col = dib[ly], cols[ly]
                t, f = PALETA[col >> 4], PALETA[col & 15]
                for k in range(8):
                    px[fx * 8 + k, fy * 8 + ly] = t if b & (0x80 >> k) else f
    return im


def main():
    fase = int(sys.argv[1])
    sal = sys.argv[2] if len(sys.argv) > 2 else os.path.join(AQUI, "..", "work", "mapa%d.png" % fase)
    im = imagen(fase)
    im.save(sal)
    print(sal, im.size, cabecera(D.ficheros()["STG%d.COM" % fase]))


if __name__ == "__main__":
    main()
