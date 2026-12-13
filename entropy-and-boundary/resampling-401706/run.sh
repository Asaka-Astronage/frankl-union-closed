#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
py="${PYTHON:-python3}"
"$py" -c "from pathlib import Path; import hashlib,sys; sys.exit(hashlib.sha256(Path('cert.txt').read_bytes()).hexdigest() != '33eba76aad419539d40186a8a0fb6f0be4e397a2107e9542b7253bfbb47f94b9')"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
"${CXX:-clang++}" -O3 -std=c++20 -pthread verify.cpp -o "$tmp/verify"
"$py" -IB tiny_verify.py
"$tmp/verify" < cert.txt
"$py" -B obstruction.py
"$py" -B ceiling_verify.py
"$py" -B lift_verify.py
