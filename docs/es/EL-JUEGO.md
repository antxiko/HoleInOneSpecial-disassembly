# El juego

Golf para uno o dos, con dos campos de 18 hoyos, y un torneo contra cien golfistas.

![el hoyo 1](../imagenes/hoyo.gif)

*El hoyo 1 de EAST, entero: tres golpes, uno menos que el par. Lo juega un programa (`tools/partida.py`) con las teclas. Los golpes los busca probando con la física del propio cartucho.*

## El menú

![el menú](../imagenes/menu.gif)

- **PLAYER**: uno o dos, y el nivel: AVERAGE, EXPERT o PRO.
- **GAME**: por golpes (*stroke play*), por hoyos (*match play*) o un torneo de uno a cuatro días.
- **COURSE**: el campo, EAST o WEST.

Arriba y abajo cambian de línea, e izquierda y derecha, la opción. Con **F1** en vez del botón salen también los nombres, los palos y el handicap, que si no solo salen en los torneos.

## Un golpe

1. **Apuntar**: izquierda y derecha giran la mira. Arriba y abajo cambian de palo. Al empezar cada golpe ya mira al agujero.
2. **La fuerza**: el botón pone en marcha la barra, que sube y baja. Otra vez el botón, y se queda ahí. Con STOP se vuelve a apuntar.
3. **El efecto**: una marca roja va y viene por la bola grande. Donde se pare es donde se golpea: arriba o abajo cambia cómo cae y rueda, y a un lado, la bola se curva. Izquierda y derecha giran por dónde va la marca.

Desde el tee, en los hoyos que no caben en la pantalla, después del último palo hay un dibujo con dos flechas: con el botón, el campo corre hasta el final para verlo entero.

**GRAPH**, o el botón B del mando, enseña la tarjeta.

## El green

![el green](../imagenes/green.gif)

*El hoyo 18 de WEST, desde el green hasta el final.*

Al llegar al green se ve de cerca, ocho veces más grande. Donde ponía WIND pone **GREEN**: ya no es el viento, es la cuesta. La flecha dice hacia dónde cae y el número, cuánto. Con el putter no hay efecto.

La bola entra si pasa a menos de tres puntos del agujero y no va muy deprisa. Si va un poco pasada, da en el borde y sale torcida.

## Un hoyo en uno

![un hoyo en uno](../imagenes/hoyo_en_uno.gif)

*El hoyo 2 de EAST, con el hierro 4 y toda la fuerza. Para grabarlo se ha puesto en la memoria que la partida empiece en ese hoyo.*

## Lo que estorba

![al agua](../imagenes/agua.gif)

*Al agua. Cuesta un golpe, y se sigue desde el último sitio seco. Se empieza en el hoyo 4 de EAST, puesto en la memoria.*

![un árbol](../imagenes/arbol.gif)

*Un árbol: la bola choca con las ramas y sale por otro lado. En el hoyo 6 de EAST, puesto en la memoria.*

![la arena](../imagenes/arena.gif)

*La arena. Se queda clavada donde cae. En el hoyo 11 de EAST, puesto en la memoria.*

Fuera del campo también cuesta un golpe, y se repite desde donde se tiró. Para salir de la arena con el hierro 8, el 9 o un wedge hace falta bastante fuerza; con poca, la bola no sale.

## El tiempo

Hace sol, está nublado o llueve, y lo dice el dibujo de la tarjeta. **Con lluvia** los golpes salen algo más cortos y la bola rueda menos en la calle, el rough y la arena. En el green, igual. Nublado se juega exactamente como con sol.

El viento sopla en 16 direcciones y cambia poco a poco, cada tres segundos.

## Los niveles

| | AVERAGE | EXPERT | PRO |
|---|---|---|---|
| lo que tarda la barra en cada punto | 10 | 5 | 2 |
| viento más fuerte | 3 m | 11 m | 11 m |
| cuesta más fuerte | 3 | 7 | 7 |
| la marca del efecto | | | va el doble de deprisa |
| días de sol, nubes y lluvia | 70, 20, 10 % | 60, 25, 15 % | 50, 30, 20 % |
| handicap | sí | sí | no |

El agujero también es más exigente en EXPERT y PRO: la bola tiene que llegar algo más despacio para entrar.

## La demostración

![la demostración](../imagenes/demostracion.gif)

*Quince segundos sin tocar la portada, y enseña los hoyos. No juega nadie. La vez siguiente enseña el otro campo.*
