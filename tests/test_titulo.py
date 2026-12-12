"""El titulo montado desde el disco (tools/titulo.py: mapa 7 en la fila 122, los cuadros 0x72F7 y 0x73BC de STG7
en la fila 2, columna 4, y los textos de STG7 + 0xA5) es la tabla de nombres que tenia nuestro emulador en el
cuadro 1000 (tests/datos/titulo_cuadro1000.bin, sacada con titulo.py captura): las 768 casillas."""
import os
import sys
import unittest

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(AQUI, "..", "tools"))
import titulo as T   # noqa: E402


class Titulo(unittest.TestCase):
    def test_nombres_iguales_a_la_vram(self):
        d = open(T.DATOS, "rb").read()
        self.assertEqual(T.nombres(), d[:768])


if __name__ == "__main__":
    unittest.main()
