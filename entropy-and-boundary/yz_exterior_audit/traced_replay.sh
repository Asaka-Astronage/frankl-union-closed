#!/bin/sh
set -eu
mkdir -p logs/traces
YZ_TRACE_DIRECTORY=$(mktemp -d "$PWD/logs/traces/run.XXXXXX")
export YZ_TRACE_DIRECTORY YZ_REPLAY_ROOT="$PWD/replay_run" PYTHONPATH="$PWD/trace"
pids=
for group in exterior early outer lower upper last; do
    (./run.sh replay_driver.py "$group" > "logs/traced-$group.log" 2>&1 &&
      cmp "logs/traced-$group.log" "upstream/anc/transcripts/$group.log" &&
      echo 0 > "logs/traced-$group.exit") &
    pids="$pids $!"
done
for child in $pids; do wait "$child"; done
echo "$YZ_TRACE_DIRECTORY" > logs/trace-directory.txt
