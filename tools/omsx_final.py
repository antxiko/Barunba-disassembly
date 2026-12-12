#!/usr/bin/env python3
"""Pinta con nuestro codigo los volcados de tools/omsx_final.tcl (openMSX) y hace una hoja por maquina.

  omsx_final.py TAG [TAG2]   work/omsx/final_TAG/*.bin -> work/omsx/final_TAG.png (una de cada 8, en orden)
                             y, con TAG2, cuantas imagenes salen iguales entre las dos (mismo orden de volcado)
Cada .bin: 24 registros del VDP, 32 bytes de paleta de openMSX (por color: 0RRR0BBB, 00000GGG), MODE (0xFAFC) y la VRAM.
"""
import glob
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import pantalla_g3 as G3          # noqa: E402
from foto import modo as modo_vdp  # noqa: E402
from msx2run import V9938          # noqa: E402


def lee(ruta):
    d = open(ruta, "rb").read()
    r = list(d[:24]) + [0] * 24
    pal = [((d[24 + 2 * c] >> 4) & 7, d[25 + 2 * c] & 7, d[24 + 2 * c] & 7) for c in range(16)]
    return r, pal, d[56], d[57:]


def imagen(r, pal, vram):
    from PIL import Image
    if not r[1] & 0x40:
        return Image.new("RGB", (256, 192))
    if modo_vdp(r) == 8:
        return G3.imagen(vram + bytes(0x20000 - len(vram)), r, pal)
    v = V9938()
    v.vram[:len(vram)] = vram
    v.r[:24] = r[:24]
    v.pal = pal
    im = v.pagina((r[2] >> 5) & 3, 212 if r[9] & 0x80 else 192)
    if not r[8] & 2:
        v.sprites(im)
    return im


def imagenes(tag):
    out = []
    for ruta in sorted(glob.glob(os.path.join("work", "omsx", "final_" + tag, "*.bin"))):
        r, pal, mode, vram = lee(ruta)
        out.append((os.path.basename(ruta)[:-4], mode, len(vram), imagen(r, pal, vram)))
    return out


def hoja(ims, ruta, cada=8):
    from PIL import Image
    sel = ims[::cada]
    h = Image.new("RGB", (4 * 256, (len(sel) + 3) // 4 * 192))
    for k, (_n, _m, _l, im) in enumerate(sel):
        h.paste(im.crop((0, 0, 256, 192)), (k % 4 * 256, k // 4 * 192))
    h.save(ruta)


if __name__ == "__main__":
    a = imagenes(sys.argv[1])
    print(sys.argv[1], "volcados", len(a), "MODE %02X" % a[0][1] if a else "", "VRAM", a[0][2] if a else 0)
    hoja(a, os.path.join("work", "omsx", "final_%s.png" % sys.argv[1]))
    if len(sys.argv) > 2:
        b = imagenes(sys.argv[2])
        n = min(len(a), len(b))
        iguales = sum(a[k][3].tobytes() == b[k][3].tobytes() for k in range(n))
        print("iguales %d de %d" % (iguales, n))
