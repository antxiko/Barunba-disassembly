#!/usr/bin/env python3
"""Rehace el disco entero desde lo reensamblado (work/<modulo>.out.bin): el arranque en el sector 0, el cargador
en el suyo (0x59E), el sistema
(FAT y directorio) detras, cada fichero en sus sectores (por la FAT) y los restos (colas de cluster y sectores
libres, tools/modulos.py huecos) en sus huecos. Escribe work/rehecho.dsk y compara su sha1 con el original.
"""
import hashlib
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D      # noqa: E402
import fat             # noqa: E402
import modulos as M    # noqa: E402


def sale(m):
    return open(os.path.join(D.RAIZ, "work", m + ".out.bin"), "rb").read()


orig = D.disco()
g, l = fat.ficheros(orig)
d = bytearray(len(orig))
d[0:D.SECTOR] = sale("arranque")
d[D.CARGADOR * D.SECTOR:(D.CARGADOR + 1) * D.SECTOR] = sale("cargador")
sis = sale("sistema")
d[D.SECTOR:D.SECTOR + len(sis)] = sis
g, l = fat.ficheros(bytes(d))           # la FAT y el directorio ya son los reensamblados
for f in l:
    b = sale(M.nombre_mod(f["nombre"]))
    assert len(b) == f["talla"], (f["nombre"], len(b), f["talla"])
    pos = 0
    for s in f["sectores"]:
        for k in range(g["spc"]):
            trozo = b[pos:pos + D.SECTOR]
            d[(s + k) * D.SECTOR:(s + k) * D.SECTOR + len(trozo)] = trozo
            pos += len(trozo)
r = b"".join(sale(m) for m in sorted((m for m in M.datos_mods() if m.startswith("restos")), key=lambda m: int(m[6:])))
pos = 0
for a, n in M.huecos(bytes(d)):
    d[a:a + n] = r[pos:pos + n]
    pos += n
assert pos == len(r), (pos, len(r))
open(os.path.join(D.RAIZ, "work", "rehecho.dsk"), "wb").write(d)
h = hashlib.sha1(d).hexdigest()
print("rehecho.dsk  sha1 %s  %s" % (h, "IGUAL AL DISCO" if h == D.SHA1 else "DISTINTO (original %s)" % D.SHA1))
sys.exit(0 if h == D.SHA1 else 1)
