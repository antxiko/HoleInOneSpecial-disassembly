# The two versions

There are two good dumps. Both say 1987, and at first sight they are the same. They differ in 31,872 bytes, nearly all of them because the program has moved. Both reassemble byte for byte.

The one used for everything here has the sha1 `facb9677`. The other, `3837d3a7`. **We believe the other one is earlier**: nearly everything that changes is a fix, and the old pieces left in the gaps look more like it. Neither gives an exact date.

## What changed

- **The wind blew the wrong way.** In the other one, with a strong wind and the ball high up, the sum goes past what fits and comes out with the sign changed. The 1 wood at full power with 11 metres of wind, the strongest, to the right: in this one the ball ends 16 dots to the right; in the other, **5 to the left**. It was fixed by halving the sum (0xB333).
- **Every game was the same one.** In the other, chance does not depend on how long you take on the menu: after switching on, the first game always has the same wind, the same weather and the hole in the same place. In a hundred games, a hundred sunny. In this one, chance starts from the MSX clock and keeps running while you are on the menu.
- **The MOMOKO trick** is not in the other one: with the four keys it says `WAIT` and starts on hole 1.
- **The play-off** in match play: in the other, if the 18 holes end level, there is no PLAY OFF.
- **The cut** in the tournament was at 51, and now at 50.
- **The weather** is drawn again on each day of the tournament. In the other, the first day's stayed.
- **The computer** plays better: if it goes into the water or out, it now steers further away each time; before, always by the same amount. And from the sand it always uses the sand wedge.
- **Five tiles** of the ground of the courses and the green changed type. One of water counted as a tree.
- The other one saved whatever was hooked to the MSX interrupts and kept calling it. This one does not.

There are more, small ones: the place of the hole when aiming on the green, the marks on the computer's bar or where the arrow is painted.

The wind, the chance, the play-off and the MOMOKO trick were checked by running both. The rest, read in the listings.
