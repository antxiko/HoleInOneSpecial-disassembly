# The graphics

It runs in SCREEN 8: 256 colours at once. Everything comes from the ROM, in the game's own colours.

## The golfer

| | |
|---|---|
| ![strong](imagenes/golpe_fuerte.gif) | With power |
| ![medium](imagenes/golpe_medio.gif) | With less than 35 of power |
| ![short](imagenes/golpe_corto.gif) | With less than 20, or with the PW and the SW |
| ![putter](imagenes/golpe_putter.gif) | The putter |

*The four animations, with the timing in the ROM. The game picks one by club and power.*

![the thirteen poses](imagenes/golfista.png)

*The thirteen poses, at twice their size. They share pieces: the head of one serves for another, and that is how all thirteen fit in 198 tiles.*

## The clubs and the ground

![the clubs](imagenes/palos.png)

*The wood, the iron, the wedge, the putter and the picture for looking over the course.*

![the ground](imagenes/suelos.png)

*Where the ball lies: the fairway, the tee, the rough, the sand, the water, out of bounds, an unused gap, the green and the hole.*

## The screen

It does not use the MSX sprites. The ball, the sight and the flag are painted over the course, first saving what they cover, with the video processor's copier (`tapa_y_dibujo`, 0x95D0). To keep the ball from flickering in flight, the program waits for the beam to pass below it before erasing it (`pon_linea_de_corte`, 0x97EF).
