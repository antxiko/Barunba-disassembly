#!/usr/bin/env python3
"""Lo que ejecuta el juego en nuestro emulador (tools/maquina.py), a src/<modulo>.vivo: el titulo y su demo, y
partidas con el mando movido a ciegas (arriba/abajo/izquierda/derecha y disparo) desde la fase que se pida.

La fase se fuerza al cargarla (fuerza_fase): 0x6362 (la fase: MAP, PAT, EN, SP, BGM) y 0x6363 (el guion, STG),
puestas al entrar en SF 0x1276, 0x1B96 y 0x1AAD (la carga del BGM, que va antes), que es donde se leen.

Con INMORTAL=1 en el entorno, la velocidad (0x64DC: 1 rapida .. 5 lenta, SF 0x304A) se mantiene a 5 y la muerte
(SF 0x49C8) vuelve sin hacer nada: si no, la del aplastamiento contra el terreno (SF 0x5020) deja el scroll parado
(0x64E7 = 0) y la partida no sigue.

FINAL=<cuadro>: en ese cuadro pone 0x6540 = 1 (la fase 5 acabada: SF 0x0478 lleva al final, STG8).
MUERE=<cuadro>: pone 0x6541 = 1 (la nave murio: 8 s y la pantalla de continuar, SF 0x13B9); sin INMORTAL.
SIN_MANDO=1: no toca nada (el titulo y su demo).

Tambien guarda work/guion_vivo_<g>.txt: las ordenes de guion ejecutadas (SF 0x3966) con STGg cargado.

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


def fuerza_fase(m, fase):
    """La partida empieza en la fase pedida: 0x6362 y 0x6363 puestas donde SF las lee al cargarla."""
    def fuerza(mq):
        mq._escribir(0x6362, fase)
        mq._escribir(0x6363, fase)
        return False
    for d in (0x1276, 0x1B96, 0x1AAD):
        m.trampas[d] = fuerza


def inmortal(m, scroll_a_1=True):
    """La muerte (SF 0x49C8) se salta: vuelve a quien la llama y el scroll (0x64E7) sigue a 1 (la muerte por
    aplastamiento, SF 0x505E, lo pone a 0). Con scroll_a_1=False (los GIF de jefes) no se toca 0x64E7 al morir, que
    el jefe lo tiene parado; en vez de eso, el aplastamiento se salta lo de parar el scroll (hace solo 0xFB18 = 0)."""
    def no_muere(mq):
        if scroll_a_1:
            mq._escribir(0x64E7, 1)
        mq.pc = mq._pop()
        return True

    def no_para(mq):
        mq.a = 0
        mq._escribir(0xFB18, 0)
        mq.pc = 0x5065
        return True
    m.trampas[0x49C8] = no_muere
    if not scroll_a_1:
        m.trampas[0x505E] = no_para


def main():
    n = int(sys.argv[1])
    rnd = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 1)
    m = Maquina()
    m.vivo = {}
    m.arranca()
    if len(sys.argv) > 3:
        fase = int(sys.argv[3])

        fuerza_fase(m, fase)
    vistas = {}

    def lee(mq):                                    # SF 0x3966: el interprete lee una orden de guion en HL
        stg = [c[0] for c in mq.cargas if c[0].startswith("STG")]
        if stg and 0x7000 <= mq.hl < 0x9000:
            vistas.setdefault(stg[-1][3], set()).add(mq.hl)
        return False
    m.trampas[0x3966] = lee
    juego = [(0, 0)]
    pintados = set()

    def cg(mq):                                     # SF 0x1D03: carga el juego EN A (tabla 0x1E87)
        juego[0] = (mq.a, mq.ram[0xFB10])            # y hasta donde llega: 0xFB10 (0 = hasta 0xFF)
        return False

    def pinta(mq):                                  # SF 0x5873: cuadro de patrones en HL
        stg = [c[0] for c in mq.cargas if c[0].startswith("STG")]
        if stg and 0x7000 <= mq.hl < 0x9000:
            pintados.add((stg[-1][3], mq.hl) + juego[0])
        return False
    m.trampas[0x1D03] = cg
    m.trampas[0x5873] = pinta
    if os.environ.get("INMORTAL"):
        inmortal(m)
    pulsado = 0
    final = int(os.environ.get("FINAL", 0))
    muere = int(os.environ.get("MUERE", 0))
    sin_mando = os.environ.get("SIN_MANDO")
    while m.cuadros < n:
        if final and m.cuadros == final:
            m._escribir(0x6540, 1)
        if muere and m.cuadros == muere:
            m._escribir(0x6541, 1)
        if sin_mando:
            pass
        elif m.cuadros % 8 == 0:
            pulsado = 0
            if m.cuadros > 1300:
                pulsado |= 1 << ESPACIO if rnd.random() < 0.7 else 0
                pulsado |= 1 << rnd.choice((IZQ, ARR, ABA, DER, ARR, ABA))
            elif m.cuadros % 400 < 8 and m.cuadros > 1200:
                pulsado = 1 << ESPACIO
        m.maq.teclado[FILA] = 0xFF & ~pulsado
        if os.environ.get("INMORTAL") and m.cuadros > 1300:
            m._escribir(0x64DC, 5)
        m.cuadro(1)
        if m.cuadros % 1000 == 0:
            print("cuadro", m.cuadros, "cargas", len(m.cargas), flush=True)
    guarda_vivo(m.vivo)
    for g, dirs in vistas.items():                  # work/guion_vivo_<g>.txt: ordenes ejecutadas de STGg
        ruta = os.path.join(AQUI, "..", "work", "guion_vivo_%s.txt" % g)
        antes = set(int(x, 16) for x in open(ruta).read().split()) if os.path.exists(ruta) else set()
        open(ruta, "w").write(" ".join("%04X" % a for a in sorted(antes | dirs)) + "\n")
    for g in {x[0] for x in pintados}:              # work/cuadros_vivo_<g>.txt: cuadro:juego:limite pintados con STGg
        ruta = os.path.join(AQUI, "..", "work", "cuadros_vivo_%s.txt" % g)
        antes = set(open(ruta).read().split()) if os.path.exists(ruta) else set()
        todo = antes | {"%04X:%d:%d" % x[1:] for x in pintados if x[0] == g}
        open(ruta, "w").write(" ".join(sorted(todo)) + "\n")
    for x in m.cargas:
        print("%-12s +%05X %5d B -> %04X  (desde %04X, cuadro %d)" % x)


if __name__ == "__main__":
    main()
