#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
src=$PWD
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
mkdir -p "$build/panels"
cp ./*.py ./*.lean ./cases.tsv ./lean-toolchain "$build/panels/"
ln -s "$src/../yz_exterior_audit" "$build/yz_exterior_audit"
cd "$build/panels"
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$PWD"
python3 scan.py
python3 adaptive_prices.py > adaptive.log
python3 translate.py
cmp counts.json "$src/counts.json"
cmp Replay.lean "$src/Replay.lean"
lean -DwarningAsError=true -o Scope.olean Scope.lean
lean -DwarningAsError=true Replay.lean
