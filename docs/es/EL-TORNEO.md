# El torneo

De uno a cuatro días, 18 hoyos cada uno, contra cien golfistas. Un día en un campo y el siguiente en el otro.

## Antes de empezar

![los nombres y los palos](../imagenes/nombres.gif)

*Se escribe el nombre, y con izquierda y derecha se elige qué golfista lleva el ordenador.*

Se puede poner un **handicap** de 0 a 36 golpes, que se restan del total de cada día. Por hoyos es de 0 a 18, y son hoyos de ventaja. En PRO no hay.

En la bolsa caben **13 palos y el putter**: los catorce del reglamento. Para meter otro hay que sacar uno. De salida van todos menos las maderas 5 y 6 y los hierros 1 y 2.

## El rival

![contra el ordenador](../imagenes/contra_el_ordenador.gif)

*El 18 de EAST: un golpe nuestro y otro de D.Pohl, que lleva el ordenador. Se ha empezado en ese hoyo con [el truco de las cuatro teclas](SECRETOS-Y-FALLOS.html).*

Con un solo jugador, el ordenador lleva a uno de los cien. **No hace trampas con la física**: antes de cada golpe prueba varios, más si va perdiendo, con la misma rutina que mueve la bola del jugador, sin pintarlos (`da_un_golpe_de_prueba`, 0x7D02). De cada prueba aprende: si se queda corta le da más fuerza o cambia de palo, si se va a un lado corrige el rumbo, y si acaba en el agua o fuera, se aparta más (`ordenador_prueba`, 0x7AC0). Al final da la mejor.

Cada hoyo lleva apuntados hasta dos sitios a los que apuntar antes que a la bandera, para rodear lo que haya en medio (`t_adonde_este`, 0x7E81). La barra que se ve subir y bajar cuando le toca es teatro: ya sabe dónde va a parar.

## Los demás

![la clasificación](../imagenes/clasificacion.png)

*La clasificación al acabar un día. La F es que ya han terminado.*

Los otros golfistas no dan golpes. En cada hoyo, el programa saca un número al azar para cada uno y lo busca en una tabla (`juega_uno`, 0x4926). Más alto es mejor:

| De cada 256 | par 3 | par 4 | par 5 |
|---|---|---|---|
| dos más | 9 | 9 | 14 |
| uno más | 28 | 41 | 56 |
| el par | 143 | 153 | 143 |
| uno menos | 72 | 51 | 43 |
| dos menos | 4 | 2 | 0 |

Al número se le suma **lo bueno que es** el golfista, de 0 a 9, y se le resta **el día que tiene**, de 0 a 7, que se sortea al empezar. Salen de nueve en nueve, un hoyo de diferencia entre grupos, y los primeros ya llevan tres hoyos cuando empiezas.

## El corte y el final

Al acabar el segundo día solo siguen los 50 primeros. Si no pasas, se acabó. Si juegan dos y solo pasa uno, el otro lo sigue llevando el ordenador, con otro golfista.

Si el primer puesto acaba en empate y uno de los empatados eres tú, hay **desempate**: PLAY OFF, desde el hoyo 16, y gana el primero que gane un hoyo. En una partida por hoyos que acaba igualada, también. Este último está comprobado ejecutando el juego; el corte y el desempate del torneo están leídos en el listado.

![campeón](../imagenes/campeon.png)

*La pantalla del campeón. Para verla se han puesto en la memoria el nombre y los cuatro días.*

## Los cien golfistas

Son los nombres que lleva la ROM (`x_golfistas`, 0x4FDD), en su orden. El orden cuenta: los diez primeros tienen un 9, los diez siguientes un 8, y así hasta los diez últimos, que tienen un 0.

| | |
|---|---|
| 9 | G. Norman, B. Tway, A. Bean, H. Sutton, P. Stewart, C. Peete, J. Mahaffey, D. Pohl, R. Floyd, T. Watson |
| 8 | B. Langer, F. Zoeller, D. Tewell, M. O'Meara, J. Cook, P. Azinger, C. Strange, L. Mize, T. Kite, M. O'Grady |
| 7 | I. Aoki, J. Nicklaus, D. Pooley, S. Ballesteros, C. Beck, D. Hammond, R. Maltbie, M. Wiebe, C. Pavin, J. Haas |
| 6 | T. Nakajima, S. Hoch, D. Forsman, W. Wood, C. Rose, B. Wadkins, B. Murphy, S. Lyle, T. Simpson, L. Wadkins |
| 5 | M. Ozaki, K. Knox, T. Sills, S. Pate, C. Stadler, T. Purtzer, J. Mudd, M. Hulbert, G. Koch, N. Price |
| 4 | M. Kuramoto, J. Sindelar, M. Reid, S. Simpson, J. Thorpe, H. Irwin, M. Smith, D. A. Weibring, P. Jacobsen, L. Rinker |
| 3 | N. Ozaki, B. Eastwood, G. Hallberg, L. Nelson, L. Trevino, B. Lietzke, H. Green, B. Clampett, D. Love III, R. Fehr |
| 2 | T. Sugihara, K. Fergus, B. Gardner, B. Kratzert, G. Burns, M. Lye, A. Miller, W. Blackburn, R. Streck, T. C. Chen |
| 1 | N. Yuhara, D. Frost, F. Conner, B. Claar, D. Barr, A. North, J. Miller, D. Edwards, J. Colbert, B. Glasson |
| 0 | T. Ozaki, D. Stockton, P. McGowan, M. McCumber, J. Renner, R. Lohr, M. Hatalsky, F. Couples, M. Donald, L. Roberts |
