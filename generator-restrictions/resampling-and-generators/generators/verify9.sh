#!/bin/bash
# Run the nine-generator enumerations in serial.
# Add --both for the alternate run with physical reconstruction.
set -euo pipefail
cd "$(dirname "$0")"
src=$PWD
base="$(cd ../.. && pwd)"
mkdir -p "$base/work"
cache=$(mktemp -d "$base/work/gen9-check.XXXXXXXX")
cd "$cache"
printf 'Replay directory %s\n' "$cache"
clang++ -std=c++20 -O3 "$src/bases.cpp" -o bases
clang++ -std=c++20 -O3 "$src/extend.cpp" -o extend
clang++ -std=c++20 -O3 -DK=9 "$src/search.cpp" -o search9
./bases 8 >b8
./extend 8 <b8 >b9
test "$(wc -l <b9)" -eq 15478052
./search9 1 0 0 1 <b9 >first9.log
for i in 0 1 2; do ./search9 3 "$i" 1 15478052 <b9 >"rest9_${i}.log"; done
if [[ "${1:-}" != --both ]]; then
    python3 -IB "$src/audit9.py" . --original-only
    exit
fi
clang++ -std=c++20 -O3 "$src/alternate.cpp" -o alternate
clang++ -std=c++20 -O3 -DK=9 -DLOOSE -DAUDIT "$src/search.cpp" -o audit9
./alternate 8 <b8 >alt9
test "$(wc -l <alt9)" -eq 12164313
for i in 0 1 2; do ./audit9 3 "$i" 0 12164313 <alt9 >"audit9_${i}.log"; done
python3 -IB "$src/audit9.py" . --both
