#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
PY="${PYTHON:-python3}"
"${CXX:-clang++}" -O3 -std=c++17 enumerate.cpp -o .enum
./.enum >orbits.txt 2>orbits.log
"$PY" -c 'from pathlib import Path; Path(".enum").unlink()'
"$PY" -u census.py >census.log &
cpid=$!
"$PY" -u examples.py stress >stress.log &
spid=$!
"$PY" -u examples.py >named.log
"$PY" -u large.py >large.log
"$PY" -u prefix_bound.py >prefix_bound.log
"$PY" -u entropy.py >entropy.log
"$PY" -u product.py >product.log
"$PY" -u joint.py >joint.log
wait "$spid"
wait "$cpid"
"$PY" -u structural.py >structural.log
"$PY" -u controls.py >controls.log &
xpid=$!
"$PY" -u verify.py >verify.log
wait "$xpid"
cat prefix_bound.log census.log structural.log verify.log
