"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import collections
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "marinebattle.rom"), "rb") as _f:
    ROM = _f.read()
ASM, NOTAS = lee("src", "marinebattle.asm"), lee("src", "marinebattle.notes")
INS = [(int(m.group(2), 16), ";" in m.group(3)) for m in re.finditer(r"^\t(?!def[bwms])([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DATOS = [(int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS, re.M)]
LS = B.lineas(B.leido())[0]
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "a66e19e58ac5b4da7db071ca7ead40c28a332198")
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0x16F0:0x16F9]), (0x96F0, b"ASCII-MSX"))

    def test_cuarenta_por_ciento_comentado(self):
        self.assertGreaterEqual(100 * sum(c for _, c in INS), 40 * len(INS))

    def test_las_llamadas_tienen_nombre(self):
        self.assertEqual(re.findall(r"call (?:n?[zc],|p[oe]?,|m,)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        donde, hay = [int(x, 16) for x in re.findall(r"^C 0x([0-9A-F]{4})", NOTAS, re.M)], {a for a, _ in INS}
        self.assertEqual([hex(d) for d in donde if d not in hay], [])
        self.assertEqual([hex(d) for d, n in collections.Counter(donde).items() if n > 1], [])

    def test_ni_un_byte_sin_explicar(self):
        dueno = bytearray(0x4000)
        for k, a, b in json.loads(lee("work", "marinebattle.trace.json"))["blocks"]:
            if k == "c":
                dueno[a - 0x8000:b - 0x8000] = b"\x01" * (b - a)
        for a, b in DATOS:
            self.assertFalse(any(dueno[a - 0x8000:b - 0x8000]), hex(a))
            dueno[a - 0x8000:b - 0x8000] = b"\x02" * (b - a)
        self.assertEqual(dueno.count(0), 0)

    def test_el_basic_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "marinebattle.bas"))
        self.assertEqual((len(t), t), (5799, B.leido()[:len(t)]))
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_los_letreros(self):
        def f(b):
            return "".join(" " if c == 0x27 else str(c) if c < 10 else chr(55 + c) if c < 36 else ".()"[c - 36] for c in b)
        self.assertEqual(f(ROM[0x2C7C:0x2C86]), "BY K.INAKI")
        self.assertEqual(f(ROM[0x2C94:0x2C9E]), "GAME START")
        self.assertEqual(f(int(x, 16) for x in TEXTO[464][4:].split(",")), "GHOST SHIP ")

    def test_los_saltos_sin_pisar(self):
        z = [y[0] for _, _, b in LS for _, y, _ in B.trozos(b) if y[0] in (0x0D, 0x0E) and len(y) == 3]
        self.assertEqual((z.count(0x0D), z.count(0x0E)), (18, 5))


if __name__ == "__main__":
    unittest.main()
