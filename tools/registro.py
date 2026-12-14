#!/usr/bin/env python3
"""La vida de cada objeto de una fase, grabada en nuestro emulador, para dibujar despues cada enemigo con su
animacion desde el disco (tools/bestiario.py).

  registro.py <fase> [cuadros tras el jefe]   -> work/registro_<fase>.json

La partida va como tools/graba_gif.py jefe (nave inmortal, scroll rapido con 0x02D7 = 1 y, si el scroll se queda
parado 600 cuadros, los objetos mueren como en SF 0x496E) y sigue hasta N cuadros despues de que suene la ultima
musica de jefe de la fase (la pieza 1; en la fase 5, la 9). El mando dispara la mitad del tiempo.

Cada cuadro se miran los 20 objetos de 0x6544 (0x28 bytes): +0 estado, +3/+4 posicion, +7/+8 el cuadro que
ensena, +0A tipo, +1/+2 guion. Una vida empieza cuando +0 pasa de 0 a otra cosa (o cambia el guion de nacer) y
guarda los cambios: [cuadro del juego, direccion del cuadro, +3, +4, +0].

Desde cada musica de jefe (pieza 1 o 9: "jefes", el comienzo de cada uno), y durante ESCENA cuadros, se guarda ademas cada cuadro entero ("escenas"): el R#23
(desplazamiento vertical) y todos los objetos vivos [hueco, tipo, cuadro, +3, +4, +0], para montar los jefes
pieza a pieza (tools/bestiario.py), y la pantalla del emulador en FOTOS cuadros de esos (work/escena/) para
cotejar el montaje.

Y en la trampa de pinta_cuadro (SF 0x5873, HL = el cuadro) se mide con que banco se pinta cada cuadro de
patrones: para cada (juego, limite) que da tools/figuras.py, si los patrones del cuadro en la VRAM (la tabla de
patrones, tercio 1) son los de ese banco. Se cuenta por cuadro y banco ("pintado": {cuadro: {banco: veces}}).
"""
import json
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D                            # noqa: E402
import figuras as F                          # noqa: E402
from maquina import Maquina                  # noqa: E402
from cobertura import fuerza_fase, inmortal  # noqa: E402
from graba_gif import mata_todos, foto       # noqa: E402

OBJ, N_OBJ, TAM = 0x6544, 20, 0x28
ESCENA = 1200
FOTOS = (150, 300, 450, 600, 900)


def bancos_de_la_fase(fase, fs):
    """Todos los (juego, limite) que pueden estar cargados en la fase, segun figuras.py."""
    jpc = F.juegos_por_cuadro(fs["STG%d.COM" % fase], fase, fs)
    return sorted({b for v in jpc.values() for b in v} | {(fase - 1, F.limite_inicial(fase, fs))})


def main():
    fase = int(sys.argv[1])
    tras = int(sys.argv[2]) if len(sys.argv) > 2 else 2400
    fs = D.ficheros()
    stg = fs["STG%d.COM" % fase]
    candidatos = bancos_de_la_fase(fase, fs)
    bancos = {b: F.banco(fase, b[0], b[1], fs) for b in candidatos}
    ultima = 9 if fase == 5 else 1
    m = Maquina()
    m.arranca()
    fuerza_fase(m, fase)
    inmortal(m, scroll_a_1=False)
    estado = {"jefe": None, "piezas": [], "jefes": []}

    def toca(mq):
        tabla = [mq.ram[0xB000 + 2 * k] | mq.ram[0xB001 + 2 * k] << 8 for k in range(16)]
        if mq.hl in tabla:
            k = tabla.index(mq.hl)
            estado["piezas"].append((mq.cuadros, k))
            if k in (1, 9) and mq.cuadros > 1300 and not any(mq.cuadros - j < ESCENA for j in estado["jefes"]):
                estado["jefes"].append(mq.cuadros)
            if k == ultima and mq.cuadros > 1300:
                estado["jefe"] = mq.cuadros
        return False
    m.trampas[0xC009] = toca
    pintado = {}
    vistos = {}

    def pinta(mq):
        a = mq.hl
        if not 0x7000 <= a < 0x7000 + len(stg):
            return False
        c = F.lee(stg, a)
        if c[0] != "patrones":
            return False
        nums = sorted({x for x in c[5] if x})
        v = mq.vdp.vram
        clave = (a, bytes(v[x * 8] for x in nums) + bytes(v[x * 8 + 4] for x in nums))
        if clave not in vistos:
            vistos[clave] = [("%d,%d" % b) for b, bco in bancos.items()
                             if all(bytes(v[x * 8:x * 8 + 8]) == bco[x][0] for x in nums)]
        for b in vistos[clave] or ["ninguno"]:
            d = pintado.setdefault("%04X" % a, {})
            d[b] = d.get(b, 0) + 1
        return False
    m.trampas[0x5873] = pinta
    rnd = random.Random(fase)
    vidas, viva = [], [None] * N_OBJ
    escenas = []
    parado, pulsado = 0, 0
    while True:
        if estado["jefe"] is not None and m.cuadros > estado["jefe"] + tras:
            break
        if m.cuadros > 200000:
            sys.exit("la fase %d no llega al jefe" % fase)
        if m.cuadros % 8 == 0:
            pulsado = 0
            if m.cuadros > 1300:
                pulsado = (1 << rnd.choice((4, 5, 6, 7, 5, 6))) | (1 if rnd.random() < 0.5 else 0)
            elif m.cuadros % 400 < 8 and m.cuadros > 1200:
                pulsado = 1
        m.maq.teclado[8] = 0xFF & ~pulsado
        m.maq.teclado[6] = 0xFE if m.cuadros > 1300 and pulsado & 1 else 0xFF
        if m.cuadros > 1300:
            m._escribir(0x64DC, 5)
            if estado["jefe"] is None:
                m._escribir(0x02D7, 1)
                parado = parado + 1 if m.ram[0x64E7] == 0 else 0
                if parado >= 600:
                    if any(m.ram[OBJ + TAM * k] for k in range(N_OBJ)):
                        mata_todos(m)
                    else:
                        m._escribir(0x64E7, 1)
                    parado = 0
            else:
                m._escribir(0x02D7, 25)
        m.cuadro(1)
        r = m.ram
        desde = [j for j in estado["jefes"] if 0 <= m.cuadros - j < ESCENA]
        if desde:
            escenas.append([m.cuadros, m.vdp.r[23], [
                [k, r[OBJ + TAM * k + 0x0A], r[OBJ + TAM * k + 7] | r[OBJ + TAM * k + 8] << 8, r[OBJ + TAM * k + 3],
                 r[OBJ + TAM * k + 4], r[OBJ + TAM * k]] for k in range(N_OBJ) if r[OBJ + TAM * k]]])
            if m.cuadros - desde[0] in FOTOS:
                os.makedirs(os.path.join(AQUI, "..", "work", "escena"), exist_ok=True)
                foto(m).save(os.path.join(AQUI, "..", "work", "escena", "fase%d_%d.png" % (fase, len(escenas) - 1)))
        for k in range(N_OBJ):
            ix = OBJ + TAM * k
            e = r[ix]
            if not e:
                viva[k] = None
                continue
            cu = r[ix + 7] | r[ix + 8] << 8
            fila = [m.cuadros, cu, r[ix + 3], r[ix + 4], e]
            if viva[k] is None:
                viva[k] = {"hueco": k, "tipo": r[ix + 0x0A], "nace": m.cuadros, "cambios": [fila]}
                vidas.append(viva[k])
            else:
                ult = viva[k]["cambios"][-1]
                if ult[1] != cu or ult[4] != e or (m.cuadros - ult[0]) >= 4 and (ult[2], ult[3]) != (fila[2], fila[3]):
                    viva[k]["cambios"].append(fila)
            viva[k]["muere"] = m.cuadros          # el ultimo cuadro en que sigue vivo, aunque no cambie
    out = os.path.join(AQUI, "..", "work", "registro_%d.json" % fase)
    json.dump({"fase": fase, "jefe": estado["jefe"], "jefes": estado["jefes"], "piezas": estado["piezas"], "fin": m.cuadros,
               "pintado": pintado, "vidas": vidas, "escenas": escenas}, open(out, "w", encoding="utf-8"))
    print("fase %d: jefe en %s, %d vidas, %d cuadros de patrones pintados, fin %d" % (
        fase, estado["jefe"], len(vidas), len(pintado), m.cuadros))


if __name__ == "__main__":
    main()
