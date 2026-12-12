#!/usr/bin/env python3
"""Anade a src/<mod>.notes las notas de un fichero, SUSTITUYENDO las L y C que ya hubiera en la misma direccion
(las B y D se anaden sin tocar las viejas). Escribe con Python: `cat >>` en esta maquina escribe por el principio.
Uso: pon_notas.py <mod> fichero.txt [--anade]   (--anade: no sustituye, junta como hasta ahora)"""
import re
import sys

mod, fich = sys.argv[1], sys.argv[2]
sustituye = "--anade" not in sys.argv
ruta = "src/%s.notes" % mod
nuevas = [l.rstrip("\n") for l in open(fich, encoding="utf-8") if l.strip()]
for l in nuevas:
    if not re.match(r"^[LCBD] 0x[0-9A-Fa-f]{4}( |$)", l):
        sys.exit("linea mal formada: %r" % l)
clave = lambda l: (l[0], int(l.split()[1], 16))
quitar = {clave(l) for l in nuevas if l[0] in "LC"} if sustituye else set()
viejas = open(ruta, encoding="utf-8").read().splitlines()
fuera = [l for l in viejas if l[:1] in "LC" and re.match(r"^[LC] 0x", l) and clave(l) in quitar]
quedan = [l for l in viejas if not (l[:1] in "LC" and re.match(r"^[LC] 0x", l) and clave(l) in quitar)]
open(ruta, "w", encoding="utf-8", newline="\n").write("\n".join(quedan + nuevas) + "\n")
print("%s: %d notas nuevas, %d sustituidas" % (ruta, len(nuevas), len(fuera)))
