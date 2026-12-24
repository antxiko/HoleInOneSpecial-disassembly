"""Las variables de este cartucho, con nombre: las usa tools/anota.py para comentar cada instruccion que las toca."""
import re

VARIABLES = {
    0xC000: "que dia ensena la tabla", 0xC001: "golpes del 1: cuatro dias de 18 hoyos", 0xC049: "golpes del 2: cuatro dias de 18 hoyos",
    0xC091: "el par de los 18 hoyos, cuatro veces", 0xC0DA: "golpes del 1 en este hoyo", 0xC0DB: "golpes del 2 en este hoyo",
    0xC0DC: "jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel", 0xC0DD: "a quien le toca: 0 o 1", 0xC0DE: "el palo del 1", 0xC0DF: "el palo del 2",
    0xC0E0: "el palo", 0xC0E1: "la potencia, de 0 a 47", 0xC0E4: "si se ve el green de cerca", 0xC0EA: "si el hoyo es alto (39 filas) o no (27)",
    0xC0EB: "la linea que se ve arriba", 0xC0ED: "el hoyo, de 0 a 17", 0xC0F2: "por que fila va el mapa", 0xC0F6: "el mapa del hoyo, en filas de 21",
    0xC1F2: "el mapa del hoyo, desde la fila 12", 0xC32D: "el mapa, la ultima fila de un hoyo corto", 0xC429: "el puerto del VDP", 0xC42A: "el puerto de escribir del VDP",
    0xC42B: "orden del VDP: X de origen", 0xC42D: "orden: Y de origen", 0xC42F: "orden: X de destino", 0xC431: "orden: Y de destino", 0xC433: "orden: ancho",
    0xC435: "orden: alto", 0xC437: "orden: color", 0xC438: "orden: hacia donde", 0xC439: "orden: cual", 0xC43A: "donde se despliega una pantalla o un dibujo",
    0xCC3A: "de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras", 0xCC3B: "X del dibujo suelto", 0xCC3C: "Y del dibujo suelto",
    0xCC3D: "ha pasado un cuadro", 0xCC3E: "lo que hay puesto de la golfista", 0xCC76: "donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro",
    0xCC77: "opcion del menu", 0xCC78: "la tecla de antes", 0xCC79: "por donde va el texto de la portada", 0xCC7B: "el texto de la portada, desplegado",
    0xD07B: "juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias", 0xD07C: "campo: 0 EAST, 1 WEST", 0xD07D: "nombre del 1", 0xD08C: "nombre del 2",
    0xD09D: "linea en la que se corta la pantalla", 0xD0A3: "suma de los primeros nueve", 0xD0A5: "suma de los segundos nueve", 0xD0AB: "handicap del 1", 0xD0AC: "handicap del 2",
    0xD0AD: "de quien es la ventaja", 0xD0AE: "lo que ha sacado en el hoyo", 0xD0AF: "hoyos de ventaja", 0xD0B3: "quien gano el ultimo hoyo", 0xD0B4: "hoyos ganados",
    0xD0B5: "la clasificacion: que golfista va en cada puesto", 0xD0E6: "la clasificacion: el puesto 50", 0xD11A: "en que orden salen los golfistas", 0xD17F: "que golfista lleva el ordenador",
    0xD180: "cuantos golfistas, menos uno", 0xD181: "lo del 1 cada dia, contra el par", 0xD250: "el dia que tiene cada golfista, al azar de 0 a 7", 0xD2B4: "lo bueno que es cada golfista, de 9 a 0",
    0xD318: "el par del hoyo, menos 4", 0xD319: "el hoyo que se reparte", 0xD31A: "el azar", 0xD31B: "el azar, la otra mitad", 0xD31E: "primera linea de la tabla que se ve", 0xD31F: "contra el ordenador",
    0xD320: "total del torneo del 1", 0xD322: "total del torneo del 2", 0xD324: "quien ha pasado el corte", 0xD326: "el dia del torneo", 0xD327: "en el desempate",
    0xD328: "en que paso del golpe se esta", 0xD329: "si es la demostracion", 0xD32A: "donde esta pintada la bola del 1", 0xD32C: "sitio de la bola del 1", 0xD32E: "sitio de la bola del 2",
    0xD330: "donde se guarda el fondo", 0xD331: "donde se guarda el fondo, el byte alto", 0xD3B0: "la cuesta del green: hacia donde y cuanta", 0xD3B1: "el viento: rumbo y fuerza", 0xD3B2: "hacia donde va cambiando el viento",
    0xD3B3: "donde esta pintada la mira", 0xD3B5: "el banco que hay en 0x4000", 0xD3B6: "dentro de la interrupcion", 0xD3B7: "si se han escrito los nombres", 0xD3B8: "la forma del green, de 1 a 6", 0xD3B9: "el mapa del green, de cerca",
    0xD5F1: "si esta puesta la mira", 0xD5F2: "si esta puesta la bandera del 2", 0xD5F3: "si esta puesta la marca del efecto", 0xD5F4: "cuadros hasta que cambie el viento",
    0xD5F5: "lo del 1 contra el par, o sus hoyos", 0xD5F6: "lo del 1 contra el par, el signo", 0xD5F7: "lo del 2 contra el par, o sus hoyos", 0xD5F8: "lo del 2 contra el par, el signo", 0xD5F9: "donde esta la bola del 1", 0xD5FA: "donde esta la bola del 2",
    0xD5FB: "los palos que lleva el 1", 0xD5FC: "los palos que lleva el 1", 0xD5FF: "los palos que lleva el 1, desde el quinto", 0xD60C: "los palos del 2, uno antes", 0xD60D: "los palos que lleva el 2",
    0xD61F: "la bola: 0 preparada, 1 en marcha, 2 parada", 0xD620: "la bola: X, tres bytes", 0xD621: "la bola: X", 0xD622: "la bola: X, en puntos", 0xD623: "la bola: Y, cuatro bytes", 0xD624: "la bola: Y", 0xD625: "la bola: Y, en puntos",
    0xD626: "la bola: Y, el byte alto", 0xD627: "la bola: altura, cuatro bytes", 0xD628: "la bola: altura", 0xD629: "la bola: altura, en puntos", 0xD62A: "la bola: altura, el signo", 0xD62B: "la bola del 1, guardada", 0xD636: "la bola del 2, guardada",
    0xD63D: "la altura de la del 2", 0xD63F: "la altura de la del 2", 0xD641: "donde estaba antes del golpe", 0xD648: "velocidad a lo ancho", 0xD649: "velocidad a lo ancho", 0xD64B: "velocidad a lo alto", 0xD64C: "velocidad a lo alto", 0xD64D: "velocidad a lo alto, el signo",
    0xD64E: "velocidad hacia arriba", 0xD650: "velocidad hacia arriba", 0xD651: "velocidad hacia arriba, el signo", 0xD652: "fuerza del golpe", 0xD654: "hacia donde", 0xD655: "el efecto a los lados", 0xD656: "el efecto hacia atras",
    0xD657: "el ultimo sitio bueno", 0xD65D: "sitio en el que se vio", 0xD65E: "sitio en el que se vio", 0xD65F: "sitio en el que se vio el 2", 0xD661: "si el 1 ha acabado el hoyo", 0xD662: "si el 2 ha acabado el hoyo", 0xD663: "hasta que Y llega el campo",
    0xD665: "cuenta de paso", 0xD666: "cuenta de paso", 0xD667: "cuenta de paso", 0xD669: "en que hoyo se empieza", 0xD66A: "fuerza del golpe", 0xD66B: "lo mas cerca que ha pasado del hoyo", 0xD66C: "lo que ha corrido el campo hacia abajo", 0xD66D: "la tecla de antes",
    0xD66E: "la barra del efecto", 0xD66F: "hacia donde va el efecto", 0xD670: "la marca del efecto: X", 0xD671: "la marca del efecto: Y", 0xD672: "si la barra baja", 0xD673: "si es el putter", 0xD674: "el ultimo sitio bueno: Y, el byte alto",
    0xD675: "si le ha dado a un arbol", 0xD676: "lo que hay debajo de la bola", 0xD677: "lo que habia debajo", 0xD678: "lo que habia debajo, apartado", 0xD679: "si esta en el aire", 0xD67A: "apartado", 0xD67B: "apartado", 0xD67C: "si ha dado en el borde del hoyo", 0xD67D: "si el 2 lo lleva ya el ordenador",
    0xD67E: "si se ha vuelto atras", 0xD67F: "el dia que hace: 0, 1 o 2", 0xD680: "donde esta pintada la marca", 0xD682: "que campo toca en la demostracion", 0xD683: "si esta pintada la bola del 1", 0xD684: "si esta pintada la bola del 2", 0xD685: "el agujero en el green: X", 0xD686: "el agujero en el green: Y",
    0xD687: "el green en el hoyo: X", 0xD688: "el green en el hoyo: Y", 0xD689: "el tee: X", 0xD68A: "el tee: Y", 0xD68C: "si la bola suena al volar", 0xD68D: "si el golpe es de prueba, sin pintarlo", 0xD68E: "el agujero en el hoyo: X", 0xD68F: "el agujero en el hoyo: Y",
    0xD690: "linea de la hoja que se escribe", 0xD692: "donde esta pintada la bola del 2", 0xD693: "donde esta pintada la bola del 2", 0xD694: "si se acaba de ver el green de cerca",
    0xD700: "los cuadrados, la parte baja", 0xD900: "el seno", 0xDA00: "los arcotangentes", 0xDB00: "la fila de antes, para el xor", 0xDB80: "ancho de la fila", 0xDB81: "de donde se lee", 0xDB82: "de donde se lee", 0xDB83: "adonde va",
    0xDB85: "filas que faltan", 0xDB86: "si se salta media linea", 0xDB87: "por donde va la hoja", 0xDB88: "por donde va la hoja", 0xDB89: "que trozo de la hoja", 0xDB8A: "pruebas que le quedan al ordenador", 0xDB8B: "adonde apunta: X", 0xDB8C: "adonde apunta: Y",
    0xDB8D: "adonde apunta: Y, alto", 0xDB8E: "a que distancia le vale", 0xDB8F: "si la distancia va entre cuatro", 0xDB90: "el rumbo que prueba", 0xDB91: "el palo que prueba", 0xDB92: "la potencia que prueba", 0xDB93: "la distancia al objetivo", 0xDB95: "lo que da el palo por punto de potencia",
    0xDB96: "y las centesimas", 0xDB97: "las centesimas que lleva", 0xDB98: "donde ha caido la prueba: X", 0xDB99: "donde ha caido la prueba: Y", 0xDB9B: "que habia donde ha caido", 0xDB9C: "lo de la mejor prueba", 0xDB9D: "a que distancia quedo la mejor", 0xDB9F: "el rumbo de la prueba",
    0xDBA0: "el rumbo de la mejor", 0xDBA1: "el palo de la prueba", 0xDBA2: "el palo de la mejor", 0xDBA3: "la potencia de la prueba", 0xDBA4: "la potencia de la mejor", 0xDBA5: "veces que baila la barra del ordenador", 0xDBA6: "lo de cada golfista hoy",
    0xDC72: "el total de cada golfista", 0xDD3A: "el total del 1, sin el handicap", 0xDD3C: "el total del 2, sin el handicap", 0xDD43: "ha pasado por la linea del corte", 0xDD44: "si se corta la pantalla", 0xDD45: "pruebas malas seguidas", 0xDD46: "el rumbo de partida", 0xDD47: "cuanto se aparta",
    0xD332: "la pista que suena", 0xD333: "efecto: por donde va", 0xD335: "efecto: su pila", 0xD337: "efecto: cuadros que le quedan", 0xD338: "efecto: lo que manda", 0xD339: "cuadros de un tiempo", 0xD358: "que juego de registros se toca", 0xD359: "que canales coge el efecto",
    0xD35A: "la musica de fondo", 0xD35B: "fondo: por donde va", 0xD35D: "fondo: su pila", 0xD35F: "fondo: cuadros", 0xD360: "registros del PSG del efecto", 0xD367: "mezclador del efecto", 0xD370: "registros del PSG del fondo", 0xD377: "mezclador del fondo", 0xD378: "volumen del fondo", 0xD379: "volumen del fondo, el segundo canal",
    0xD36D: "forma de la envolvente del efecto", 0xD37D: "forma de la envolvente del fondo", 0xD380: "lo que se manda al PSG", 0xD387: "el mezclador que se manda", 0xD388: "el volumen que se manda", 0xD38A: "el ultimo que se manda", 0xD3AE: "cuenta de cuadros",
    0xF380: "la pila", 0xF3DB: "el clic de las teclas", 0xF3DF: "copia de R#0", 0xF3E0: "copia de R#1", 0xF3EB: "color del borde", 0xFC9E: "JIFFY, de semilla del azar", 0xFCC1: "si la ranura esta expandida", 0xFD9A: "H.KEYI", 0xFD9B: "H.KEYI: la ranura", 0xFD9C: "H.KEYI: la direccion",
    0xFD9F: "H.TIMI", 0xFDA0: "H.TIMI: la ranura", 0xFDA1: "H.TIMI: la direccion", 0xFFE7: "copia de R#8", 0x6000: "el banco de 0x4000",
}
_SUELO = {0: "calle", 1: "el tee", 2: "rough", 3: "arena", 4: "agua", 5: "fuera de limites", 6: "un arbol", 7: "el green", 8: "dentro"}
_SINO = {0: "sin poner", 1: "puesta"}
# lo que quiere decir cada valor de una variable
VALORES = {
    0xCC76: _SUELO, 0xD676: _SUELO, 0xD677: _SUELO, 0xD5F9: _SUELO, 0xD5FA: _SUELO, 0xDB9B: _SUELO, 0xDB9C: _SUELO,
    0xC0E0: {0: "la madera 1", 6: "un hierro", 15: "el PW", 16: "el SW", 17: "el putter", 18: "mirar el campo"},
    0xD07B: {0: "por golpes", 1: "por hoyos", 2: "un torneo", 3: "un torneo de dos dias o mas", 5: "el torneo de cuatro dias"},
    0xD07C: {0: "EAST", 1: "WEST"}, 0xC0DD: {0: "juega el 1", 1: "juega el 2"}, 0xC0E4: {0: "se ve el hoyo entero", 1: "se ve el green"},
    0xC0EA: {0: "hoyo corto", 1: "hoyo alto"}, 0xD61F: {0: "por golpear", 1: "en marcha", 2: "parada"}, 0xD679: {0: "en el suelo", 1: "en el aire"},
    0xD31F: {0: "sin ordenador", 1: "contra el ordenador"}, 0xD327: {0: "no hay desempate", 1: "en el desempate"}, 0xD329: {0: "es una partida", 1: "la demostracion"},
    0xD328: {0: "presentar el hoyo", 1: "apuntar", 2: "medir la fuerza", 3: "elegir el efecto", 4: "golpear", 5: "ya golpeado"},
    0xD68D: {0: "un golpe de verdad", 1: "un golpe de prueba"}, 0xD673: {0: "no es el putter", 1: "el putter"}, 0xD675: {0: "sin arboles", 1: "dentro de un arbol", 2: "ya frenada por el arbol"},
    0xC0ED: {0x11: "el ultimo hoyo", 0x12: "ya van los 18", 0x13: "la cuenta de fin de dia"}, 0xD326: {0: "el primer dia", 1: "el segundo dia", 3: "el cuarto dia"},
    0xD67E: {0: "sigue", 1: "se ha cancelado", 2: "otra vez la barra"}, 0xCC3A: {0: "la hoja del campo", 1: "la de la golfista", 2: "la del marcador", 3: "la de las letras"},
    0xD5F1: _SINO, 0xD5F2: _SINO, 0xD5F3: _SINO, 0xD683: _SINO, 0xD684: _SINO, 0xD694: _SINO, 0xDD44: {0: "sin corte", 1: "con corte"}, 0xD68C: {0: "callada", 1: "la bola silba"},
    0xC000: {0: "el primer dia", 1: "el segundo"}, 0xC0DC: {2: "EXPERT o mas", 4: "PRO"}, 0xCC77: {0: "la primera linea", 1: "la segunda", 2: "la tercera"},
    "mando": {0: "nada", 1: "arriba", 3: "derecha", 5: "abajo", 7: "izquierda", 0xFF: "el boton", 0xFE: "GRAPH o el boton B", 0x0A: "F1"},
}
BIOS = {0x0024: "ENASLT", 0x0047: "WRTVDP", 0x005F: "CHGMOD", 0x0093: "WRTPSG", 0x009F: "CHGET", 0x00D5: "GTSTCK: 1 arriba, 3 derecha, 5 abajo, 7 izquierda", 0x00D8: "GTTRIG", 0x0138: "RSLREG", 0x0141: "SNSMAT", 0x0156: "KILBUF"}
FICHA_IX = {}
FICHA_IY = {}
RANGOS = []
VARIABLES_TRAMO = []
BITS = {0xF3DF: (None, None, None, None, "la interrupcion de linea", None, None, None)}
VDP_ORDEN = {}
_ESPERA = [("b", "%d cuadros")]
_XY = [("hl", "fila %d, columna %d"), ("a", "casilla 0x%02X")]
PARAMS = {
    "suena": [("a", "pista %d")], "k_suena": [("a", "pista %d")], "pon_banco": [("a", "banco %d")], "espera_b": _ESPERA, "espera_b_o_tecla": _ESPERA, "casilla": _XY, "k_casilla": _XY, "casilla_y_avanza": _XY,
    "tapa_y_dibujo": [("a", "dibujo 0x%02X")], "dibujo": [("a", "dibujo 0x%02X")], "letrero_del_golpe": [("a", "letrero %d")], "letrero": [("hl", "fila %d, columna %d")], "carga_hoja_en": [("a", "hoja %d"), ("b", "banco %d")],
    "modo": [("a", "SCREEN %d")], "escribe_reg": [("e", "R#%d"), ("a", None)], "correr_a": [("hl", "fila %d, columna %d")], "texto_s": [("hl", "fila %d, columna %d")], "bloque": [("hl", "fila %d, columna %d")],
}
MODISMOS = [
    [(r"push af", "guarda los registros"), (r"push bc", None), (r"push de", None), (r"push hl", None)], [(r"pop hl", "los recupera"), (r"pop de", None), (r"pop bc", None), (r"pop af", None)],
    [(r"exx", "al otro juego de registros"), (r"ld hl,.*", None)],
    [(r"ld a,002h", "S#2"), (r"out \(c\),a", None), (r"ld a,08fh", "R#15"), (r"out \(c\),a", None)],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8"), (r"add hl,hl", "x16"), (r"add hl,hl", "x32")],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8"), (r"add hl,hl", "x16")],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8")], [(r"add hl,hl", "x2"), (r"add hl,hl", "x4")],
    [(r"rlca", "x2"), (r"rlca", "x4"), (r"rlca", "x8")], [(r"rlca", "x2"), (r"rlca", "x4")],
    [(r"rra", "entre 2"), (r"rra", "entre 4"), (r"rra", "entre 8")], [(r"srl a", "entre 2"), (r"srl a", "entre 4"), (r"srl a", "entre 8")], [(r"srl b", "entre 2"), (r"srl b", "entre 4"), (r"srl b", "entre 8")],
    [(r"srl a", "entre 2"), (r"srl a", "entre 4")], [(r"srl b", "entre 2"), (r"srl b", "entre 4")], [(r"srl e", "entre 2"), (r"srl e", "entre 4")],
    [(r"srl h", "entre 2"), (r"rr l", None), (r"srl h", "entre 4"), (r"rr l", None)], [(r"sra h", "entre 2, con signo"), (r"rr l", None), (r"rr a", None)], [(r"sra h", "entre 2, con signo"), (r"rr l", None)],
    [(r"sla l", "x2"), (r"rl h", None), (r"sla l", "x4"), (r"rl h", None), (r"sla l", "x8"), (r"rl h", None)], [(r"sla l", "x2"), (r"rl h", None), (r"sla l", "x4"), (r"rl h", None)],
    [(r"rl c", "x2"), (r"rl c", "x4"), (r"rl c", "x8")], [(r"rla", "x2"), (r"rla", "x4"), (r"rla", "x8")], [(r"add a,a", "x2"), (r"add a,a", "x4"), (r"add a,a", "x8")], [(r"add a,a", "x2"), (r"add a,a", "x4")], [(r"add a,a", "x2")],
    [(r"neg", "en positivo")], [(r"inc hl", None), (r"ld d,\(hl\)", None), (r"ret", None)], [(r"ld \(hl\),000h", "a cero"), (r"ldir", "y los demas")],
    [(r"ex af,af'", "aparta A")], [(r"exx", "cambia de registros")], [(r"cp 024h", "un $ acaba el texto"), (r"ret z", None)], [(r"ldir", "copiado")], [(r"ld a,h", "¿HL = 0?"), (r"or l", None)],
    [(r"cp \(ix\+000h\)", "¿ya esta puesta?")],
]


def propio(b, ad, ins):
    return None
