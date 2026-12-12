#!/usr/bin/env python3
"""Coteja tools/sonido.py con el juego entero en marcha: arranca la partida en la fase pedida en nuestro emulador
(tools/maquina.py), sin tocar el mando despues de empezar (asi no hay efectos), y desde que SF llama a 0xC009 (toca
una pieza) guarda lo que va al PSG cada cuadro; lo compara con lo que da sonido.Motor con el mismo BGM y la misma
pieza. Los efectos (PSG.COM 0xC00F, SF 0x026E) se dejan mudos en el juego: comparten canales con la musica;
se cuentan los que se piden.

Uso: coteja_musica.py <fase> [cuadros a comparar]            la primera pieza de la fase
     coteja_musica.py <fase> <cuadros> <pieza> <modo>         la pieza pedida, cuando suena; modo:
         pasa    la partida sin mas (la 4, entre fases, suena antes de cada fase)
         jefe    el scroll rapido (0x02D7 = 1) y, si se queda parado 600 cuadros, mueren los objetos (como
                 tools/graba_gif.py jefe): la pieza 1 (el jefe) o la 9 de la fase 5 (el jefe final)
         muere   la nave deja de ser inmortal en el cuadro 3000: la 3 (la toca el guion de la explosion, SF 0x5CC6)
         final   0x6540 = 1 en el cuadro 3000 (como graba_gif.py final): BGM8, la 8 (el final) y la 9 (creditos)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase, inmortal   # noqa: E402
from sonido import Motor, ORG_PIEZAS   # noqa: E402
from graba_gif import mata_todos   # noqa: E402

FILA, ESPACIO = 8, 0


def en_el_juego(fase, n, quiere=None, modo="pasa"):
    """(BGM cargado, pieza, [[(puerto, valor)] por cuadro]) desde la primera pieza que toca la partida (o, con
    quiere, desde la primera vez que suena esa pieza)."""
    m = Maquina()
    m.arranca()

    fuerza_fase(m, fase)
    inmortal(m, scroll_a_1=(modo != "jefe"))       # si no, la muerte (SF 0x49C8) calla la musica (0xC006)
    marca = []

    def toca(mq):                                   # PSG.COM 0xC009: HL = la pieza
        bgm = [c[0] for c in mq.cargas if c[0].startswith("BGM")]
        if bgm and (quiere is not None or any(c[0] == "STG%d.COM" % fase for c in mq.cargas)) and not marca:
            tabla = [mq.ram[ORG_PIEZAS + 2 * k] | mq.ram[ORG_PIEZAS + 2 * k + 1] << 8 for k in range(16)]
            k = tabla.index(mq.hl)
            if quiere is None or k == quiere and (modo != "final" or bgm[-1] == "BGM8.COM"):
                marca.append((bgm[-1], k, len(mq.sonido), mq.cuadros))
        return False
    m.trampas[0xC009] = toca
    efectos = []

    def sin_efecto(mq):                             # PSG.COM 0xC00F: un efecto; se vuelve sin tocarlo
        efectos.append(mq.cuadros)
        mq.pc = mq._pop()
        return True
    m.trampas[0xC00F] = sin_efecto
    parado = 0
    while not marca or m.cuadros < marca[0][3] + n + 2:
        pulsa = not marca and m.cuadros > 1200 and m.cuadros % 400 < 8 and not (modo == "final" and m.cuadros > 3000)
        m.maq.teclado[FILA] = 0xFF & ~(1 << ESPACIO if pulsa else 0)
        if m.cuadros == 3000 and modo == "muere":
            del m.trampas[0x49C8]
        if m.cuadros == 3000 and modo == "final":
            m._escribir(0x6540, 1)
        if modo == "jefe" and not marca and m.cuadros > 1300:
            m._escribir(0x02D7, 1)
            parado = parado + 1 if m.ram[0x64E7] == 0 else 0
            if parado >= 600:
                if any(m.ram[0x6544 + 0x28 * k] for k in range(20)):
                    mata_todos(m)
                else:
                    m._escribir(0x64E7, 1)
                parado = 0
        if marca and modo == "jefe":
            m._escribir(0x02D7, 25)
        m.cuadro(1)
        if m.cuadros > (200000 if modo == "jefe" else 20000) and not marca:
            raise RuntimeError("la fase %d no toca la pieza %s" % (fase, quiere))
    bgm, pieza, desde, c0 = marca[0]
    por_cuadro = {}
    for c, p, v in m.sonido[desde:]:
        if p in (0xA0, 0xA1):
            por_cuadro.setdefault(c, []).append((p, v))
    print("pieza en el cuadro %d; efectos pedidos (mudos): %d" % (c0, len([c for c in efectos if c >= c0])))
    return bgm, pieza, [por_cuadro.get(c, []) for c in range(c0 + 1, c0 + 1 + n)]


def main():
    fase = int(sys.argv[1])
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 600
    quiere = int(sys.argv[3]) if len(sys.argv) > 3 else None
    bgm, pieza, juego = en_el_juego(fase, n, quiere, sys.argv[4] if len(sys.argv) > 4 else "pasa")
    mot = Motor(bgm)
    motor, _ = mot.corre(pieza, tope=n, vueltas=n)
    distintos = [k for k in range(min(len(juego), len(motor))) if juego[k] != motor[k]]
    print("fase %d: %s pieza %d, %d cuadros, distintos %d%s" % (
        fase, bgm, pieza, min(len(juego), len(motor)), len(distintos),
        "" if not distintos else " (primero %d: juego %s motor %s)" % (
            distintos[0], juego[distintos[0]][:8], motor[distintos[0]][:8])))


if __name__ == "__main__":
    main()
