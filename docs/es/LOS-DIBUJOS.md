# Los dibujos

Está en SCREEN 8: 256 colores a la vez. Todo sale de la ROM, con los colores del juego.

## La golfista

| | |
|---|---|
| ![fuerte](../imagenes/golpe_fuerte.gif) | Con fuerza |
| ![medio](../imagenes/golpe_medio.gif) | Con menos de 35 de fuerza |
| ![corto](../imagenes/golpe_corto.gif) | Con menos de 20, o con el PW y el SW |
| ![putter](../imagenes/golpe_putter.gif) | El putter |

*Las cuatro animaciones, con los tiempos de la ROM. Cambia sola según el palo y la fuerza.*

![las trece posturas](../imagenes/golfista.png)

*Las trece posturas, al doble de su tamaño. Comparten trozos: la cabeza de una sirve para otra, y por eso las trece caben en 198 casillas.*

## Los palos y el suelo

![los palos](../imagenes/palos.png)

*La madera, el hierro, el wedge, el putter y el dibujo de mirar el campo.*

![el suelo](../imagenes/suelos.png)

*Donde está la bola: la calle, el tee, el rough, la arena, el agua, fuera, un hueco sin usar, el green y el agujero.*

## La pantalla

No usa los sprites del MSX. La bola, la mira y la bandera se pintan encima del campo, guardando antes lo que tapan, con el copiador del procesador de vídeo (`tapa_y_dibujo`, 0x95D0). Para que la bola no parpadee mientras vuela, el programa espera a que el haz pase por debajo antes de borrarla (`pon_linea_de_corte`, 0x97EF).
