#!/usr/bin/env python3
"""Como tools/coteja_mapas_color.py (los puntos del mapa dibujado contra la pantalla de nuestro emulador), pero con
la partida de tools/registro.py, que recorre la fase entera hasta 2400 cuadros despues de su ultimo jefe: asi se ven
tambien el final del mapa y los cambios de juego de patrones. Cada 50 cuadros. Dice que columnas del mapa se han
visto y, de las casillas distintas, cuales (fila, columna, patron) y desde que cuadro. No toca work/registro_N.json.

Uso: coteja_mapas_jefe.py <fase>
"""
import os
import sys
import tempfile

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import mapas as MP                     # noqa: E402
import pantalla_g3 as G3               # noqa: E402
import registro as R                   # noqa: E402
from coteja_mapas import situa         # noqa: E402


def main():
    fase = int(sys.argv[1])
    filas = [bytes(f) for f in MP.patrones(fase)]
    mapa = MP.imagen(fase).load()
    malas, vistas, total = {}, set(), [0, 0, 0]

    class Mirona(R.Maquina):
        def cuadro(self, n=1):
            super().cuadro(n)
            if self.cuadros < 1500 or self.cuadros % 50 or not any(c[0] == "MAP%d.COM" % fase for c in self.cargas):
                return
            v = self.vdp
            pant = bytes(v.vram[0x1800:0x1B00])
            (sitio, _f), votos = situa(filas, pant)
            if not votos or votos < 6 or not v.r[1] & 0x40:
                return
            r = list(v.r[:24])
            r[23] = 0
            im = G3.imagen(v.vram, r, v.pal, con_sprites=False).load()
            total[0] += 1
            for y in range(22):
                for x in range(32):
                    fy, fx = sitio[0] + y, sitio[1] + x
                    if not (0 <= fy < len(filas) and 0 <= fx < len(filas[fy])) or pant[y * 32 + x] != filas[fy][fx]:
                        continue
                    total[1] += 1
                    vistas.add((fy, fx))
                    if any(im[x * 8 + a, y * 8 + b] != mapa[fx * 8 + a, fy * 8 + b] for a in range(8) for b in range(8)):
                        total[2] += 1
                        malas.setdefault((fy, fx, filas[fy][fx]), self.cuadros)
    R.Maquina = Mirona
    with tempfile.TemporaryDirectory() as t:
        os.makedirs(os.path.join(t, "work"))
        os.makedirs(os.path.join(t, "tools"))
        R.AQUI = os.path.join(t, "tools")
        sys.argv = ["registro.py", str(fase)]
        R.main()
    llenas = {(y, x) for y, f in enumerate(filas) for x, n in enumerate(f) if n}
    print("fase %d: %d pantallas, %d casillas comparadas, %d distintas; vistas %d de las %d no vacias" % (
        fase, *total, len(vistas & llenas), len(llenas)))
    por = {}
    for (fy, fx, n), c in malas.items():
        por.setdefault(n, []).append((c, fy, fx))
    for n, l in sorted(por.items()):
        print("  patron %02X: %d sitios, filas %d-%d, columnas %d-%d, desde el cuadro %d" % (
            n, len(l), min(a[1] for a in l), max(a[1] for a in l), min(a[2] for a in l), max(a[2] for a in l), min(l)[0]))


if __name__ == "__main__":
    main()
