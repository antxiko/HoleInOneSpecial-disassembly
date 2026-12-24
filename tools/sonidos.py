#!/usr/bin/env python3
"""Los sonidos, sacados ejecutando el motor del cartucho en tools/maquina.c: se pide cada pista a su rutina (0x984B) y lo que
escribe en el PSG va a tools/psg_sintesis.py.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402


def captura(n, tope=6000):
    """Las escrituras al PSG, cuadro a cuadro, hasta que la pista acaba (0xD337 a 0) o vuelve a empezar; y desde donde."""
    from partida import Partida
    g = Partida()
    m, z = g.mem, g.z
    g.portada()
    m[0xE000], m[0xE001] = 0x18, 0xFE                          # un `jr` a si mismo, para que solo corra la interrupcion

    def pide(p):
        z.pc, z.a, z.sp = F_SUENA, p, 0xF100
        m[0xF100], m[0xF101] = 0x00, 0xE0
        z.iff = 2
    m[0xD68C] = 0                                              # sin el silbido de la bola
    pide(0)
    g.corre(5)
    m[0xD338] = 0xFF
    g.sonidos()
    pide(n)
    out, acabada, visto = [], None, {}
    while acabada is None or len(out) < acabada + 20:
        g.corre(1)
        out.append([(r, v) for _, r, v in g.sonidos()])
        if acabada is None and len(out) > 3 and m[0xD337] == 0:
            acabada = len(out)
        # una musica que vuelve a empezar: el mismo punto de la partitura, con la pila y los registros iguales
        k = bytes(m[0xD333:0xD338]) + bytes(m[a] for a in range(0xD358 - 9, 0xD358)) + bytes(m[0xD360:0xD370])
        if acabada is None and k in visto:
            return out, visto[k]
        visto[k] = len(out)
        assert len(out) < tope, n
    return out, None


F_SUENA = F.L("suena")


def mp3s(carpeta):
    import psg_sintesis as ps
    os.makedirs(carpeta, exist_ok=True)
    for n, (nombre, es, _) in F.PISTAS.items():
        c, vuelta = captura(n)
        assert not ps.sonido_mudo(c), n
        c, fundido = ps.desarrolla(c, vuelta)
        ps.a_mp3(ps.sintetiza(c, 60), os.path.join(carpeta, nombre + ".mp3"), fundido)
        print(n, nombre, len(c), "cuadros, %.2f s" % (len(c) / 60), "" if vuelta is None else "vuelve al cuadro %d" % vuelta, flush=True)


if __name__ == "__main__":
    mp3s(sys.argv[1] if len(sys.argv) > 1 else "docs/audio")
