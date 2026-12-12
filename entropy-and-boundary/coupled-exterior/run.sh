#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
py="${PYTHON:-python3}"
run() {
  printf 'Running %s\n' "$1"
  "$py" -B -u "$1.py" > "$1.log"
  cat "$1.log"
}
if [ "${REPLAY_ONLY:-0}" != 1 ]; then
  run mark
  run ceiling
fi
run exterior
run disclosed
run trajectory
run sharp
run two
run obstruction
run upper
run sweep
run finite
