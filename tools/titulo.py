#!/usr/bin/env python3
"""La pantalla del titulo montada desde el disco, y de ella el logotipo.

Lo que hace SF para el titulo (0x1473 titulo, 0x1540 titulo_texto, 0x1717 pinta_texto), con los datos de STG7:
  - el fondo es el mapa 7 (tools/mapas.py), con el scroll acabado en la fila 122 del mapa;
  - el logotipo son dos cuadros de STG7, 0x72F7 y 0x73BC, que entran uno por cada lado (pinta_cuadro, SF 0x5873,
    casillas medidas: fila 2, columnas 232..255 / 32..5) y se quedan los dos en la fila 2, columna 4: donde un
    cuadro tiene 0 se ve el mapa (el cielo y las montanas);
  - los textos de STG7 (fila, columna, 0x0F y las letras hasta un 0, cada letra + 0xA5 = su patron de PAT7) van
    uno cada 240 cuadros: el del copyright (0x7B80, que no cabe en una fila y sigue en la 23), y antes de cada
    texto siguiente dos lineas en blanco (0x7B00, filas 22 y 23) y el texto ("PUSH SPACE KEY", 0x7BE0);
  - patrones y colores: PAT7 en los tres tercios; la paleta, la de la BIOS.

  titulo.py           -> work/titulo.png (256 x 192, 1:1) y work/logotipo.png (el logotipo, 192 x 64)
  titulo.py captura   -> tests/datos/titulo_cuadro1000.bin: la tabla de nombres (768) y R0-R23 de nuestro
                         emulador en el cuadro 1000 (con "PUSH SPACE KEY"), para el test
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D        # noqa: E402
import figuras as F      # noqa: E402
import mapas as MP       # noqa: E402

FILA_MAPA = 122                   # donde acaba el scroll del titulo (medido: tools/coteja_mapas.situa)
LOGO = ((0x72F7, 2, 4), (0x73BC, 2, 4))
LOGO_CAJA = (4, 2, 28, 10)        # columnas 4..27, filas 2..9: lo que ocupan los dos cuadros
DATOS = os.path.join(AQUI, "..", "tests", "datos", "titulo_cuadro1000.bin")


def nombres(fs=None, textos=(0x7B80, None, 0x7BE0)):
    """La tabla de nombres (768) del titulo; None en textos = las dos lineas en blanco de 0x7B00."""
    fs = fs or D.ficheros()
    stg = fs["STG7.COM"]
    filas = [bytes(f) for f in MP.patrones(7, fs)]
    nom = bytearray(b"".join(filas[FILA_MAPA + r][:32].ljust(32, b"\0") for r in range(24)))
    for a, fila, col in LOGO:
        _k, _nf, nc, dy, dx, nums = F.lee(stg, a)
        for i, n in enumerate(nums):
            r, c = fila + dy + i // nc, col + dx + i % nc
            if n and 0 <= r < 24 and 0 <= c < 32:
                nom[r * 32 + c] = n

    def texto(a, fila=None):                    # pinta_texto: la VRAM sigue, asi que pasa a la fila de abajo
        o = a - 0x7000
        p = (stg[o] if fila is None else fila) * 32 + stg[o + 1]
        o += 3
        while stg[o] and p < 768:
            nom[p] = (stg[o] + 0xA5) & 0xFF
            p, o = p + 1, o + 1
    for t in textos:
        if t is None:
            texto(0x7B00, 22)
            texto(0x7B00, 23)
        else:
            texto(t)
    return bytes(nom)


def vram(fs=None, nom=None):
    """Una VRAM de 128 KB con lo del titulo: nombres en 0x1800, PAT7 (patrones en 0, colores en 0x2000) x 3."""
    fs = fs or D.ficheros()
    pat = fs["PAT7.COM"]
    v = bytearray(0x20000)
    for t in range(3):
        v[t * 0x800:t * 0x800 + 0x800] = pat[:0x800]
        v[0x2000 + t * 0x800:0x2000 + t * 0x800 + 0x800] = pat[0x800:0x1000]
    v[0x1800:0x1800 + 768] = nom if nom is not None else nombres(fs)
    return v


def imagen(regs, fs=None):
    """La pantalla (256 x 192) con los registros del VDP dados (R0-R23; el scroll vertical es R23)."""
    import pantalla_g3 as G3
    from maquina import Maquina
    r = list(regs) + [0] * (48 - len(regs))
    return G3.imagen(vram(fs), r, Maquina.PALETA_BIOS, con_sprites=False)


def captura():
    from maquina import Maquina
    m = Maquina()
    m.arranca()
    while m.cuadros < 1000:
        m.cuadro(1)
    v = m.vdp
    open(DATOS, "wb").write(bytes(v.vram[0x1800:0x1800 + 768]) + bytes(v.r[:24]))
    return m


def main():
    fs = D.ficheros()
    if len(sys.argv) > 1 and sys.argv[1] == "captura":
        m = captura()
        from graba_gif import foto
        im = imagen(list(m.vdp.r[:24]), fs)
        print("captura: nombres iguales", bytes(m.vdp.vram[0x1800:0x1800 + 768]) == nombres(fs),
              "; imagen igual a la del emulador", im.tobytes() == foto(m).convert("RGB").tobytes())
        return
    d = open(DATOS, "rb").read()
    im = imagen(list(d[768:792]), fs)
    im.save(os.path.join(AQUI, "..", "work", "titulo.png"))
    x0, y0, x1, y1 = LOGO_CAJA
    im.crop((x0 * 8, y0 * 8 - d[768 + 23], x1 * 8, y1 * 8 - d[768 + 23])).save(
        os.path.join(AQUI, "..", "work", "logotipo.png"))
    print("titulo.png y logotipo.png; R23 =", d[768 + 23])


if __name__ == "__main__":
    main()
