#!/bin/bash
# Run the full seven- and eight-generator checks with Apple Clang.
set -euo pipefail
cd "$(dirname "$0")"
source_dir="$PWD"
rootdir="$(cd ../.. && pwd)"
mkdir -p "$rootdir/work"
cache="$(mktemp -d "$rootdir/work/gen-check.XXXXXXXX")"
cd "$cache"
printf 'Replay directory %s\n' "$cache"
clang++ -std=c++20 -O3 "$source_dir/bases.cpp" -o bases
clang++ -std=c++20 -O3 "$source_dir/extend.cpp" -o extend
clang++ -std=c++20 -O3 -DK=7 -DPLAIN "$source_dir/search.cpp" -o plain7
clang++ -std=c++20 -O3 -DK=7 "$source_dir/search.cpp" -o fast7
clang++ -std=c++20 -O3 -DK=8 "$source_dir/search.cpp" -o fast8
clang++ -std=c++20 -O3 -DK=8 -DLOOSE -DAUDIT "$source_dir/search.cpp" -o audit8
./bases 7 >b7
./bases 8 >b8
./extend 7 <b7 >x8
./plain7 <b7 >plain7.log
./fast7 <b7 >fast7.log
./fast8 1 0 0 1 <b8 >first8.log
./fast8 1 0 1 294007 <b8 >rest8.log
./audit8 <x8 >audit8.log
python3 -IB "$source_dir/audit.py" .
