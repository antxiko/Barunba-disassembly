#!/usr/bin/env python3
"""La pantalla de continuar medida (SF 0x13B9): fase 3, la nave muere en el cuadro 2000 (0x6541 = 1) y en la pantalla
de continuar se pulsa F4 (fila 7 bit 0: no deberia valer, se murio en la 3) y luego F2 (fila 6 bit 6: vuelve a la 2).
Se miran los STG que se cargan."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase   # noqa: E402


def main():
    m = Maquina()
    m.arranca()
    fuerza_fase(m, 3)
    vista = 0
    while m.cuadros < 4200:
        if m.cuadros == 2000:
            m._escribir(0x6541, 1)
            for d in (0x1276, 0x1B96, 0x1AAD):          # ya no se fuerza: que mande la pantalla de continuar
                m.trampas.pop(d, None)
        m.maq.teclado[8] = 0xFE if (m.cuadros % 400 < 8 and 1200 < m.cuadros < 1300) else 0xFF
        m.maq.teclado[7] = 0xFE if 3000 <= m.cuadros < 3010 else 0xFF
        m.maq.teclado[6] = 0xBF if 3300 <= m.cuadros < 3310 else 0xFF
        m.cuadro(1)
        if m.cuadros in (2400, 2700, 2999, 3011, 3299, 3311, 3600):
            print("cuadro %d pc %04X STG 0x6363 = %d fase 0x6362 = %d" % (m.cuadros, m.pc, m.ram[0x6363], m.ram[0x6362]),
                  flush=True)
        while vista < len(m.cargas):
            c = m.cargas[vista]
            if c[0].startswith("STG"):
                print("cuadro %d %s (fase 0x6362 = %d)" % (c[5], c[0], m.ram[0x6362]), flush=True)
            vista += 1


if __name__ == "__main__":
    main()
