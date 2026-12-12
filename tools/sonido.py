#!/usr/bin/env python3
"""El motor de sonido del disco ejecutado tal cual en nuestro Z80: lo que cada pieza escribe en el PSG, cuadro a
cuadro.

PSG.COM va en 0xC000 (BOOT.COM lo carga): tabla de saltos 0xC000 (la interrupcion: BOOT 0x02C4 pone jp 0xC000 en
0x0038), 0xC003 (H.TIMI), 0xC006 calla, 0xC009 toca una pieza (HL = sus 3 canales), 0xC00F un efecto. Las dos
primeras hacen el tic del motor: L_CC48 y L_CDF7. Escribe en el PSG por los puertos 0xA0/0xA1.
BGMn va en 0xB000 (SF 0x1AB0, n por fase con la tabla SF 0x1AD0): 0xB000 tabla de piezas (palabra por pieza, 0xB000
= ninguna; SF 0x0259 la toca con HL = [0xB000 + 2A]); 0xB080 la de efectos (SF 0x026E).

A.COM (512 B, ningun fichero lo nombra) es una pieza suelta, sin tabla: tres palabras (desplazamientos de sus tres
canales) y la partitura, en el formato de las de BGMn. Se pone en 0xA000 y la entrada 0 de la tabla apunta a ella.

EL BUCLE: se guarda cada cuadro la memoria que escribe el motor (sus variables); cuando vuelve a un estado ya
visto, la pieza se repite desde alli para siempre (sin las cuentas de 0xCFF0..0xCFFF). Como el +0x25 de cada canal no
cuenta, la vuelta se COMPRUEBA con lo escrito en el PSG (la siguiente vuelta igual): BGM4 daba 56 cuadros y no lo es: se
comprueba con 150 s de escrituras detras. Una pieza acaba cuando el motor deja de escribir en el PSG.

Uso: sonido.py <BGMn.COM> <pieza>    cuadros, bucle y escrituras
     sonido.py <BGMn.COM> tabla      las piezas de la tabla
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D             # noqa: E402
from maquina import Maquina   # noqa: E402

ORG_MOTOR, ORG_PIEZAS = 0xC000, 0xB000
CALLA, TOCA, TICS = 0xC006, 0xC009, (0xCC48, 0xCDF7)
FIN = 0xFFFE
CANALES, PASO_CANAL, VUELTAS = 0xC075, 0x28, 0x25
# +0x25 de cada canal (0xC09A, 0xC0C2, 0xC0EA...): cuenta de vueltas de la repeticion de fuera (empieza en 255 y baja
# 1 por vuelta): para el bucle no cuenta, 255 vueltas son horas
SIN_CONTAR = {CANALES + PASO_CANAL * k + VUELTAS for k in range(6)}
COMPRUEBA = 60 * 150     # la vuelta se comprueba con 150 s de escrituras detras (BGM4: una frase de 56 cuadros
#                          se repite 3 veces al empezar y luego la pieza sigue)
CONTADORES = 0xCFF0     # 0xCFF0..0xCFFF: 16 cuentas de cuadros que el tic sube para el juego (SF 0x02F5...), no musica


SUELTA = 0xA000


def tabla(nombre):
    """[(pieza, direccion)] de la tabla de 0xB000 (16 palabras), sin las vacias (0xB000)."""
    if nombre == "A.COM":
        return [(0, SUELTA)]
    x = D.ficheros()[nombre]
    w = lambda o: x[o] | x[o + 1] << 8   # noqa: E731
    return [(k, w(2 * k)) for k in range(16) if w(2 * k) != ORG_PIEZAS]


class Motor:
    def __init__(self, nombre):
        fs = D.ficheros()
        self.m = m = Maquina()
        for i, b in enumerate(fs["PSG.COM"]):
            m._escribir(ORG_MOTOR + i, b)
        if nombre == "A.COM":                       # pieza suelta: en 0xA000, la entrada 0 de la tabla a ella
            for i, b in enumerate(fs[nombre]):
                m._escribir(SUELTA + i, b)
            m._escribir(ORG_PIEZAS, SUELTA & 0xFF)
            m._escribir(ORG_PIEZAS + 1, SUELTA >> 8)
        else:
            for i, b in enumerate(fs[nombre]):
                m._escribir(ORG_PIEZAS + i, b)
        m._vista_todo()
        self.escritas = set()
        orig = m._escribir

        def esc(d, v):
            self.escritas.add(d & 0xFFFF)
            return orig(d, v)
        m._escribir = esc
        m.sonido = []
        self.llama(CALLA)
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
        x = m.ram
        hl = x[ORG_PIEZAS + 2 * n] | x[ORG_PIEZAS + 2 * n + 1] << 8
        self.llama(TOCA, hl=hl)
        self.inicio += [(p, v) for _, p, v in m.sonido]
        cuadros, vistos, bucle, fin, mudos = [], {}, None, None, 0
        for k in range(tope):
            vars_ = sorted(a for a in self.escritas if ORG_MOTOR <= a < CONTADORES and a not in SIN_CONTAR)
            e = bytes(m.ram[a] for a in vars_)
            if bucle is None:
                if e in vistos:
                    bucle = (vistos[e], k - vistos[e])
                    fin = k + max(vueltas * bucle[1], COMPRUEBA)
                else:
                    vistos[e] = k
            if fin is not None and k >= fin:
                ini, largo = bucle                       # se comprueba con lo escrito: todo lo que sigue, igual
                if all(cuadros[i] == cuadros[i + largo] for i in range(ini, len(cuadros) - largo)):
                    break
                bucle, fin, vistos = None, None, {e: k}   # no era: el +0x25 de una repeticion corta si contaba
            p = len(m.sonido)
            for t in TICS:
                self.llama(t)
            nuevo = [(pt, v) for _, pt, v in m.sonido[p:]]
            cuadros.append(nuevo)
            mudos = mudos + 1 if not any(pt == 0xA1 for pt, _ in nuevo) else 0
            if bucle is None and mudos > 120:
                cuadros = cuadros[:-mudos]
                break
        return cuadros, bucle


def main():
    nombre = sys.argv[1]
    if sys.argv[2] == "tabla":
        for k, a in tabla(nombre):
            print(k, "%04X" % a)
        return
    mot = Motor(nombre)
    cuadros, bucle = mot.corre(int(sys.argv[2]), vueltas=0)
    from collections import Counter
    print("%s pieza %s: %d cuadros (%.1f s a 60 Hz), bucle %s" % (nombre, sys.argv[2], len(cuadros), len(cuadros) / 60,
                                                                 bucle))
    print(Counter(p for c in cuadros for p, _ in c))


if __name__ == "__main__":
    main()
