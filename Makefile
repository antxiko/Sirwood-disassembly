# Sirwood (Opera Soft, 1990, MSX, cinta) - desensamblado
#
# Una cinta con dos programas en cada cara: el cuento y la primera fase, y las otras dos fases. Cada programa: el nombre, un BIN (el cargador), la
# pantalla y dos bloques mas. La pantalla es la misma en los cuatro. Cada listado va en las direcciones donde se ejecuta.
#
# El orden: sacar los bloques -> trazar, juntar las notas y generar los listados -> reensamblar, volver a montar las dos caras y comprobar
# que salen byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hacen falta en la raiz sirwood_a.tsx y sirwood_b.tsx.

SHA_a = d72097d7344d5262bc5fdfa5a1c28889b55c672fcf5a0514769f4600e60ba497
SHA_b = 13fb2d0c400beea00d7dcde03ad410e8ebc6d037300d503257f7b476aac7867d
CARAS = sirwood_a.tsx sirwood_b.tsx
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = cargador_demo demo cargador_fase_1 fase_1 cargador_fase_2 fase_2 cargador_fase_3 fase_3
ORG_cargador_demo = 0xD000
TAM_cargador_demo = 0x401
TIT_cargador_demo = SIRWOOD - MSX (Opera Soft) - el cargador del cuento del principio
ORG_demo = 0x0100
TAM_demo = 0xA700
TIT_demo = SIRWOOD - MSX (Opera Soft) - el cuento del principio
ORG_cargador_fase_1 = 0xD000
TAM_cargador_fase_1 = 0x401
TIT_cargador_fase_1 = SIRWOOD - MSX (Opera Soft) - el cargador de la primera fase, el bosque
ORG_fase_1 = 0x0100
TAM_fase_1 = 0xA700
TIT_fase_1 = SIRWOOD - MSX (Opera Soft) - la primera fase, el bosque
ORG_cargador_fase_2 = 0xD000
TAM_cargador_fase_2 = 0x401
TIT_cargador_fase_2 = SIRWOOD - MSX (Opera Soft) - el cargador de la segunda fase, la cueva
ORG_fase_2 = 0x0100
TAM_fase_2 = 0xA700
TIT_fase_2 = SIRWOOD - MSX (Opera Soft) - la segunda fase, la cueva
ORG_cargador_fase_3 = 0xD000
TAM_cargador_fase_3 = 0x401
TIT_cargador_fase_3 = SIRWOOD - MSX (Opera Soft) - el cargador de la tercera fase, el castillo
ORG_fase_3 = 0x0100
TAM_fase_3 = 0xA700
TIT_fase_3 = SIRWOOD - MSX (Opera Soft) - la tercera fase, el castillo

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos

all: listado verify sanity

$(CARAS):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Sirwood (Opera Soft, 1990) para MSX, en cinta (.tsx), una por cara."
	@echo "     sha256 de la cara A: $(SHA_a)"
	@echo "     sha256 de la cara B: $(SHA_b)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(CARAS) tools/monta_cinta.py tools/tsx_parse.py
	@echo "$(SHA_a)  sirwood_a.tsx" | shasum -a 256 -c -
	@echo "$(SHA_b)  sirwood_b.tsx" | shasum -a 256 -c -
	@mkdir -p $(W)/cinta_a $(W)/cinta_b
	@$(PY) tools/tsx_parse.py sirwood_a.tsx $(W)/cinta_a > $(W)/cinta_a/bloques.txt
	@$(PY) tools/tsx_parse.py sirwood_b.tsx $(W)/cinta_b > $(W)/cinta_b/bloques.txt
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables_*.txt).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt $(SRC)/valores_*.json) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/contexto.py tools/valores.py
	$(PY) tools/anota.py
	@touch $@

$(SRC)/%.notes: $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes tools/msx.sym $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y las dos caras.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos caras, montadas con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@$(foreach m,$(MODS),echo "================ $(m)"; \
	  $(PY) tools/check_trace.py $(W)/$(m).trace.json $(SRC)/$(m).nocode && \
	  JUEGO=$(m) $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$(m).entries $(SRC)/$(m).notes $(SRC)/$(m).nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$(m).notes $(SRC)/$(m).asm && \
	  $(PY) tools/valida_c.py $(SRC)/$(m).asm $(SRC)/$(m).notes && \
	  JUEGO=$(m) ORG=$(ORG_$(m)) TAM=$(TAM_$(m)) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1;)

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio


JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
