# The tournament

One to four days, 18 holes each, against a hundred golfers. One day on one course and the next on the other.

## Before you start

![the names and the clubs](imagenes/nombres.gif)

*You type your name, and left and right choose which golfer the computer plays.*

You can take a **handicap** of 0 to 36 strokes, taken off each day's total. In match play it goes from 0 to 18, and they are holes of advantage. PRO has none.

The bag holds **13 clubs and the putter**: the fourteen of the rules. To put one in you have to take one out. It starts with all of them except the 5 and 6 woods and the 1 and 2 irons.

## Your rival

![against the computer](imagenes/contra_el_ordenador.gif)

*Hole 18 of EAST: one stroke of ours and one by D.Pohl, played by the computer. The game was started on that hole with [the four-key trick](SECRETS-AND-BUGS.html).*

With a single player, the computer plays one of the hundred. **It does not cheat on the physics**: before each stroke it tries several, more of them if it is losing, with the same routine that moves the player's ball, without drawing them (`da_un_golpe_de_prueba`, 0x7D02). It learns from each try: if it falls short it adds power or changes clubs, if it goes to one side it corrects the direction, and if it ends in the water or out of bounds it steers further away (`ordenador_prueba`, 0x7AC0). In the end it plays the best one.

Each hole carries up to two places to aim at before the flag, to go around whatever is in the middle (`t_adonde_este`, 0x7E81). The bar you see going up and down on its turn is theatre: it already knows where it will stop.

## The others

![the ranking](imagenes/clasificacion.png)

*The ranking at the end of a day. The F means they have finished.*

The other golfers do not hit anything. On each hole, the program draws a random number for each one and looks it up in a table (`juega_uno`, 0x4926). Higher is better:

| Out of 256 | par 3 | par 4 | par 5 |
|---|---|---|---|
| two over | 9 | 9 | 14 |
| one over | 28 | 41 | 56 |
| par | 143 | 153 | 143 |
| one under | 72 | 51 | 43 |
| two under | 4 | 2 | 0 |

To the number it adds **how good** the golfer is, from 0 to 9, and takes off **the day he is having**, from 0 to 7, drawn at the start. They set off nine at a time, one hole between groups, and the first ones are already three holes in when you begin.

## The cut and the end

After the second day only the first 50 go on. If you do not make it, it is over. If two are playing and only one makes it, the computer takes over the other, as another golfer.

If first place ends in a tie and you are in it, there is a **PLAY OFF**, from hole 16, and the first to win a hole wins. The same goes for a match play game that ends level. That last one was checked by running the game; the cut and the tournament play-off are read from the listing.

![champion](imagenes/campeon.png)

*The champion's screen. To see it, the name and the four days were set in memory.*

## The hundred golfers

These are the names in the ROM (`x_golfistas`, 0x4FDD), in its order. The order matters: the first ten have a 9, the next ten an 8, and so on down to the last ten, who have a 0.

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
