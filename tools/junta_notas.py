#!/usr/bin/env python3
"""Junta los comentarios de linea (C) repetidos de un .notes: mkasm se queda con uno solo, asi que los textos de la
misma direccion se unen con " | " en la primera aparicion y las demas lineas se quitan.
Uso: junta_notas.py src/<mod>.notes"""
import sys
p = sys.argv[1]
lineas = open(p, encoding="utf-8").read().splitlines()
textos, orden = {}, []
for i, ln in enumerate(lineas):
    if ln.startswith("C "):
        d, t = ln[2:].split(" ", 1)
        a = int(d, 16)
        if a in textos:
            if t not in textos[a]:
                textos[a].append(t)
            lineas[i] = None
        else:
            textos[a] = [t]
            orden.append((i, a))
for i, a in orden:
    lineas[i] = "C 0x%04X %s" % (a, " | ".join(textos[a]))
open(p, "w", encoding="utf-8").write("\n".join(l for l in lineas if l is not None) + "\n")
