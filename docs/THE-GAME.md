# The game

Golf for one or two, with two 18-hole courses, and a tournament against a hundred golfers.

![hole 1](imagenes/hoyo.gif)

*Hole 1 of EAST, complete: three strokes, one under par. A program (`tools/partida.py`) plays it with the keys. It finds its strokes by trying them on the cartridge's own physics.*

## The menu

![the menu](imagenes/menu.gif)

- **PLAYER**: one or two, and the level: AVERAGE, EXPERT or PRO.
- **GAME**: stroke play, match play or a tournament of one to four days.
- **COURSE**: EAST or WEST.

Up and down change the line, and left and right the option. Pressing **F1** instead of the button also brings up the names, the clubs and the handicap, which otherwise only appear in tournaments.

## A stroke

1. **Aim**: left and right turn the sight. Up and down change clubs. Each stroke starts already aimed at the hole.
2. **Power**: the button starts the bar, which goes up and down. Press it again and it stays there. STOP goes back to aiming.
3. **Curve**: a red mark travels over the big ball. Where it stops is where you hit: high or low changes how the ball falls and rolls, and off to one side the ball curves. Left and right turn the path of the mark.

From the tee, on holes that do not fit on the screen, there is a picture with two arrows after the last club: press the button and the course scrolls to the end so you can see all of it.

**GRAPH**, or button B on the joystick, shows the score card.

## The green

![the green](imagenes/green.gif)

*Hole 18 of WEST, from the green to the end.*

On the green the view moves in, eight times larger. WIND turns into **GREEN**: it is no longer the wind, it is the slope. The arrow says which way it falls and the number, how much. The putter has no curve.

The ball drops if it passes within three dots of the hole and is not going too fast. A little too fast, and it catches the rim and comes out at an angle.

## A hole in one

![a hole in one](imagenes/hoyo_en_uno.gif)

*Hole 2 of EAST, with the 4 iron at full power. To record it, memory was changed so that the game starts on that hole.*

## What gets in the way

![into the water](imagenes/agua.gif)

*Into the water. It costs a stroke, and you go on from the last dry place. Starting on hole 4 of EAST, set in memory.*

![a tree](imagenes/arbol.gif)

*A tree: the ball hits the branches and flies off another way. On hole 6 of EAST, set in memory.*

![the sand](imagenes/arena.gif)

*The sand. The ball sticks where it falls. On hole 11 of EAST, set in memory.*

Out of bounds also costs a stroke, and you play again from the same place. Getting out of the sand with the 8 iron, the 9 iron or a wedge takes a fair amount of power; with too little, the ball stays in.

## The weather

It is sunny, cloudy or raining, and the picture on the card tells you. **In the rain** strokes come out slightly shorter and the ball rolls less on the fairway, the rough and the sand. On the green, the same. Cloudy plays exactly like sunny.

The wind blows in 16 directions and changes little by little, every three seconds.

## The levels

| | AVERAGE | EXPERT | PRO |
|---|---|---|---|
| time the bar spends on each point | 10 | 5 | 2 |
| strongest wind | 3 m | 11 m | 11 m |
| steepest slope | 3 | 7 | 7 |
| the curve mark | | | twice as fast |
| sunny, cloudy and rainy days | 70, 20, 10% | 60, 25, 15% | 50, 30, 20% |
| handicap | yes | yes | no |

The hole is stricter in EXPERT and PRO too: the ball has to arrive a little slower to drop.

## The demonstration

![the demonstration](imagenes/demostracion.gif)

*Fifteen seconds without touching the title screen, and it shows the holes. Nobody plays. Next time it shows the other course.*
