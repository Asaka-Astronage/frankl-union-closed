#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
unset PYTHONOPTIMIZE
PY="${PYTHON:-python3}"
tmp=$(mktemp -d "$PWD/.check.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
trap 'exit 1' HUP INT TERM
"${CXX:-clang++}" -O3 -std=c++17 edge.cpp -o "$tmp/edge"
"${CXX:-clang++}" -O3 -std=c++17 high.cpp -o "$tmp/high"
"$PY" constants.py
"$PY" majority.py
"$PY" stages.py "$tmp/edge.in"
"$tmp/edge" <"$tmp/edge.in" >"$tmp/edge.log"
awk '{u+=$4;v+=$7;w+=$9} END{print NR,"edge stages,",u,"scalar intervals,",v,"dual bands,",w,"dual boxes"}' "$tmp/edge.log"
"$PY" obstruction.py
"$PY" audit.py "$tmp/edge.in"
"$PY" zero.py "$tmp/zero.in"
"$tmp/high" <"$tmp/zero.in"
"$PY" probe.py
echo "All checks passed."
