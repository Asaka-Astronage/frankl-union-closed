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

def max_diff_scalar(dist, n, grid=None):
    if grid is None:
        grid = [0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 0.95, 0.98, 0.995]
    HA = entropy(dist)
    best = -1e9
    best_a = 0.0
    for a in grid:
        val = compute_H_union_R(dist, n, [a]*n) - HA
        if val > best:
            best = val
            best_a = a
    return best, best_a

def deriv_at_1(dist, n):
    """
    Compute d/d(eps)|_{eps=0+} H(A cup B_{1-eps}) for scalar alpha = 1 - eps.
    Wait: for general dist, at eps -> 0+, R = [n] minus {i} occurs with prob eps.
    """
    eps = 1e-6
    HA = entropy(dist)
    H1 = compute_H_union_R(dist, n, [1.0 - eps]*n)
    return (H1 - HA) / eps

# Test 1: Specific adversarial constructions!
# A. Uniform on a subset S of 2^[n] with pmax <= 0.49 (trying to make union stay mostly inside S)
for n in [3, 4, 5, 6]:
    for k in range(1, n):
        masks = [s for s in range(1 << n) if bin(s).count('1') <= k]
        dist = [0.0] * (1 << n)
        for s in masks:
            dist[s] = 1.0 / len(masks)
        pmax = max(marginals(dist, n))
        if pmax < 0.5 - 1e-9:
            d, a = max_diff_scalar(dist, n)
            print(f"Downset n={n}, k={k}, |S|={len(masks):2d}, pmax={pmax:.4f} -> max_diff={d:+.6f} at a={a}")

# B. Almost union-closed: take a union-closed family F (e.g. 2^[n]) and put NON-uniform weights
print("\n--- Testing derivative at alpha=1- and hill-climbing on n=2,3,4 ---")
rng = random.Random(12345)

for n in [2, 3, 4]:
    N = 1 << n
    best_dist = None
    best_obj = 1e9
    for restart in range(60):
        # Start with random dist with pmax <= 0.45
        w = [rng.random() for _ in range(N)]
        w[0] += 1.5  # bias toward empty set so pmax < 0.48
        s = sum(w)
        dist = [x / s for x in w]
        if max(marginals(dist, n)) > 0.48:
            continue
        cur_obj, cur_a = max_diff_scalar(dist, n)
        # Hill climb to minimize cur_obj subject to pmax <= 0.48 and H(A) >= 0.5
        step = 0.2
        for it in range(150):
            cand = dist[:]
            idx = rng.randrange(N)
            cand[idx] = max(0.0, cand[idx] + rng.uniform(-step, step))
            tot = sum(cand)
            if tot < 1e-12:
                continue
            cand = [x / tot for x in cand]
            if max(marginals(cand, n)) > 0.48 or entropy(cand) < 0.5:
                continue
            obj, a = max_diff_scalar(cand, n)
            if obj < cur_obj:
                dist = cand
                cur_obj = obj
                cur_a = a
            if it % 40 == 39:
                step *= 0.5
        if cur_obj < best_obj:
            best_obj = cur_obj
            best_dist = dist[:]
    # Fine check on best_dist
    fine_grid = [i / 200.0 for i in range(200)] + [0.999, 0.9999]
    fine_obj, fine_a = max_diff_scalar(best_dist, n, fine_grid)
    d1 = deriv_at_1(best_dist, n)
    print(f"n={n}: worst max_a (H(AuB)-H(A)) = {fine_obj:+.8f} (at a={fine_a:.4f}), deriv@1-={d1:+.6f}, pmax={max(marginals(best_dist,n)):.4f}, H(A)={entropy(best_dist):.4f}")
    print(f"   dist = {[round(x, 4) for x in best_dist]}")
    if fine_obj <= 0:
        print("   !!! COUNTEREXAMPLE TO SCALAR ALPHA FOUND !!!")
        # Check vector alpha!
        best_vec = -1e9
        for _ in range(200):
            al = [rng.random() for _ in range(n)]
            v = compute_H_union_R(best_dist, n, al) - entropy(best_dist)
            if v > best_vec:
                best_vec = v
        print(f"   Best vector alpha diff = {best_vec:+.8f}")
