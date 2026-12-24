"""Lo que se afirma del cartucho, comprobado contra los bytes de las dos ROM y sus listados."""

import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402

BASE, OTRA = F.lee("holeinonespecial.rom"), F.lee("holeinonespecial_a.rom")


def instrucciones(b, v=""):
    o = {}
    with open(os.path.join(RAIZ, "src", "holeinonespecial_%sb%02d.asm" % (v, b)), encoding="utf-8") as f:
        for ln in f:
            g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", ln)
            if g and not g[1].startswith("def"):
                o[int(g[2], 16)] = re.sub(r"\s+", " ", g[1]).strip()
    return o


INS = {b: instrucciones(b) for b in (0, 1, 2, 7)}


class LasDosRom(unittest.TestCase):
    def test_en_que_se_diferencian(self):
        d = [i for i in range(131072) if BASE[i] != OTRA[i]]
        self.assertEqual((len(BASE), len(OTRA), len(d)), (131072, 131072, 31872))
        self.assertEqual({i >> 14 for i in d}, {0, 1, 2, 7})
        self.assertEqual([0x4000 + i % 0x4000 for i in d if i >> 14 == 7 and 0x6D00 <= 0x4000 + i % 0x4000 < 0x7A00], [0x6EE2, 0x7979, 0x7981, 0x79F4, 0x79F5])

    def test_momoko_solo_en_la_base(self):
        self.assertEqual((BASE.count(b"MOMOKO"), OTRA.count(b"MOMOKO")), (1, 0))

    def test_quien_lo_firma(self):
        for r in (BASE, OTRA):
            self.assertIn(b"HAL LABORATORY", r)
            self.assertNotIn(b"IWATA", r.upper())

    def test_el_trozo_de_ensamblador(self):
        t = F.B(4, 0x7391, 0x120)
        for x in (b"FILBS0", b";SCREEN ON.", b";DISPLAY H ONE LINE."):
            self.assertIn(x, t)


class LosHoyos(unittest.TestCase):
    def test_par_metros_y_tamano(self):
        r = []
        for c in (0, 1):
            f = [F.ficha(c, h) for h in range(18)]
            r.append((sum(x["par"] for x in f), sum(x["metros"] for x in f)))
        self.assertEqual(r, [(72, 5869), (72, 5878)])
        self.assertEqual({len(F.mapa(c, h)[0]) for c in (0, 1) for h in range(18)}, {27, 39})

    def test_seis_greens_y_todos_se_usan(self):
        g = {F.ficha(c, h)["green"] for c in (0, 1) for h in range(18)}
        self.assertEqual(len(g), 6)
        self.assertEqual(len({tuple(F.green(i)[0]) for i in range(6)}), 6)

    def test_lo_que_ocupan(self):
        m = [(F.TW("t_mapas", 18 * c + h), F.mapa(c, h)) for c in (0, 1) for h in range(18)]
        self.assertEqual((sum(x[1] - a for a, x in m), sum(21 * len(x[0]) for _, x in m)), (23023, 26964))


class ElTorneo(unittest.TestCase):
    def test_cien_golfistas_distintos(self):
        self.assertEqual((len(F.golfistas()), len(set(F.golfistas()))), (100, 100))

    def test_la_tabla_de_los_que_no_dan_golpes(self):
        self.assertEqual(F.golpes_al_azar(), {3: {2: 9, 1: 28, 0: 143, -1: 72, -2: 4}, 4: {2: 9, 1: 41, 0: 153, -1: 51, -2: 2}, 5: {2: 14, 1: 56, 0: 143, -1: 43}})


class LoQueNoSeUsa(unittest.TestCase):
    def test_el_salto_que_deja_fuera_la_musica_de_fondo(self):
        self.assertEqual(INS[2][0x4CA2], "jp silbido")

    def test_la_primera_felicitacion_no_la_lee_nadie(self):
        self.assertFalse([a for b in INS for a, i in INS[b].items() if "046c9h" in i])

    def test_la_tabla_del_tiempo_sin_sumar(self):
        self.assertEqual([round(x / 2.56) for x in F.B(1, 0x40E4, 9)], [70, 20, 10, 60, 25, 15, 50, 30, 20])   # sin sumar
        self.assertEqual(sum(F.B(1, 0x40E4, 3)), 256)


if __name__ == "__main__":
    unittest.main()
