"""La web, comprobada contra los listados y las ROM: las cifras, las direcciones, los textos, los hoyos, los golfistas, y el
barrido de nombres de otros juegos de la serie."""

import hashlib
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import contenido_web as W  # noqa: E402
import formatos as F  # noqa: E402

DOCS = os.path.join(RAIZ, "docs")
CON_CODIGO = (0, 1, 2, 7)
FILA = re.compile(r"^\s+def(b|w)\s+([^;]+?)\s*;\s*([0-9a-f]{4})")

OTROS_JUEGOS = (
    "Extension Course", "Butamaru", "Karamaru", "KARA", "Space Maze", "Cue Star", "Super Billiards", "SuperBilliards", "Step Up", "Billar", "Pantalon", "Dragon Attack", "Picture Puzzle", "Space Maze", "Super Snake", "Fruit Search", "Heavy Boxing",
    "Tennis", "Pitfall", "Temptations", "Stardust", "Ale Hop", "Colt 36",
    "Antarctic", "Athletic Land", "Monkey Academy", "F-1 Spirit", "Pippols",
    "Time Pilot", "Frogger", "Super Cobra", "Konami's Billiards", "Mahjong",
    "Hyper Rally", "Nemesis", "Demonia", "Cabbage", "Space Trouble", "SpaceTrouble", "spacetrouble",
    "Casio World Open", "3D Golf", "Konami's Baseball", "Yie Ar Kung-Fu",
    "King's Valley", "Sky Jaguar", "Mopi Ranger", "Descubrimiento",
    "War in Middle Earth", "Ping Pong", "Soccer", "Football", "Road Fighter",
    "Hyper Sports", "Hyper Olympic", "Goonies", "Knightmare", "Twin Bee",
    "Penguin", "Bomber", "Circus Charlie", "Comic Bakery", "Magical Tree",
    "King Kong", "Vampire Killer", "Q*bert", "Qbert", "Quarth", "Metal Gear",
    "Space Manbow", "Salamander", "Parodius", "Usas", "Galious",
    "Goemon", "Hinotori", "Shalom", "Rastan", "Dunk Shot", "Pennant",
    "Game Master", "Synthesizer", "Majutsushi", "Sparkie", "Juno First",
    "Crazy Train", "Pooyan", "Ski Command", "Exciting Baseball", "Exciting Jockey",
    "Pachinko", "Car Fighter", "Ice World", "Shindobaddo", "Sindbad", "Simbad",
    "Eagle Fighter", "Exoide", "Iga Ninpouchou", "Ninpouchou", "Mangetsu", "Koneko", "Moai", "Kenja", "Stone of Wisdom", "Seal of Hades", "Hadesu",
    "Alcazar", "Activision", "Lupin", "Cagliostro", "Babylon", "Malaya", "Higemaru", "Golvellius", "Snatcher",
    "Elevator", "Uranai", "Pony Canyon",
    "Bosconian", "Barunba", "Pac-Man", "Pacman", "Zukkoke", "Yajikita", "Ninja Kun", "Ashura", "Koronis", "Rambo",
    "Psycho World", "Kid Wiz", "Gorby", "Puyo", "Eggerland", "XVM", "Disk NG", "SHM", "Douchuuki", "Vaxol", "Choro Q", "Trueno", "Crusader",
    "Tetris", "Mutan Zone", "Nuclear Bowls", "Nyancle", "Quinpl", "Uranai",
    "Mappy", "Rally-X", "Tank Battalion", "Goro", "Dig Dug", "DigDug", "Druaga", "Warp & Warp", "Mini Golf", "Ishtar", "Xevious", "Pac-Mania", "Family Stadium", "Homerun", "Pooka", "Fygar", "Galaga", "Galaxian", "King & Balloon", "King &amp; Balloon", "Balloon",
)


def lee_texto(ruta):
    with open(os.path.join(RAIZ, *ruta.split("/")), encoding="utf-8") as f:
        return f.read()


def asm(b):
    return "src/holeinonespecial_b%02d.asm" % b


def bytes_de_datos():
    n = 0
    for b in range(8):
        for ln in lee_texto(asm(b)).splitlines():
            m = FILA.match(ln)
            if m:
                n += len([t for t in m[2].split(",") if t.strip()]) * (1 if m[1] == "b" else 2)
    return n


class LasCifras(unittest.TestCase):
    def test_el_codigo_y_los_datos(self):
        self.assertEqual((W.CODIGO + W.DATOS, W.DATOS), (131072, bytes_de_datos()))

    def test_la_densidad(self):
        t = [0, 0, 0]
        for b in CON_CODIGO:
            s = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, asm(b))],
                               capture_output=True, text=True, check=True).stdout
            m = re.search(r"(\d+) instrucciones, (\d+) comentarios", s)
            for i, x in enumerate((m[1], m[2], re.search(r"por debajo del 10 %, de (\d+)", s)[1])):
                t[i] += int(x)
        self.assertEqual(t, [W.INSTRUCCIONES, W.COMENTARIOS, W.RUTINAS])

    def test_por_dentro_y_los_readme_dicen_las_cifras(self):
        for ruta, s, pct in (("docs/es/POR-DENTRO.md", ".", W.densidad("es") + " %"), ("docs/UNDER-THE-HOOD.md", ",", W.densidad("en") + "%"),
                             ("README.es.md", ".", W.densidad("es") + " %"), ("README.md", ",", W.densidad("en") + " %")):
            t = lee_texto(ruta)
            for n in (W.CODIGO, W.DATOS, W.RUTINAS):
                self.assertIn(f"{n:,}".replace(",", s), t, (ruta, n))
            self.assertIn(pct, t, ruta)

    def test_los_sha1(self):
        self.assertEqual([hashlib.sha1(F.lee(f)).hexdigest() for f in ("holeinonespecial.rom", "holeinonespecial_a.rom")], [W.SHA1, W.SHA1_A])
        for ruta in ("docs/index.html", "docs/es/index.html", "README.md", "README.es.md", "docs/THE-TWO-VERSIONS.md", "docs/es/LAS-DOS-VERSIONES.md"):
            for x in (W.SHA1, W.SHA1_A):
                self.assertIn(x[:8], lee_texto(ruta), ruta)

    def test_lo_que_ocupan_los_hoyos(self):
        n = sum(F.mapa(c, h)[1] - F.TW("t_mapas", 18 * c + h) for c in (0, 1) for h in range(18))
        m = sum(21 * len(F.mapa(c, h)[0]) for c in (0, 1) for h in range(18))
        for ruta, s in (("docs/es/POR-DENTRO.md", "."), ("docs/UNDER-THE-HOOD.md", ",")):
            for x in (n, m):
                self.assertIn(f"{x:,}".replace(",", s), lee_texto(ruta))


def paginas():
    return ["docs/" + f for f in sorted(os.listdir(DOCS)) if f.endswith((".md", ".html"))] + \
           ["docs/es/" + f for f in sorted(os.listdir(os.path.join(DOCS, "es"))) if f.endswith((".md", ".html"))]


class SinNombresDeOtroJuego(unittest.TestCase):
    def test_ni_en_la_web_ni_en_los_listados_ni_en_las_herramientas(self):
        t = {f: lee_texto(f) for f in paginas() + ["LICENSE", "README.md", "README.es.md", "AVISO-LEGAL.md", "LEGAL-NOTICE.md", ".recomp.json"]}
        for v, bs in (("", range(8)), ("a_", CON_CODIGO)):
            for b in bs:
                f = "src/holeinonespecial_%sb%02d.asm" % (v, b)
                t[f] = "\n".join(lee_texto(f).splitlines()[:30])
                self.assertIn("Hole in One Special", t[f])
        for f in os.listdir(os.path.join(RAIZ, "tools")):
            if f.endswith((".py", ".c", ".sh")):
                t["tools/" + f] = lee_texto("tools/" + f)
        for f, x in t.items():
            for juego in OTROS_JUEGOS:
                self.assertNotIn(juego, x, "%s nombra a %s" % (f, juego))
        for f in ("LICENSE", "README.md", "README.es.md", "AVISO-LEGAL.md", "LEGAL-NOTICE.md", ".recomp.json"):
            self.assertIn("Hole in One Special", t[f], f)

    def test_nada_de_msx1_ni_de_consolas(self):
        for f in paginas() + ["tools/contenido_web.py", "README.md", "README.es.md"]:
            self.assertNotIn("MSX1", lee_texto(f), f)
            self.assertNotIn("consola", lee_texto(f), f)


IMG = re.compile(r"!\[[^\]]*\]\(([^)]+)\)|src=\"([^\"]+)\"")


def recursos(ruta):
    return {(a or b).split("/")[-1] for a, b in IMG.findall(lee_texto(ruta))
            if (a or b).endswith((".png", ".gif"))}


PARES = [(en[:-5] + ".md", es[:-5] + ".md") for bloque in W.PAGINAS for en, es, *_ in bloque]


def enlazadas(ruta):
    """Las imagenes enlazadas (las de pinchar para verlas a tamano real)."""
    return {b for b in re.findall(r"\]\((?:\.\./)?imagenes/([^)]+)\)", lee_texto(ruta))}


def suena(ruta):
    return re.findall(r'audio/(\w+\.mp3)"', lee_texto(ruta))


class LasImagenesYElSonido(unittest.TestCase):
    def test_los_dos_idiomas_con_lo_mismo_y_todo_en_su_sitio(self):
        img, mp3 = {"portada.png"}, []
        for en, es in PARES:
            a, b = "docs/" + en, "docs/es/" + es
            self.assertEqual((recursos(a), enlazadas(a), suena(a)), (recursos(b), enlazadas(b), suena(b)), en)
            img |= recursos(a) | enlazadas(a)
            mp3 += suena(a)
        self.assertEqual(set(os.listdir(os.path.join(DOCS, "imagenes"))), img)
        self.assertEqual(sorted(os.listdir(os.path.join(DOCS, "audio"))), sorted(mp3))
        self.assertEqual(sorted(mp3), sorted(p[0] + ".mp3" for p in F.PISTAS.values()))


class LoQueDiceLaRom(unittest.TestCase):
    def test_cada_texto_traducido_en_las_dos_paginas(self):
        es, en = lee_texto("docs/es/LOS-TEXTOS.md").splitlines(), lee_texto("docs/THE-TEXTS.md").splitlines()
        for n, e, i in F.TEXTOS:
            self.assertIn("| %s | %s |" % (n, e), es)
            self.assertIn("| %s | %s |" % (n, i), en)

    def test_los_36_hoyos_con_su_par_y_sus_metros(self):
        fs = [F.ficha(c, h) for c in (0, 1) for h in range(18)]
        for ruta in ("docs/es/LOS-HOYOS.md", "docs/THE-HOLES.md"):
            t = lee_texto(ruta)
            self.assertEqual([(int(a), int(b)) for a, b in re.findall(r"par (\d), (\d+) m", t)], [(f["par"], f["metros"]) for f in fs])
            self.assertEqual(re.findall(r"imagenes/(\w+_\d\d)\.png\)\]", t), ["%s_%02d" % (n, i + 1) for n in ("este", "oeste") for i in range(18)])

    def test_los_golfistas(self):
        for ruta in ("docs/es/EL-TORNEO.md", "docs/THE-TOURNAMENT.md"):
            t = lee_texto(ruta)
            for i in range(10):
                self.assertIn("| %d | %s |" % (9 - i, ", ".join(F.golfistas()[10 * i:10 * i + 10])), t)


def etiquetas():
    """nombre -> direccion de cada etiqueta de los listados (la de la primera linea de debajo)."""
    out = {}
    for b in range(8):
        filas = lee_texto(asm(b)).splitlines()
        for i, fila in enumerate(filas):
            m = re.match(r"^(?:DATA_)?([a-z][a-z0-9_]*):", fila)
            if m:
                for sig in filas[i + 1:i + 6]:
                    d = re.search(r";\s*([0-9a-f]{4})\b", sig)
                    if d and not sig.startswith(";"):
                        out[m[1]] = int(d[1], 16)
                        break
    return out


class LasDirecciones(unittest.TestCase):
    def test_cada_rutina_nombrada_esta_donde_dice_la_web(self):
        et, vistas = etiquetas(), 0
        for f in paginas():
            for nombre, dire in re.findall(r"`([a-z][a-z0-9_]*)`,? \(?(0x[0-9A-F]{4})", lee_texto(f)):
                vistas += 1
                self.assertEqual(et.get(nombre), int(dire, 16), "%s: %s %s" % (f, nombre, dire))
        self.assertGreater(vistas, 25)


if __name__ == "__main__":
    unittest.main()
