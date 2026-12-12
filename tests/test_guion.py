"""Los guiones STG: el lenguaje de EM.EXT/EN.MAC decodificado desde la tabla de 16 guiones fijos (0x7002) y las
plantillas de objeto (0x7080); cada destino cae al principio de una orden."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))
import disco as D   # noqa: E402
import guion as G   # noqa: E402


class Guiones(unittest.TestCase):
    def test_fases_sin_problemas(self):
        fs = D.ficheros()
        for n, minimo in (("1", 700), ("2", 300), ("3", 390), ("4", 520), ("5", 510)):
            h, p = G.decodifica(fs["STG%s.COM" % n])
            self.assertEqual(p, [], "STG" + n)
            self.assertGreaterEqual(len(h), minimo, "STG" + n)

    def test_guiones_especiales_sin_problemas(self):
        """STG6 (continuar: sin guiones), STG7 (titulo), STG8 (final), STG9 (demo)."""
        fs = D.ficheros()
        for n, cuantas in (("6", 0), ("7", 10), ("8", 397), ("9", 7)):
            h, p = G.decodifica(fs["STG%s.COM" % n])
            self.assertEqual((len(h), p), (cuantas, []), "STG" + n)

    def test_nacimiento_es_born(self):
        """La linea de tiempo de STG1 empieza con $BORN 5,0,14H,-1,0E8H,50H (Map_X, Map_Y, Vct, Buf, App_X, App_Y)."""
        d = D.ficheros()["STG1.COM"]
        self.assertEqual(d[0x717E - 0x7000:0x717E - 0x7000 + 8], bytes([0, 0, 5, 0, 0x14, 0xFF, 0x50, 0xE8]))

    def test_plantilla_vct14(self):
        """Vct 0x14 -> plantilla 0x74F8: tipo 2 (sprite), guion 0x7CDC, dibujo 0x7B46."""
        d = D.ficheros()["STG1.COM"]
        o = G.VECTORES + 2 * 0x14 - 0x7000
        p = d[o] | d[o + 1] << 8
        self.assertEqual(p, 0x74F8)
        self.assertIn(p, G.plantillas(d))
        o = p - 0x7000
        self.assertEqual((d[o], d[o + 1] | d[o + 2] << 8, d[o + 7] | d[o + 8] << 8), (2, 0x7CDC, 0x7B46))


    def test_recorridos_del_scroll(self):
        """El guion del scroll de cada fase: pasos totales hasta el GOTO, y el PUT_CGEN de la fase 5."""
        fs = D.ficheros()
        pasos = [sum(n for n, d in G.recorrido(fs["STG%d.COM" % f])) for f in range(1, 6)]
        self.assertEqual(pasos, [632, 1152, 408, 752, 552])
        self.assertEqual(G.recorrido(fs["STG1.COM"])[0], (48, "RR"))
        self.assertIn((0, ("PUT_CGEN", [0, 8, 4, 0xE3, 0x8D2E])), G.recorrido(fs["STG5.COM"]))


if __name__ == "__main__":
    unittest.main()
