#!/usr/bin/env python3
"""Lo que se cuenta del juego, con el cartucho ejecutado en tools/maquina.c (hace falta gcc). La otra version corre en otro
proceso, con VER=a."""
import json
import os
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
from partida import MENU_TECLA, Partida  # noqa: E402

TRUCO = ("espacio", "home", "ins", "del")


def empieza(campo=0, hoyo=0, teclas=()):
    g = Partida(teclas=teclas)
    if teclas:
        g.corre(130)
        g.tecla()
    g.portada()
    g.mem[0xD669] = g.mem[0xD669] if teclas else hoyo
    return g.elige_ya(campo=campo).apunta()


def con_espera(cuadros, juego=0):
    """Una partida recien encendida, esperando ese rato en el menu."""
    g = Partida()
    g.portada()
    g.pulsa("espacio")
    g.hasta(MENU_TECLA)
    g.corre(5 + cuadros)
    while g.mem[0xD07B] != juego:
        while g.mem[0xCC77] != 1:
            g.pulsa("abajo", suelta=8)
        g.pulsa("derecha", suelta=8)
    g.pulsa("espacio", suelta=2)
    return g


def mide():
    """Lo que se compara entre las dos versiones."""
    o = {}
    g = Partida(teclas=TRUCO)
    g.corre(130)
    antes = sum(x == 0xFF for x in g.puntos())               # los puntos blancos del letrero
    g.tecla()
    g.elige()
    g.apunta()
    o["letrero"], o["hoyo"] = antes, g.mem[0xC0ED] + 1
    g = empieza()
    m = g.mem
    o["viento"] = []
    for v in (0, 0x4B, 0xCB):
        m[0xD3B1] = v
        o["viento"].append(g.prueba(0, 47, 0)[0])
    o["azar"] = []
    for w in range(0, 120, 9):
        g = con_espera(w).apunta()
        o["azar"].append([g.mem[0xD3B1], g.mem[0xD67F], g.mem[0xD68E], g.mem[0xD68F]])
    return o


class LosHoyos(unittest.TestCase):
    def test_los_36_son_los_que_despliega_el_juego(self):
        for campo in (0, 1):
            for h in range(18):
                g = empieza(campo, h)
                d = b"".join(F.mapa(campo, h)[0])
                self.assertEqual(bytes(g.mem[0xC0F6:0xC0F6 + len(d)]), d, (campo, h))
                f = F.ficha(campo, h)
                p, o = g.puntos(), I.hoyo(campo, h)
                s = max(sum(p[y * 256 + 80:y * 256 + 248] == o[(y + k) * 168:(y + k) * 168 + 168] for y in range(192)) for k in range(0, len(o) // 168 - 191, 8))
                self.assertGreater(s, 160, (campo, h))        # las demas filas llevan encima la bola, la mira o la bandera
                self.assertIn(f["par"], (3, 4, 5))

    def test_las_hojas_en_la_memoria_de_video(self):
        v = bytes(empieza().vram)
        for n, d in ((0, 0x10000), (4, 0x17800)):
            h = F.hoja(n)[0]
            self.assertEqual(v[d:d + len(h)], h, n)
        v = bytes(empieza(1).vram)
        self.assertEqual(v[0x10000:0x14000], F.hoja(2)[0])

    def test_un_hoyo_en_uno(self):
        g = empieza(0, 1)
        self.assertEqual(g.golpe(9, 47, -1), 8)
        self.assertEqual(g.mem[0xC0DA], 1)


class LasTeclas(unittest.TestCase):
    def test_f1_saca_los_nombres(self):
        g = Partida()
        g.elige(nombres=True)
        self.assertEqual(g.hasta(F.L("nombres_tecla"), tope=3000), F.L("nombres_tecla"))
        self.assertEqual(g.mem[0xD07B], 0)                     # y se juega por golpes

    def test_stop_vuelve_a_apuntar(self):
        g = empieza()
        g.pulsa("espacio")
        g.corre(20)
        self.assertEqual(g.mem[0xD328], 2)
        g.pulsa("stop")
        g.corre(10)
        self.assertEqual(g.mem[0xD328], 1)

    def test_graph_ensena_la_tarjeta(self):
        g = empieza()
        g.pulsa("graph")
        g.corre(200)
        self.assertEqual(bytes(g.vram)[0x10000:0x14000], F.hoja(6)[0])

    def test_once_puntos_mas_de_fuerza(self):
        def pega(teclas):
            g = empieza()
            m = g.mem
            g.pulsa("espacio", cuadros=2, suelta=2)
            while m[0xC0E1] != 46:
                g.hasta(F.L("mide_sube"))
            g.tecla("espacio")
            for _ in range(2):
                g.hasta(F.L("elige_efecto_cuadro"))
            g.tecla()
            g.corre(3)
            g.tecla("espacio", *teclas)
            g.hasta(F.L("con_cuatro_teclas") + 0x12, tope=2000)    # el ret: la fuerza, en A
            return g.z.a
        cuatro = ("stop", "bs", "select", "return")
        self.assertEqual(pega(cuatro) - pega(()), 11)
        self.assertEqual(pega(cuatro[1:]), pega(()))


class ElTiempo(unittest.TestCase):
    def test_los_torneos_no_empiezan_nublados(self):
        torneo, golpes = set(), set()
        for w in range(0, 180, 3):
            g = con_espera(w, 2)
            g.hasta(F.L("nombres_tecla"), tope=3000)
            torneo.add(g.mem[0xD67F])
            golpes.add(con_espera(w).apunta().mem[0xD67F])
        self.assertEqual((torneo, golpes), ({0, 2}, {0, 1, 2}))

    def test_nublado_es_como_con_sol_y_la_lluvia_acorta(self):
        g = empieza()
        m = g.mem
        m[0xD3B1] = 0
        r = []
        for k in (0, 1, 2):
            m[0xD67F] = k
            r.append([g.prueba(p, 47, 0)[:2] for p in (0, 9)])
        self.assertEqual(r[0], r[1])
        self.assertNotEqual(r[0], r[2])


class LasDosVersiones(unittest.TestCase):
    def test_momoko_el_viento_y_el_azar(self):
        b = mide()
        s = subprocess.run([sys.executable, os.path.abspath(__file__), "mide"], env=dict(os.environ, VER="a"), capture_output=True, text=True, check=True).stdout
        a = json.loads(s)
        self.assertEqual((b["hoyo"], a["hoyo"]), (18, 1))
        self.assertGreater(b["letrero"], a["letrero"])         # MOMOKO es mas largo que WAIT
        self.assertEqual((b["viento"], a["viento"]), ([43, 59, 26], [43, 38, 47]))
        self.assertEqual(len({tuple(x) for x in a["azar"]}), 1)
        self.assertGreater(len({tuple(x) for x in b["azar"]}), 5)


if __name__ == "__main__":
    if sys.argv[1:] == ["mide"]:
        print(json.dumps(mide()))
    else:
        unittest.main()
