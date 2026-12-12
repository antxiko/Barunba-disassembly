#!/usr/bin/env python3
"""El final medido: juega la fase 5 (inmortal), pone 0x6540 = 1 en el cuadro 3000 y, cada vez que SF 0x5873 pinta un
cuadro de patrones de STG8, mira que juego EN8 (A-E) tienen los patrones que usa en la VRAM (dibujo y color, tercio 0
y tercio 2). Escribe work/final_medido.txt: cuadro, tercio, bancos que cuadran, cuadro del emulador.
Uso: coteja_final.py [cuadros]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D   # noqa: E402
import figuras as F   # noqa: E402
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase, inmortal   # noqa: E402


def main():
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 9000
    fs = D.ficheros()
    stg = fs["STG8.COM"]
    bancos = {k: (fs["EN8%sP.COM" % k], fs["EN8%sC.COM" % k]) for k in "ABCDE"}
    m = Maquina()
    m.arranca()
    fuerza_fase(m, 5)
    inmortal(m)
    vistos = []

    def pinta(mq):
        stgs = [c[0] for c in mq.cargas if c[0].startswith("STG")]
        if not stgs or stgs[-1] != "STG8.COM" or not 0x7000 <= mq.hl < 0x9000:
            return False
        c = F.lee(stg, mq.hl)
        if c[0] != "patrones":
            return False
        v = mq.vdp.vram
        usados = sorted({x for x in c[5] if x})
        for t in (0, 0x1000):
            ok = [k for k, (p, col) in bancos.items()
                  if all(bytes(v[t + x * 8:t + x * 8 + 8]) == p[x * 8:x * 8 + 8] and
                         bytes(v[0x2000 + t + x * 8:0x2000 + t + x * 8 + 8]) == col[x * 8:x * 8 + 8] for x in usados)]
            vistos.append(("%04X" % mq.hl, t // 0x800 + 1, "".join(ok), mq.cuadros))
        return False
    m.trampas[0x5873] = pinta
    while m.cuadros < n:
        if m.cuadros == 3000:
            m._escribir(0x6540, 1)
        m.maq.teclado[8] = 0xFE if (m.cuadros < 3000 and m.cuadros % 400 < 8 and m.cuadros > 1200) else 0xFF
        m.cuadro(1)
    ruta = os.path.join(AQUI, "..", "work", "final_medido.txt")
    with open(ruta, "w") as f:
        previo = None
        for x in vistos:
            if x[:3] != previo:
                f.write("%s tercio %d bancos %s cuadro %d\n" % x)
                print("%s tercio %d bancos %s cuadro %d" % x)
            previo = x[:3]


if __name__ == "__main__":
    main()
