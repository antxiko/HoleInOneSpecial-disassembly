#!/usr/bin/env python3
"""El cartucho ejecutado: tools/maquina.c compilado y manejado con ctypes. Todo lo que se ve y se oye sale de la ROM.

Una direccion de la ventana 0x4000 lleva el banco delante: 0x14454 es b01:4454. VER=a ejecuta la otra version.
"""
import ctypes as ct
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FUENTE, DLL = os.path.join(AQUI, "maquina.c"), os.path.join(RAIZ, "work", "maquina.dll")
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
# (fila, bit) de la matriz del teclado
TECLAS = {"espacio": (8, 0), "home": (8, 1), "ins": (8, 2), "del": (8, 3), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6),
          "derecha": (8, 7), "graph": (6, 2), "f1": (6, 5), "stop": (7, 4), "bs": (7, 5), "select": (7, 6), "return": (7, 7)}
DIRECCION = {"arriba": 1, "derecha": 3, "abajo": 5, "izquierda": 7}


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class Special:
    def __init__(self, teclas=()):
        """teclas: las pulsadas al encender."""
        if not os.path.exists(DLL) or os.path.getmtime(DLL) < os.path.getmtime(FUENTE):
            subprocess.check_call([GCC, "-O2", "-shared", "-static", "-o", DLL, FUENTE],
                                  env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)              # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)        # noqa: E731
        self.mem = v("ram", ct.c_uint8 * 65536)
        self.vram = v("vram", ct.c_uint8 * 131072)
        self.vr = v("vr", ct.c_uint8 * 64)
        self.psg = v("psg", ct.c_uint8 * 16)
        self.teclas = v("teclas", ct.c_uint8 * 16)
        self.stick, self.boton = v("stick", ct.c_int * 3), v("boton", ct.c_int * 5)
        self.cola, self._nc = v("cola", ct.c_uint8 * 256), v("n_cola", ct.c_int)
        self.banco = v("banco", ct.c_int * 4)
        self.z = v("z", Z)
        self._paradas, self._np = v("paradas", ct.c_int * 64), v("n_paradas", ct.c_int)
        self._parado, self._mal = v("parado", ct.c_int), v("desconocida", ct.c_int)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        ct.memmove(v("rom", ct.c_uint8 * 131072), F.ROM, 131072)
        d.prepara()
        for x in (self.stick, self.boton):
            for i in range(len(x)):
                x[i] = 0
        self.cada = None
        self.tecla(*teclas)

    @property
    def cuadro(self):
        return self._cuadro.value

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def corre(self, n=1):
        """n cuadros del MSX. Si hay self.cada, la llama en cada uno."""
        self._np.value = 0
        for _ in range(n if self.cada else 1):
            self.d.corre(1 if self.cada else n)
            self._mira()
            if self.cada:
                self.cada(self)

    def _mira(self):
        if self._mal.value >= 0:
            raise RuntimeError("no se lo que es: %X (pc %04X, banco %X, cuadro %d)" % (self._mal.value, self.z.pc, self.banco[0], self.cuadro))

    def hasta(self, *dirs, tope=6000):
        """Corre hasta que el programa pase por una de esas direcciones; devuelve cual."""
        fin = self.cuadro + tope
        while True:
            for i, a in enumerate(dirs):
                self._paradas[i] = a
            self._np.value = len(dirs)
            antes = self.cuadro
            self.d.corre(1 if self.cada else tope)
            self._np.value = 0
            self._mira()
            if self.cada and self.cuadro != antes:
                self.cada(self)
            if self._parado.value > 0:
                return self._parado.value
            if self.cuadro >= fin:
                raise RuntimeError("no llega a %s en %d cuadros (pc %04X, banco %d)" % ([hex(x) for x in dirs], tope, self.z.pc, self.banco[0]))

    def tecla(self, *que):
        """Esas teclas apretadas, y ninguna mas. Las flechas y la barra tambien las ve la BIOS (GTSTCK y GTTRIG)."""
        for i in range(16):
            self.teclas[i] = 0xFF
        self.stick[0], self.boton[0] = 0, int("espacio" in que)
        for q in que:
            f, b = TECLAS[q]
            self.teclas[f] &= ~(1 << b) & 0xFF
            if q in DIRECCION:
                self.stick[0] = DIRECCION[q]

    def pulsa(self, *que, cuadros=3, suelta=4):
        """Aprieta y suelta."""
        self.tecla(*que)
        self.corre(cuadros)
        self.tecla()
        self.corre(suelta)

    def escribe(self, texto, cuadros=6):
        """Letras para CHGET, una a una."""
        for ch in texto:
            self.cola[self._nc.value] = ord(ch)
            self._nc.value += 1
            self.corre(cuadros)

    def guarda(self):
        """El estado entero, para volver a el con trae()."""
        b = (ct.c_uint8 * self.d.estado(None, 0))()
        self.d.estado(b, 1)
        return b

    def trae(self, b):
        self.d.estado(b, 2)
        return self

    def puntos(self):
        b = (ct.c_uint8 * (256 * 212))()
        self.d.pantalla(b)
        return bytes(b)

    def foto(self):
        from PIL import Image
        im = Image.frombytes("P", (256, 212), self.puntos())
        im.putpalette([c for v in range(256) for c in F.color(v)])
        return im

    def sonidos(self):
        """[(ciclo, registro, valor)] del PSG desde la ultima vez."""
        n = self._ns.value
        out = [(self._sont[i], self._son[i] >> 8 & 255, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return out
