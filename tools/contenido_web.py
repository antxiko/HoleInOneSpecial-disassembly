#!/usr/bin/env python3
"""EL CONTENIDO de la web de este cartucho: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.
Las cifras son las de la version base, sumando sus bancos con codigo (0, 1, 2 y 7): tools/densidad.py y tools/presupuesto.py.
"""

NOMBRE = "Hole in One Special"
EDITOR = "HAL Laboratory"
ANIO = 1987
REPOSITORIO = "https://github.com/antxiko/HoleInOneSpecial-disassembly"
SHA1 = "facb967717c21fed9b375481908aa337b3361c45"            # holeinonespecial.rom, la base
SHA1_A = "3837d3a72498caa070866d947956a2e30fb94fbe"          # holeinonespecial_a.rom

CODIGO = 20620
DATOS = 110452
RUTINAS = 1264
INSTRUCCIONES = 10635
COMENTARIOS = 5169


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Hole in One Special</em> es un cartucho de HAL Laboratory de 1987 para MSX2. Todos los derechos sobre &eacute;l "
          "siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del "
          "cartucho no se distribuye.",
    "en": "<em>Hole in One Special</em> is a 1987 HAL Laboratory cartridge for the MSX2. All rights in it remain with their "
          "holders. This is preservation, study and documentation work, and the cartridge image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Hole in One Special - desensamblado comentado",
        claim="Golf en 256 colores: dos campos y un torneo contra <b>cien golfistas</b>. Aqu&iacute; est&aacute;n <b>los 36 hoyos "
              "dibujados desde la ROM</b>, c&oacute;mo vuela la bola, c&oacute;mo juega el ordenador y todo lo que suena. Y sus "
              "secretos: <b>MOMOKO</b> y el hoyo 18, cuatro teclas para pegar m&aacute;s fuerte, y una versi&oacute;n en la que "
              "<b>el viento empujaba al rev&eacute;s</b>.",
        ficha=["HAL Laboratory - <b>(c) 1987</b>", "<b>MegaROM</b> de 128 KB", "<b>MSX2</b>, SCREEN 8", "SHA-1 <b>facb9677...</b>",
               "la otra versi&oacute;n <b>3837d3a7...</b>"],
        aviso="<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de "
              "<b>ejecutarla</b> en un emulador nuestro, manejada con las teclas.",
    ),
    "en": dict(
        titulo="Hole in One Special - commented disassembly",
        claim="Golf in 256 colours: two courses and a tournament against <b>a hundred golfers</b>. Here are <b>all 36 holes drawn "
              "from the ROM</b>, how the ball flies, how the computer plays and everything that sounds. And its secrets: "
              "<b>MOMOKO</b> and the 18th hole, four keys that hit harder, and a version where <b>the wind blew the wrong way</b>.",
        ficha=["HAL Laboratory - <b>(c) 1987</b>", "128 KB <b>MegaROM</b>", "<b>MSX2</b>, SCREEN 8", "SHA-1 <b>facb9677...</b>",
               "the other version <b>3837d3a7...</b>"],
        aviso="<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or "
              "<b>running it</b> on an emulator of ours, operated with the keys.",
    ),
}

PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "how to hit, the green, the weather and the levels", "c&oacute;mo se golpea, el green, el tiempo y los niveles"),
     ("THE-HOLES.html", "LOS-HOYOS.html", "The holes", "Los hoyos",
      "EAST and WEST, all 36", "EAST y WEST, los 36"),
     ("THE-TOURNAMENT.html", "EL-TORNEO.html", "The tournament", "El torneo",
      "how the computer and the hundred golfers play", "c&oacute;mo juegan el ordenador y los cien golfistas"),
     ("THE-GRAPHICS.html", "LOS-DIBUJOS.html", "The graphics", "Los dibujos",
      "the golfer, the clubs and the ground", "la golfista, los palos y el suelo"),
     ("THE-SOUND.html", "EL-SONIDO.html", "The sound", "El sonido",
      "the tunes and the effects, to listen to", "las m&uacute;sicas y los efectos, para o&iacute;rlos"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "everything it writes, explained", "todo lo que escribe, traducido")],
    [("SECRETS-AND-BUGS.html", "SECRETOS-Y-FALLOS.html", "Secrets and bugs", "Secretos y fallos",
      "MOMOKO, the extra power and what was left inside", "MOMOKO, la fuerza de m&aacute;s y lo que se qued&oacute; dentro"),
     ("THE-TWO-VERSIONS.html", "LAS-DOS-VERSIONES.html", "The two versions", "Las dos versiones",
      "what changed, starting with the wind", "qu&eacute; cambi&oacute;, empezando por el viento")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "the banks, how a hole is packed, the physics and the tools",
      "los bancos, c&oacute;mo se guarda un hoyo, la f&iacute;sica y las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "portada.png"
