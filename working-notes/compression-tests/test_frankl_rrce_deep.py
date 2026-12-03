import math
import random
random.seed(1)
from itertools import combinations

def entropy(probs):
    h = 0.0
    for p in probs:
        if p > 1e-15:
            h -= p * math.log2(p)
    return h

def compute_H_union_R_unif(masks, n, alphas):
    N = 1 << n
    m = len(masks)
    union_dist = [0.0] * N
    for R in range(N):
        pR = 1.0
        for i in range(n):
            pR *= alphas[i] if (R & (1 << i)) else (1.0 - alphas[i])
        if pR < 1e-15:
            continue
        buckets = {}
        for s in masks:
            key = s & R
            if key not in buckets:
                buckets[key] = []
            buckets[key].append(s)
        for states in buckets.values():
            k = len(states)
            w = pR / (m * k)
            for a in states:
                for b in states:
                    union_dist[a | b] += w
    return entropy(union_dist)

def marginals_unif(masks, n):
    m = len(masks)
    cnt = [0] * n
    for s in masks:
        for i in range(n):
            if s & (1 << i):
                cnt[i] += 1
    return [c / m for c in cnt]

# 1. Exhaustive check on ALL families on n=3 (2^8 = 256 families) with |S|>=2 and pmax < 0.5
n = 3
N = 8
checked_3 = 0
min_diff_3 = 1e9
worst_3 = None
grid = [0.0, 0.2, 0.4, 0.6, 0.75, 0.85, 0.92, 0.97]
for fam_bits in range(1, 1 << N):
    masks = [s for s in range(N) if fam_bits & (1 << s)]
    if len(masks) < 2:
        continue
    if max(marginals_unif(masks, n)) < 0.5 - 1e-9:
        checked_3 += 1
        HA = math.log2(len(masks))
        best = max(compute_H_union_R_unif(masks, n, [a]*n) - HA for a in grid)
        if best < min_diff_3:
            min_diff_3 = best
            worst_3 = (masks, max(marginals_unif(masks, n)))

print(f"Exhaustive n=3: checked={checked_3}, min_diff={min_diff_3:+.6f}, worst={worst_3}")

# 2. Symmetric layer-union families (including Chase-Lovett approx UC!) for n=5, 6, 7, 8
# For symmetric families, we can compute H(A cup B_alpha) FAST using binomial weights on |R|=r!
def compute_H_union_R_sym(layers, n, alpha):
    """
    Fast exact computation for symmetric family S = union_{k in layers} binom([n], k).
    Actually for n <= 8, direct sum over |R|=r by symmetry is super fast (just pick R = {0..r-1})!
    """
    N = 1 << n
    layer_set = set(layers)
    masks = [s for s in range(N) if bin(s).count('1') in layer_set]
    m = len(masks)
    # By symmetry, the distribution of popcount |A cup B| depends ONLY on |R| = r!
    # Wait: even better, for fixed R = {0..r-1}, compute distribution of popcount |A cup B|,
    # because by symmetry across permutations of [n], averaged over all R of size r,
    # all sets of the SAME popcount k have the EXACT SAME probability!
    pop_prob = [0.0] * (n + 1)
    for r in range(n + 1):
        p_r = math.comb(n, r) * (alpha ** r) * ((1.0 - alpha) ** (n - r))
        if p_r < 1e-15:
            continue
        R = (1 << r) - 1
        buckets = {}
        for s in masks:
            key = s & R
            if key not in buckets:
                buckets[key] = []
            buckets[key].append(s)
        for states in buckets.values():
            k = len(states)
            w = p_r / (m * k)
            for a in states:
                for b in states:
                    pop_prob[bin(a | b).count('1')] += w
    # Now each set of size j has probability pop_prob[j] / comb(n, j)
    H = 0.0
    for j in range(n + 1):
        if pop_prob[j] > 1e-15:
            c = math.comb(n, j)
            pj = pop_prob[j] / c
            H -= pop_prob[j] * math.log2(pj)
    return H

print("\n--- Exhaustive Symmetric Layer-Union Families (n=5..8) with pmax < 0.5 ---")
for n in [5, 6, 7, 8]:
    worst_sym = (1e9, None, None, None)
    cnt_sym = 0
    for mask_L in range(1, 1 << (n + 1)):
        layers = [k for k in range(n + 1) if mask_L & (1 << k)]
        m = sum(math.comb(n, k) for k in layers)
        if m < 2:
            continue
        # avg size / n = p_i
        p = sum(k * math.comb(n, k) for k in layers) / (n * m)
        if p >= 0.5 - 1e-9:
            continue
        cnt_sym += 1
        HA = math.log2(m)
        best = -1e9
        best_a = 0.0
        for a in [0.0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.85, 0.92, 0.96, 0.985, 0.995]:
            val = compute_H_union_R_sym(layers, n, a) - HA
            if val > best:
                best = val
                best_a = a
        if best < worst_sym[0]:
            worst_sym = (best, layers, p, best_a)
    print(f"n={n}: checked {cnt_sym:3d} sym families, worst diff={worst_sym[0]:+.8f} at a={worst_sym[3]} for layers={worst_sym[1]} (p={worst_sym[2]:.4f})")

# 3. Check specifically Chase-Lovett style family at n=10: layers {4, 7, 8, 9, 10} (p < 0.5!)
# avg size = (4*210+7*120+8*45+9*10+10)/386 = (840+840+360+90+10)/386 = 2140/386 = 5.54 > 5
# And try layers {0, 4, 7, 8, 9, 10}? No, try layers {3, 4, 8, 9, 10}: m=386, p=0.430!
for n_cl, layers_cl in [(9, [3, 7, 8, 9]), (9, [4, 8, 9]), (10, [4, 8, 9, 10]), (10, [4, 9, 10]), (10, [0, 4, 8, 9, 10])]:
    m = sum(math.comb(n_cl, k) for k in layers_cl)
    p = sum(k * math.comb(n_cl, k) for k in layers_cl) / (n_cl * m)
    if p < 0.5:
        HA = math.log2(m)
        H0 = compute_H_union_R_sym(layers_cl, n_cl, 0.0) - HA
        best = max((compute_H_union_R_sym(layers_cl, n_cl, a) - HA, a) for a in [0.0, 0.2, 0.4, 0.6, 0.8, 0.9, 0.95, 0.98])
        print(f"CL-style n={n_cl} layers={layers_cl} |S|={m} p={p:.4f} | iid(a=0) diff={H0:+.6f} | max_a diff={best[0]:+.6f} at a={best[1]}")
