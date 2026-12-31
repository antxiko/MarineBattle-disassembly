"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_el_piloto_pasa_el_primer_nivel(self):
        p = J.Partida()
        self.assertEqual(p.nivel(), "pasa")
        self.assertGreaterEqual(p.m.mem[0xE0A6], 15)


if __name__ == "__main__":
    unittest.main()
