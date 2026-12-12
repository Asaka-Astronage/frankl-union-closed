#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
py=${P12_PYTHON:-python3}
cxx=${CXX:-clang++}
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export P12_BIN_DIR="$work"
export PYTHONDONTWRITEBYTECODE=1
jobs=${P12_JOBS:-5}
compile() { "$cxx" -O3 -std=c++17 -march=native "$1.cpp" -o "$work/$2"; }
data() {
    compile orders_n9 p12_orders
    "$work/p12_orders" < orders8.txt > "$work/orders" 2> orders.log
    compile pair_graphs p12_graphs
    "$work/p12_graphs" > "$work/graphs" 2> pair_templates.log
    compile certify_n9 cert
    compile certify_pairs pairs
    compile joint_cases joint
    "$work/joint" generate 1 < "$work/graphs" | LC_ALL=C sort -u > "$work/combined"
    "$py" - "$work" <<'PYDATA'
import hashlib, json, sys
from pathlib import Path
for name, expected in json.loads(Path('input_hashes.json').read_text()).items():
    data = (Path(sys.argv[1]) / name).read_bytes()
    assert data.count(b'\n') == expected['records']
    assert hashlib.sha256(data).hexdigest() == expected['sha256']
PYDATA
}
scan() {
    "$py" run_certificate.py "$@" --orders "$work/orders" --exe "$work/cert" --jobs "$jobs"
}
again() {
    local kind=$1
    local src exe
    shift
    case "$kind" in
      orders) src="$work/orders"; exe="$work/cert";;
      pairs) src="$work/graphs"; exe="$work/pairs";;
      joint) src="$work/combined"; exe="$work/joint";;
    esac
    local lo=$1 hi=$2 cap=$3 prev=$4 name=$5
    shift 5
    "$py" replay_cases.py "$kind" "$lo" "$hi" "$cap" "$src" "$prev.open" "$name" --exe "$exe" --jobs "$jobs" "$@"
}
nine() {
    data
    for lo in 1 2 4 8 16 32; do
        scan "$lo" "$((2*lo-1))" 10000 --mode tight
        scan "$lo" "$((2*lo-1))" 50000 --mode pure3
    done
    again orders 32 63 2000000 cert_32_63_10000_tight cert_lower_final --mode tight
    scan 64 127 40000 --mode pure3
    again orders 64 127 2500000 cert_64_127_40000_pure3 cert_pure_retry --mode pure3
    scan 64 127 10000
    again orders 64 127 250000 cert_64_127_10000 cert_full_retry
    again orders 64 127 1200000 cert_full_retry cert_full_deep
    again orders 64 127 240000 cert_full_deep cert_full_tight --mode transfer
    again orders 64 127 1200000 cert_full_tight cert_full_strong --mode tight
    again orders 64 127 9000000 cert_full_strong cert_full_last --mode tight
    "$work/pairs" 64 127 12000 tight < "$work/graphs" > pairs_full.log 2> pairs_full.open
    again pairs 64 127 950000 pairs_full pairs_full_retry --mode tight
    again pairs 64 127 12000000 pairs_full_retry pairs_full_deep --mode tight
    "$work/joint" 64 127 500 < "$work/combined" > joint_1.log 2> joint_1.open
    again joint 64 127 40000 joint_1 joint_1_retry
    again joint 64 127 650000 joint_1_retry joint_1_deep
    again joint 64 127 8500000 joint_1_deep joint_1_last
    "$py" audit_certificate.py > n9_ledger.json
}
equality() {
    data
    scan 84 84 40000 --mode tie
    again orders 84 84 950000 cert_84_84_40000_tie cert_tie_retry --mode tie
    again orders 84 84 3600000 cert_tie_retry cert_tie_deep --mode tieplus
    "$work/pairs" 84 84 50000 tie < "$work/graphs" > pairs_tie.log 2> pairs_tie.open
    again pairs 84 84 600000 pairs_tie pairs_tie_retry --mode tieplus
    again pairs 84 84 3500000 pairs_tie_retry pairs_tie_deep --mode tieplus
    "$work/joint" 84 84 10000 tie < "$work/combined" > joint_tie.log 2> joint_tie.open
    again joint 84 84 350000 joint_tie joint_tie_retry --mode tieplus
    "$py" audit_equality.py > n9_equality_ledger.json
}
case "${1:-check}" in
    check)
        "$py" audit_certificate.py > "$work/ledger"
        cmp "$work/ledger" n9_ledger.json
        "$py" audit_equality.py > "$work/ties"
        cmp "$work/ties" n9_equality_ledger.json
        "$py" equality_classes.py > "$work/first-band"
        cmp "$work/first-band" equality.json
        "$py" equality_84.py > "$work/count"
        cmp "$work/count" equality_84.json
        ;;
    inputs) data ;;
    nine) nine ;;
    equality) equality ;;
    *) exit 2 ;;
esac
