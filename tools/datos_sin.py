#!/usr/bin/env python3
"""Los bloques "DATOS sin identificar" de un modulo, con sus bytes y las instrucciones que nombran una direccion de
dentro (para escribir su linea D). Mira tambien la etiqueta de rutina anterior al bloque.

Uso: datos_sin.py <mod> [max_bytes_que_ensena]
"""
import re
import sys

mod = sys.argv[1]
maxb = int(sys.argv[2]) if len(sys.argv) > 2 else 48
L = open("src/barunba_%s.asm" % mod, encoding="utf-8").read().splitlines()
bloques = []
for i, l in enumerate(L):
    m = re.match(r"; DATOS sin identificar\s+0x([0-9a-f]+)\.\.0x([0-9a-f]+)", l)
    if m:
        bloques.append((int(m.group(1), 16), int(m.group(2), 16), i))
ins = []
etq = None
for l in L:
    m = re.match(r"^([A-Za-z_][A-Za-z0-9_]*):\s*(;.*)?$", l)
    if m:
        etq = m.group(1)
    m = re.match(r"\s+([a-z].*?)\s*;([0-9a-f]{4})(.*)$", l)
    if m:
        ins.append((int(m.group(2), 16), m.group(1).strip(), m.group(3).strip(" ;"), etq))
sys.stdout.reconfigure(encoding="utf-8")
for a, b, i in bloques:
    datos = []
    for l in L[i + 1:]:
        m = re.match(r"\s+defb (.*?)\s*;", l)
        if m:
            datos += [int(x[:-1], 16) for x in m.group(1).split(",")]
        elif l.startswith(";") and datos:
            break
    antes = [x for x in ins if x[0] < a]
    print("=== 0x%04X..0x%04X (%d)  tras %s @%s" % (a, b, b - a, antes[-1][3] if antes else "-",
                                                     "%04X" % antes[-1][0] if antes else "-"))
    print("    " + " ".join("%02X" % x for x in datos[:maxb]) + (" ..." if len(datos) > maxb else ""))
    for (ad, t, c, e) in ins:
        for n in re.findall(r"\b0([0-9a-f]{4})h\b", t):
            v = int(n, 16)
            if a <= v < b:
                print("    %04X %-22s ; %s   [%s]" % (ad, t, c, e))
