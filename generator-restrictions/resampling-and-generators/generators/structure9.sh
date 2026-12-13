#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
src=$PWD
base="$(cd ../.. && pwd)"
mkdir -p "$base/work"
cache=$(mktemp -d "$base/work/str9-check.XXXXXXXX")
cd "$cache"
printf 'Replay directory %s\n' "$cache"
clang++ -O3 -std=c++20 "$src/bases.cpp" -o bases
clang++ -O3 -std=c++20 "$src/extend.cpp" -o extend
clang++ -O3 -std=c++20 -DK=9 -DBOUNDARY -DAUDIT "$src/search.cpp" -o boundary9
./bases 8 >b8
./extend 8 <b8 >b9
test "$(wc -l <b9)" -eq 15478052
./boundary9 <b9 >boundary9.log
python3 -IB "$src/structure9.py" boundary9.log
