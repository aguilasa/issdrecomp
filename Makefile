# Atalhos para instalar, compilar e jogar o ISS Deluxe Recomp (Linux e macOS).
# No Windows use Install.bat / setup.ps1.
#
#   make                    abre o jogo (com o launcher)
#   make jogar ARGS="..."   abre o jogo passando opções ao executável
#   make direto             abre o jogo sem o launcher (--no-launcher)
#   make compilar           recompila o executável sem regerar o código C
#   make instalar DISCO=~/Downloads/ISS.zip   roda o setup.sh completo
#   make modkit             abre o ISS ModKit
#   make ajuda              mostra esta lista

GAME_DIR  := ISSDeluxeRecomp
BUILD_DIR := $(GAME_DIR)/build-release
EXE_NAME  := ISSDeluxe_Recompiled
EXE       := $(BUILD_DIR)/$(EXE_NAME)

# Python: o do pacote portátil que o setup.sh baixa, senão o do sistema.
PORTABLE_PY := .ferramentas/pack/python/bin/python3
PYTHON ?= $(if $(wildcard $(PORTABLE_PY)),$(abspath $(PORTABLE_PY)),python3)

ARGS  ?=
DISCO ?=

.DEFAULT_GOAL := jogar
.PHONY: jogar direto compilar instalar modkit ajuda verificar-exe

jogar: verificar-exe
	cd $(BUILD_DIR) && ./$(EXE_NAME) $(ARGS)

direto: verificar-exe
	cd $(BUILD_DIR) && ./$(EXE_NAME) --no-launcher $(ARGS)

compilar:
	cd $(GAME_DIR) && $(PYTHON) psxrecomp/psxrecomp_cli.py rebuild --config game.toml \
		--project-root . --build-dir build-release --target psx-runtime \
		--exe-basename $(EXE_NAME) --no-pgo

instalar:
	bash setup.sh $(if $(DISCO),"$(DISCO)")

modkit:
	sh modkit/modkit.sh

ajuda:
	@sed -n '1,11p' Makefile | sed 's/^# \{0,1\}//'

verificar-exe:
	@test -x $(EXE) || { echo "Executável não encontrado em $(EXE). Rode 'make instalar' antes."; exit 1; }
