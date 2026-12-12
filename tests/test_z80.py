"""El Z80 emulado (tools/z80run.py): lo que Barunba necesita y las copias anteriores no hacian."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))
from z80run import Z80   # noqa: E402


def corre(codigo, pasos):
    z = Z80()
    z.carga(bytes(codigo), 0x8000)
    z.pc, z.sp = 0x8000, 0xF000
    for _ in range(pasos):
        z._una()
    return z


class RegistroI(unittest.TestCase):
    def test_ld_i_a_y_ld_a_i(self):
        """SF 0x58C8 pasa el patron por I (ld i,a ; ld a,i ; ld (de),a): I tiene que guardarse."""
        z = corre([0x3E, 0x8F, 0xED, 0x47, 0x3E, 0x00, 0xED, 0x57], 4)   # ld a,8Fh; ld i,a; ld a,0; ld a,i
        self.assertEqual(z.a, 0x8F)


class Rst(unittest.TestCase):
    def test_rst_30h(self):
        """BOOT.COM llama a la BIOS con rst 30h (CALLF): apila la vuelta y salta a 0x0030."""
        z = corre([0xF7], 1)
        self.assertEqual(z.pc, 0x0030)
        self.assertEqual(z.mem[z.sp] | z.mem[z.sp + 1] << 8, 0x8001)


if __name__ == "__main__":
    unittest.main()
