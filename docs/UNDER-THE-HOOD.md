# Under the hood

## Rebuilding the ROMs

The images are not distributed. With both in the root, `holeinonespecial.rom` (sha1 `facb9677...`) and `holeinonespecial_a.rom` (sha1 `3837d3a7...`):

    make comprueba    # the sha256 of both
    make              # tracing, listings, reassembly of both and checks
    make test         # the tests (the ones that run the game need gcc)
    make imagenes     # what is drawn from the data (needs PIL)
    make gif          # the GIFs, played on the emulator
    make musica       # the MP3 files
    make web          # the pages, with Jekyll

`make verify` reassembles each bank and puts the two ROMs together. `make sanity` checks what reassembling does not see: that no byte is left unassigned.

## The numbers

| | |
|---|---|
| bytes of machine code | 20,620 |
| bytes of data, named | 110,452 |
| unidentified bytes | 0 |
| instructions | 10,635 |
| commented instructions | 5,169 (48.6%) |
| routines and labels | 1,264 |

They are those of the base version. The other one also has its listing of banks 0, 1, 2 and 7; the other four are identical. The comments and the labels are in Spanish.

## The banks

It is a 128 KB MegaROM, in eight banks of 16 KB. Bank 0 is always at 0x8000. The others take turns at 0x4000, by writing their number at 0x6000 (`pon_banco`, 0x9837).

| bank | what it holds |
|---|---|
| 0 | the main loop, the course, the physics and the video |
| 1 | the cards, the tournament, the names and the computer; the pictures of the panel |
| 2 | the title screen, the ending and the sound |
| 3 and 4 | the tiles of EAST and of WEST |
| 5 | the green close up, the tables and the golfer |
| 6 | the 18 holes of EAST and the six greens |
| 7 | the 18 of WEST, and what ground each tile is |

## How a hole is stored

They are rows of 21 tiles, 27 or 39 of them. Each byte is stored **compared with the one in the row above**, so where nothing changes there are zeros. And a run of zeros takes one byte (`despliega`, 0x902C). The pictures work the same way, in rows of 128 dots. The 36 holes take 23,023 bytes; unpacked they would be 26,964.

## The physics

The ball has three speeds, across, along and upwards, and moves one step per frame (`bola_avanza`, 0xAF05):

- The power comes from the bar, the club and the ground. The angle of the club splits it between forward and up: the 1 wood is the flattest and the SW the steepest.
- In the air the ball slows a little every frame, and the wind pushes it **more the higher it goes**.
- On a bounce it loses three quarters of what it had. In the sand it sticks, and in the water it is over.
- When rolling, the ground and the slope slow it down, and there the curve counts four times as much.

The Z80 has no multiplication: it uses tables of squares, sines and angles built at start-up (`monta_tablas`, 0xB993). They are the same ideas, and sometimes the same instructions, as in [the 1984 cartridge](https://antxiko.github.io/HoleInOne-disassembly/).

## What is under the ball

The ground does not come from the colour. Each tile has a number: fairway, rough, sand, water... or a bit of everything, and then there is a table with 4 x 4 pieces (`terreno_hoyo`, 0x6D06). Trees have a crown: if the ball is less than 14 dots high and the crown is where you see it, it hits.

## The memory

| address | what it holds |
|---|---|
| 0xC001 | the strokes on each hole, four days and two players |
| 0xC0DA to 0xC0ED | the current strokes, whose turn it is, the club, the power and the hole |
| 0xC0F6 | the map of the hole |
| 0xD07B | the game, the course and the names |
| 0xD0B5, 0xD250, 0xD2B4 | the ranking, the day each one is having and how good he is |
| 0xD3B0 | the slope, the wind and the bank in place |
| 0xD620 to 0xD694 | the ball |
| 0xD700 | the number tables |
| 0xDB8A | the computer's tries |

## The tools

- `tools/bancos.py` traces the eight banks and resolves the calls that cross from one to another; `tools/mkasm.py` writes the listings with the notes in `src/`.
- `tools/formatos.py` reads the holes, the pictures and the tables; `tools/imagenes.py` draws them.
- `tools/maquina.c` is the emulator: a Z80, the video in SCREEN 8 and the PSG. It has no BIOS: it does what the cartridge asks of it, and if it asks for something unknown, it stops and says so.
- `tools/partida.py` plays with the keys, and finds its strokes with the computer's own trial routine.
