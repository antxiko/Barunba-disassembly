"""El motor de PSG.COM ejecutado con las piezas de los BGMn (tools/sonido.py): bucles medidos. Cotejado con el
juego entero en marcha con tools/coteja_musica.py (fases 1-5: 1500 cuadros iguales, efectos mudos)."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))
import sonido as S   # noqa: E402


class Sonido(unittest.TestCase):
    def test_tablas(self):
        self.assertEqual([k for k, _ in S.tabla("BGM1.COM")], [0, 1, 2, 3, 4])
        self.assertEqual([k for k, _ in S.tabla("BGM5.COM")], [0, 1, 3, 4, 9])
        self.assertEqual([k for k, _ in S.tabla("BGM8.COM")], [0, 4, 8, 9])

    def test_bucles(self):
        _c, b = S.Motor("BGM4.COM").corre(0, vueltas=0)
        # una frase de 56 cuadros se repite 3 veces al empezar y luego la pieza sigue: la vuelta de verdad, tras 150 s
        self.assertEqual(b, (9063, 2688))
        c, b = S.Motor("BGM1.COM").corre(3, vueltas=0)
        self.assertEqual(b, (450, 1))          # de una pasada: el motor se queda quieto


if __name__ == "__main__":
    unittest.main()
