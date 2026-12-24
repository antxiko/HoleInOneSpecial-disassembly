#!/usr/bin/env python3
"""Los GIF y las pantallas: el cartucho ejecutado y jugado con las teclas (tools/partida.py). Donde se cambia algo en la
memoria, lo dice.

Uso: escenas.py <carpeta> [escena ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
from gif import Gif  # noqa: E402
from partida import Partida  # noqa: E402

TRUCO = ("espacio", "home", "ins", "del")


class Camara:
    """Un fotograma cuando cambia lo que se ve, como mucho uno cada tres cuadros."""
    def __init__(self, cada=3):
        self.v, self.clave, self.n, self.cada = [], None, 0, cada

    def __call__(self, g):
        self.n += 1
        if self.n % self.cada:
            return
        c = g.puntos()
        if c == self.clave:
            self.v[-1][1] += self.cada
        else:
            self.clave = c
            self.v.append([c, self.cada])

    def guarda(self, ruta, caja=None):
        gf = Gif()
        for p, n in self.v:
            im = I.imagen(p, 256)
            gf.pon(im.crop(caja) if caja else im, n)
        gf.guarda(ruta)
        print(os.path.basename(ruta), len(gf), "fotogramas, %.1f s, %d KB" % (sum(gf.durs) / 1000, os.path.getsize(ruta) // 1024), flush=True)


def foto(g, ruta):
    g.foto().save(ruta, optimize=True)
    print(os.path.basename(ruta), flush=True)


def portada(d):
    g = Partida()
    g.hasta(F.L("portada_sube"))
    g.cada = cam = Camara()
    g.portada()
    g.corre(60)
    foto(g, d + "portada.png")
    g.pulsa("espacio")
    g.hasta(F.L("menu_tecla"))
    g.corre(40)
    for linea, veces in ((0, 5), (1, 5), (2, 1)):
        while g.mem[0xCC77] != linea:
            g.pulsa("abajo", suelta=20)
        for _ in range(veces):
            g.pulsa("derecha", suelta=22)
    g.corre(40)
    cam.guarda(d + "menu.gif")
    g = Partida(teclas=TRUCO)
    g.corre(120)
    foto(g, d + "momoko.png")


def hoyo(d):
    """El hoyo 1 de EAST, entero."""
    g = Partida()
    m = g.mem
    g.elige()
    g.hasta(F.L("ensena_el_hoyo"))
    g.cada = cam = Camara()
    g.juega_hoyo(True)
    g.hasta(F.L("corre_al_hoyo_siguiente"))
    g.corre(140)
    cam.guarda(d + "hoyo.gif")
    g.cada = None


def hoyo_en_uno(d):
    """CAMBIA LA MEMORIA: se empieza en el hoyo 2 de EAST (0xD669). El golpe se busca con la fisica del cartucho."""
    g = Partida()
    m = g.mem
    g.portada()
    m[0xD669] = 1
    g.elige_ya()
    g.apunta()
    for p, f, r in ((p, f, r) for p in (9, 8, 10) for f in range(47, 38, -1) for r in range(-4, 5)):
        if g.prueba(p, f, m[0xD654] + r)[2] & 0x3F == 8:
            s = g.guarda()
            g.cada = cam = Camara()
            if g.golpe(p, f, r) == 8:
                print("palo", p, "fuerza", f, "giro", r)
                g.hasta(F.L("corre_al_hoyo_siguiente"))
                g.corre(10)
                cam.guarda(d + "hoyo_en_uno.gif")
                return
            g.cada = None
            g.trae(s)
    raise AssertionError("no ha salido")


def green(d):
    """Desde el hoyo 18: el golpe que llega al green, la vista de cerca y el putter."""
    g = Partida(teclas=TRUCO)
    g.corre(100)
    g.tecla()
    g.elige(campo=1)
    m = g.mem
    while not m[0xC0E4]:
        s = g.guarda()
        if g.juega_golpe(True) == 8:                           # demasiado bien: con menos fuerza
            g.trae(s)
            _, p, f, r, _ = g.busca()
            g.golpe(p, f - 3)
        g.apunta()
    g.cada = cam = Camara()
    g.corre(40)
    g.juega_hoyo(True)
    g.corre(120)
    cam.guarda(d + "green.gif")


def torneo(d):
    """Un torneo de un dia, encendido con las cuatro teclas para empezar en el hoyo 18."""
    g = Partida(teclas=TRUCO)
    g.corre(100)
    g.tecla()
    g.elige(juego=2)
    m = g.mem
    g.hasta(F.L("nombres_tecla"), tope=3000)
    g.corre(20)
    g.cada = cam = Camara()
    g.pulsa("abajo", suelta=20)                                # el nombre
    g.pulsa("espacio", suelta=20)
    g.escribe("ANA", cuadros=14)
    g.escribe("\r0\r", cuadros=20)
    g.corre(20)
    if m[0xCC77] == 1:
        g.pulsa("abajo", suelta=20)
    g.pulsa("espacio", suelta=20)                              # el golfista del ordenador
    for _ in range(7):
        g.pulsa("derecha", suelta=16)
    g.pulsa("abajo", suelta=20)
    g.corre(10)
    foto(g, d + "nombres.png")
    cam.guarda(d + "nombres.gif")
    g.cada = None
    while m[0xCC77] != 0:
        g.pulsa("arriba", suelta=12)
    g.pulsa("espacio")
    g.apunta()
    g.cada = cam = Camara()
    n = m[0xC0DB]
    g.juega_golpe(True)
    g.hasta(F.L("ordenador"), tope=6000)
    while m[0xC0DB] == n:
        g.corre(10)
    g.corre(300)
    cam.guarda(d + "contra_el_ordenador.gif")
    g.cada = None
    g.juega_hoyo(True)
    g.hasta(F.L("resultados_espera"))
    g.corre(30)
    foto(g, d + "tarjeta.png")
    g.pulsa("graph")
    g.hasta(F.L("resultados_tecla"))
    g.corre(20)
    foto(g, d + "clasificacion.png")


def campeon(d):
    """CAMBIA LA MEMORIA: se ponen el nombre, los cuatro dias y el total, y se salta a la pantalla del campeon (0x85AB)."""
    g = Partida()
    g.elige()
    g.apunta()
    m = g.mem
    m[0xD07B], m[0xD326], m[0xD0B3] = 5, 3, 0
    for i, v in enumerate((-4, -2, 1, -5)):
        m[0xD181 + 2 * i], m[0xD182 + 2 * i] = v & 255, 255 if v < 0 else 0
    m[0xD320], m[0xD321] = -10 & 255, 255
    for i, c in enumerate("ANA$"):
        m[0xD07D + i] = ord(c)
    g.z.pc = F.L("felicita")
    g.corre(300)
    foto(g, d + "campeon.png")


def tropiezos(d):
    """El agua, un arbol y la arena, buscados con la fisica: el primer golpe que los encuentra."""
    casos = (("agua", 3, 0, 4, 4), ("arbol", 5, 0, None, None), ("arena", 10, 0, 3, 3))
    for nombre, hoyos, campo, terreno, _ in casos:
        g = Partida()
        m = g.mem
        g.elige(campo=campo)
        g.apunta()
        if hoyos:                                              # CAMBIA LA MEMORIA: el hoyo por el que se empieza
            g = Partida()
            m = g.mem
            g.portada()
            m[0xD669] = hoyos
            g.elige_ya(campo=campo)
            g.apunta()
        r0 = m[0xD654]
        ok = False
        for p in range(17):
            for f in range(20, 48, 3):
                for r in range(-30, 31, 3):
                    if ok:
                        break
                    if m[0xD5FB + p]:
                        t = g.prueba(p, f, r0 + r)[2]
                        if nombre == "arbol" and t & 0x80 or terreno is not None and t & 0x3F == terreno:
                            ok = True
                            g.cada = cam = Camara()
                            x = g.golpe(p, f, r)
                            g.corre(110)
                            print(nombre, "palo", p, "fuerza", f, "giro", r, "queda", x)
                            cam.guarda(d + nombre + ".gif")
        assert ok, nombre


def golfista(d):
    """Las cuatro animaciones, montadas con las tablas de la ROM: dibujo y cuadros."""
    for t, n in (("t_golpe_fuerte", "golpe_fuerte"), ("t_golpe_medio", "golpe_medio"), ("t_golpe_corto", "golpe_corto"), ("t_golpe_putter", "golpe_putter")):
        b, a, z = F.SITIO[t]
        s = F.B(b, a, z - a)
        gf = Gif()
        for i in range(0, len(s) - 1, 2):
            gf.pon(I.imagen(I.postura(s[i]), 64, 3), s[i + 1] + (60 if i == 0 else 0) + (60 if i >= len(s) - 3 else 0))
        gf.guarda(d + n + ".gif")
        print(n, len(gf))


def demostracion(d):
    """Quince segundos sin tocar nada: el juego ensena los hoyos, sin nadie."""
    g = Partida()
    g.portada()
    g.hasta(F.L("demostracion"), tope=2000)
    g.cada = cam = Camara()
    g.corre(1100)
    cam.guarda(d + "demostracion.gif")


ESCENAS = {"portada": portada, "golfista": golfista, "hoyo": hoyo, "hoyo_en_uno": hoyo_en_uno, "green": green, "torneo": torneo, "campeon": campeon, "tropiezos": tropiezos,
           "demostracion": demostracion}

if __name__ == "__main__":
    d = (sys.argv[1] if len(sys.argv) > 1 else "docs/imagenes").rstrip("/") + "/"
    os.makedirs(d, exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](d)
