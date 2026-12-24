# El sonido

Solo usa el chip de sonido del MSX, el PSG. Los MP3 salen de ejecutar el motor del cartucho en nuestro emulador y sintetizar lo que escribe (`tools/sonidos.py`). No están grabados de un MSX.

## Las músicas

| | |
|---|---|
| La portada | <audio controls src="../audio/portada.mp3"></audio> |
| HOLE OUT, al acabar los 18 hoyos | <audio controls src="../audio/fin_de_dia.mp3"></audio> |
| El campeón del torneo | <audio controls src="../audio/campeon.mp3"></audio> |
| Un birdie | <audio controls src="../audio/birdie.mp3"></audio> |
| Un eagle, un albatros o un hoyo en uno | <audio controls src="../audio/eagle.mp3"></audio> |

La del campeón no acaba: aquí da una vuelta entera. Mientras se juega no hay música.

## Los efectos

| | |
|---|---|
| Golpe con una madera | <audio controls src="../audio/madera.mp3"></audio> |
| Con una madera, con algo de efecto hacia atrás | <audio controls src="../audio/madera_efecto.mp3"></audio> |
| Con una madera, con mucho efecto hacia atrás | <audio controls src="../audio/madera_borde.mp3"></audio> |
| Golpe con un hierro | <audio controls src="../audio/hierro.mp3"></audio> |
| Con un hierro, con algo de efecto hacia atrás | <audio controls src="../audio/hierro_efecto.mp3"></audio> |
| Con un hierro, con mucho efecto hacia atrás | <audio controls src="../audio/hierro_borde.mp3"></audio> |
| Golpe desde la arena | <audio controls src="../audio/bunker.mp3"></audio> |
| Golpe con el putter | <audio controls src="../audio/putter.mp3"></audio> |
| La bola bota | <audio controls src="../audio/bote.mp3"></audio> |
| La bola se clava en la arena | <audio controls src="../audio/arena.mp3"></audio> |
| Cae al agua | <audio controls src="../audio/agua.mp3"></audio> |
| Le da a un árbol | <audio controls src="../audio/arbol.mp3"></audio> |
| Pasa rozando el agujero | <audio controls src="../audio/borde.mp3"></audio> |
| Entra | <audio controls src="../audio/dentro.mp3"></audio> |

Mientras la bola vuela hay además un silbido, que sube con ella. No está en ninguna partitura: sale de la altura, cuadro a cuadro (`silbido`, 0x4CC9).

## Lo que no suena

| | |
|---|---|
| No lo pide nadie | <audio controls src="../audio/sin_uso.mp3"></audio> |

El motor puede tocar una música de fondo por debajo de los efectos, con su propio juego de registros. Pero **un salto la deja fuera siempre** (0x4CA2), y ninguna pista está marcada para sonar así.
