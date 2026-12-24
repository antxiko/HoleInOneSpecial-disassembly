# Hole in One Special - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Hole in One Special** (HAL Laboratory, 1987) para MSX2, un MegaROM de 128 KB: golf en 256 colores, dos campos y un torneo contra cien golfistas. Se conocen dos versiones, y están las dos.

- **100 %** de la ROM explicada: 20.620 bytes de código y 110.452 de datos con nombre; ni un byte sin asignar, en ninguna de las dos.
- **48,6 %** de las instrucciones comentadas, 1.264 rutinas y etiquetas.
- Los listados reensamblan, y las dos ROM vuelven a salir **byte a byte** (`make verify`).
- [Los 36 hoyos](docs/es/LOS-HOYOS.md), dibujados desde la ROM.
- Cómo juegan el ordenador y los cien golfistas: [EL TORNEO](docs/es/EL-TORNEO.md).
- MOMOKO, las cuatro teclas para pegar más fuerte y las nubes que no llegan: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- El viento que empujaba al revés: [LAS DOS VERSIONES](docs/es/LAS-DOS-VERSIONES.md).
- Cada imagen sale de leer la ROM o de ejecutarla en un emulador nuestro.

La web: <https://antxiko.github.io/HoleInOneSpecial-disassembly/es/>
(en inglés: <https://antxiko.github.io/HoleInOneSpecial-disassembly/>).

## Rehacerlo

Las ROM no se distribuyen. Pon las tuyas en la raíz como `holeinonespecial.rom` y `holeinonespecial_a.rom` (sha1 `facb9677...` y `3837d3a7...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de HAL Laboratory y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
