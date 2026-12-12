#!/usr/bin/env python3
"""Coteja tools/figuras.py con el juego en marcha: juega una fase en nuestro emulador (inmortal, mando a ciegas) y,
cada vez que SF 0x5873 pinta un cuadro de patrones, compara los patrones que usa (dibujo y color en VRAM, banco 0)
con los de figuras.banco() para cada juego EN de la fase y los dos limites (el inicial y hasta 0xFF).

Suma a work/coteja_figuras_<fase>.json ({cuadro: [veces, bancos que cuadran siempre]}) y escribe
work/coteja_figuras_<fase>.txt: cuadro, bancos que cuadran, bancos de figuras.py.
Uso: coteja_figuras.py <fase> [cuadros] [semilla]
"""
import json
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D   # noqa: E402
import figuras as F   # noqa: E402
from maquina import Maquina   # noqa: E402
from cobertura import fuerza_fase, inmortal   # noqa: E402

FILA, ESPACIO, IZQ, ARR, ABA, DER = 8, 0, 4, 5, 6, 7


def main():
    fase = int(sys.argv[1])
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 15000
    fs = D.ficheros()
    stg = fs["STG%d.COM" % fase]
    jpc = F.juegos_por_cuadro(stg, fase, fs)
    juegos = [n for n, (pf, _c) in enumerate(F.tabla_cg(fs)) if pf.startswith("EN%d" % fase)]
    candidatos = sorted({(j, lim) for j in juegos for lim in (F.limite_inicial(fase, fs), 0)})
    bancos = {c: F.banco(fase, c[0], c[1], fs) for c in candidatos}
    vistos = {}                                         # cuadro -> conjunto de bancos que cuadran (interseccion)
    m = Maquina()
    m.arranca()

    fuerza_fase(m, fase)
    inmortal(m)

    def pinta(mq):
        stgs = [c[0] for c in mq.cargas if c[0].startswith("STG")]
        if not stgs or stgs[-1] != "STG%d.COM" % fase or not 0x7000 <= mq.hl < 0x9000:
            return False
        c = F.lee(stg, mq.hl)
        if c[0] != "patrones":
            return False
        v = mq.vdp.vram
        usados = sorted({x for x in c[5] if x})
        en_vram = [(bytes(v[x * 8:x * 8 + 8]), bytes(v[0x2000 + x * 8:0x2000 + x * 8 + 8])) for x in usados]
        ok = set()
        for k, b in bancos.items():
            if all(b[x] is not None and (bytes(b[x][0]), bytes(b[x][1])) == e for x, e in zip(usados, en_vram)):
                ok.add(k)
        vistos.setdefault(mq.hl, []).append(frozenset(ok))
        return False
    m.trampas[0x5873] = pinta
    rnd = random.Random(int(sys.argv[3]) if len(sys.argv) > 3 else fase)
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
        if m.cuadros > 1300:
            m._escribir(0x64DC, 5)
        m.cuadro(1)
    rj = os.path.join(AQUI, "..", "work", "coteja_figuras_%d.json" % fase)
    antes = json.load(open(rj)) if os.path.exists(rj) else {}
    for a, veces in vistos.items():
        k = "%04X" % a
        siempre = frozenset.intersection(*veces)
        if k in antes:
            siempre &= {tuple(x) for x in antes[k][1]}
        antes[k] = [len(veces) + (antes[k][0] if k in antes else 0), sorted(siempre)]
    json.dump(antes, open(rj, "w"), indent=0)
    ruta = os.path.join(AQUI, "..", "work", "coteja_figuras_%d.txt" % fase)
    with open(ruta, "w", encoding="utf-8") as f:
        for k in sorted(antes):
            linea = "%s veces %5d  cuadran siempre %s  figuras.py %s" % (
                k, antes[k][0], [tuple(x) for x in antes[k][1]], sorted(jpc.get(int(k, 16), [])))
            print(linea)
            f.write(linea + "\n")
    print("fase %d: %d cuadros de patrones pintados (de %d)" % (
        fase, len(antes), sum(1 for a in F.cuadros(stg) if F.lee(stg, a)[0] == "patrones")))


if __name__ == "__main__":
    main()
