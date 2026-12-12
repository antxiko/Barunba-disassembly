#!/usr/bin/env python3
"""La pantalla de SCREEN 4 (G3) tal como la deja el VDP: 32x24 patrones con sus colores por linea y los sprites
de modo 2 encima. Recibe la VRAM (128 KB), los registros R#0-R#23 y la paleta (16 x (r, g, b) de 0-7).

  nombres   R#2 * 0x400                          (32x24 bytes, uno por patron)
  patrones  (R#4 & 0x3C) << 11, tres tercios de 0x800 (R#4 bits 0-1 enmascaran el tercio)
  colores   R#10 << 14 | (R#3 & 0x80) << 6, tres tercios de 0x800: por linea, tinta arriba y fondo abajo
  sprites   atributos (R#11 << 15 | R#5 << 7) & ~0x3FF (4 bytes: Y, X, dibujo, -); colores 0x200 antes
            (16 bytes por sprite, uno por linea: color, bit 6 CC, bit 7 EC); dibujos R#6 << 11; Y = 216 corta
Desplazamiento vertical R#23. Tamano 16x16 con R#1 bit 1, ampliado con R#1 bit 0.
"""


def rgb(pal):
    return [(r * 255 // 7, g * 255 // 7, b * 255 // 7) for (r, g, b) in pal]


def fondo(vram, r):
    """Los indices de color 256x192 (sin sprites)."""
    nom = r[2] << 10 & 0x1FC00
    pat = (r[4] & 0x3C) << 11
    col = r[10] << 14 | (r[3] & 0x80) << 6
    mp, mc = r[4] & 3, (r[3] >> 5) & 3 | 0      # mascaras de tercio (bits 0-1 de R#4; R#3 bits 5-6)
    fondo_c = r[7] & 15
    out = [[0] * 256 for _ in range(192)]
    for y in range(192):
        fy = (y + r[23]) & 255
        fila, ly = fy >> 3, fy & 7
        tercio = (fila >> 3) & 3
        for cx in range(32):
            n = vram[nom + fila * 32 + cx]
            ip = ((tercio & mp) << 11) | n << 3 | ly
            ic = ((tercio & mc) << 11) | n << 3 | ly
            b, c = vram[pat + ip], vram[col + ic]
            t, f = c >> 4, c & 15
            for k in range(8):
                v = t if b & (0x80 >> k) else f
                out[y][cx * 8 + k] = v if v else fondo_c
    return out


def sprites(vram, r, out):
    """Sprites de modo 2 por prioridad: el de numero menor manda. Un sprite con CC (bit 6 del color de la linea)
    se junta (O logico) con el CC = 0 que le precede en la linea; sin uno delante no se ve. Ocho por linea."""
    sat = (r[11] << 15 | r[5] << 7) & 0x1FE00     # modo 2: R#5 A14..A9; colores 0x200 antes
    sct = sat - 0x200
    spg = r[6] << 11
    grande = r[1] & 2
    amp = 2 if r[1] & 1 else 1
    talla = 16 if grande else 8
    lineas = [[] for _ in range(256)]       # por linea: (x, color de la linea, fila de bits)
    for i in range(32):
        y = vram[sat + 4 * i]
        if y == 216:
            break
        x = vram[sat + 4 * i + 1]
        n = vram[sat + 4 * i + 2] & (0xFC if grande else 0xFF)
        for ly in range(talla * amp):
            sy = (y + 1 + ly) & 255
            if sy >= 192 or len(lineas[sy]) >= 8:
                continue
            fy = ly // amp
            c = vram[sct + 16 * i + fy]
            fila = vram[spg + n * 8 + fy] << 8 | (vram[spg + n * 8 + 16 + fy] if grande else 0)
            lineas[sy].append((x - (32 if c & 0x80 else 0), c, fila))
    for sy, lista in enumerate(lineas):
        if lista:
            pinta_linea(out[sy], lista, talla, amp)
    return out


def pinta_linea(fila_out, lista, talla=16, amp=1):
    """Pinta en fila_out los sprites de una linea [(x, color, bits)] en orden de prioridad."""
    grupos = []
    for x, c, bits in lista:
        if c & 0x40:
            if grupos:
                grupos[-1].append((x, c, bits))
        else:
            grupos.append([(x, c, bits)])
    hecho = set()
    for g in grupos:
        tapa = {}
        for x, c, bits in g:
            for k in range(talla * amp):
                if bits & (0x8000 >> (k // amp)):
                    px = x + k
                    if 0 <= px < len(fila_out) and px not in hecho:
                        tapa[px] = tapa.get(px, 0) | (c & 15)
        for px, col in tapa.items():
            if col:                         # el color 0 es transparente: deja ver al de detras
                hecho.add(px)
                fila_out[px] = col


def imagen(vram, r, pal, con_sprites=True):
    from PIL import Image
    ind = fondo(vram, r)
    if con_sprites and not r[8] & 2:
        sprites(vram, r, ind)
    p = rgb(pal)
    im = Image.new("RGB", (256, 192))
    im.putdata([p[c] for fila in ind for c in fila])
    return im
