#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
out=${1:?Provide output directory}
mkdir -p "$out"
rsvg-convert -w 480 -h 160 "$root/branding/soberos-logo-dark.svg" -o "$out/logo.png"
rsvg-convert "$root/branding/plymouth/dot.svg" -o "$out/dot.png"
