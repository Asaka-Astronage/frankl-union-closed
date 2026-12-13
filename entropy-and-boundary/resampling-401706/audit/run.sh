#!/bin/sh
set -eu
cd "$(dirname "$0")"
py="${PYTHON:-python3}"
cxx="${CXX:-clang++}"
here=$PWD
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cd "$tmp"
"$cxx" -O3 -std=c++20 -pthread -fsanitize=undefined,signed-integer-overflow -fno-sanitize-recover=all "$here/indep_verify.cpp" -o indep_verify
"$py" -IB "$here/kernel_check.py"
./indep_verify "$here/../cert.txt"
"$py" -IB "$here/indep_tiny.py"
"$py" -IB "$here/indep_lift.py"
"$py" -IB "$here/indep_ceiling_obstruction.py"
