#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
PY="${PYTHON:-python3}"
work=$(mktemp -d ./verify.XXXXXXXX)
trap 'rm -rf -- "$work"' EXIT
for name in edge drift census; do
    "${CXX:-clang++}" -O3 -std=c++17 "$name.cpp" -lz -o "$work/$name"
done
"$PY" bounds.py > bounds.log
"$PY" thresholds.py > thresholds.log
"$PY" stages.py > stages.log
"$work/edge" < edge.in > edge.log
"$PY" logs.py > "$work/table"
"$work/drift" < "$work/table" > drift.log
"$PY" stress.py > stress.log
if [ -n "${CENSUS_DATA:-}" ]; then
    "$work/census" "$CENSUS_DATA" > census.log
else
    mkdir "$work/data"
    "${CXX:-clang++}" -O3 -std=c++17 inputs/enumerate.cpp -lz -o "$work/enumerate"
    for n in 1 2 3 4 5 6; do (cd "$work" && ./enumerate "$n" > /dev/null); done
    "$work/census" "$work/data" > census.log
fi
cat bounds.log drift.log census.log
tail -2 stress.log
printf 'All certificates and replays passed.\n'
