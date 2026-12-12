#!/usr/bin/env python3
"""Lo que la web cuenta leido en SF, medido en nuestro emulador (fase 1, nave inmortal).

  sonda_v1.py objetos   el azar de los objetos (SF 0x2D0D con A = 100, una vez por cuadro durante 20.000 cuadros
                        de partida: el umbral de 0x48AB) y lo que hace coger cada tipo (SF 0x4765 llamada con un
                        objeto de mentira, desde el mismo estado cada vez)
  sonda_v1.py pausa     la tecla 0 (fila 0 bit 0) en el cuadro 1600: la cuenta de segundos 0x653A y el scroll se
                        paran; otra vez la 0 en el 2200 y siguen. Y la nave muere (0x6541 = 1) en el 3000: en que
                        cuadro entra SF en continuar (0x13B9)
  sonda_v1.py gasto     desde el cuadro 1400, arma 2 y velocidad 1; mando a ciegas disparando (MAYUSCULAS): cuantas
                        veces pasa por baja_arma (0x0460) hasta que el arma baja, y cada cuantos cuadros pierde la
                        nave una velocidad (0x64DC + 1)
"""
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina                  # noqa: E402
from cobertura import fuerza_fase, inmortal  # noqa: E402

PARA = 0x0144          # un "ld a,a" de SF: la vuelta de las llamadas de la sonda (nadie lo ejecuta en medio)


def partida(hasta):
    m = Maquina()
    m.arranca()
    fuerza_fase(m, 1)
    inmortal(m)
    while m.cuadros < hasta:
        m.maq.teclado[8] = 0xFE if (m.cuadros % 400 < 8 and 1200 < m.cuadros < 1300) else 0xFF
        m.cuadro(1)
    return m


def llama(m, dir_, **regs):
    """Ejecuta la rutina dir_ de SF hasta que vuelve (sin interrupciones) y devuelve A."""
    for r, v in regs.items():
        setattr(m, r, v)
    m._push(PARA)
    m.pc = dir_
    for _ in range(200000):
        if m.pc == PARA:
            return m.a
        m._paso(con_int=False)
    raise RuntimeError("0x%04X no vuelve" % dir_)


def objetos():
    m = partida(1400)
    cuenta = {}
    for _ in range(20000):
        sp, pc, a, iff = m.sp, m.pc, m.a, m.iff
        v = llama(m, 0x2D0D, a=100)
        m.sp, m.pc, m.a, m.iff = sp, pc, a, iff
        tipo = ("bomba" if v < 3 else "el malo" if v < 6 else "velocidad" if v < 40 else "arma" if v < 70
                else "energia") if v < 100 else "FUERA DE 0..99"
        cuenta[tipo] = cuenta.get(tipo, 0) + 1
        m.cuadro(1)
    print("azar de 100, 20000 veces:", {k: "%d (%.1f %%)" % (n, n / 200) for k, n in sorted(cuenta.items())})

    vars_ = {"velocidad 64DC": 0x64DC, "cuenta vel 6537": 0x6537, "segundos 653A": 0x653A, "arma 699A": 0x699A,
             "barra 6538": 0x6538, "disparos 6539": 0x6539, "energia 6989": 0x6989, "cuenta ene 6536": 0x6536,
             "companero 64DF": 0x64DF, "companero 64E0": 0x64E0}
    guarda = bytes(m.ram[0x6000:0x7000])
    regs = (m.sp, m.pc, m.a, m.iff, m.ix, m.iy)
    falso = 0x6864 + 6 * 0x28                    # el ultimo hueco de los objetos para coger
    for tipo, nombre, veces, antes in ((0, "velocidad", 3, {0x64DC: 3}), (1, "arma", 3, {0x699A: 1}),
                                       (2, "energia", 3, {0x6989: 2}), (4, "el malo", 1,
                                                                         {0x64DC: 2, 0x699A: 4, 0x6538: 2})):
        for d, v in antes.items():
            m._escribir(d, v)
        ini = {k: m.ram[d] for k, d in vars_.items()}
        for _ in range(veces):
            m._escribir(falso, 1)
            m._escribir(falso + 0x1D, tipo)
            llama(m, 0x4765, ix=falso)
        fin = {k: m.ram[d] for k, d in vars_.items()}
        print("coge %-9s x%d:" % (nombre, veces), ", ".join("%s %d->%d" % (k, ini[k], fin[k])
                                                           for k in vars_ if ini[k] != fin[k]))
        for d in range(0x6000, 0x7000):
            m._escribir(d, guarda[d - 0x6000])
        m.sp, m.pc, m.a, m.iff, m.ix, m.iy = regs
    # la bomba: cuantos enemigos vivos (+0 sin bit 2) hay antes y despues, y los que no mueren (jefe o invulnerable)
    for _ in range(3000):
        vivos = [k for k in range(20) if m.ram[0x6544 + 0x28 * k] and not m.ram[0x6544 + 0x28 * k] & 4]
        if len(vivos) >= 3:
            break
        m.cuadro(1)
    antes = {k: m.ram[0x6544 + 0x28 * k] for k in vivos}
    m._escribir(falso, 1)
    m._escribir(falso + 0x1D, 3)
    llama(m, 0x4765, ix=falso)
    print("coge bomba (cuadro %d): +0 antes %s; despues %s" % (
        m.cuadros, {k: "%02X" % v for k, v in antes.items()},
        {k: "%02X" % m.ram[0x6544 + 0x28 * k] for k in vivos}))


def pausa():
    m = partida(1500)
    hecho = {}

    def continuar(mq):
        hecho.setdefault("continuar", mq.cuadros)
        return False
    m.trampas[0x13B9] = continuar

    def muere(mq):
        hecho.setdefault("muere", mq.cuadros)
        return False
    visto = []
    while m.cuadros < 20000 and "continuar" not in hecho:
        if m.cuadros == 3000:
            m.trampas[0x49C8] = muere           # sin inmortal: la nave muere de verdad
        m.maq.teclado[0] = 0xFE if m.cuadros in range(1600, 1606) or m.cuadros in range(2200, 2206) else 0xFF
        m.cuadro(1)
        if m.cuadros % 100 == 0 and m.cuadros <= 2600:
            visto.append("%d: seg %d scroll %02X%02X" % (m.cuadros, m.ram[0x653A], m.ram[0x64E9], m.ram[0x64E8]))
    print("pausa (tecla 0 en 1600 y en 2200):\n  " + "\n  ".join(visto))
    print("nave_muere (0x49C8) en el cuadro", hecho.get("muere"), "; continuar (0x13B9) en el",
          hecho.get("continuar"))


def gasto():
    m = partida(1400)
    m._escribir(0x699A, 2)
    m._escribir(0x6539, 0xFF)
    m._escribir(0x64DC, 1)
    m._escribir(0x653A, 90)
    pasos = {"n": 0, "fin": None}

    def baja(mq):
        if pasos["fin"] is None:
            pasos["n"] += 1
        return False
    m.trampas[0x0460] = baja
    rnd = random.Random(1)
    vel, cambios = 1, []
    while m.cuadros < 1400 + 60 * 90 * 4 + 300:
        if m.cuadros % 8 == 0:
            m.maq.teclado[6] = 0xFE if rnd.random() < 0.9 else 0xFF
        m.cuadro(1)
        if pasos["fin"] is None and m.ram[0x699A] != 2:
            pasos["fin"] = (m.cuadros, m.ram[0x699A])
        if m.ram[0x64DC] != vel:
            cambios.append((m.cuadros, m.ram[0x64DC]))
            vel = m.ram[0x64DC]
    print("arma 2 -> %s tras %d pasos por baja_arma" % (pasos["fin"], pasos["n"]))
    print("velocidad 1 en el cuadro 1400; cambios:", cambios,
          "intervalos:", [b[0] - a[0] for a, b in zip([(1400, 1)] + cambios, cambios)])


if __name__ == "__main__":
    {"objetos": objetos, "pausa": pausa, "gasto": gasto}[sys.argv[1]]()
