#!/bin/bash
set -eu
cd replay_run
run_case() {
    label=$1
    shift
    ../run.sh "computation/$1" "${@:2}" > "../logs/extra-$label.log" 2>&1
}
run_case S11 max3_pure3_exterior_pair.py check .1898 .1259 &
p1=$!
run_case S7 sub45_affine_gate_projected_certificate.py sub54_38865_295 &
p2=$!
run_case S15 sub45_cutoff_039_certificate.py fit .09 .32 .322 .38 &
p3=$!
run_case S16 max2_38872_feature_gate_probe.py &
p4=$!
wait "$p1"; wait "$p2"; wait "$p3"; wait "$p4"
run_case S21 sub50_039_exterior_payoff_030.py
