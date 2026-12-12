#!/usr/bin/env python3
"""Las musicas, del disco al MP3, sin grabar nada de ningun emulador ajeno.

  1. tools/sonido.py ejecuta el motor del disco (PSG.COM con la pieza de BGMn.COM) en nuestro Z80 y da lo que
     escribe en el PSG cada cuadro (60 por segundo: el juego es japones).
  2. Aqui se pasan a "escrituras con su muestra" (el cuadro k cae en la muestra k * 49716 / 60) y
     tools/fmsynth.c (compilado en work/fmsynth.exe) sintetiza el PSG.
  3. lameenc lo pasa a MP3 (mono, 44100 Hz).

Las piezas que dan la vuelta se sacan con la entrada, una vuelta entera y otra que se funde en sus ultimos 8 s; las
de una pasada (el motor se queda quieto: bucle de 1 cuadro) hasta que acaban y 1,5 s de silencio.

Uso: musica.py <BGMn.COM> <pieza> [salida.mp3]
     musica.py todas <carpeta>
"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import disco as D                  # noqa: E402
from sonido import Motor, tabla    # noqa: E402

FS = 3579545.0 / 72
SALIDA = 44100
EXE = os.path.join(RAIZ, "work", "fmsynth.exe")
FUENTE = os.path.join(AQUI, "fmsynth.c")
CHIP_DE_PUERTO = {0xA0: (0, "dir"), 0xA1: (0, "dato")}
# ganancias (PSG, FM): la version PSG va mas alta porque solo suena el PSG
GANANCIA = {False: (1.43, 0.90), True: (0.42, 0.90)}


# Que es cada pieza. MEDIDO con tools/sonda_piezas.py (trampa en 0xC009/0xC00C/0xC012 del PSG) o, donde se dice,
# por quien la pide (la orden BM de los guiones; SF 0x1ACB pieza 0 de la fase, 0x1589 pieza 4 entre fases).
NOMBRES = {
    ("BGM1.COM", 0): "Fase 1",                     # medido: cuadro 1248 tras la pantalla de la fase
    ("BGM2.COM", 0): "Fase 2",                     # BM 00 de STG2 y SF 0x1ACB
    ("BGM3.COM", 0): "Fase 3",
    ("BGM4.COM", 0): "Fase 4",
    ("BGM5.COM", 0): "Fase 5",                     # medido: cuadro 1248 con la fase 5
    ("BGM1.COM", 1): "Jefe",                       # BM 01 en STG1-5 (en BGM2-5 es la misma)
    ("BGM5.COM", 9): "Jefe final",                 # BM 09 de STG5
    ("BGM1.COM", 2): "Pieza 2: sin usar",          # la llevan BGM1-4 (no BGM5); solo tocan piezas SF 0x1589 (la 4),
    #                                                0x1ACB (la 0), la orden BM (00/01/08/09 en todos los STG) y
    #                                                FDIN_BM (ningun guion la usa): la 2 no la pide nadie
    ("BGM1.COM", 3): "La nave cae",                # medido: 109 cuadros despues de 0x6541 = 1 (la muerte)
    ("BGM1.COM", 4): "Entre fases",                # medido: cuadro 1205 (STG6, SF 0x1589)
    ("BGM8.COM", 0): "El final",                   # medido: cuadro 3391, 0x6540 = 1 en el 3000 (BM 08 = la misma)
    ("BGM8.COM", 9): "Creditos (BM 09 de STG8)",
    ("A.COM", 0): "A.COM: pieza que nadie carga",
}


def compila():
    if os.path.exists(EXE) and os.path.getmtime(EXE) >= os.path.getmtime(FUENTE):
        return
    gcc = r"C:\msys64\mingw64\bin\gcc.exe"
    subprocess.check_call([gcc, "-O2", "-o", EXE, FUENTE, "-lm"])


def eventos(inicio, cuadros):
    """(muestra, chip, registro, valor) desde las escrituras a los puertos."""
    dirs = [0, 0, 0]
    out = []
    for k, escr in enumerate([inicio] + cuadros):
        t = 0 if k == 0 else int(round((k - 1) * FS / 60))
        for p, v in escr:
            if p not in CHIP_DE_PUERTO:
                continue
            chip, que = CHIP_DE_PUERTO[p]
            if que == "dir":
                dirs[chip] = v
            else:
                out.append((t, chip, dirs[chip], v))
    return out


def sintetiza(inicio, cuadros, fm):
    import numpy as np
    compila()
    ev = eventos(inicio, cuadros)
    total = int(len(cuadros) * FS / 60)
    ent = os.path.join(RAIZ, "work", "fm_ev.bin")
    sal = os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for t, c, r, v in ev:
            f.write(struct.pack("<IBBBB", t, c, r, v, 0))
    gp, gf = GANANCIA[fm]
    entorno = dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf))
    subprocess.check_call([EXE, ent, sal, str(total)], env=entorno)
    return np.fromfile(sal, dtype=np.int16)


def a_mp3(m, ruta, fundido_s=0.0):
    import lameenc
    import numpy as np
    m = m.astype(float)
    if fundido_s:
        k = min(int(fundido_s * SALIDA), len(m))
        m[-k:] *= np.linspace(1.0, 0.0, k)
    pico = np.max(np.abs(m)) or 1.0
    if pico > 32000:
        m *= 32000 / pico
    enc = lameenc.Encoder()
    enc.set_bit_rate(96)
    enc.set_in_sample_rate(SALIDA)
    enc.set_channels(1)
    enc.set_quality(2)
    open(ruta, "wb").write(enc.encode(m.astype(np.int16).tobytes()) + enc.flush())


def saca(nombre, n, ruta):
    mot = Motor(nombre)
    cuadros, bucle = mot.corre(n, vueltas=2)
    fundido = 0.0
    if bucle and bucle[1] > 1:
        fundido = min(8.0, bucle[1] / 60)
        cuadros = cuadros[:bucle[0] + bucle[1] + int(fundido * 60)]
    else:
        cuadros = cuadros[:bucle[0]] if bucle else cuadros
        cuadros = cuadros + [[] for _ in range(90)]
    m = sintetiza(mot.inicio, cuadros, False)
    a_mp3(m, ruta, fundido)
    return len(cuadros), bucle


def musicas():
    """[(fichero, pieza, None o (fichero, pieza) de la que es copia)]: las piezas de la tabla 0xB000 de cada BGMn;
    dos piezas son la misma si escriben lo mismo en el PSG."""
    out, vistas = [], {}
    for nombre in sorted(f for f in D.ficheros() if f.startswith("BGM") or f == "A.COM"):
        for k, _a in tabla(nombre):
            cuadros, bucle = Motor(nombre).corre(k, vueltas=1)
            firma = tuple(tuple(c) for c in cuadros)
            out.append((nombre, k, vistas.get(firma)))
            vistas.setdefault(firma, (nombre, k))
    return out


def main():
    if sys.argv[1] == "todas":
        carpeta = sys.argv[2]
        os.makedirs(carpeta, exist_ok=True)
        for nombre, k, igual in musicas():
            if igual:
                print(nombre, k, "= %s %d" % igual, flush=True)
                continue
            r = os.path.join(carpeta, "%s_%d.mp3" % (nombre.split(".")[0].lower(), k))
            print(nombre, k, saca(nombre, k, r), flush=True)
        return
    nombre, n = sys.argv[1], int(sys.argv[2])
    ruta = sys.argv[3] if len(sys.argv) > 3 else os.path.join(RAIZ, "work", "%s_%d.mp3" % (
        nombre.split(".")[0].lower(), n))
    print(saca(nombre, n, ruta), ruta)


if __name__ == "__main__":
    main()
