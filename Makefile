# Barunba (Namcot, 1990, MSX2, disquete de 720 KB sin MSX-DOS) - desensamblado
#
# El orden: sacar los ficheros del disco (tools/fat.py) -> trazar el flujo de todos los modulos de codigo a la vez
# (tools/modulos.py) -> el listado de cada modulo -> comprobar que cada uno vuelve a dar sus bytes y que con ellos y
# los datos sale el disco entero (tools/rehace_dsk.py, sha1).
#
# El disco no se distribuye. Hace falta en disk/barunba.dsk; `make comprueba` verifica el sha1.

DSK      = disk/barunba.dsk
SHA1     = 2a86772d933bf6f073cc9002ccfc7ed8507036a2
SRC      = src
WORK     = work
TITULO   = Barunba - Namcot (1990) - MSX2 - disquete
PY      ?= python3
JEKYLL  ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
PYIMG   ?= C:/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MODULOS := $(shell $(PY) tools/modulos.py nombres)
ORG      = `$(PY) tools/modulos.py org $$m`

all: listado verify test

$(DSK):
	@echo "=================================================================="
	@echo " Falta $(DSK), y este repositorio NO lo distribuye."
	@echo " Es Barunba (Namcot, 1990) para MSX2, el disco de 737280 bytes."
	@echo " Ponlo en disk/ con ese nombre. Para comprobar que es el mismo:"
	@echo "     sha1sum $(DSK)"
	@echo "     $(SHA1)"
	@echo "=================================================================="
	@false

comprueba: $(DSK)
	@echo "$(SHA1)  $(DSK)" | sha1sum -c -

trace: $(DSK)
	$(PY) tools/modulos.py

listado: trace
	@for m in $(MODULOS); do \
	  [ -f $(SRC)/$$m.notes ] || touch $(SRC)/$$m.notes; \
	  $(PY) tools/mkasm.py $(WORK)/$$m.bin $(ORG) $(WORK)/$$m.trace.json $(SRC)/$$m.notes tools/msx.sym \
	        $(SRC)/barunba_$$m.asm "$(TITULO) - $$m" | tail -1 || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada modulo reensambla a sus bytes, y con ellos y los
# datos sale el disco entero.
verify: $(DSK)
	@for m in $(MODULOS); do \
	  sh tools/verify_build.sh $(SRC)/barunba_$$m.asm $(WORK)/$$m.bin $(ORG) $(WORK)/$$m.out.bin \
	     > $(WORK)/verify_$$m.txt || { cat $(WORK)/verify_$$m.txt; exit 1; }; \
	done
	@echo "los $(words $(MODULOS)) modulos reensamblan a sus bytes"
	@$(PY) tools/rehace_dsk.py

densidad:
	@for m in $(MODULOS); do echo "-- $$m"; $(PY) tools/densidad.py $(SRC)/barunba_$$m.asm | tail -2; done

test:
	@$(PY) -m unittest discover -s tests -v

# las vidas de los objetos de cada fase en nuestro emulador (work/registro_N.json, unos minutos por fase) y con
# ellas los enemigos animados y los jefes montados (work/bestiario), que tools/imagenes_web.py lleva a docs
bestiario:
	for f in 1 2 3 4 5; do $(PYIMG) tools/registro.py $$f && $(PYIMG) tools/bestiario.py $$f || exit 1; done

web:
	$(PYIMG) tools/jekyll.py docs
	$(PYIMG) tools/make_web.py docs/imagenes docs/index.html en
	$(PYIMG) tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	$(PYIMG) tools/check_enlaces.py $(WORK)/_site

.PHONY: all comprueba trace listado verify densidad test web bestiario
