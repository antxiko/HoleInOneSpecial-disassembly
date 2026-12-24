# Hole in One Special - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Hole in One Special** (HAL Laboratory, 1987) for the MSX2, a 128 KB MegaROM: golf in 256 colours, two courses and a tournament against a hundred golfers. Of the two versions known, both are here.

- **100 %** of the ROM explained: 20,620 bytes of code and 110,452 of named data; not one byte unassigned, in either version.
- **48.6 %** of the instructions commented (in Spanish), 1,264 routines and labels.
- The listings reassemble, and both ROMs come back **byte for byte** (`make verify`).
- [All 36 holes](docs/THE-HOLES.md), drawn from the ROM.
- How the computer and the hundred golfers play: [THE TOURNAMENT](docs/THE-TOURNAMENT.md).
- MOMOKO, the four keys that hit harder and the clouds that never come: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- The wind that blew the wrong way: [THE TWO VERSIONS](docs/THE-TWO-VERSIONS.md).
- Every picture comes from reading the ROM or running it on an emulator of ours.

The site: <https://antxiko.github.io/HoleInOneSpecial-disassembly/>
(in Spanish: <https://antxiko.github.io/HoleInOneSpecial-disassembly/es/>).

## Rebuilding it

The ROM images are not distributed. Put yours in the root as `holeinonespecial.rom` and `holeinonespecial_a.rom` (sha1 `facb9677...` and `3837d3a7...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to HAL Laboratory and its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
