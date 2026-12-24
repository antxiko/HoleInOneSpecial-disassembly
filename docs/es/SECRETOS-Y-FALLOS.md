# Secretos y fallos

## MOMOKO

![MOMOKO](../imagenes/momoko.png)

Enciende el MSX con **la barra, HOME, INS y DEL** pulsadas a la vez. En vez de `WAIT` sale `MOMOKO`, y la partida **empieza en el hoyo 18** (`empieza_en_el_18`, 0x8241). Los 17 de antes cuentan como hechos en cuatro golpes cada uno.

Parece un atajo de los autores para probar el final de una partida sin jugarla entera. Quién es Momoko, si es alguien, no lo dice. A nosotros nos ha servido para grabar la tarjeta y la clasificación.

![la tarjeta](../imagenes/tarjeta.png)

*La tarjeta, empezando con el truco: todo cuatros menos el 18.*

## Un poco más de fuerza

Con **STOP, BS, SELECT y RETURN** pulsadas en el momento de golpear, cualquier palo pega 11 puntos más fuerte (`con_cuatro_teclas`, 0xADDB). Con la madera 1 a tope, unos diez puntos más de vuelo, que son unos quince metros. Solo funciona si no se toca ninguna de las otras cuatro de esa fila: F4, F5, ESC y TAB.

## Los torneos no empiezan nublados

En la pantalla de antes de un torneo, el tiempo se sortea con una tabla que reparte 70, 20 y 10 por ciento a sol, nubes y lluvia (0x40E4). Pero el programa los compara como si estuvieran sumados, 70, 90 y 100. El segundo caso no se da nunca: **lo que tendría que ser nubes sale lluvia**. En cien partidas nuestras, 68 de sol, 32 de lluvia y ninguna nublada. En las otras dos tablas del juego los números sí están sumados, y por golpes salieron 73, 19 y 8.

## Una pantalla de más

![la felicitación que no sale](../imagenes/felicitacion_vieja.png)

*La que no se usa.*

La pantalla del campeón está dos veces, casi igual. La primera (0x46C9) no la lee nadie.

## Trozos del programa, tal como se escribió

Entre dibujo y dibujo hay huecos, y en ellos se quedó lo que había en la memoria del ordenador con el que se preparó la ROM. En uno (banco 4, 0x7391) hay unas líneas **en ensamblador, con sus comentarios**:

    S (X=31,Y=0).
            CALL    FILBS0
            JP      SCRON           ;SCREEN ON.
    ;
    FILBS0: LD      B,32
    FILBS1: CALL    PUTCHR          ;DISPLAY H ONE LINE.
            INC     H

Son las de `pantalla_lisa` (0x89DF), que pinta las dos rayas de los lados de la portada. En otros huecos hay trozos ya ensamblados de **una versión más vieja que las dos que conocemos**: las mismas rutinas, en otras direcciones.

## Lo que se quedó sin usar

- Un sonido, el 19.
- La música de fondo: el motor está, pero no se llega a él.
- Varias rutinas que no llama nadie: leer un punto de la pantalla, pintarlo, trazar una línea, dividir.
- Las maderas 5 y 6 y los hierros 1 y 2 se pueden llevar, pero el ordenador no los usa.
