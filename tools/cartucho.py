"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho, medido en los bytes de la ROM.

MegaROM ASCII de 16 KB, 128 KB, 8 bancos. El banco 0 esta siempre en 0x8000 (al encender esta ademas en 0x4000, y ahi
empieza INIT); el de 0x4000 se cambia escribiendo en 0x6000, casi siempre por b00:9837 (A = banco).

Hay dos versiones buenas. VER (variable de entorno) elige: vacia, la base; "a", la otra. La otra solo cambia en los bancos
0, 1, 2 y 7: los otros cuatro son los mismos bytes y llevan el mismo listado.
"""
import os

VER = os.environ.get("VER", "")
PRE = "a_" if VER == "a" else ""
ROM = "holeinonespecial_a.rom" if VER == "a" else "holeinonespecial.rom"
PRE_ASM = "holeinonespecial_" + PRE
TAM = 0x4000
BANCOS = list(range(8))
PROPIOS = [0, 1, 2, 7] if VER == "a" else BANCOS       # los que llevan listado propio
ORG = {b: 0x8000 if b == 0 else 0x4000 for b in BANCOS}


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {nombre(b): (b * TAM, TAM, ORG[b]) for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]
REGISTRO = {0x6000: 0x4000}
PON_BANCO = 0x9755 if VER == "a" else 0x9837        # A = banco de la ventana 0x4000

# El banco que hay en una ventana si la rutina que salta no lo pone ella: modulo -> {ventana: banco}.
CASA = {"b00": {0x4000: 1}}

# (modulo, pc de la llamada) -> banco, donde la busqueda hacia atras no vale.
BANCO_A_MANO = {("b00", 0xB75C): 7, ("b00", 0xB766): 7}      # el `ld a,7 / call 9837` esta en 0xB73D, antes del salto

# Rutinas que ponen un banco y vuelven con el puesto: (modulo, destino) -> {ventana: banco}
PONEN = {}

# Tablas de saltos: (modulo, tabla, entradas)
TABLAS = [("b00", 0xB062, 4), ("b01", 0x5426, 5)]     # el terreno; la opcion de la pantalla de los nombres
DESPACHA = {}
# Rutinas de texto: modulo -> {rutina: bytes de cabecera}
CADENAS = {}
CIEGOS_SIN_DESTINO = {}

if VER == "a":                                     # las mismas, en su sitio de la otra version (tools/pasa_a.py las casa)
    BANCO_A_MANO = {("b00", 0xB641): 7, ("b00", 0xB64B): 7}
    TABLAS = [("b00", 0xAF42, 4), ("b01", 0x53A9, 5)]

if __name__ == "__main__":
    import sys
    if len(sys.argv) == 3 and sys.argv[1] == "org":
        print("%#06x" % MODULOS["b" + sys.argv[2].upper()][2])
    if len(sys.argv) == 3 and sys.argv[1] == "parte":
        for pre, rom in (("", "holeinonespecial.rom"), ("a_", "holeinonespecial_a.rom")):
            with open(rom, "rb") as f:
                d = f.read()
            for b in BANCOS:
                with open("%s/%sb%02X.bin" % (sys.argv[2], pre, b), "wb") as f:
                    f.write(d[b * TAM:(b + 1) * TAM])
