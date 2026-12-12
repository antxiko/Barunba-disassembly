#!/usr/bin/env python3
"""Coteja tools/sonido.py con el juego entero en marcha: arranca la partida en la fase pedida en nuestro emulador
(tools/maquina.py), sin tocar el mando despues de empezar (asi no hay efectos), y desde que SF llama a 0xC009 (toca
una pieza) guarda lo que va al PSG cada cuadro; lo compara con lo que da sonido.Motor con el mismo BGM y la misma
pieza. Los efectos (PSG.COM 0xC00F, SF 0x026E) se dejan mudos en el juego: comparten canales con la musica;
se cuentan los que se piden.

Uso: coteja_musica.py <fase> [cuadros a comparar]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase, inmortal   # noqa: E402
from sonido import Motor, ORG_PIEZAS   # noqa: E402

FILA, ESPACIO = 8, 0


def en_el_juego(fase, n):
    """(BGM cargado, pieza, [[(puerto, valor)] por cuadro]) desde la primera pieza que toca la partida."""
    m = Maquina()
    m.arranca()

    fuerza_fase(m, fase)
    inmortal(m)                                     # si no, la muerte (SF 0x49C8) calla la musica (0xC006)
    marca = []

    def toca(mq):                                   # PSG.COM 0xC009: HL = la pieza
        bgm = [c[0] for c in mq.cargas if c[0].startswith("BGM")]
        if bgm and any(c[0] == "STG%d.COM" % fase for c in mq.cargas) and not marca:
            tabla = [mq.ram[ORG_PIEZAS + 2 * k] | mq.ram[ORG_PIEZAS + 2 * k + 1] << 8 for k in range(16)]
            marca.append((bgm[-1], tabla.index(mq.hl), len(mq.sonido), mq.cuadros))
        return False
    m.trampas[0xC009] = toca
    efectos = []

    def sin_efecto(mq):                             # PSG.COM 0xC00F: un efecto; se vuelve sin tocarlo
        efectos.append(mq.cuadros)
        mq.pc = mq._pop()
        return True
    m.trampas[0xC00F] = sin_efecto
    while not marca or m.cuadros < marca[0][3] + n + 2:
        pulsa = not marca and m.cuadros > 1200 and m.cuadros % 400 < 8
        m.maq.teclado[FILA] = 0xFF & ~(1 << ESPACIO if pulsa else 0)
        m.cuadro(1)
        if m.cuadros > 6000:
            raise RuntimeError("la fase %d no toca nada" % fase)
    bgm, pieza, desde, c0 = marca[0]
    por_cuadro = {}
    for c, p, v in m.sonido[desde:]:
        if p in (0xA0, 0xA1):
            por_cuadro.setdefault(c, []).append((p, v))
    print("efectos pedidos (mudos):", len([c for c in efectos if c >= c0]))
    return bgm, pieza, [por_cuadro.get(c, []) for c in range(c0 + 1, c0 + 1 + n)]


def main():
    fase = int(sys.argv[1])
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 600
    bgm, pieza, juego = en_el_juego(fase, n)
    mot = Motor(bgm)
    motor, _ = mot.corre(pieza, tope=n, vueltas=n)
    distintos = [k for k in range(min(len(juego), len(motor))) if juego[k] != motor[k]]
    print("fase %d: %s pieza %d, %d cuadros, distintos %d%s" % (
        fase, bgm, pieza, min(len(juego), len(motor)), len(distintos),
        "" if not distintos else " (primero %d: juego %s motor %s)" % (
            distintos[0], juego[distintos[0]][:8], motor[distintos[0]][:8])))


if __name__ == "__main__":
    main()
