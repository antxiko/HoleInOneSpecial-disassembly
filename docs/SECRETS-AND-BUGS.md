# Secrets and bugs

## MOMOKO

![MOMOKO](imagenes/momoko.png)

Switch the MSX on with **the space bar, HOME, INS and DEL** held down together. Instead of `WAIT` it says `MOMOKO`, and the game **starts on hole 18** (`empieza_en_el_18`, 0x8241). The previous 17 count as played in four strokes each.

It looks like a shortcut the authors used to test the end of a game without playing all of it. Who Momoko is, if anyone, it does not say. It served us to record the card and the ranking.

![the card](imagenes/tarjeta.png)

*The card, starting with the trick: all fours except the 18th.*

## A little more power

With **STOP, BS, SELECT and RETURN** held down at the moment you hit, any club hits 11 points harder (`con_cuatro_teclas`, 0xADDB). With the 1 wood at full power, about ten more dots of flight, some fifteen metres. It only works if none of the other four keys in that row is pressed: F4, F5, ESC and TAB.

## Tournaments never start cloudy

On the screen before a tournament, the weather is drawn with a table that shares out 70, 20 and 10 per cent to sun, clouds and rain (0x40E4). But the program compares them as if they had been added up, 70, 90 and 100. The second case never happens: **what should be clouds turns into rain**. In a hundred games of ours, 68 sunny, 32 rainy and none cloudy. In the game's other two tables the numbers are added up, and stroke play gave 73, 19 and 8.

## A spare screen

![the congratulations that never appear](imagenes/felicitacion_vieja.png)

*The unused one.*

The champion's screen is there twice, almost the same. Nothing reads the first one (0x46C9).

## Pieces of the program, as it was written

Between pictures there are gaps, and they kept whatever was in the memory of the computer that prepared the ROM. In one of them (bank 4, 0x7391) there are a few lines **in assembly language, with their comments**:

    S (X=31,Y=0).
            CALL    FILBS0
            JP      SCRON           ;SCREEN ON.
    ;
    FILBS0: LD      B,32
    FILBS1: CALL    PUTCHR          ;DISPLAY H ONE LINE.
            INC     H

They belong to `pantalla_lisa` (0x89DF), which paints the two stripes at the sides of the title screen. Other gaps hold assembled pieces of **a version older than the two we know**: the same routines, at other addresses.

## What was left unused

- One sound, number 19.
- The background music: the engine is there, but it is never reached.
- Several routines nobody calls: reading a dot from the screen, painting it, drawing a line, dividing.
- You can carry the 5 and 6 woods and the 1 and 2 irons, but the computer does not use them.
