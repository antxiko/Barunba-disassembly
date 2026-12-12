#!/usr/bin/env python3
"""Elegir fase con la palanca, medido. Tras continuar (SF 0x1417) y tras el final (0x04AC) se va a reinicia (0x014D):
si la entrada 0xC03C no es 0, la fase es ese numero (1..5; mas de 5 = 1), sin mirar a que fase se llego.
0xC03C = direccion 1..8 (cursores, SF 0x2E48: 1 arriba, 3 derecha, 5 abajo) + 0x80 (Z) + 0x40 (mayusculas).

Uso: sonda_elige_fase.py <bit de la fila 8>     (6 abajo, 7 derecha, 5 arriba; -1 nada)
Fase 1, la nave muere en el cuadro 2000; en la pantalla de continuar se pulsa F1 (fila 6 bit 5, que siempre vale)
cada 300 cuadros desde el 2600, con el cursor pulsado todo el rato desde el 2590. Se miran los STG que se cargan y 0x6362.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase   # noqa: E402


def main():
    bit = int(sys.argv[1])
    m = Maquina()
    m.arranca()
    fuerza_fase(m, 1)
    vista = 0
    while m.cuadros < 7000:
        if m.cuadros == 2000:
            m._escribir(0x6541, 1)
            for d in (0x1276, 0x1B96, 0x1AAD):          # ya no se fuerza: que mande la pantalla de continuar
                m.trampas.pop(d, None)
        fila8 = 0xFE if (m.cuadros % 400 < 8 and 1200 < m.cuadros < 1300) else 0xFF
        if bit >= 0 and 2590 <= m.cuadros < 7000:
            fila8 &= ~(1 << bit) & 0xFF
        m.maq.teclado[8] = fila8
        m.maq.teclado[6] = 0xDF if 2600 <= m.cuadros < 7000 and m.cuadros % 300 < 10 else 0xFF
        m.cuadro(1)
        if m.cuadros % 300 == 11 and m.cuadros > 2500:
            print("cuadro %d pc %04X C03C %02X STG 0x6363 = %d fase 0x6362 = %d" % (
                m.cuadros, m.pc, m.ram[0xC03C], m.ram[0x6363], m.ram[0x6362]), flush=True)
        while vista < len(m.cargas):
            c = m.cargas[vista]
            if c[0].startswith("STG"):
                print("cuadro %d %s (fase 0x6362 = %d)" % (c[5], c[0], m.ram[0x6362]), flush=True)
            vista += 1


if __name__ == "__main__":
    main()
