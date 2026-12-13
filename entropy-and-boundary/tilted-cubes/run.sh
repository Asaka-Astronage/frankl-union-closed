#!/bin/sh
set -eu
cd "$(dirname "$0")"
python_bin=${PYTHON:-python3}
for script in checks/*.py; do
    "$python_bin" -IB "$script"
done
if [ "${1:-}" = "--experiments" ]; then
    build=$(mktemp -d)
    trap 'rm -rf -- "$build"' EXIT
    export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
    for script in experiments/*.py; do
        echo "$script"
        "$python_bin" -IB "$script"
    done
    for source in experiments/*.cpp; do
        echo "$source"
        "${CXX:-clang++}" -O3 -std=c++20 "$source" -o "$build/search"
        "$build/search"
    done
fi
