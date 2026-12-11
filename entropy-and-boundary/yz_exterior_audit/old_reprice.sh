#!/bin/sh
set -eu
root0="$PWD"
archive=replay_run/computation/sub30_astronage_0905/frankl-3850905-67375c7.tar.gz
if [ ! -f "$archive" ]; then
    curl -fLsS --connect-timeout 8 --max-time 100 'https://codeload.github.com/Asaka-Astronage/frankl-3850905/tar.gz/67375c795007517d947ea4bf97e092bfc8dc4fb9' -o "$archive"
fi
echo "558337c6bca88029d2798c877c309d3dc7b910de57e80606bcdd5fdb97509262  $archive" | shasum -a 256 -c -
cd replay_run
run_old() {
    key=$1
    shift
    "$root0/run.sh" "$@" > "$root0/logs/rerun-$key.log" 2>&1
}
run_old residual-692027 computation/max3-reprice-residual.py 0.385091692027 --cut 0 --passes 7 --keep 2 --require &
a=$!
run_old erasure-sharp-6928 computation/max3-reprice-erasure-probe.py 0.3850916928 --weight 65000 --weight 90000 --passes 7 --keep 2 --high-deletion --require &
b=$!
run_old erasure-sharp-6922 computation/max3-reprice-erasure-probe.py 0.3850916922 --weight 6500 --weight 11500 --passes 7 --keep 2 --high-deletion --require &
c=$!
wait "$a"; wait "$b"; wait "$c"
