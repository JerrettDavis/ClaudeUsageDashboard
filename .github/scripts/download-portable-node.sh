#!/usr/bin/env bash
set -euo pipefail

version="v$1"
arch="$2"
mkdir -p portable-node

if [[ "$arch" == "win-x64" ]]; then
  curl -fL --retry 3 "https://nodejs.org/dist/${version}/node-${version}-${arch}.zip" -o node.zip
  pwsh -NoProfile -Command "\$ErrorActionPreference = 'Stop'; Expand-Archive -LiteralPath 'node.zip' -DestinationPath . -Force"
  cp "node-${version}-${arch}/node.exe" portable-node/
else
  curl -fL --retry 3 "https://nodejs.org/dist/${version}/node-${version}-${arch}.tar.gz" -o node.tar.gz
  tar -xzf node.tar.gz
  cp "node-${version}-${arch}/bin/node" portable-node/
fi
