#!/usr/bin/env bash
# Builds the thesis report PDF into the repo root (aux files go to .build/).
# The PDF name comes from the "%! jobname = ..." line at the top of report.tex (defaults to report.pdf).
# Usage: ./build.sh            build report.tex
#        ./build.sh report     build report.tex
#        ./build.sh clean      remove .build/ and generated PDF
set -euo pipefail
cd "$(dirname "$0")"

build() {
  local src="$1.tex" name
  name=$(sed -n 's/^%! *jobname *= *//p' "$src" | head -1)
  name=${name:-$1}
  latexmk -pdf -interaction=nonstopmode -halt-on-error -auxdir=.build -jobname="$name" "$src"
}

case "${1:-report}" in
  report) build report ;;
  clean)  rm -rf .build
          n=$(sed -n 's/^%! *jobname *= *//p' report.tex | head -1)
          rm -f "${n:-report}.pdf" ;;
  *)      echo "usage: $0 [report|clean]" >&2; exit 1 ;;
esac
