#!/bin/sh
# ISS Deluxe Recomp installer for Mac: double-click this file.
# Instalador do ISS Deluxe Recomp para Mac: clique duas vezes neste arquivo.
# (Se o Mac disser que não pode abri-lo: botão direito > Abrir > Abrir.)
cd "$(dirname "$0")" || exit 1
exec bash ./install.sh "$@"
