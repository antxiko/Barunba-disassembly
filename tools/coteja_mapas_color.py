#!/usr/bin/env python3
"""Coteja los PUNTOS de tools/mapas.py (patrones y colores) con la pantalla de nuestro emulador, no solo los nombres:
juega la fase como tools/coteja_mapas.py y, cada tantos cuadros, situa la pantalla en el mapa (situa) y compara,
casilla a casilla, la pantalla que pinta el VDP (tools/pantalla_g3.py, sin sprites ni desplazamiento) con el mismo
trozo del mapa dibujado. Solo cuentan las casillas cuyo nombre es el del mapa: las demas son enemigos de patrones.
Tambien mira que la paleta del VDP sea la de SF 0x6B55 (figuras.paleta_juego), que es la que usa mapas.py.

Uso: coteja_mapas_color.py <fase> [cuadros] [cada]
"""
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import figuras as F             # noqa: E402
import mapas as MP              # noqa: E402
import pantalla_g3 as G3        # noqa: E402
from maquina import Maquina     # noqa: E402
from cobertura import fuerza_fase, inmortal   # noqa: E402
from coteja_mapas import situa, FILA, ESPACIO, IZQ, ARR, ABA, DER   # noqa: E402


def compara(m, filas_mapa, mapa_img):
    """(casillas comparadas, casillas distintas, paleta de SF 0x6B55)."""
    pant = m.vdp.vram[0x1800:0x1B00]
    (sitio, _fuera), votos = situa(filas_mapa, pant)
    if not votos:
        return None
    dy, dx = sitio
    r = list(m.vdp.r[:24])
    r[23] = 0
    vdp = G3.imagen(m.vdp.vram, r, m.vdp.pal, con_sprites=False).load()
    mp = mapa_img.load()
    hechas = malas = 0
    for fy in range(24):
        if not 0 <= dy + fy < len(filas_mapa):
            continue
        for fx in range(32):
            if pant[fy * 32 + fx] != filas_mapa[dy + fy][dx + fx]:
                continue
            hechas += 1
            if any(vdp[fx * 8 + k, fy * 8 + ly] != mp[(dx + fx) * 8 + k, (dy + fy) * 8 + ly]
                   for ly in range(8) for k in range(8)):
                malas += 1
    return hechas, malas, [tuple(c) for c in m.vdp.pal] == F.paleta_juego()


def main():
    fase = int(sys.argv[1])
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 6000
    cada = int(sys.argv[3]) if len(sys.argv) > 3 else 250
    filas_mapa = [bytes(f) for f in MP.patrones(fase)]
    mapa_img = MP.imagen(fase)
    rnd = random.Random(fase)
    m = Maquina()
    m.arranca()
    fuerza_fase(m, fase)
    inmortal(m)
    pulsado = 0
    total = [0, 0, 0, 0]          # pantallas, casillas, distintas, paletas distintas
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
            res = compara(m, filas_mapa, mapa_img)
            if res is None:
                continue
            hechas, malas, bios = res
            total[0] += 1
            total[1] += hechas
            total[2] += malas
            total[3] += not bios
            print("cuadro %5d  casillas %3d  distintas %3d  paleta SF %s" % (m.cuadros, hechas, malas, bios),
                  flush=True)
    print("fase %d: %d pantallas, %d casillas, %d distintas, %d con otra paleta" % (fase, *total))


if __name__ == "__main__":
    main()
