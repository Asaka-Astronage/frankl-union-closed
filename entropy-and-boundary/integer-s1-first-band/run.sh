#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
PY="${PYTHON:-python3}"
work=$(mktemp -d "$PWD/.replay.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
for name in decks second hunt; do
    "${CXX:-clang++}" -O3 -std=c++17 "$name.cpp" -o "$work/$name"
done
"$work/decks" > "$work/six.dat"
"$work/decks" graph > "$work/nine.bin"
"$PY" certify.py "$work"
"$work/second" < "$work/expected"
"$PY" verify.py
"$PY" splits.py
mkdir "$work/repeat"
export work
printf '%s\n' {10..20} | xargs -P "${JOBS:-2}" -n 1 /bin/bash -c '"$work/hunt" "$1" "$work/repeat" > "$work/repeat/$1.log"' replay
diff -rq search "$work/repeat"
cat "$work/repeat"/*.log
"$PY" catalog.py "$work/repeat"
echo "All checks passed"
