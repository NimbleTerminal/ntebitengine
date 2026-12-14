#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
site_root=$(pwd)
mkdir -p web/demos
for demo in bounce sprites text shaders loops ntui; do
  GOWORK="${NTEBITENGINE_WASM_WORK:-off}" GOOS=js GOARCH=wasm CGO_ENABLED=0 \
    go -C examples build -trimpath -o "$site_root/web/demos/$demo.wasm" "./$demo"
done
GOWORK=off go -C examples tool booba-assets --no-index "$site_root/web"
sh scripts/build-docs.sh
node --check web/site.js
node scripts/check-site.mjs
