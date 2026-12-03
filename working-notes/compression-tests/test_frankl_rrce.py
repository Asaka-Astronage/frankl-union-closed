import math
import random
random.seed(1)

def entropy(probs):
    h = 0.0
    for p in probs:
        if p > 1e-15:
            h -= p * math.log2(p)
    return h

def compute_H_union_R(dist, n, alphas):
    N = 1 << n
    union_dist = [0.0] * N
    support = [s for s in range(N) if dist[s] > 1e-15]
    for R in range(N):
        pR = 1.0
        for i in range(n):
            pR *= alphas[i] if (R & (1 << i)) else (1.0 - alphas[i])
        if pR < 1e-15:
            continue
        buckets = {}
        for s in support:
            key = s & R
            if key not in buckets:
                buckets[key] = []
            buckets[key].append(s)
        for states in buckets.values():
            Z = sum(dist[s] for s in states)
            if Z < 1e-15:
                continue
            invZ = pR / Z
            for a in states:
                pa = dist[a]
                for b in states:
                    union_dist[a | b] += pa * dist[b] * invZ
    return entropy(union_dist)

def marginals(dist, n):
    m = [0.0] * n
    for s, p in enumerate(dist):
        if p > 0:
            for i in range(n):
                if s & (1 << i):
                    m[i] += p
    return m

def test_family(name, masks, n, probs=None):
    N = 1 << n
    dist = [0.0] * N
    if probs is None:
        for s in masks:
            dist[s] = 1.0 / len(masks)
    else:
        for s, p in zip(masks, probs):
            dist[s] = p
    HA = entropy(dist)
    m = marginals(dist, n)
    pmax = max(m)
    best_H = -1.0
    best_a = None
    for k in range(51):
        a = k * 0.99 / 50.0
        H = compute_H_union_R(dist, n, [a]*n)
        if H > best_H:
            best_H = H
            best_a = a
    print(f"{name:30s} | n={n} |S|={len(masks):3d} pmax={pmax:.4f} | H(A)={HA:.6f} max_a H(AuB)={best_H:.6f} (diff={best_H-HA:+.6f} at a={best_a:.3f})")

# 1. Raz's Counterexample (n=8, |S|=11, pmax=5/11=0.4545)
raz_sets = [
    [1,2,3,4,5,6,7,8],
    [2,4,6,7,8],
    [1,3,5,8],
    [1,4,7,8],
    [2,3,5,6],
    [1,3,7],
    [2,3,5],
    [2,4,6],
    [4,5,6,7],
    [8],
    [1]
]
raz_masks = [sum(1 << (x-1) for x in s) for s in raz_sets]
test_family("Raz 2017 Reimer CE", raz_masks, 8)

# 2. Chase-Lovett style: all sets of size 2 in [5] (p=0.4)
cl5 = [s for s in range(32) if bin(s).count('1') == 2]
test_family("Layer k=2 of [5] (p=0.4)", cl5, 5)

# 3. Layer k=2 of [5] plus all sets of size >= 4
cl5b = [s for s in range(32) if bin(s).count('1') in (2, 4, 5)]
test_family("CL approx UC n=5 (k=2,4,5)", cl5b, 5)

# 4. Random non-UC families with pmax < 0.5 on n=3,4,5
rng = random.Random(42)
min_diff_unif = 1e9
worst_case = None
tested = 0
for n in [3, 4, 5]:
    N = 1 << n
    for trial in range(1200):
        k = rng.randint(2, N - 1)
        masks = rng.sample(range(N), k)
        dist = [0.0] * N
        for s in masks:
            dist[s] = 1.0 / k
        m = marginals(dist, n)
        if max(m) < 0.5 - 1e-9:
            tested += 1
            HA = entropy(dist)
            best_H = max(compute_H_union_R(dist, n, [a]*n) for a in [0.0, 0.25, 0.5, 0.75, 0.9, 0.95])
            diff = best_H - HA
            if diff < min_diff_unif:
                min_diff_unif = diff
                worst_case = (n, masks, max(m), HA, best_H)

print(f"\nRandom uniform families with pmax < 0.5: tested={tested}, min_diff={min_diff_unif:+.6f}")
if worst_case:
    n, masks, pmax, HA, best_H = worst_case
    print(f"Worst uniform case: n={n}, |S|={len(masks)}, pmax={pmax:.4f}, H(A)={HA:.6f}, best_H={best_H:.6f}, masks={masks}")

# 5. General (non-uniform) distributions with pmax < 0.5
min_diff_gen = 1e9
worst_gen = None
tested_gen = 0
for n in [2, 3, 4]:
    N = 1 << n
    for trial in range(2500):
        prob_on = rng.uniform(0.25, 1.0)
        w = [rng.expovariate(1.0) if rng.random() < prob_on else 0.0 for _ in range(N)]
        tot = sum(w)
        if tot == 0:
            continue
        dist = [x / tot for x in w]
        m = marginals(dist, n)
        if max(m) < 0.5 - 1e-6 and entropy(dist) > 1e-6:
            tested_gen += 1
            HA = entropy(dist)
            best_H = max(compute_H_union_R(dist, n, [a]*n) for a in [0.0, 0.3, 0.6, 0.85, 0.95, 0.99])
            diff = best_H - HA
            if diff < min_diff_gen:
                min_diff_gen = diff
                worst_gen = (n, dist, max(m), HA, best_H)

print(f"\nRandom general distributions with pmax < 0.5: tested={tested_gen}, min_diff={min_diff_gen:+.6f}")
if worst_gen:
    n, dist, pmax, HA, best_H = worst_gen
    print(f"Worst general case: n={n}, pmax={pmax:.4f}, H(A)={HA:.6f}, best_H={best_H:.6f}")
    best_fine = max(compute_H_union_R(dist, n, [k*0.999/100.0]*n) for k in range(101))
    print(f"  Fine uniform alpha: diff={best_fine - HA:+.6f}")
    print(f"  Support: {[(bin(i), round(dist[i],4)) for i in range(1<<n) if dist[i]>1e-4]}")
