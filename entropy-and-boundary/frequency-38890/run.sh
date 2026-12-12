#!/bin/bash
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
unset PYTHONOPTIMIZE PYTHONPATH
python="${PYTHON:-python3}"
mkdir -p logs
pids=()
names=()
start_check() {
  local name=$1
  shift
  "$python" -B -u "$@" >"logs/$name.log" 2>&1 &
  pids+=("$!")
  names+=("$name")
}
start_check scalar scalar.py
start_check exterior exterior.py
for k in 0 1 2 3; do start_check kernel"$k" kernel.py "$k"; done
for k in 10 11 00 01; do start_check local"$k" local.py "$k"; done
start_check finite finite.py
start_check ceiling ceiling.py
start_check attacks attacks.py
start_check stress stress.py
start_check combined -m proposals.sweep
status=0
for i in "${!pids[@]}"; do
  name=${names[$i]}
  if wait "${pids[$i]}"; then
    echo "PASS $name"
    grep -E 'EXTERIOR PASS|kernel PASS|LOCAL PASS|comparison upper|families|integrated floor' "logs/$name.log" || true
  else
    cat "logs/$name.log" >&2
    status=1
  fi
done
if [ "$status" -ne 0 ]; then exit "$status"; fi
echo 'Replay complete at p=.38890. Read REPORT.md for the analytic proof and scope.'
