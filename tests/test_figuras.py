"""Las figuras (tools/figuras.py): el banco de patrones con que se pinta cada cuadro, cotejado con lo medido en
nuestro emulador con work/sonda_cuadro.py (en la trampa de SF 0x5873, los patrones que hay en la VRAM al pintar
el cuadro son los del fichero del juego que dice figuras.py, y todos por debajo de FB10):
  fase 3: 7BC6 en el cuadro 7836, EN3AP = juego 2, FB10 169
  fase 5: 78B1 en el 4436 y 797B en el 13665, EN5AP = juego 4, FB10 185; 7A37 y 7A69 (el jefe final), EN5CP
          = juego 14 desde el cuadro 14052 (work/sonda_7a37b.py)
y la ultima frase del final (STG8 7C19), que se escribe letra a letra hasta 22 de ancho; y la paleta de las fases."""
import os
import sys
import unittest

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(AQUI, "..", "tools"))
import disco as D     # noqa: E402
import figuras as F   # noqa: E402

MEDIDO = {(3, 0x7BC6): (2, 169), (5, 0x78B1): (4, 185), (5, 0x797B): (4, 185)}


class Figuras(unittest.TestCase):
    def test_banco_medido(self):
        fs = D.ficheros()
        for (fase, cuadro), banco in MEDIDO.items():
            jpc = F.juegos_por_cuadro(fs["STG%d.COM" % fase], fase, fs)
            self.assertIn(banco, jpc.get(cuadro, set()), "fase %d %04X" % (fase, cuadro))

    def test_patrones_del_banco_son_los_medidos(self):
        """Los patrones que usa cada cuadro, en banco(), son los del fichero que habia en la VRAM al pintarlo."""
        fs = D.ficheros()
        medidos = [(3, 0x7BC6, (2, 169), "EN3AP.COM"), (5, 0x78B1, (4, 185), "EN5AP.COM"),
                   (5, 0x797B, (4, 185), "EN5AP.COM"), (5, 0x7A37, (14, 0), "EN5CP.COM"),
                   (5, 0x7A69, (14, 0), "EN5CP.COM")]
        for fase, cuadro, (juego, lim), fichero in medidos:
            c = F.lee(fs["STG%d.COM" % fase], cuadro)
            b = F.banco(fase, juego, lim, fs)
            for x in {x for x in c[5] if x >= F.PRIMERO_EN and x < (lim or 256)}:
                self.assertEqual(b[x][0], fs[fichero][x * 8:x * 8 + 8], "%04X %02X" % (cuadro, x))

    def test_jefe_final_nace_antes_de_sus_patrones(self):
        """7A37 y 7A69 (plantillas 0x7690 y 0x76B0, el jefe final): medido, se pintan primero con EN5A (cuadro 13665,
        FB10 185) y desde el CGTRSF 0E (cuadro 14052) con EN5C; figuras.py los da con EN5C, que es lo que se ve."""
        fs = D.ficheros()
        jpc = F.juegos_por_cuadro(fs["STG5.COM"], 5, fs)
        for cuadro in (0x7A37, 0x7A69):
            self.assertIn((14, 0), jpc[cuadro])

    def test_paleta_de_las_fases(self):
        """SF 0x6B55, la paleta de las fases: la que tenia el VDP de nuestro emulador en la fase 1 (cuadro 2000)
        y en las 171 fotos del final de openMSX que no son fundidos. Solo el 7 y el 11 cambian de la BIOS."""
        from maquina import Maquina
        p = F.paleta_juego()
        self.assertEqual((p[7], p[11]), ((3, 6, 7), (6, 6, 3)))
        self.assertEqual([c for k, c in enumerate(p) if k not in (7, 11)],
                         [tuple(c) for k, c in enumerate(Maquina.PALETA_BIOS) if k not in (7, 11)])

    def test_ultima_frase_del_final(self):
        fs = D.ficheros()
        stg = bytearray(fs["STG8.COM"])
        self.assertEqual(stg[0x7C1A - 0x7000], 1)      # en el disco, 1 de ancho: el guion lo agranda
        stg[0x7C1A - 0x7000] = 22
        c = F.lee(bytes(stg), 0x7C19)
        self.assertEqual(c[:3], ("patrones", 1, 22))
        # も う 、 終 わ り な の だ ・・・・・・ 。 en la letra de EN8E
        self.assertEqual(bytes(c[5][3:19]).hex(), "d3b3f779dcd8c5c9eaf6f6f6f6f6f6df")


if __name__ == "__main__":
    unittest.main()
