#!/usr/bin/env python3
"""Las imagenes que salen de los bytes de la ROM, sin ejecutar nada: los 36 hoyos, los seis greens de cerca, la golfista, y los
dibujos del marcador.

Uso: imagenes.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

try:
    from PIL import Image
except ImportError:                  # los tests solo usan puntos()
    Image = None


def puntos(casillas, ancho, hoja, calado=None):
    """Casillas en filas de `ancho`, con los dibujos de esa hoja: un byte por punto, fila a fila."""
    alto = len(casillas) // ancho
    o = bytearray(ancho * 8 * alto * 8)
    for i, c in enumerate(casillas):
        for y in range(8):
            a = (c >> 5) * 2048 + y * 256 + (c & 31) * 8
            b = (i // ancho * 8 + y) * ancho * 8 + i % ancho * 8
            o[b:b + 8] = hoja[a:a + 8]
    return bytes(o)


def imagen(p, ancho, z=1):
    im = Image.frombytes("P", (ancho, len(p) // ancho), p)
    im.putpalette([c for v in range(256) for c in F.color(v)])
    return im.resize((im.width * z, im.height * z), 0) if z > 1 else im


_HOJAS = {}


def hoja(n):
    if n not in _HOJAS:
        _HOJAS[n] = F.hoja(n)[0]
    return _HOJAS[n]


def hoyo(campo, h):
    return puntos(b"".join(F.mapa(campo, h)[0]), 21, hoja(2 * campo))


def green(g):
    return puntos(b"".join(F.green(g)[0]), 21, hoja(7))


def postura(n):
    """Uno de los 13 dibujos de la golfista: 8 x 7 casillas."""
    b, _, _ = F.SITIO["t_golfista"]
    a = F.TW("t_golfista", n)
    return puntos(F.B(b, a, 56), 8, hoja(3))


def fila(ims, hueco=6, fondo=(40, 40, 48)):
    o = Image.new("RGB", (sum(i.width + hueco for i in ims) + hueco, max(i.height for i in ims) + 2 * hueco), fondo)
    x = hueco
    for i in ims:
        o.paste(i.convert("RGB"), (x, hueco))
        x += i.width + hueco
    return o


def cuatro(nombre, n, h=4, z=2):
    """Los dibujos de 2 x 2 casillas de una tabla."""
    return [imagen(puntos(F.T(nombre, 4 * i, 4), 2, hoja(h)), 16, z) for i in range(n)]


def recorte(h, x, y, w, a, z=2):
    d = hoja(h)
    return imagen(b"".join(d[(y + f) * 256 + x:(y + f) * 256 + x + w] for f in range(a)), w, z)


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(im, n):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print(n + ".png", im.size)
    for c, nombre in enumerate(("este", "oeste")):
        for h in range(18):
            pon(imagen(hoyo(c, h), 168), "%s_%02d" % (nombre, h + 1))
    for g in range(6):
        pon(imagen(green(g), 168), "green_%d" % (g + 1))
    ps = [imagen(postura(i), 64, 2) for i in range(13)]
    o = Image.new("RGB", (7 * 134 + 6, 2 * 118 + 6), (40, 40, 48))
    for i, p in enumerate(ps):
        o.paste(p.convert("RGB"), (6 + i % 7 * 134, 6 + i // 7 * 118))
    pon(o, "golfista")
    pon(fila(cuatro("x_dibujos_palo", 5)), "palos")
    pon(fila(cuatro("x_dibujos_suelo", 9)), "suelos")
    b, a, _ = F.SITIO["p_felicitacion_vieja"]
    pon(imagen(puntos(F.B(b, a, 30 * 18), 30, hoja(5)), 240), "felicitacion_vieja")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "docs/imagenes")
