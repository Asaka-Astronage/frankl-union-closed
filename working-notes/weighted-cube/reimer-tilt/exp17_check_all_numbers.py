import math
from fractions import Fraction
from scipy.optimize import brentq

def h(x):
    if x <= 0.0 or x >= 1.0:
        return 0.0
    return -x * math.log(x) - (1.0 - x) * math.log(1.0 - x)

phi = (1.0 + math.sqrt(5.0)) / 2.0
psi = 1.0 - 1.0 / phi
ln2 = math.log(2.0)

print("=== 1. Exact constants check ===")
q_ind_p0 = 1.0 / ((4.0 * phi + 3.0) * math.log(phi))
q_BR_p0 = psi / (2.0 * ln2)
print(f"phi       = {phi:.12f}")
print(f"1/phi     = {1/phi:.12f}")
print(f"psi       = {psi:.12f}")
print(f"q_ind'(0) = {q_ind_p0:.12f}")
print(f"q_BR'(0)  = {q_BR_p0:.12f}")
print(f"diff      = {q_BR_p0 - q_ind_p0:.12f}")
print(f"q_BR(beta)=1/2 at beta = {2*psi*ln2:.12f}, t = {math.exp(-2*psi*ln2):.12f}")

print("\n=== 2. Check 4-set Reimer-condition counterexample to Weighted Reimer ===")
# n = 4: S = {{4}, {1,2}, {2,3}, {3,4}}, F = {{1,2,4}, {1,2}, {1,2,3}, {1,2,3,4}}
# Wait: check F is a filter on [4]!
# F = {12, 123, 124, 1234} = all supersets of {1, 2}! YES, F is a principal filter!
# Check intervals [a, F_a]:
#   a1 = {4}   -> F1 = {1,2,4}   ? Wait: {4} subset {1,2,4} (OK). Interval: {4, 14, 24, 124}
#   a2 = {1,2} -> F2 = {1,2}     : Interval: {12}
#   a3 = {2,3} -> F3 = {1,2,3}   : Interval: {23, 123}
#   a4 = {3,4} -> F4 = {1,2,3,4} : Interval: {34, 134, 234, 1234}
# Check pairwise disjointness:
#   {4,14,24,124} cap {12} = empty (all have 4 vs no 4)
#   {4,14,24,124} cap {23,123} = empty (all have 4 vs no 4)
#   {4,14,24,124} cap {34,134,234,1234} = empty (none have 3 vs all have 3)
#   {12} cap {23,123} = empty (no 3 vs has 3)
#   {12} cap {34,134,234,1234} = empty (no 3 vs has 3)
#   {23,123} cap {34,134,234,1234} = empty (no 4 vs has 4)
# ALL 4 INTERVALS ARE PAIRWISE DISJOINT, AND F IS A FILTER!
pairs = [
    (0b1000, 0b1011), # {4} -> {1,2,4}
    (0b0011, 0b0011), # {1,2} -> {1,2}
    (0b0110, 0b0111), # {2,3} -> {1,2,3}
    (0b1100, 0b1111), # {3,4} -> {1,2,3,4}
]
F_set = {f for _, f in pairs}
for f in F_set:
    for i in range(4):
        assert (f | (1 << i)) in F_set, "Not filter"
for i in range(4):
    a1, f1 = pairs[i]
    assert (a1 & f1) == a1
    for j in range(i + 1, 4):
        a2, f2 = pairs[j]
        u = a1 | a2
        inter = f1 & f2
        assert (u & inter) != u, "Overlap!"
print("  Verified: F is a filter and all 4 intervals are pairwise disjoint!")
# Compute Weighted Reimer at beta = 0, 1, 2:
# Z(beta) = e^beta + 3 e^{2 beta}
for beta in [0.0, 0.5, 1.0, 1.5, 2.0]:
    r = math.exp(beta)
    Z = r + 3 * r * r
    E = (r + 6 * r * r) / Z
    p = r / (1.0 + r)
    rhs = (p / math.log(1.0 + r)) * math.log(Z)
    print(f"  beta={beta:4.1f}: E|A|={E:.6f}, (p/log(1+e^b))*logZ={rhs:.6f}, diff={E - rhs:+.6f}")

print("\n=== 3. Check 3-set heterogeneous-beta counterexample to E_{pi_beta}|A| >= E_{pi_0}|A| ===")
# F = {{1}, {2,3,4}, {1,2,3,4}} (union-closed!)
# beta_1 = 10, beta_2 = beta_3 = beta_4 = 0
F_het = [0b0001, 0b1110, 0b1111]
for a in F_het:
    for b in F_het:
        assert (a | b) in F_het
E0 = sum(bin(a).count("1") for a in F_het) / len(F_het)
b1 = 10.0
ws = [math.exp(b1 if (a & 1) else 0.0) for a in F_het]
Eb = sum(bin(a).count("1") * w for a, w in zip(F_het, ws)) / sum(ws)
print(f"  F = {{{{1}}, {{2,3,4}}, {{1,2,3,4}}}}: E_0|A| = {E0:.6f}, E_{{beta1=10}}|A| = {Eb:.6f} < E_0|A|!")

print("\n=== 4. Verify Wall W2 witness at beta = 0.425 (just below beta_wall = 0.425509) ===")
beta = 0.425
q = 0.58
eps = 1.0 - 0.5 / q
log1pe = math.log(1.0 + math.exp(-beta))
ub = ((1.0 - eps)**2) * log1pe - (1.0 - eps) * (h(q) - beta * q)
print(f"  At beta={beta}, q={q}, eps={eps:.6f}: (1-eps)^2*log(1+e^-b) - (1-eps)*(h(q)-bq) = {ub:+.8e} < 0!")

print("\n=== 5. Verify Boppana inequality at 10000 grid points (sanity check) ===")
import numpy as np
qs = np.linspace(1e-8, 1.0 - 1e-8, 10000)
bop = (-qs**2*np.log(qs**2) - (1-qs**2)*np.log(1-qs**2)) - phi * qs * (-qs*np.log(qs) - (1-qs)*np.log(1-qs))
print(f"  min(h(q^2) - phi*q*h(q)) = {float(np.min(bop)):+.6e}")
