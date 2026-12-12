"""Los restos del disco: el directorio del disco de trabajo de los programadores y trozos de su fuente."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))
import restos as R   # noqa: E402


class Restos(unittest.TestCase):
    def test_directorio_del_disco_de_trabajo(self):
        nombres = {n for n, t in R.entradas()}
        for n in ("ALLASM.BAT", "SF.SYM", "SF.MAP", "GMINIT.SRC", "GUN.SRC", "HERO.SRC", "MACRO.SRC", "MIKEY.EXE"):
            self.assertIn(n, nombres)

    def test_fuente(self):
        texto = "".join(t for s, t in R.fuente())
        for x in ("ENEMY_WORK", "HERO_WK", "ENBUF_TBL", "SET_PAT0", "BBL_SET", "PRINT_MSG"):
            self.assertIn(x, texto)


if __name__ == "__main__":
    unittest.main()
