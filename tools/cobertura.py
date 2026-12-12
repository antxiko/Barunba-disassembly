#!/usr/bin/env python3
"""Lo que ejecuta el juego en nuestro emulador (tools/maquina.py), a src/<modulo>.vivo: el titulo y su demo, y
partidas con el mando movido a ciegas (arriba/abajo/izquierda/derecha y disparo) desde la fase que se pida.

La fase se fuerza al cargarla: 0x6362 (la fase: MAP, PAT, EN, SP) y 0x6363 (el guion, STG), puestas al entrar en
SF 0x1276 y 0x1B96, que es donde se leen.

Uso: cobertura.py <cuadros> [semilla] [fase]
"""
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina, guarda_vivo   # noqa: E402

# la matriz del teclado: fila 8 = espacio (bit 0), cursores izquierda 4, arriba 5, abajo 6, derecha 7
FILA, ESPACIO, IZQ, ARR, ABA, DER = 8, 0, 4, 5, 6, 7


def main():
    n = int(sys.argv[1])
    rnd = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 1)
    m = Maquina()
    m.vivo = {}
    m.arranca()
    if len(sys.argv) > 3:
        fase = int(sys.argv[3])

        def fuerza(mq):
            mq._escribir(0x6362, fase)
            mq._escribir(0x6363, fase)
            return False
        m.trampas[0x1276] = m.trampas[0x1B96] = fuerza
    pulsado = 0
    while m.cuadros < n:
        if m.cuadros % 8 == 0:
            pulsado = 0
            if m.cuadros > 1300:
                pulsado |= 1 << ESPACIO if rnd.random() < 0.7 else 0
                pulsado |= 1 << rnd.choice((IZQ, ARR, ABA, DER, ARR, ABA))
            elif m.cuadros % 400 < 8 and m.cuadros > 1200:
                pulsado = 1 << ESPACIO
        m.maq.teclado[FILA] = 0xFF & ~pulsado
        m.cuadro(1)
        if m.cuadros % 1000 == 0:
            print("cuadro", m.cuadros, "cargas", len(m.cargas), flush=True)
    guarda_vivo(m.vivo)
    for x in m.cargas:
        print("%-12s +%05X %5d B -> %04X  (desde %04X, cuadro %d)" % x)


if __name__ == "__main__":
    main()
