#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
export PYTHONHASHSEED=0 LC_ALL=C
PY="${PYTHON:-python3}"
scratch=$(mktemp -d "$PWD/.verify.XXXXXXXX")
cleanup() {
    if [ -f "$scratch/check" ]; then unlink "$scratch/check"; fi
    if [ -f "$scratch/laws.txt" ]; then unlink "$scratch/laws.txt"; fi
    rmdir "$scratch"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM
export TMPDIR="$scratch" CLANG_MODULE_CACHE_PATH="$scratch/modules"
"$PY" -IB certify.py
"$PY" -B kl.py
"${CXX:-clang++}" -O3 -std=c++20 -fno-modules crosscheck.cpp -o "$scratch/check"
"$scratch/check" "$scratch/laws.txt"
"$PY" -B check_examples.py "$scratch/laws.txt"
"$PY" -IB replay_notes.py
echo 'PASS: Phase 18'
