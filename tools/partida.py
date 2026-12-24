#!/usr/bin/env python3
"""El juego manejado con las teclas: el menu, los nombres y los golpes. Los sitios donde espera salen del listado."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from special_run import Special  # noqa: E402

import formatos as F  # noqa: E402

MENU_ESPERA, MENU_TECLA = F.L("portada_espera"), F.L("menu_tecla")
PRUEBA = F.L("da_un_golpe_de_prueba") & 0xFFFF
PRUEBA_FIN = F.L("distancia_al_objetivo") - 1                 # el ret de la rutina de antes
APUNTA, SUBE, EFECTO, TURNO = F.L("apunta_espera"), F.L("mide_sube"), F.L("elige_efecto_cuadro"), F.L("turno")
GOLPEA = F.L("golpea")
PARADA = GOLPEA + 0x15                                         # detras del `call golpe`


class Partida(Special):
    def portada(self):
        """Hasta el rotulo, quieto."""
        self.hasta(MENU_ESPERA)
        self.corre(5)
        return self

    def menu(self):
        self.portada()
        self.pulsa("espacio")
        self.hasta(MENU_TECLA)
        self.corre(5)
        return self

    def elige(self, jugadores=0, juego=0, campo=0, nombres=False):
        """Las tres lineas del menu, con las flechas, y a jugar."""
        self.portada()
        return self.elige_ya(jugadores, juego, campo, nombres)

    def elige_ya(self, jugadores=0, juego=0, campo=0, nombres=False):
        """Lo mismo, con el rotulo ya en la pantalla."""
        m = self.mem
        self.pulsa("espacio")
        self.hasta(MENU_TECLA)
        self.corre(5)
        for linea, dire, quiere in ((0, 0xC0DC, jugadores), (1, 0xD07B, juego), (2, 0xD07C, campo)):
            while m[0xCC77] != linea:
                self.pulsa("abajo", suelta=8)
            while m[dire] != quiere:
                self.pulsa("derecha", suelta=8)
        self.pulsa("f1" if nombres else "espacio", suelta=2)
        return self

    def apunta(self, tope=20000):
        """Hasta que le toque apuntar a una persona."""
        self.hasta(APUNTA, tope=tope)
        self.corre(3)
        return self

    def palo(self, n):
        m = self.mem
        for _ in range(40):
            if m[0xC0E0] == n:
                return
            self.pulsa("abajo" if m[0xC0E0] < n else "arriba", cuadros=2, suelta=4)
        raise AssertionError("no lleva el palo %d" % n)

    def gira(self, pasos):
        m = self.mem
        r = m[0xD654] + pasos & 255
        while m[0xD654] != r:
            self.tecla("derecha" if pasos > 0 else "izquierda")
            self.hasta(F.L("apunta_gira"))
            self.tecla()
            self.corre(1)

    def fuerza(self, n, efecto=0x18, lado=0):
        """La barra, parada en n (0 a 47), y la marca de la bola en efecto (0 a 48; 24 es el centro)."""
        m = self.mem
        self.pulsa("espacio", cuadros=2, suelta=2)
        while True:
            self.hasta(SUBE)
            if m[0xC0E1] == n - 1:                             # la barra sube uno mas antes de mirar la tecla
                break
        self.tecla("espacio")
        if m[0xC0E0] == 17:                                    # el putter no lleva efecto
            self.hasta(GOLPEA)
            self.tecla()
            return
        self.hasta(EFECTO)
        self.hasta(EFECTO)
        self.tecla()
        for _ in range(3):
            self.hasta(EFECTO)
        if lado:
            self.tecla("derecha" if lado > 0 else "izquierda")
            for _ in range(abs(lado)):
                self.hasta(EFECTO)
            self.tecla()
        while abs(m[0xD66E] - efecto) > 1:
            self.hasta(EFECTO)
        self.tecla("espacio")
        self.hasta(GOLPEA)
        self.tecla()

    def prueba(self, palo, fuerza, rumbo):
        """Un golpe de prueba con la rutina del cartucho (0x7D02, la del ordenador), en una copia: donde cae y en que.
        No cambia nada de la partida."""
        s = self.guarda()
        m, z = self.mem, self.z
        m[0xDB91], m[0xDB92], m[0xDB90] = palo, fuerza, rumbo & 255
        z.sp -= 2
        m[z.sp], m[z.sp + 1] = 0xF6, 0x3F                      # vuelve a la pagina 0: ahi se para
        self.banco[0] = m[0xD3B5] = 1
        z.pc, cada, self.cada = PRUEBA, self.cada, None
        self.hasta(PRUEBA_FIN, tope=20000)
        r = m[0xDB98], self.w(0xDB99), m[0xDB9B]
        self.trae(s)
        self.cada = cada
        return r

    def golpe(self, palo=None, fuerza=47, giro=0, **k):
        """Apunta, elige, mide y golpea; vuelve cuando la bola se para."""
        m = self.mem
        self.apunta()
        if palo is not None:
            self.palo(palo)
        if giro:
            self.gira(giro)
        self.fuerza(fuerza, **k)
        self.hasta(PARADA, tope=4000)
        return m[0xD5F9 + m[0xC0DD]]

    # ------------------------------------------------------ jugar sin mirar: se prueba con la fisica del cartucho
    def meta(self):
        """Adonde hay que ir: el agujero, en el hoyo o en la vista de cerca."""
        m = self.mem
        return (m[0xD685] + 2, m[0xD686] + 1) if m[0xC0E4] else (m[0xD68E], m[0xD68F])

    def busca(self):
        """El palo, la fuerza y el rumbo que mas acercan la bola, entre los que lleva."""
        m = self.mem
        x, y = self.meta()
        r0 = m[0xD654]
        quien = m[0xC0DD]
        lleva = [17] if m[0xC0E4] else [p for p in range(17) if m[(0xD60D if quien else 0xD5FB) + p]]
        if m[0xD5F9 + quien] == 3:
            lleva = [16]
        mejor = None

        def mira(p, f, r):
            nonlocal mejor
            px, py, t = self.prueba(p, f, r)
            t &= 0x3F
            if t == 8:
                d = -1000 + abs(f - 24)
            else:
                d = ((px - x) ** 2 + (py - y) ** 2) ** .5 + {0: 0, 2: 6, 3: 25, 4: 300, 5: 400, 7: -4}.get(t, 50)
            if mejor is None or d < mejor[0]:
                mejor = (d, p, f, r & 255, t)
        for p in lleva:
            for f in range(8, 48, 5):
                for r in range(r0 - 12, r0 + 13, 4):
                    mira(p, f, r)
        for _ in range(2):
            _, p, f, r, _ = mejor
            for df in range(-4, 5):
                for dr in range(-3, 4):
                    if 0 < f + df < 48:
                        mira(p, f + df, r + dr)
        return mejor

    def juega_golpe(self, ver=False):
        """Busca un golpe y lo da con las teclas. Devuelve donde queda (8: dentro)."""
        self.apunta()
        d, p, f, r, t = self.busca()
        m = self.mem
        if m[0xC0E0] != p:
            self.palo(p)
        k = (r - m[0xD654] + 128 & 255) - 128
        if k:
            self.gira(k)
        self.fuerza(f)
        quien = m[0xC0DD]
        self.hasta(PARADA, tope=4000)
        if ver:
            print("palo", p, "fuerza", f, "rumbo", r, "esperaba", t, "queda", m[0xD5F9 + quien], "golpes", m[0xC0DA + quien], flush=True)
        return m[0xD5F9 + quien]

    def juega_hoyo(self, ver=False, tope=12):
        for _ in range(tope):
            if self.juega_golpe(ver) == 8:
                return self
        raise AssertionError("no la mete")
