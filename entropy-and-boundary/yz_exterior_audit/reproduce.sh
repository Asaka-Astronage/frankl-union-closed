#!/bin/sh
# Run at the audit root. The input tree is read-only for every phase.
set -eu
cd "$(dirname "$0")"
mkdir -p logs records
if [ ! -d replay_run ]; then cp -R upstream/anc replay_run; fi
./run.sh replay_run/prepare_data.py > logs/prepare.log
./run.sh source_audit.py > logs/sources.log
./run.sh claim_slice.py > logs/claim-slice.log
for group in exterior early outer lower upper last; do
    ./run.sh replay_driver.py "$group" > "logs/$group.log"
    diff -u "upstream/anc/transcripts/$group.log" "logs/$group.log" > "logs/$group.diff"
    echo 0 > "logs/$group.exit"
done
./traced_replay.sh
./run.sh verify_outputs.py > logs/verified-outputs.log
./run.sh families.py > logs/families.json
./run.sh read_fact.py b50f6efc2efe1bd8 > records/common-gate.txt
./run.sh read_fact.py a063ba0d0b14cc2f > records/binomial-contraction.txt
./run.sh read_fact.py 28e71cd17bc1a5be > records/early-transport.txt
for pair in 'legal_paths legal-paths' 'exact_chains exact-chains' 'reassembly_exact reassembly-exact' 'block_tests block-tests' 'finite_exact finite-exact' 'equality_witnesses equality-witnesses' 'optimized_sites optimized-sites' 'marked_families marked-families' 'planes planes' 'mean_transfer mean-transfer' 'transport_constants transport-constants' 'early_full early-decimal' 'low_profile low-profile' 'operands operands' 'historical_scalars historical-scalars'; do
    set -- $pair
    ./run.sh "$1.py" > "logs/$2.log"
done
./run.sh optimized_sites.py --marked > logs/optimized-marked.log
for g in early outer lower; do ./run.sh locate.py "$g" > "logs/locate-$g.log"; done
./run.sh scalar_checks.py > logs/weak-scalar.log
sed -n 's/^outer \([0-9][0-9]*\) tail /\1 /p' logs/weak-scalar.log > logs/outer-physical.log
./run.sh lower_check.py > logs/lower-decimal.log
./run.sh hermite_check.py 0 > logs/hermite-0.log
for first in 0 96 192 288; do
    ./run.sh hermite_check.py 1 "$first" "$((first + 96))" > "logs/entropy-hermite-$first.log"
done
cat logs/entropy-hermite-0.log logs/entropy-hermite-96.log logs/entropy-hermite-192.log logs/entropy-hermite-288.log > logs/hermite-1.log
for first in 0 8 16 24 25 26 27 28 29 30 31; do
    if [ "$first" -lt 24 ]; then end=$((first+8)); else end=$((first+1)); fi
    ./run.sh lower_cover.py "$first" "$end" > "logs/compact-final-$first.log"
done
cat logs/compact-final-*.log > logs/compact-decimal.log
./extra_runs.sh
./old_reprice.sh > logs/old-reprice.log
./run.sh legacy_results.py > logs/legacy-results.log
./run.sh verify_audit.py > logs/verify-audit.log
