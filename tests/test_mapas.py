"""Los mapas: disposicion de bloques del STG (cabecera +6 -> 0x5660, alto/ancho en +12 -> 0x565E/F), bloques de
8 x 8 patrones del MAP y patrones/colores del PAT. Se cotejan con una pantalla de nuestro emulador
(tests/datos/pantalla_fase1_cuadro2000.bin: VRAM 0x1800..0x1AFF de la fase 1 en el cuadro 2000, sacada con
tools/coteja_mapas.py); las filas 22 y 23 son el marcador."""
import os
import sys
import unittest

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(AQUI, "..", "tools"))
import disco as D   # noqa: E402
import mapas as MP   # noqa: E402
import coteja_mapas as C   # noqa: E402


class Mapas(unittest.TestCase):
    def test_tamanos(self):
        fs = D.ficheros()
        for f, ancho, alto in ((1, 60, 12), (2, 70, 12), (3, 37, 21), (4, 59, 29), (5, 55, 12)):
            c = MP.cabecera(fs["STG%d.COM" % f])
            self.assertEqual((c["ancho"], c["alto"], c["mapa"]), (ancho, alto, 0x9000), f)
            p = MP.patrones(f, fs)
            self.assertEqual((len(p), len(p[0])), (alto * 8, ancho * 8), f)

    def test_pantalla_del_emulador_cae_en_el_mapa(self):
        pant = open(os.path.join(AQUI, "datos", "pantalla_fase1_cuadro2000.bin"), "rb").read()
        filas = [bytes(f) for f in MP.patrones(1)]
        (sitio, fuera), votos = C.situa(filas, pant)
        self.assertEqual(fuera, [22, 23])
        self.assertEqual(votos, 22)
        self.assertEqual(sitio, (0, 26))


if __name__ == "__main__":
    unittest.main()
