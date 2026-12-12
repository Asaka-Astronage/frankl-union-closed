#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
PY="${PYTHON:-python3}"
for check in certificate panels direct hinge
do
    "$PY" -B "$check.py" > "$check.log"
    printf 'passed %s\n' "$check"
done
