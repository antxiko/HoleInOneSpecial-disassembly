# Hole in One Special (HAL Laboratory, 1987, MSX2) - desensamblado
#
# El orden: trazar el flujo -> generar los listados -> comprobar que vuelven a dar las ROM byte a byte -> las comprobaciones
# que el reensamblado NO cubre.
#
# MegaROM ASCII de 16 KB, 128 KB, 8 bancos, y DOS versiones. La base lleva sus ocho listados. La otra ([a]) solo cambia en
# los bancos 0, 1, 2 y 7: lleva esos cuatro (src/a_*), y los otros cuatro son los de la base.
#
# Las ROM no se distribuyen. Hacen falta en la raiz como holeinonespecial.rom y holeinonespecial_a.rom.

ROM      = holeinonespecial.rom
ROM_A    = holeinonespecial_a.rom
SHA      = aa00aba4b100812116ff2824f4ff87d4ea4c0625324bf4d0a68e318c58452364
SHA_A    = 4bdd8ef5ec8517abd162512abe1b8fae4effd746a2d2ba4e281ed71ab58c1bf8
SRC      = src
WORK     = work
TITULO   = Hole in One Special - HAL Laboratory (1987) - MSX2 - MegaROM de 128 KB (ASCII 16 KB)
BANCOS   = 00 01 02 03 04 05 06 07
PROPIOS  = 00 01 02 07

all: listado verify sanity test

$(ROM) $(ROM_A):
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es Hole in One Special (HAL Laboratory, 1987) para MSX2, 131072 bytes. Hay dos versiones:"
	@echo "     $(ROM)     sha256 $(SHA)"
	@echo "     $(ROM_A)   sha256 $(SHA_A)"
	@echo "=================================================================="
	@false

comprueba: $(ROM) $(ROM_A)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -
	@echo "$(SHA_A)  $(ROM_A)" | sha256sum -c -

$(WORK)/b00.bin: $(ROM) $(ROM_A)
	@mkdir -p $(WORK)
	python3 tools/cartucho.py parte $(WORK)

# El trazado de los ocho bancos (y las llamadas que cruzan el mapper), en cada version.
trace: $(WORK)/b00.bin
	python3 tools/bancos.py
	VER=a python3 tools/bancos.py

listado: trace
	@for b in $(BANCOS); do \
	  python3 tools/mkasm.py $(WORK)/b$$b.bin `python3 tools/cartucho.py org $$b` $(WORK)/b$$b.trace.json $(SRC)/b$$b.notes \
	        $(WORK)/msx.sym $(SRC)/holeinonespecial_b$$b.asm "$(TITULO) - banco $$b" || exit 1; \
	done
	@for b in $(PROPIOS); do \
	  python3 tools/mkasm.py $(WORK)/a_b$$b.bin `python3 tools/cartucho.py org $$b` $(WORK)/a_b$$b.trace.json $(SRC)/a_b$$b.notes \
	        $(WORK)/msx.sym $(SRC)/holeinonespecial_a_b$$b.asm "$(TITULO) - la otra version - banco $$b" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada banco reensambla a sus 16384 bytes, y juntos dan las dos ROM.
verify: $(WORK)/b00.bin
	@for b in $(BANCOS); do \
	  sh tools/verify_build.sh $(SRC)/holeinonespecial_b$$b.asm $(WORK)/b$$b.bin `python3 tools/cartucho.py org $$b` $(WORK)/b$$b.out.bin || exit 1; \
	done
	@for b in $(PROPIOS); do \
	  sh tools/verify_build.sh $(SRC)/holeinonespecial_a_b$$b.asm $(WORK)/a_b$$b.bin `python3 tools/cartucho.py org $$b` $(WORK)/a_b$$b.out.bin || exit 1; \
	done
	@cat $(foreach b,$(BANCOS),$(WORK)/b$(b).out.bin) > $(WORK)/reensamblada.rom
	@cat $(WORK)/a_b00.out.bin $(WORK)/a_b01.out.bin $(WORK)/a_b02.out.bin $(foreach b,03 04 05 06,$(WORK)/b$(b).out.bin) $(WORK)/a_b07.out.bin > $(WORK)/reensamblada_a.rom
	@echo "$(SHA)  $(WORK)/reensamblada.rom" | sha256sum -c -
	@echo "$(SHA_A)  $(WORK)/reensamblada_a.rom" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: que el trazado se haya quedado viejo frente a lo declarado, y que quede algun byte
# sin explicar.
sanity: $(WORK)/b00.bin
	@echo "== la base =="
	@python3 tools/bancos.py
	@python3 tools/presupuesto.py
	@echo "== la otra version =="
	@VER=a python3 tools/bancos.py
	@VER=a python3 tools/presupuesto.py

densidad:
	@for b in $(BANCOS); do echo "-- b$$b"; python3 tools/densidad.py $(SRC)/holeinonespecial_b$$b.asm | tail -1; done
	@for b in $(PROPIOS); do echo "-- [a] b$$b"; python3 tools/densidad.py $(SRC)/holeinonespecial_a_b$$b.asm | tail -1; done

test:
	@echo "=================================================================="
	@echo " Tests"
	@echo "=================================================================="
	@python3 -m unittest discover -s tests -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la ROM, y la web. Necesitan PIL, numpy y lameenc: el python de Programs.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
imagenes: $(ROM)
	$(PYIMG) tools/imagenes.py docs/imagenes

gif: $(ROM)
	$(PYIMG) tools/escenas.py docs/imagenes

musica: $(ROM)
	$(PYIMG) tools/sonidos.py docs/audio

# Jekyll quita el solo de la carpeta de salida lo que ya no toca.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: all comprueba trace listado verify sanity densidad test imagenes gif musica web
