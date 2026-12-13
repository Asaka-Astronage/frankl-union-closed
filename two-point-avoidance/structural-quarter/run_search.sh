#!/bin/zsh
set -eu
export TMPDIR="$PWD"
pids=()
clang++ -O3 -std=c++17 evolve.cpp -o evolve
for k in {7..12};do ./evolve T $k $k 200 1500 >dual$k.log & pids+=($!); done
for k in 7 13 19 25 31 37;do ./evolve P $k $((k==37?40:k+5)) 70 700 >primal$k.log & pids+=($!); done
for id in $pids;do wait $id;done
