#!/usr/bin/env python3
"""Las rutinas de un listado por debajo de un tanto por ciento de comentarios, con sus instrucciones
("direccion instruccion ; comentario"), para completar las notas.
Uso: huecos.py <modulo> [tanto=40] [desde_hex] [hasta_hex]"""
import re
import sys

m = sys.argv[1]
tanto = int(sys.argv[2]) if len(sys.argv) > 2 else 40
desde = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0
hasta = int(sys.argv[4], 16) if len(sys.argv) > 4 else 0x10000
bloques, cur = [], None
for ln in open("src/barunba_%s.asm" % m, encoding="utf-8"):
    mm = re.match(r"^([A-Za-z_]\w*):", ln)
    if mm:
        cur = [mm.group(1), []]
        bloques.append(cur)
        continue
    mm = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})(?:\s*;\s*(.*))?$", ln.rstrip("\n"))
    if mm and cur is not None:
        cur[1].append((int(mm.group(2), 16), re.sub(r"\s+", " ", mm.group(1).strip()), mm.group(3)))
for nom, ins in bloques:
    if not ins or not desde <= ins[0][0] < hasta:
        continue
    c = sum(1 for i in ins if i[2] and not i[2].startswith(("BIOS ", "-> ")))
    if c * 100 >= tanto * len(ins):
        continue
    print("== %s" % nom + " | " + "; ".join("%04X %s%s" % (a, t, (" {" + k + "}") if k else "") for a, t, k in ins))
