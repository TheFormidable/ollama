#!/bin/bash
# Instala la app de Ollama con CUDA en ~/Applications (sin sudo). Las bibliotecas CUDA se bajan de NVIDIA (varios GB).
set -euo pipefail
H=$(cd "$(dirname "$0")" && pwd -P); R=$HOME/xnu-nvg-motores/xnu-nvg; A="$HOME/Applications/Ollama xnu-nvg.app"
[ "$(uname -s)-$(uname -m)" = Darwin-x86_64 ] || { echo "Hace falta un Mac Intel"; exit 1; }
xcrun --sdk macosx --show-sdk-path >/dev/null 2>&1 || { xcode-select --install; echo "Instala las Command Line Tools y vuelve a ejecutar esto."; exit 1; }
if [ ! -d "$R/.git" ]; then git init -q "$R"; git -C "$R" remote add origin https://github.com/TheFormidable/xnu-nvg; fi
git -C "$R" fetch -q --depth 1 origin 48e006241eec24e52bc302a9dbcf6c8f2d7df23b; git -C "$R" checkout -q FETCH_HEAD
NVG_TOOLKIT_NO_EXTRAS=1 NVG_VENDOR_ROOT="$R/vendor-local" "$R/tools/xnvg-cuda" setup
T=$(mktemp -d); tar -xzf "$H/Ollama-app-macos-x86_64.tar.gz" -C "$T"
mkdir -p "$HOME/Applications"; rm -rf "$A"; mv "$T/Ollama.app" "$A"
ln -sfn "$R/build" "$A/Contents/Resources/cuda"; xattr -dr com.apple.quarantine "$A" 2>/dev/null || true
echo "LISTO: $A  (no aceptes sus actualizaciones: pondrían la versión oficial, sin CUDA)"
