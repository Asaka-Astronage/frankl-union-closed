#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
python="${PYTHON:-python3}"
tmp=$(mktemp -d "${TMPDIR:-/tmp}/phase16c.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
for name in deck independent designs clique graphs othergraphs; do
    if [[ $name == independent ]]; then
        "${CXX:-clang++}" -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all "$name.cpp" -o "$tmp/$name"
    else
        "${CXX:-clang++}" -O3 -std=c++17 "$name.cpp" -o "$tmp/$name"
    fi
done
"$tmp/graphs" >"$tmp/descending" &
first=$!
"$tmp/othergraphs" >"$tmp/ascending" &
second=$!
"$tmp/deck" >"$tmp/deck.data"
"$python" verify.py "$tmp"
cat prices.txt linear.txt one.txt | "$tmp/independent" "$tmp/deck.data" "$tmp/bounds"
"$tmp/clique"
"$python" designs.py | "$tmp/designs"
wait "$first"
wait "$second"
cat "$tmp/descending" "$tmp/ascending"
echo 'All checks passed.'
