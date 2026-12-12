#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
for module in certify_cuts records population cuts tilt repeated early pin_lift flow combinatorics controls
do
    python3 -B "$module.py"
done
python3 -B scalar/p11_e1_c1_oracle_390/oracle_in_cone.py
python3 -B scalar/p10_e2_freq_budget_lp/finite_signs.py
python3 -B scalar/p10_e2_freq_budget_lp/certify_budget.py
