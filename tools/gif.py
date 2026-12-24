"""Un GIF con la duracion de cada imagen, al ritmo del MSX."""


class Gif:
    """Imagenes con su duracion; las iguales seguidas se juntan en una."""

    def __init__(self, ms=1000.0 / 60):
        self.ms = ms
        self.imgs, self.durs, self.ultima = [], [], None

    def pon(self, im, cuadros=1):
        b = im.tobytes()
        if b == self.ultima:
            self.durs[-1] += self.ms * cuadros
            return
        self.ultima = b
        self.imgs.append(im.copy())
        self.durs.append(self.ms * cuadros)

    def __len__(self):
        return len(self.imgs)

    def guarda(self, ruta, tope_ms=None, transparente=False):
        """transparente: el color 0 sin pintar (y cada imagen borra la anterior: disposal 2)."""
        durs = [min(d, tope_ms) if tope_ms else d for d in self.durs]
        # el GIF cuenta en centesimas: se reparte el redondeo para no derivar
        out, acum, hecho = [], 0.0, 0
        for d in durs:
            acum += d
            v = int(round(acum / 10.0)) * 10 - hecho
            out.append(max(v, 20))
            hecho += out[-1]
        extra = {"transparency": 0, "disposal": 2} if transparente else {"disposal": 1}
        self.imgs[0].save(ruta, save_all=True, append_images=self.imgs[1:],
                          duration=out, loop=0, optimize=False, **extra)
