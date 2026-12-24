# Por dentro

## Rehacer las ROM

Las imágenes no se distribuyen. Con las dos en la raíz, `holeinonespecial.rom` (sha1 `facb9677...`) y `holeinonespecial_a.rom` (sha1 `3837d3a7...`):

    make comprueba    # el sha256 de las dos
    make              # trazado, listados, reensamblado de las dos y comprobaciones
    make test         # las pruebas (las del juego necesitan gcc)
    make imagenes     # lo que se dibuja desde los datos (necesita PIL)
    make gif          # los GIF, jugados en el emulador
    make musica       # los MP3
    make web          # las páginas, con Jekyll

`make verify` reensambla cada banco y monta las dos ROM. `make sanity` comprueba lo que el reensamblado no ve: que ningún byte se queda sin asignar.

## Las cifras

| | |
|---|---|
| bytes de código máquina | 20.620 |
| bytes de datos, con nombre | 110.452 |
| bytes sin identificar | 0 |
| instrucciones | 10.635 |
| instrucciones comentadas | 5.169 (48,6 %) |
| rutinas y etiquetas | 1.264 |

Son las de la versión base. La otra lleva también su listado de los bancos 0, 1, 2 y 7; los otros cuatro son idénticos.

## Los bancos

Es un MegaROM de 128 KB, en ocho bancos de 16 KB. El 0 está siempre en 0x8000. Los demás se turnan en 0x4000, escribiendo su número en 0x6000 (`pon_banco`, 0x9837).

| banco | qué hay |
|---|---|
| 0 | el bucle, el campo, la física y el vídeo |
| 1 | las tarjetas, el torneo, los nombres y el ordenador; los dibujos del marcador |
| 2 | la portada, el final y el sonido |
| 3 y 4 | las casillas de EAST y de WEST |
| 5 | el green de cerca, las tablas y la golfista |
| 6 | los 18 hoyos de EAST y los seis greens |
| 7 | los 18 de WEST, y qué suelo es cada casilla |

## Cómo se guarda un hoyo

Son filas de 21 casillas, 27 o 39. Cada byte se guarda **comparado con el de la fila de arriba**, así que donde no cambia nada hay ceros. Y los ceros seguidos ocupan un byte (`despliega`, 0x902C). Los dibujos van igual, con filas de 128 puntos. Los 36 hoyos ocupan 23.023 bytes; sueltos serían 26.964.

## La física

La bola lleva tres velocidades, a lo ancho, a lo alto y hacia arriba, y se mueve un paso por cuadro (`bola_avanza`, 0xAF05):

- La fuerza sale de la barra, del palo y del suelo. El ángulo del palo la reparte entre adelante y arriba: la madera 1 es la más tendida y el SW, el más de pie.
- En el aire la bola se frena un poco cada cuadro, y el viento la empuja **más cuanto más alta va**.
- Al botar pierde tres cuartas partes de lo que traía. En la arena se clava, y en el agua se acabó.
- Rodando la frenan el suelo y la cuesta, y ahí el efecto se nota cuatro veces más.

No hay multiplicaciones en el Z80: usa tablas de cuadrados, senos y ángulos que monta al arrancar (`monta_tablas`, 0xB993). Son las mismas ideas, y a veces las mismas instrucciones, que en [el cartucho de 1984](https://antxiko.github.io/HoleInOne-disassembly/es/).

## Qué hay debajo de la bola

El suelo no sale del color. Cada casilla tiene un número: calle, rough, arena, agua... o que tiene de todo, y entonces hay una tabla con 4 x 4 trozos (`terreno_hoyo`, 0x6D06). Los árboles tienen copa: si la bola va a menos de 14 puntos de alto y la copa está donde se la ve, choca.

## La memoria

| dirección | qué hay |
|---|---|
| 0xC001 | los golpes de cada hoyo, cuatro días y dos jugadores |
| 0xC0DA a 0xC0ED | los golpes de ahora, a quién le toca, el palo, la fuerza y el hoyo |
| 0xC0F6 | el mapa del hoyo |
| 0xD07B | el juego, el campo y los nombres |
| 0xD0B5, 0xD250, 0xD2B4 | la clasificación, el día que tiene cada uno y lo bueno que es |
| 0xD3B0 | la cuesta, el viento y el banco puesto |
| 0xD620 a 0xD694 | la bola |
| 0xD700 | las tablas de cuentas |
| 0xDB8A | las pruebas del ordenador |

## Las herramientas

- `tools/bancos.py` traza los ocho bancos y resuelve las llamadas que cruzan de uno a otro; `tools/mkasm.py` escribe los listados con las notas de `src/`.
- `tools/formatos.py` lee los hoyos, los dibujos y las tablas; `tools/imagenes.py` los dibuja.
- `tools/maquina.c` es el emulador: un Z80, el vídeo en SCREEN 8 y el PSG. No lleva la BIOS: hace lo que el cartucho le pide, y si le pide algo que no conoce, para y lo dice.
- `tools/partida.py` juega con las teclas, y busca los golpes con la rutina de prueba del ordenador.
