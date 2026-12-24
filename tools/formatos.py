#!/usr/bin/env python3
"""Los datos del cartucho, leidos con las mismas reglas que sus rutinas. VER=a, la otra version."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cartucho as C  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def lee(ruta):
    with open(os.path.join(RAIZ, ruta), "rb") as f:
        return f.read()


ROM = lee(C.ROM)


def B(b, a, n=1):
    """n bytes del banco b en la direccion a."""
    i = b * 0x4000 + a - C.ORG[b]
    return ROM[i:i + n]


def W(b, a):
    return B(b, a)[0] | B(b, a + 1)[0] << 8


def _sitios():
    """Los nombres de los datos, con su banco y su direccion: de las D de src/bNN.mano (y de los bancos comunes)."""
    import re
    o = {}
    for b in C.BANCOS:
        f = os.path.join(RAIZ, "src", (C.PRE if b in C.PROPIOS else "") + "b%02X.mano" % b)
        if os.path.exists(f):
            for ln in open(f, encoding="utf-8"):
                g = re.match(r"D 0x([0-9A-F]{4}) 0x([0-9A-F]{4}) (\S+)", ln)
                if g:
                    o[g[3]] = (b, int(g[1], 16), int(g[2], 16))
    return o


SITIO = _sitios()


def _rutinas():
    import re
    o = {}
    for b in C.PROPIOS:
        f = os.path.join(RAIZ, "src", C.PRE + "b%02X.mano" % b)
        if os.path.exists(f):
            for ln in open(f, encoding="utf-8"):
                g = re.match(r"L 0x([0-9A-F]{4}) (\S+)", ln)
                if g:
                    o[g[2]] = (b << 16 if b else 0) | int(g[1], 16)
    return o


RUTINA = _rutinas()


def L(nombre):
    """La direccion de una rutina, por su nombre: con el banco delante si va en 0x4000. Vale en las dos versiones."""
    return RUTINA[nombre]


def T(nombre, i=0, n=1):
    """n bytes del dato que se llama asi, desde el i."""
    b, a, _ = SITIO[nombre]
    return B(b, a + i, n)


def TW(nombre, i):
    """La palabra i de una tabla."""
    d = T(nombre, 2 * i, 2)
    return d[0] | d[1] << 8


def despliega(b, p, ancho, filas):
    """0x902C. Devuelve los bytes y donde acaba."""
    o, previa = bytearray(), bytearray(ancho)

    def pon(v):
        previa[len(o) % ancho] ^= v
        o.append(previa[len(o) % ancho])
        return len(o) == ancho * filas
    while True:
        c = B(b, p)[0]
        p += 1
        if c == 0xBE:
            n, v = B(b, p, 2)
            p += 2
        elif 0xAF <= c < 0xBE:
            n, v = c - 0xAD, 0
        elif c == 0xBF:
            n, v = 1, B(b, p)[0]
            p += 1
        else:
            n, v = 1, c
        for _ in range(n):
            if pon(v):
                return bytes(o), p


HOJAS = [("campo_este", 3, 0), ("letras", 3, 1), ("campo_oeste", 4, 2), ("golfista", 5, 3), ("marcador", 1, 4), ("portada", 2, 5), ("tablas", 5, 6), ("green", 5, 7)]


def hoja(n):
    """Hoja n: 256 x 64 puntos de un byte, y donde acaba. Ocho trozos de dos mitades de 128 x 8."""
    b = next(h[1] for h in HOJAS if h[2] == n)
    p = TW("t_hojas", n)
    o = bytearray(256 * 64)
    for t in range(8):
        for m in (0, 128):
            d, p = despliega(b, p, 128, 8)
            for f in range(8):
                i = (8 * t + f) * 256 + m
                o[i:i + 128] = d[128 * f:128 * f + 128]
    return bytes(o), p


def color(v):
    """SCREEN 8: GGGRRRBB."""
    return ((v >> 2 & 7) * 255 // 7, (v >> 5) * 255 // 7, (v & 3) * 85)


def mapa(campo, h):
    """El hoyo h (0 a 17) de EAST (0) o WEST (1): filas de 21 casillas, y donde acaba."""
    i = 18 * campo + h
    n = T("t_altos", i)[0]
    d, p = despliega(6 + campo, TW("t_mapas", i), 21, n)
    return [d[21 * f:21 * f + 21] for f in range(n)], p


def green(g):
    """La vista de cerca, de 0 a 5."""
    d, p = despliega(6, TW("t_mapas_green", g), 21, 27)
    return [d[21 * f:21 * f + 21] for f in range(27)], p


def ficha(campo, h):
    """Metros, par, forma del green y su sitio, y el tee."""
    f = T("t_metros_y_par", 72 * campo + 4 * h, 4)
    g = T(("t_greens_este", "t_greens_oeste")[campo], 3 * h, 3)
    t = T(("t_tees_este", "t_tees_oeste")[campo], 3 * h, 3)
    return dict(metros=100 * f[0] + 10 * f[1] + f[2], par=f[3], green=g[0], green_x=g[1], green_y=g[2], tee_x=t[0], tee_y=t[1] | t[2] << 8)


# Las pistas: numero -> (nombre del fichero, que es, en castellano y en ingles). La 0 y la 1 callan
PISTAS = {
    2: ("portada", "La portada", "The title screen"), 3: ("fin_de_dia", "HOLE OUT, al acabar los 18 hoyos", "HOLE OUT, after the 18 holes"),
    4: ("campeon", "El campeón del torneo", "The tournament champion"), 7: ("birdie", "Un birdie", "A birdie"),
    8: ("eagle", "Un eagle, un albatros o un hoyo en uno", "An eagle, an albatross or a hole in one"),
    14: ("madera", "Golpe con una madera", "Hitting with a wood"), 13: ("madera_borde", "Con una madera, con mucho efecto hacia atrás", "With a wood, with a lot of backspin"),
    12: ("madera_efecto", "Con una madera, con algo de efecto hacia atrás", "With a wood, with some backspin"),
    18: ("hierro", "Golpe con un hierro", "Hitting with an iron"), 17: ("hierro_borde", "Con un hierro, con mucho efecto hacia atrás", "With an iron, with a lot of backspin"),
    16: ("hierro_efecto", "Con un hierro, con algo de efecto hacia atrás", "With an iron, with some backspin"),
    15: ("bunker", "Golpe desde la arena", "Hitting out of the sand"), 20: ("putter", "Golpe con el putter", "Putting"),
    11: ("bote", "La bola bota", "The ball bounces"), 6: ("arena", "La bola se clava en la arena", "The ball plugs in the sand"), 10: ("agua", "Cae al agua", "It falls in the water"),
    9: ("arbol", "Le da a un árbol", "It hits a tree"), 21: ("borde", "Pasa rozando el agujero", "It skims the hole"), 5: ("dentro", "Entra", "It drops in"),
    19: ("sin_uso", "No lo pide nadie", "Nothing asks for it"),
}


def golfistas():
    """Los cien nombres. Las letras del cartucho pintan el = como un punto y el [ como un apostrofo."""
    b, a, z = SITIO["x_golfistas"]
    return [x.decode("ascii").replace("=", ". ").replace(". . ", ".").replace("[", "'") for x in B(b, a, z - a).split(b"$")[:-1]]


def golpes_al_azar():
    """0x4C6B: por par, cuantos numeros de 256 dan cada resultado."""
    b, a, _ = SITIO["t_golpes_al_azar"]
    o = {}
    for i, par in enumerate((3, 4, 5)):
        p, antes, r = a + 10 * i, -1, {}
        while antes < 255:
            n, v = B(b, p, 2)
            if n < antes:
                n = 255
            r[v - 256 if v > 127 else v] = n - antes
            antes, p = n, p + 2
        o[par] = r
    return o


# Todo lo que sale escrito, en castellano y en ingles
TEXTOS = [
    ("WAIT", "espera", "wait"), ("PLAYER", "jugadores y nivel", "players and level"), ("GAME", "juego", "game"), ("COURSE", "campo", "course"),
    ("1PLAYER / 2PLAYERS", "un jugador, dos jugadores", "one player, two players"), ("AVERAGE", "nivel medio", "average level"),
    ("EXPERT", "nivel experto", "expert level"), ("PRO. / PROFESSIONAL", "nivel profesional", "professional level"),
    ("STROKE PLAY", "por golpes", "strokes count"), ("MATCH PLAY", "por hoyos", "holes count"), ("1DAY TOURNAMENT ... 4DAY TOURNAMENT", "torneo de uno a cuatro d\u00edas", "a tournament of one to four days"),
    ("EAST PAR 72 / WEST PAR 72", "campo este y campo oeste, par 72", "east course and west course, par 72"),
    ("GAME START / 1ST DAY START ...", "empieza la partida, o el primer d\u00eda", "the game starts, or the first day"), ("NAME", "nombre", "name"), ("CLUB", "palo", "club"),
    ("WEATHER", "el tiempo", "weather"), ("HCP / HANDICAP", "handicap", "handicap"), ("NOTE", "nota", "note"), ("NUMBER OF CLUBS:1~14", "n\u00famero de palos, de 1 a 14", "number of clubs, 1 to 14"),
    ("SCORE", "c\u00f3mo vas contra el par", "how you stand against par"), ("SHOTS", "golpes en este hoyo", "strokes on this hole"), ("WIND", "viento", "wind"), ("GREEN", "la cuesta del green", "the slope of the green"),
    ("POWER", "fuerza", "power"), ("CURVE", "efecto", "curve"), ("LIE", "d\u00f3nde est\u00e1 la bola", "where the ball lies"), ("HOLE / PAR", "hoyo y par", "hole and par"),
    ("FAIRWAY", "calle", "fairway"), ("ROUGH", "hierba alta", "rough"), ("BUNKER", "arena", "sand bunker"), ("WATER HAZARD", "agua", "water hazard"), ("OB", "fuera de l\u00edmites", "out of bounds"), ("ON", "en el green", "on the green"),
    ("HOLE IN ONE", "hoyo en uno", "hole in one"), ("ALBATROSS", "tres menos que el par", "three under par"), ("EAGLE", "dos menos", "two under"), ("BIRDIE", "uno menos", "one under"), ("BOGEY", "uno m\u00e1s", "one over"),
    ("DOUBLE BOGEY / TRIPLE BOGEY", "dos m\u00e1s, tres m\u00e1s", "two over, three over"), ("DORMY HOLE", "si lo gana el que va delante, se acab\u00f3", "the leader can close the match here"),
    ("PUSH TRIGER KEY", "pulsa el bot\u00f3n (con una G de menos)", "press the button (with a G missing)"), ("HOLE OUT", "se acab\u00f3 el recorrido", "the round is over"), ("PLAY OFF", "desempate", "play-off"), ("NEXT DAY", "el d\u00eda siguiente", "next day"),
    ("HAL COUNTRY CLUB", "el club de campo de HAL", "HAL's country club"), ("OUT / IN", "los primeros nueve y los segundos", "the front nine and the back nine"), ("1UP / 2UP", "el jugador 1 y el 2", "player 1 and player 2"),
    ("3 AND 2", "tres hoyos de ventaja y dos por jugar", "three holes up with two to play"), ("LEVEL", "nivel", "level"),
    ("TOURNAMENT RANKING", "clasificaci\u00f3n del torneo", "tournament ranking"), ("RANK / PLAYER / TODAY / TOTAL", "puesto, jugador, hoy y total", "rank, player, today and total"), ("F", "ya ha terminado", "finished"),
    ("CONGRATULATIONS", "enhorabuena", "congratulations"), ("4DAY TOURNAMENT CHAMPION!", "\u00a1campe\u00f3n del torneo de cuatro d\u00edas!", "champion of the four-day tournament!"), ("TOTAL SCORE:", "total", "total score"),
]
