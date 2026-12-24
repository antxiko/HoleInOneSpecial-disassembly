# The sound

It only uses the MSX sound chip, the PSG. The MP3 files come from running the cartridge's sound engine on our emulator and synthesising what it writes (`tools/sonidos.py`). They are not recorded from an MSX.

## The tunes

| | |
|---|---|
| The title screen | <audio controls src="audio/portada.mp3"></audio> |
| HOLE OUT, after the 18 holes | <audio controls src="audio/fin_de_dia.mp3"></audio> |
| The tournament champion | <audio controls src="audio/campeon.mp3"></audio> |
| A birdie | <audio controls src="audio/birdie.mp3"></audio> |
| An eagle, an albatross or a hole in one | <audio controls src="audio/eagle.mp3"></audio> |

The champion's tune never ends: here it goes round once. There is no music while you play.

## The effects

| | |
|---|---|
| Hitting with a wood | <audio controls src="audio/madera.mp3"></audio> |
| With a wood, with some backspin | <audio controls src="audio/madera_efecto.mp3"></audio> |
| With a wood, with a lot of backspin | <audio controls src="audio/madera_borde.mp3"></audio> |
| Hitting with an iron | <audio controls src="audio/hierro.mp3"></audio> |
| With an iron, with some backspin | <audio controls src="audio/hierro_efecto.mp3"></audio> |
| With an iron, with a lot of backspin | <audio controls src="audio/hierro_borde.mp3"></audio> |
| Hitting out of the sand | <audio controls src="audio/bunker.mp3"></audio> |
| Putting | <audio controls src="audio/putter.mp3"></audio> |
| The ball bounces | <audio controls src="audio/bote.mp3"></audio> |
| The ball plugs in the sand | <audio controls src="audio/arena.mp3"></audio> |
| It falls in the water | <audio controls src="audio/agua.mp3"></audio> |
| It hits a tree | <audio controls src="audio/arbol.mp3"></audio> |
| It skims the hole | <audio controls src="audio/borde.mp3"></audio> |
| It drops in | <audio controls src="audio/dentro.mp3"></audio> |

While the ball is in the air there is also a whistle that rises with it. It is not in any score: it comes from the height, frame by frame (`silbido`, 0x4CC9).

## What never sounds

| | |
|---|---|
| Nothing asks for it | <audio controls src="audio/sin_uso.mp3"></audio> |

The engine can play background music underneath the effects, with its own set of registers. But **a jump always leaves it out** (0x4CA2), and no track is marked to play that way.
