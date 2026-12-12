#!/usr/bin/env python3
"""Coteja el montaje de los objetos (tools/bestiario.py escena) con la pantalla de nuestro emulador: para cada
foto que guarda tools/registro.py (work/escena/fase<N>_<i>.png, la escena i desde la musica de un jefe), cuenta
los puntos de los objetos montados que son iguales en la foto, sin las filas 22 y 23 (el marcador tapa).
Por separado los de delante y los de patrones con +0 bit 4 (por detras: SF 0x58E8 solo los pinta donde el fondo
esta vacio o es blando, asi que el mapa los puede tapar en parte). La nave y sus disparos
(sprites que no son objetos) tambien pueden tapar. La pantalla va hasta dos cuadros por detras de la RAM de los
objetos (SF los pasa a la tabla de nombres en los cuadros siguientes): se prueba la escena de ese cuadro y las
dos de antes, y vale la que mas casa.

Uso: coteja_escena.py <fase>
"""
import glob
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import bestiario as B    # noqa: E402


def cuenta(d, esc, foto, detras):
    huecos = [o[0] for o in esc[2] if bool(o[5] & 0x10) == detras]
    mont = d.escena(esc, huecos=huecos, rgba=True).load()
    n = iguales = 0
    for y in range(176):
        for x in range(256):
            p = mont[x, y]
            if p[3]:
                n += 1
                iguales += p[:3] == foto[x, y]
    return n, iguales


def main():
    from PIL import Image
    fase = int(sys.argv[1])
    d = B.Dibujo(fase)
    tot = {False: [0, 0], True: [0, 0]}
    for ruta in sorted(glob.glob(os.path.join(AQUI, "..", "work", "escena", "fase%d_*.png" % fase)),
                       key=lambda r: int(re.search(r"_(\d+)\.png$", r).group(1))):
        i = int(re.search(r"_(\d+)\.png$", ruta).group(1))
        foto = Image.open(ruta).convert("RGB").load()
        linea = os.path.basename(ruta)
        for detras in (False, True):
            mejor = max((cuenta(d, d.R["escenas"][i - atras], foto, detras) + (atras,) for atras in (0, 1, 2)),
                        key=lambda t: (t[1] / t[0] if t[0] else 0, -t[2]))
            n, iguales, atras = mejor
            tot[detras][0] += n
            tot[detras][1] += iguales
            linea += "  %s %5d/%5d (%5.1f %%, %d atras)" % ("detras" if detras else "delante", iguales, n,
                                                             100.0 * iguales / max(1, n), atras)
        print(linea)
    for detras in (False, True):
        n, iguales = tot[detras]
        print("fase %d %s: %d puntos, %d iguales (%.2f %%)" % (fase, "detras" if detras else "delante", n, iguales,
                                                               100.0 * iguales / max(1, n)))


if __name__ == "__main__":
    main()
