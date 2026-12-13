#!/usr/bin/env bash
# Builds the thesis report. ALL build output (aux files and report.pdf) goes to .build/ (see .latexmkrc);
# the finished PDF is then copied to the repo root as NakhyeS-MTReport.pdf, the only generated file there.
# Usage: ./build.sh            build report.tex
#        ./build.sh report     build report.tex
#        ./build.sh clean      remove .build/ and NakhyeS-MTReport.pdf
set -euo pipefail
cd "$(dirname "$0")"

OUT=.build
PDF_NAME=NakhyeS-MTReport.pdf

case "${1:-report}" in
  report) latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$OUT" -auxdir="$OUT" report.tex
          cp "$OUT/report.pdf" "$PDF_NAME"
          echo "-> $PDF_NAME" ;;
  clean)  rm -rf "$OUT" "$PDF_NAME" ;;
  *)      echo "usage: $0 [report|clean]" >&2; exit 1 ;;
esac
