#!/usr/bin/env bash
# Build one TikZ figure: xelatex -> PDF -> 600 dpi PNG -> copy PNG to the output folder.
# Usage: ./build.sh figure.tex [output_dir]
#   output_dir defaults to the Windows Figures folder.
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_OUT="/mnt/c/Users/130bb/Desktop/ASO/12월1주차/Figures"

if [ $# -lt 1 ]; then
  echo "usage: $0 figure.tex [output_dir]" >&2
  exit 1
fi

TEX="$(realpath "$1")"
OUT="${2:-$DEFAULT_OUT}"
NAME="$(basename "$TEX" .tex)"
BUILD="$(mktemp -d)"
trap 'rm -rf "${BUILD:?}"' EXIT

# Compile in a temporary folder so .aux and .log stay out of the source folder.
cd "$(dirname "$TEX")"
if ! TEXINPUTS="$KIT_DIR//:" xelatex -interaction=nonstopmode -halt-on-error \
      -output-directory="$BUILD" "$TEX" > "$BUILD/xelatex.out" 2>&1; then
  grep -A3 '^!' "$BUILD/$NAME.log" >&2 || tail -20 "$BUILD/xelatex.out" >&2
  exit 1
fi

# PDF -> PNG at 600 dpi, with the dpi stored in the file.
python3 - "$BUILD/$NAME.pdf" "$BUILD/$NAME.png" <<'EOF'
import sys
import pymupdf
from PIL import Image
pdf, png = sys.argv[1], sys.argv[2]
pymupdf.open(pdf)[0].get_pixmap(dpi=600).save(png)
im = Image.open(png)
im.save(png, dpi=(600, 600))
print(f"{png}: {im.size[0]}x{im.size[1]} px, 600 dpi")
EOF

mkdir -p "$OUT"
cp "$BUILD/$NAME.png" "$OUT/$NAME.png"
echo "saved: $OUT/$NAME.png"
