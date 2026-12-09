#!/usr/bin/env bash
set -euo pipefail
command -v typst >/dev/null || { echo 'Install Typst 0.14.2 and add it to PATH.' >&2; exit 1; }
command -v montage >/dev/null || { echo 'Install ImageMagick.' >&2; exit 1; }
typst --version
