#!/usr/bin/env bash
# Uso: empaquetar.sh <carpeta de trabajo>. Requiere go, git, zip y gcc-mingw-w64-x86-64.
set -euo pipefail
aqui=$(cd "$(dirname "$0")" && pwd); w=$(mkdir -p "$1" && cd "$1" && pwd)
commit=9111d0d7d06989a2bd4924e0127078952adcd305 # v0.9.0
[ -d "$w/src" ] || git clone -q https://github.com/verygoodplugins/whatsapp-mcp "$w/src"
git -C "$w/src" checkout -q "$commit"
p="$w/AgenteWhatsApp-instalador"; rm -rf "$p" "$p.zip"
mkdir -p "$p/motor/bridge" "$p/motor/servidor"
(cd "$w/src/whatsapp-bridge" && CGO_ENABLED=1 GOOS=windows GOARCH=amd64 CC=x86_64-w64-mingw32-gcc \
  go build -trimpath -ldflags "-s -w -extldflags=-static" -o "$p/motor/bridge/whatsapp-bridge.exe" .)
cp "$w/src/whatsapp-mcp-server/"{*.py,pyproject.toml,uv.lock} "$p/motor/servidor/"
cp "$w/src/LICENSE" "$p/motor/LICENSE-whatsapp-mcp.txt"
cp -r "$aqui/agente" "$aqui/instalar.ps1" "$p/"
cp "$aqui/ARRANCAR-WHATSAPP.cmd" "$p/motor/"
cp "$aqui/INSTALAR.cmd" "$aqui/DESINSTALAR.cmd" "$p/"
sed -i 's/$/\r/' "$p"/*.cmd "$p"/motor/*.cmd
(cd "$w" && zip -qr "$p.zip" "$(basename "$p")")
sha256sum "$p.zip"
