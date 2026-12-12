#!/usr/bin/env python3
"""Lo que quedo en lo libre del disco (colas de cluster y sectores sin fichero, tools/modulos.py huecos): las
entradas de directorio de otro disco (el de trabajo de los programadores) y los trozos de fuente en ASCII.

Una entrada de directorio: 8 + 3 caracteres de nombre validos, el primero no blanco, y una talla razonable.
Un trozo de fuente: 40 o mas caracteres imprimibles seguidos, con saltos de linea y al menos un 40 % de letras.

Uso: restos.py            lista los ficheros vistos y los trozos de fuente con su sector
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D    # noqa: E402
import modulos as M  # noqa: E402

NOMBRE = re.compile(rb"[A-Z0-9_$\- ]{8}[A-Z0-9 ]{3}")
TEXTO = re.compile(rb"[\t\r\n\x20-\x7e]{40,}")


def entradas(d=None):
    """{(nombre, talla): [sectores]} de las entradas de directorio que hay en los restos."""
    d = d or D.disco()
    out = {}
    for a, n in M.huecos(d):
        b = d[a:a + n]
        for i in range(0, len(b) - 31):
            e = b[i:i + 32]
            if e[0] == 0x20 or not NOMBRE.fullmatch(e[:11]) or not e[11] < 0x40:
                continue
            talla = int.from_bytes(e[28:32], "little")
            if talla >= 0x100000 or (i % 32 and not e[:1].isalpha()):
                continue
            nombre = e[:8].decode().strip() + "." + e[8:11].decode().strip()
            out.setdefault((nombre, talla), []).append((a + i) // D.SECTOR)
    return out


def fuente(d=None):
    """[(sector, texto)] de los trozos de fuente en ASCII, sin repetir."""
    d = d or D.disco()
    vistos, out = set(), []
    for a, n in M.huecos(d):
        b = d[a:a + n]
        for m in TEXTO.finditer(b):
            s = m.group()
            if not any(c in b"\r\n\t" for c in s) or sum(chr(c).isalpha() for c in s) < len(s) * 0.4:
                continue
            t = s.decode()
            if t[:60] not in vistos:
                vistos.add(t[:60])
                out.append(((a + m.start()) // D.SECTOR, t))
    return out


def main():
    d = D.disco()
    es = entradas(d)
    print("%d ficheros de otro disco en los restos:" % len(es))
    for (nombre, talla), secs in sorted(es.items()):
        print("  %-13s %7d B   sector 0x%X" % (nombre, talla, secs[0]))
    for sec, t in fuente(d):
        print("== fuente, sector 0x%X" % sec)
        print(t)


if __name__ == "__main__":
    main()
