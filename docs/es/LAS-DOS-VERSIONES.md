# Las dos versiones

Hay dos volcados buenos. Las dos dicen 1987, y a simple vista son iguales. Se diferencian en 31.872 bytes, casi todos porque el programa está movido de sitio. Las dos reensamblan byte a byte.

La que hemos usado para todo es la de sha1 `facb9677`. La otra, `3837d3a7`. **Creemos que la otra es anterior**: lo que cambia son casi todo arreglos, y los trozos viejos que quedaron en los huecos se parecen más a ella. La fecha exacta no la dice ninguna.

## Qué cambió

- **El viento empujaba al revés.** En la otra, con viento fuerte y la bola alta, la cuenta se pasa de lo que cabe y sale con el signo cambiado. La madera 1 a tope con 11 metros de viento, el más fuerte, hacia la derecha: en esta la bola acaba 16 puntos a la derecha; en la otra, **5 a la izquierda**. Se arregló partiendo la cuenta por la mitad (0xB333).
- **Todas las partidas eran la misma.** En la otra, el azar no depende de cuánto se tarda en elegir en el menú: recién encendida, la primera partida sale siempre con el mismo viento, el mismo tiempo y el agujero en el mismo sitio. En cien partidas, cien con sol. En esta, el azar arranca con el reloj del MSX y sigue corriendo mientras se está en el menú.
- **El truco de MOMOKO** no está en la otra: con las cuatro teclas sale `WAIT` y se empieza en el hoyo 1.
- **El desempate** por hoyos: en la otra, si se acaban los 18 empatados, no hay PLAY OFF.
- **El corte** del torneo estaba en 51, y ahora en 50.
- **El tiempo** se sortea otra vez cada día del torneo. En la otra se quedaba el del primero.
- **El ordenador** juega mejor: si se va al agua o fuera, ahora se aparta más cada vez; antes, siempre lo mismo. Y desde la arena usa siempre el sand wedge.
- **Cinco casillas** del suelo de los campos y del green cambiaron de tipo. Una de agua contaba como un árbol.
- La otra guardaba lo que hubiera enganchado a las interrupciones del MSX y lo seguía llamando. Esta no.

Hay más, pequeñas: el sitio del agujero al apuntar en el green, las marcas de la barra del ordenador o dónde se pinta la flecha.

Lo del viento, el azar, el desempate y el truco de MOMOKO está comprobado ejecutando las dos. El resto, leído en los listados.
