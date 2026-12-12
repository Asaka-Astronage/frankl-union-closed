#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
src=$PWD
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
cp ./*.lean ./lean-toolchain "$build/"
cd "$build"
export LEAN_PATH="$build"
for module in Research Target Fibres Results Sharp Logic Policy Pass01 Pass02 Pass03 Sync Pass04 Pass05 Pass06 Pass07 Update Trace Family Bridge Concrete Example Repaired Finite
do
    lean -DwarningAsError=true -o "$module.olean" "$module.lean"
done
python3 "$src/small_cases.py"
python3 "$src/five_points.py"
