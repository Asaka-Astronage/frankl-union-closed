#!/bin/zsh
set -eu
setopt pipefail
export TMPDIR="$PWD"
clang++ -std=c++17 -O3 finish.cpp -o finish
clang++ -std=c++17 -O3 classify.cpp -o classify
pids=()
for i in {0..7};do
  (./finish $i 8 | gzip -n -c >finish$i.log.gz) &
  pids+=($!)
done
for id in $pids;do wait $id;done
gzip -dc finish[0-7].log.gz | ./classify >catalog.jsonl 2>classify.log
cmp catalog.jsonl ../../entropy-and-boundary/coupled-record-audit/inputs/catalog.jsonl
python3 -B audit.py >audit.log
