#!/bin/zsh
set -eu
export TMPDIR="$PWD"
clang++ -O3 -std=c++17 census.cpp -o census
for i in {1..6};do ./census uniform $i >uniform$i.log;done
./census small 0 >low.log
./census small 7 >high.log
./census bounded 7 >bounded7.log
pids=()
for i in {0..7};do
  ./census bounded 9 $i 8 >b9_$i.log &
  pids+=($!)
done
for id in $pids;do wait $id;done
