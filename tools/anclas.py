#!/usr/bin/env python3
"""Los comentarios de linea (C) de un .notes que no caen en un inicio de instruccion del listado (se pierden).
Uso: anclas.py <mod>"""
import re, sys
m = sys.argv[1]
notas = [int(l.split()[1], 16) for l in open("src/%s.notes" % m, encoding="utf-8") if l.startswith("C ")]
ins = set()
for ln in open("src/barunba_%s.asm" % m, encoding="utf-8"):
    mm = re.match(r"^\t.*;([0-9a-f]{4,5})\b", ln)
    if mm:
        ins.add(int(mm.group(1), 16))
malas = [hex(a) for a in notas if a not in ins]
print("%s: %d notas C, %d sin instruccion %s" % (m, len(notas), len(malas), malas[:40]))
