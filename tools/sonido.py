#!/usr/bin/env python3
"""El motor de sonido del disco ejecutado tal cual en nuestro Z80: lo que cada pieza escribe en los chips, cuadro a
cuadro.

Dos motores con la misma tabla de saltos en 0x1D00 (COMMAND.COM carga uno u otro; 0xD420 = 0xFF sin MSX-MUSIC):
  PSGSUB.BIN (PSG, puertos 0xA0/0xA1) con las piezas de los .OBP;
  FMSUB.BIN (MSX-MUSIC, 0x7C/0x7D, y el PSG) con las de los .OBF.
Las piezas van en 0x3500 (COMMAND.COM 0x05D4 carga WLDn.OB? o VISUAL?.OB?): una tabla de 8 bytes por pieza, cuatro
punteros (uno por canal, 0 = canal sin usar), y detras los canales.
Como lo llama el juego (medido en nuestro emulador, work/sonda_mus2.py): 0x1D0F prepara el motor (cuadro 6,
desde COMMAND.COM 0x0877), 0x1D03 toca la pieza A con DE = 0x03FF (MAIN.BIN 0x4D26, al empezar el mundo) y
0x1D00 es el tic de cada cuadro.

EL BUCLE: se guarda cada cuadro la memoria que escribe el motor (sus variables); cuando vuelve a un estado ya
visto, la pieza se repite desde alli para siempre. Una pieza acaba cuando el motor deja de escribir en los chips.

Uso: sonido.py <fichero .OBP|.OBF> <pieza>   cuadros, bucle y escrituras
     sonido.py <fichero> tabla               las piezas de la tabla
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D             # noqa: E402
from maquina import Maquina   # noqa: E402

ORG_MOTOR, ORG_PIEZAS = 0x1D00, 0x3500
TIC, TOCA, PREPARA = 0x1D00, 0x1D03, 0x1D0F
FIN = 0xFFFE


def tabla(nombre):
    """[(pieza, [4 punteros])] hasta donde empieza el primer canal."""
    x = D.ficheros()[nombre]
    w = lambda o: x[o] | x[o + 1] << 8   # noqa: E731
    out, minimo = [], 0x10000
    k = 0
    while ORG_PIEZAS + 8 * k < minimo:
        ps = [w(8 * k + 2 * c) for c in range(4)]
        for p in ps:
            if p:
                minimo = min(minimo, p)
        out.append((k, ps))
        k += 1
    return out


class Motor:
    def __init__(self, nombre):
        fm = nombre.upper().endswith(".OBF")
        self.fm = fm
        fs = D.ficheros()
        self.m = m = Maquina(fm=fm)
        for i, b in enumerate(fs["FMSUB.BIN" if fm else "PSGSUB.BIN"]):
            m._escribir(ORG_MOTOR + i, b)
        for i, b in enumerate(fs[nombre]):
            m._escribir(ORG_PIEZAS + i, b)
        m.ram[0xD420] = m.mem[0xD420] = 0 if fm else 0xFF
        m._vista_todo()
        self.escritas = set()
        orig = m._escribir

        def esc(d, v):
            self.escritas.add(d & 0xFFFF)
            return orig(d, v)
        m._escribir = esc
        m.sonido = []
        self.llama(PREPARA, a=0)
        self.inicio = [(p, v) for _, p, v in m.sonido]

    def llama(self, donde, **regs):
        m = self.m
        for k, v in regs.items():
            setattr(m, k, v)
        m.sp = 0xF000
        m._push(FIN)
        m.pc = donde
        n = 0
        while m.pc != FIN:
            n += 1
            if n > 2_000_000:
                raise RuntimeError("0x%04X no vuelve" % donde)
            m._paso(False)

    def corre(self, n, tope=60 * 600, vueltas=1):
        """(escrituras por cuadro [[(puerto, valor)]], (inicio, largo) del bucle o None)"""
        m = self.m
        m.sonido = []
        self.llama(TOCA, a=n, d=0x03, e=0xFF)
        self.inicio += [(p, v) for _, p, v in m.sonido]
        cuadros, vistos, bucle, fin, mudos = [], {}, None, None, 0
        for k in range(tope):
            vars_ = sorted(a for a in self.escritas if ORG_MOTOR <= a < 0x10000)
            e = bytes(m.ram[a] for a in vars_)
            if bucle is None:
                if e in vistos:
                    bucle = (vistos[e], k - vistos[e])
                    fin = k + vueltas * bucle[1]
                else:
                    vistos[e] = k
            if fin is not None and k >= fin:
                break
            p = len(m.sonido)
            self.llama(TIC)
            nuevo = [(pt, v) for _, pt, v in m.sonido[p:]]
            cuadros.append(nuevo)
            mudos = mudos + 1 if not nuevo else 0
            if bucle is None and mudos > 120:
                cuadros = cuadros[:-mudos]
                break
        return cuadros, bucle


def main():
    nombre = sys.argv[1]
    if sys.argv[2] == "tabla":
        for k, ps in tabla(nombre):
            print(k, " ".join("%04X" % p for p in ps))
        return
    mot = Motor(nombre)
    cuadros, bucle = mot.corre(int(sys.argv[2]), vueltas=0)
    from collections import Counter
    print("%s pieza %s: %d cuadros (%.1f s a 60 Hz), bucle %s" % (nombre, sys.argv[2], len(cuadros), len(cuadros) / 60,
                                                                 bucle))
    print(Counter(p for c in cuadros for p, _ in c))


if __name__ == "__main__":
    main()
