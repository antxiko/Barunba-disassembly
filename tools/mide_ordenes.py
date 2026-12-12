#!/usr/bin/env python3
"""Mide cuanto ocupa cada orden del lenguaje de guiones ejecutando el juego: en SF 0x3966 el interprete lee la orden
(ld a,(hl)) y guarda su direccion en ix+1/ix+2; la distancia entre dos lecturas seguidas del mismo objeto, cuando la
orden no salta, es su tamano. Escribe work/ordenes_medidas.txt: codigo, tamanos vistos y cuantas veces.

Uso: mide_ordenes.py <cuadros> [fase]
"""
import collections
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402

LEE = 0x3966


def main():
    n = int(sys.argv[1])
    fase = int(sys.argv[2]) if len(sys.argv) > 2 else None
    m = Maquina()
    m.arranca()
    if fase:
        def fuerza(mq):
            mq._escribir(0x6362, fase)
            mq._escribir(0x6363, fase)
            return False
        m.trampas[0x1276] = m.trampas[0x1B96] = fuerza
    ultimo = {}
    tallas = collections.defaultdict(collections.Counter)

    def lee(mq):
        hl, ix = mq.hl, mq.ix
        if ix in ultimo:
            a0, op0 = ultimo[ix]
            d = hl - a0
            if 0 < d < 12:
                tallas[op0][d] += 1
        ultimo[ix] = (hl, mq.mem[hl])
        return False
    m.trampas[LEE] = lee
    while m.cuadros < n:
        m.maq.teclado[8] = 0xFE if 1300 <= m.cuadros < 1306 else 0xFF
        m.cuadro(1)
    with open(os.path.join(AQUI, "..", "work", "ordenes_medidas%s.txt" % (fase or ""), ), "w") as f:
        for op in sorted(tallas):
            f.write("0x%02X  %s\n" % (op, dict(tallas[op].most_common())))


if __name__ == "__main__":
    main()
