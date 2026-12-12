#!/usr/bin/env python3
"""GIF jugados en nuestro emulador (tools/maquina.py), una imagen por cuadro (tools/gif.py), sin nada de fuera.

  graba_gif.py demo  <desde> <hasta> <salida.gif>         el titulo y su demo, sin tocar nada
  graba_gif.py fase <n> <desde> <hasta> <salida.gif>      la fase n (fuerza_fase), inmortal, mando a ciegas
  graba_gif.py jefe <n> <pieza> <cuadros> <salida.gif>    la fase n hasta su jefe: el scroll va a toda prisa
                                                          (0x02D7 = 1, como la tecla de prueba 2) hasta que suena
                                                          la pieza (1 jefe, 9 jefe final; SF 0x0259 -> 0xC009);
                                                          desde ahi, a su paso (25) y se graban <cuadros>. La
                                                          inmortalidad no arranca el scroll que el jefe para
                                                          (cobertura.inmortal scroll_a_1=False). El mando a ciegas
                                                          no mata a los jefes intermedios que paran el scroll:
                                                          antes de la pieza, a los 600 cuadros de scroll parado,
                                                          mata_todos (no se fuerza el scroll: con el banco de
                                                          patrones a medio cargar, el fondo sale roto)
  graba_gif.py final <desde> <hasta> <salida.gif>         la fase 5 y en el cuadro 3000 0x6540 = 1: el final (STG8)

El mando a ciegas es el de tools/cobertura.py: espacio para empezar y, desde el cuadro 1300, cada 8 cuadros una
direccion al azar y el disparo el 70 % de las veces (semilla fija: siempre la misma partida).
SCREEN 4 con sprites (tools/pantalla_g3.py); con la pantalla apagada (R1 bit 6 a 0), negro.
"""
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import gif                                   # noqa: E402
import pantalla_g3 as G3                     # noqa: E402
from maquina import Maquina                  # noqa: E402
from cobertura import fuerza_fase, inmortal  # noqa: E402
from foto import modo as modo_vdp            # noqa: E402

FILA, ESPACIO, IZQ, ARR, ABA, DER = 8, 0, 4, 5, 6, 7


def foto(m):
    """Lo que muestra el VDP, como tools/foto.py: SCREEN 4 (G3) con pantalla_g3; los otros, la pagina de R2."""
    from PIL import Image
    v = m.vdp
    if not v.r[1] & 0x40:
        return Image.new("RGB", (256, 192))
    if modo_vdp(v.r) == 8:
        return G3.imagen(v.vram, v.r, v.pal)
    im = v.pagina((v.r[2] >> 5) & 3, 212 if v.r[9] & 0x80 else 192)
    if not v.r[8] & 2:
        v.sprites(im)
    return im


def mata_todos(m):
    """Lo que hace SF 0x496E (muere) con cada objeto vivo de los 20 de 0x6544 (0x28 bytes): el guion de muerte de su
    tipo (0x7002 + 2 * (+0x0A)) en +1/+2, +0 bit 2 (muriendo) y sin bit 5, +0x15, +0x10 y +0x17 a 0, +9 a 1."""
    for k in range(20):
        ix = 0x6544 + 0x28 * k
        e = m.ram[ix]
        if not e or e & 0x04:
            continue
        t = 0x7002 + 2 * m.ram[ix + 0x0A]
        m._escribir(ix + 1, m.ram[t])
        m._escribir(ix + 2, m.ram[t + 1])
        m._escribir(ix, (e | 0x04) & ~0x20)
        for d, v in ((0x15, 0), (0x10, 0), (0x09, 1), (0x17, 0)):
            m._escribir(ix + d, v)


def main():
    modo = sys.argv[1]
    jefe = None
    if modo == "jefe":
        fase, pieza, n, ruta = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
        desde, hasta, jefe = 10 ** 9, 10 ** 9, {}
    elif modo == "fase":
        fase, desde, hasta, ruta = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
    else:
        fase, desde, hasta, ruta = (5 if modo == "final" else 0), int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    m = Maquina()
    m.arranca()
    if fase:
        fuerza_fase(m, fase)
        inmortal(m, scroll_a_1=(modo != "jefe"))
    if jefe is not None:
        def toca(mq):                              # PSG.COM 0xC009: toca la pieza de HL
            tabla = [mq.ram[0xB000 + 2 * k] | mq.ram[0xB001 + 2 * k] << 8 for k in range(16)]
            if "cuadro" not in jefe and mq.hl == tabla[pieza]:
                jefe["cuadro"] = mq.cuadros
            return False
        m.trampas[0xC009] = toca
    rnd = random.Random(fase or 1)
    pulsado, ims, parado = 0, [], 0
    while m.cuadros < hasta:
        if modo == "final" and m.cuadros == 3000:
            m._escribir(0x6540, 1)
        if modo != "demo" and m.cuadros % 8 == 0:
            pulsado = 0
            if 1300 < m.cuadros and not (modo == "final" and m.cuadros >= 3000):
                pulsado |= 1 << ESPACIO if rnd.random() < 0.7 else 0
                pulsado |= 1 << rnd.choice((IZQ, ARR, ABA, DER, ARR, ABA))
            elif m.cuadros % 400 < 8 and m.cuadros > 1200 and modo != "final":
                pulsado = 1 << ESPACIO
        m.maq.teclado[FILA] = 0xFF & ~pulsado
        if jefe is not None:                       # el disparo es el boton B: MAYUSCULAS (fila 6 bit 0, SF 0x2E48)
            m.maq.teclado[6] = 0xFE if pulsado & (1 << ESPACIO) and m.cuadros > 1300 else 0xFF
        if fase and 1300 < m.cuadros:
            m._escribir(0x64DC, 5)
        if jefe is not None:
            if "cuadro" not in jefe:
                if m.cuadros > 1300:
                    m._escribir(0x02D7, 1)
                    parado = parado + 1 if m.ram[0x64E7] == 0 else 0
                    if parado >= 600:              # un jefe intermedio para el scroll y el mando no lo mata
                        if any(m.ram[0x6544 + 0x28 * k] for k in range(20)):
                            mata_todos(m)
                        else:                      # muerto ya y el scroll sigue parado (fase 3: piezas todas
                            m._escribir(0x64E7, 1)  # invulnerables, el SCRSTR iba en el guion de una de ellas)
                        parado = 0
                if m.cuadros % (1000 if os.environ.get("DIAG") else 5000) == 0:
                    print("cuadro %d, sin jefe aun; scroll %d, objetos %s" % (
                        m.cuadros, m.ram[0x64E7], " ".join("%d:%02X" % (k, m.ram[0x6544 + 0x28 * k])
                                                           for k in range(20) if m.ram[0x6544 + 0x28 * k])), flush=True)
                if m.cuadros > 200000:
                    sys.exit("la pieza %d no ha sonado en 200000 cuadros" % pieza)
            elif desde > m.cuadros + 1:
                m._escribir(0x02D7, 25)
                desde, hasta = m.cuadros, m.cuadros + n
                print("pieza %d en el cuadro %d" % (pieza, jefe["cuadro"]), flush=True)
        m.cuadro(1)
        if m.cuadros >= desde:
            ims.append(foto(m))
            if os.environ.get("OBJETOS") and (m.cuadros - desde) % 100 == 0:   # quien hay: +0, tipo, guion, X, Y
                print("cuadro +%d: %s" % (m.cuadros - desde, "  ".join(
                    "%d:%02X t%02X g%04X x%d y%d" % (k, m.ram[ix], m.ram[ix + 0x0A], m.ram[ix + 1] | m.ram[ix + 2] << 8,
                                                     m.ram[ix + 3], m.ram[ix + 4])
                    for k, ix in ((k, 0x6544 + 0x28 * k) for k in range(20)) if m.ram[ix])), flush=True)
    n, ms = gif.guarda(ims, ruta)
    print(ruta, "imagenes", n, "ms", ms)


if __name__ == "__main__":
    main()
