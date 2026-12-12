#!/usr/bin/env python3
"""Elegir fase con la palanca, medido. Tras continuar (SF 0x1417) y tras el final (0x04AC) se va a reinicia (0x014D):
si la entrada 0xC03C no es 0, la fase es ese numero (1..5; mas de 5 = 1), sin mirar a que fase se llego.
0xC03C = direccion 1..8 (cursores, SF 0x2E48: 1 arriba, 3 derecha, 5 abajo) + 0x80 (Z) + 0x40 (mayusculas).

Uso: sonda_elige_fase.py <bit de la fila 8> [boton]   (6 abajo, 7 derecha, 5 arriba; -1 nada)
El cursor se pulsa del cuadro 1900 (antes de morir) al 3900. Con "boton", en vez de F1 se pulsa espacio en el 3300:
F1-F5 van a 0x1459 (continua), solo el boton va a reinicia.
Fase 3, la nave muere en el cuadro 2000; en la pantalla de continuar se pulsa F1 (fila 6 bit 5, que siempre vale)
en el cuadro 3300 con el cursor pulsado del 3290 al 3900. Sin truco se carga STG1; con el, la fase del cursor
(abajo = 5). En la fase 1 no se ve: con la misma fase no se recarga nada (SF 0x1757). Se miran los STG que se cargan y 0x6362.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase   # noqa: E402


BOTON = len(sys.argv) > 2 and sys.argv[2] == "boton"


def main():
    bit = int(sys.argv[1])
    m = Maquina()
    m.arranca()
    fuerza_fase(m, 3)
    vista = 0
    while m.cuadros < 6000:
        if m.cuadros == 2000:
            m._escribir(0x6541, 1)
            for d in (0x1276, 0x1B96, 0x1AAD):          # ya no se fuerza: que mande la pantalla de continuar
                m.trampas.pop(d, None)
        fila8 = 0xFE if (m.cuadros % 400 < 8 and 1200 < m.cuadros < 1300) else 0xFF
        if bit >= 0 and 1900 <= m.cuadros < 3900:
            fila8 &= ~(1 << bit) & 0xFF
        if BOTON and 3300 <= m.cuadros < 3310:
            fila8 &= 0xFE                                # espacio: partida nueva (SF 0x140A -> reinicia)
        m.maq.teclado[8] = fila8
        m.maq.teclado[6] = 0xDF if not BOTON and 3300 <= m.cuadros < 3310 else 0xFF
        m.cuadro(1)
        if m.cuadros in (1999, 3299, 3311, 3600, 5999):
            print("cuadro %d pc %04X C03C %02X STG 0x6363 = %d fase 0x6362 = %d" % (
                m.cuadros, m.pc, m.ram[0xC03C], m.ram[0x6363], m.ram[0x6362]), flush=True)
        while vista < len(m.cargas):
            c = m.cargas[vista]
            if c[0].startswith("STG"):
                print("cuadro %d %s (fase 0x6362 = %d)" % (c[5], c[0], m.ram[0x6362]), flush=True)
            vista += 1


if __name__ == "__main__":
    main()
