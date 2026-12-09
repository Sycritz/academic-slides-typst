#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="/workspace/.local/bin:$PATH"
export TYPST_FONT_PATHS="${TYPST_FONT_PATHS:-/workspace/.local/share/fonts}"
export TYPST_PACKAGE_CACHE_PATH="${TYPST_PACKAGE_CACHE_PATH:-/workspace/.local/share/typst/packages}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-/tmp/academic-slides-cache}"
mkdir -p "$XDG_CACHE_HOME" previews/comparison
for style in minimalist sci-brain calmly; do
  mkdir -p "previews/$style"
  typst compile --root . "prototypes/$style/main.typ" "previews/$style/deck.pdf"
  typst compile --root . --ppi 72 "prototypes/$style/main.typ" "previews/$style/slide-{p}.png"
  images=(); for n in $(seq 1 18); do images+=("previews/$style/slide-$n.png"); done
  montage "${images[@]}" -tile 2x -geometry 600x338+6+6 "previews/$style/contact-sheet.png"
done
for n in $(seq 1 18); do
  montage "previews/minimalist/slide-$n.png" "previews/sci-brain/slide-$n.png" "previews/calmly/slide-$n.png" -tile 1x3 -geometry 960x540+0+6 "previews/comparison/slide-$n.png"
done
