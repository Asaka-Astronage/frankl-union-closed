#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
src=$PWD
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
cp ./*.lean lean-toolchain "$scratch/"
cd "$scratch"
export LEAN_PATH="$scratch"
lean --version
for mod in GeneralUC FiberDecomp K4Fibers K4Main K5K6Main; do
    lean -DwarningAsError=true -o "$mod.olean" "$mod.lean"
done
lean -DwarningAsError=true VerifyAll.lean > axioms.txt
lean -DwarningAsError=true Tilt.lean >> axioms.txt
python3 - axioms.txt <<'PY'
from pathlib import Path
import re, sys
lines=Path(sys.argv[1]).read_text().splitlines()
assert len(lines)==28, lines
for line in lines:
    match=re.fullmatch(r"'[^']+' depends on axioms: \[([^\]]*)\]", line)
    assert match and set(match[1].split(', ')) <= {'propext','Classical.choice','Quot.sound'}, line
print('Checked the axiom lists for 25 theorems and three arithmetic lemmas.')
PY
for name in four_fibres localcheck local_separation phase_example overlapping_pairs entropy_tables; do
    python3 -B "$src/$name.py"
done
"${CXX:-c++}" -std=c++20 -O2 "$src/five_fibres.cpp" -o five_fibres
./five_fibres
