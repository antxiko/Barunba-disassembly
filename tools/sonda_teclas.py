#!/usr/bin/env python3
"""Las teclas de prueba que se quedaron en el juego, medidas: fase 1 (inmortal); desde el cuadro 2000 se mantiene la
tecla 2 (fila 0 bit 2) 100 cuadros, luego la 1 (bit 1) 100 y luego la 3 (bit 3) 10; se lee la espera del scroll
0x02D7 (25 de normal; SF 0x0750). Luego la tecla 0 (pausa, SF 0x0703): se mira si el reloj de la partida se para."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase, inmortal   # noqa: E402


def main():
    m = Maquina()
    m.arranca()
    fuerza_fase(m, 1)
    inmortal(m)
    plan = [(2000, 2100, 2), (2100, 2200, 1), (2200, 2210, 3)]
    while m.cuadros < 2300:
        fila0 = 0xFF
        for a, b, bit in plan:
            if a <= m.cuadros < b:
                fila0 &= ~(1 << bit) & 0xFF
        m.maq.teclado[0] = fila0
        m.maq.teclado[8] = 0xFE if (m.cuadros % 400 < 8 and 1200 < m.cuadros < 1300) else 0xFF
        m.cuadro(1)
        if m.cuadros in (1999, 2099, 2199, 2209, 2299):
            print("cuadro", m.cuadros, "espera del scroll 0x02D7 =", m.ram[0x02D7], flush=True)


if __name__ == "__main__":
    main()
