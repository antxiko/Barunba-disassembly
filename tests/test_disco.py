"""El disco: sus ficheros por la FAT, el arranque en dos etapas, los modulos y su rehecho byte a byte, y lo que
carga el juego en nuestro emulador."""
import hashlib
import os
import sys
import unittest

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import disco as D     # noqa: E402
import fat            # noqa: E402
import modulos as M   # noqa: E402


class Disco(unittest.TestCase):
    def test_sha1(self):
        self.assertEqual(hashlib.sha1(D.disco()).hexdigest(), D.SHA1)

    def test_ficheros(self):
        g, l = fat.ficheros(D.disco())
        self.assertEqual(len(l), 97)
        self.assertEqual((g["dir"], g["datos"], g["spc"]), (7, 14, 2))
        nombres = [f["nombre"] for f in l]
        self.assertNotIn("MSXDOS.SYS", nombres)
        for n in ("BOOT.COM", "SF.COM", "EN.MAC", "EM.EXT", "BSEC.COM", "MBSEC.COM"):
            self.assertIn(n, nombres)

    def test_cargador_fuera_de_todo_fichero(self):
        """El arranque lee el sector 0x59E (BDOS 0x2F, DE = 0x059E) y el sector no es de ningun fichero."""
        d = D.disco()
        self.assertEqual(d[0x4E:0x51], b"\x11\x9E\x05")
        g, l = fat.ficheros(d)
        self.assertFalse(any(D.CARGADOR in range(s, s + 2) for f in l for s in f["sectores"]))
        self.assertIn(b"BOOT.COM", d[D.CARGADOR * D.SECTOR:(D.CARGADOR + 1) * D.SECTOR])

    def test_bsec_es_el_arranque_de_una_etapa(self):
        """BSEC.COM es un sector de arranque (con los datos del disco) que carga BOOT.COM el mismo; MBSEC.COM lo
        carga en 0x8000 y lo escribe en el sector 0 (BDOS 0x30)."""
        fs = D.ficheros()
        b, mb = fs["BSEC.COM"], fs["MBSEC.COM"]
        self.assertEqual(b[3:11], b"BARUNBA\x00")
        self.assertEqual(b[0x0B:0x1E], D.disco()[0x0B:0x1E])
        self.assertIn(b"BOOT.COM", b)
        self.assertIn(b"BSEC.COM", mb)
        self.assertEqual(mb[0x0F:0x11], b"\x0E\x30")          # 0x010F ld c,30h: escribir sectores

    def test_todo_el_disco_tiene_dueno(self):
        """sector 0 + cargador + sistema + ficheros + restos = el disco entero, sin solapes."""
        d = D.disco()
        g, l = fat.ficheros(d)
        tot = 2 * D.SECTOR + len(M.datos_mods()["sistema"][2]) + sum(f["talla"] for f in l)
        tot += sum(n for a, n in M.huecos(d))
        self.assertEqual(tot, len(d))


class Arranque(unittest.TestCase):
    def test_carga_lo_primero(self):
        """BOOT.COM carga el sonido y SYS; SYS carga el programa (SF) en 0x0100 y la primera fase de la demo."""
        from maquina import Maquina
        m = Maquina()
        m.arranca()
        m.cuadro(2)
        vistos = [(x[0], x[3]) for x in m.cargas]
        self.assertEqual(vistos[:3], [("PSG.COM", 0xC000), ("SYS.COM", 0xD000), ("SF.COM", 0x0100)])


if __name__ == "__main__":
    unittest.main()
