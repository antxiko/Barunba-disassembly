"""El final de los mapas 1, 3 y 5 va con el juego de patrones del ultimo jefe (tools/mapas.py ZONA_JEFE; medido con
tools/coteja_mapas_jefe.py: 0 casillas distintas). Aqui, una casilla de cada zona."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))
import disco as D      # noqa: E402
import mapas as MP     # noqa: E402


class MapasJefe(unittest.TestCase):
    def test_cielo_del_dragon(self):
        """El patron 0 (todo fondo) es cielo, color 7, donde espera el dragon, y negro en el camino."""
        de = MP.dibujos(1)
        self.assertEqual({c & 15 for c in de(0, 200, 0)[1]}, {7})
        self.assertNotIn(7, {c & 15 for c in de(40, 200, 0)[1]})

    def test_torre_con_los_patrones_del_jefe(self):
        """La columna de la torre (patron 0xBF, filas 86-89, columna 436) son los puntos de EN5C."""
        fs = D.ficheros()
        self.assertEqual(MP.patrones(5, fs)[86][436], 0xBF)
        o = 0xBF * 8
        self.assertEqual(MP.dibujos(5, fs)(86, 436, 0xBF), (fs["EN5CP.COM"][o:o + 8], fs["EN5CC.COM"][o:o + 8]))


if __name__ == "__main__":
    unittest.main()
