#!/usr/bin/env python3
"""Coteja tools/mapas.py con el juego en marcha: juega una fase en nuestro emulador (inmortal, mando a ciegas) y,
cada tantos cuadros, busca cada fila de la tabla de nombres que se ve (VRAM 0x1800, 32 x 24) en el mapa decodificado.
Una pantalla cuadra si sus filas de mapa caen todas en el mismo desplazamiento (fila, columna) del mapa.

Uso: coteja_mapas.py <fase> [cuadros] [cada]
"""
import os
import random
import sys
from collections import Counter

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import mapas as MP   # noqa: E402
from maquina import Maquina   # noqa: E402
from cobertura import inmortal   # noqa: E402

FILA, ESPACIO, IZQ, ARR, ABA, DER = 8, 0, 4, 5, 6, 7


def situa(filas_mapa, pantalla):
    """Votos (dy, dx) de las filas de pantalla halladas en el mapa; devuelve (mejor, filas que lo votan)."""
    votos = Counter()
    for r in range(24):
        fila = bytes(pantalla[r * 32:r * 32 + 32])
        for y, fm in enumerate(filas_mapa):
            x = fm.find(fila)
            while x >= 0:
                votos[(y - r, x)] += 1
                x = fm.find(fila, x + 1)
    if not votos:
        return (None, list(range(24))), 0
    mejor, nv = votos.most_common(1)[0]
    dy, dx = mejor
    fuera = [r for r in range(24) if not (0 <= dy + r < len(filas_mapa)) or
             filas_mapa[dy + r][dx:dx + 32] != bytes(pantalla[r * 32:r * 32 + 32])]
    return (mejor, fuera), nv


def main():
    fase = int(sys.argv[1])
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 6000
    cada = int(sys.argv[3]) if len(sys.argv) > 3 else 250
    filas_mapa = [bytes(f) for f in MP.patrones(fase)]
    rnd = random.Random(fase)
    m = Maquina()
    m.arranca()

    def fuerza(mq):
        mq._escribir(0x6362, fase)
        mq._escribir(0x6363, fase)
        return False
    m.trampas[0x1276] = m.trampas[0x1B96] = fuerza
    inmortal(m)
    pulsado, pantallas, cuadran, minimo = 0, 0, 0, 24
    while m.cuadros < n:
        if m.cuadros % 8 == 0:
            pulsado = 0
            if m.cuadros > 1300:
                pulsado |= 1 << ESPACIO if rnd.random() < 0.7 else 0
                pulsado |= 1 << rnd.choice((IZQ, ARR, ABA, DER, ARR, ABA))
            elif m.cuadros % 400 < 8 and m.cuadros > 1200:
                pulsado = 1 << ESPACIO
        m.maq.teclado[FILA] = 0xFF & ~pulsado
        if m.cuadros > 1300:
            m._escribir(0x64DC, 5)
        m.cuadro(1)
        if m.cuadros > 1500 and m.cuadros % cada == 0:
            if not any(c[0] == "MAP%d.COM" % fase for c in m.cargas):
                continue
            pant = m.vdp.vram[0x1800:0x1B00]
            sitio, votos = situa(filas_mapa, pant)
            pantallas += 1
            if votos:
                cuadran += 1
                minimo = min(minimo, votos)
            print("cuadro %5d  sitio %-10s filas que cuadran %2d/24, no: %s" % (m.cuadros, sitio[0], votos, sitio[1]), flush=True)
    print("fase %d: %d pantallas, %d situadas en el mapa, minimo de filas %d" % (fase, pantallas, cuadran, minimo))


if __name__ == "__main__":
    main()
