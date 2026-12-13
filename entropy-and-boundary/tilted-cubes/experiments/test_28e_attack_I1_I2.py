import math
import random
import numpy as np
from scipy.optimize import minimize

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15:
        return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def xlog2x(c):
    return 0.0 if c <= 0 else c * math.log2(c)

# =====================================================================
# TEST 1: Exact maximization of chain-projection score for k = 1..30
# =====================================================================
def test_chain_bound():
    print("=" * 74)
    print("TEST 1: max_{a} sum_{j=1}^k (j/(k+1)) a_{j-1} h2(a_j/a_{j-1}) vs 0.5*log2(k+1)")
    print("=" * 74)
    # By dynamic programming from j = k down to 1:
    # Let V_j = max_{1 >= r_j, ..., r_k >= 0} sum_{m=j}^k (m/(k+1)) (prod_{t=j}^{m-1} r_t) h2(r_m)
    # Then V_{k+1} = 0, and

    # EXACT ANALYTIC MAXIMUM OF c * h2(r) + r * V:

    #   c * (-r log2 r - (1-r) log2(1-r)) + r * V
    #   = -c log2(1-r) + r * (c log2((1-r)/r) + V) = -c log2(1-r)
    #   Since 1 - r = 2^{-V/c} / (1 + 2^{-V/c}) = 1 / (1 + 2^{V/c}),

    for k in [1, 2, 3, 4, 5, 6, 8, 10, 15, 20, 30, 50]:
        V = 0.0
        for j in range(k, 0, -1):
            c = j / (k + 1.0)
            V = c * math.log2(1.0 + 2.0 ** (V / c))
        rhs = 0.5 * math.log2(k + 1.0)
        print(f"  k={k:2d}: exact max LHS = {V:.8f},  0.5*log2(k+1) = {rhs:.8f},  gap = {rhs - V:+.8f}")

# =====================================================================

# =====================================================================
def union_closure(gens, inc_empty=True, maxN=2048):
    S = {0} if inc_empty else set()
    for g in gens:
        S = S | {g} | {x | g for x in S}
        if len(S) > maxN: return []
    return sorted(S)

def compute_H_stats(H, n):
    l = len(H)
    p = [sum(1 for x in H if (x >> i) & 1) / l for i in range(n)]
    order = sorted(range(n), key=lambda i: (-round(p[i], 12), i))
    y = [0.0] * n
    blocks = [list(H)]
    for b in order:
        nxt = []
        hb = 0.0
        for B in blocks:
            B0 = [x for x in B if not ((x >> b) & 1)]
            B1 = [x for x in B if ((x >> b) & 1)]
            if B0 and B1:
                hb += (xlog2x(len(B)) - xlog2x(len(B0)) - xlog2x(len(B1))) / l
                nxt.append(B0); nxt.append(B1)
            else:
                nxt.append(B)
        y[b] = hb
        blocks = nxt
    S = sum(p[i] * y[i] for i in range(n))
    return p, y, S

def eval_W(W_set, y, S, logl, n):
    sz = len(W_set)
    if sz <= 1:
        return 0.0, 0.0
    logW = math.log2(sz)
    lhs = 0.0
    for i in range(n):
        if y[i] == 0.0: continue
        c0 = sum(1 for z in W_set if not ((z >> i) & 1))
        lhs += y[i] * (c0 / sz)
    return 0.5 * logW - lhs, (S / logl) * logW - lhs

def orbit(z, H):
    return frozenset(z | R for R in H)

def attack_H_with_SA(name, H, n, rng, trials=200):
    l = len(H)
    logl = math.log2(l)
    p, y, S = compute_H_stats(H, n)
    full = (1 << n) - 1

    # Test 1: ALL single orbits O(z) for random z (and all z if n <= 10!)
    min_g1 = (1e9, None)
    min_g2 = (1e9, None)

    zs = list(range(1 << n)) if n <= 9 else [rng.randrange(1 << n) for _ in range(512)]
    # Also add complement of singletons, pairs, triples, and elements of H
    for i in range(n): zs.append(full ^ (1 << i))
    for i in range(n):
        for j in range(i + 1, n):
            zs.append(full ^ (1 << i) ^ (1 << j))
    zs.append(0)
    zs = list(set(zs))

    orb_cache = {}
    for z in zs:
        W = orbit(z, H)
        orb_cache[z] = W
        g1, g2 = eval_W(W, y, S, logl, n)
        if g1 < min_g1[0]: min_g1 = (g1, ("orb", len(W), z))
        if g2 < min_g2[0]: min_g2 = (g2, ("orb", len(W), z))

    # Pick best seeds (with smallest g1) and random seeds
    seed_pool = sorted(zs, key=lambda z: eval_W(orb_cache[z], y, S, logl, n)[0])[:40]
    for _ in range(trials):
        k = rng.randint(2, 6)
        seeds = [rng.choice(seed_pool if rng.random() < 0.7 else zs) for _ in range(k)]
        W = set()
        for s in seeds:
            W.update(orb_cache.get(s, orbit(s, H)))
        g1, g2 = eval_W(W, y, S, logl, n)
        if g1 < min_g1[0]: min_g1 = (g1, ("mix", len(W), tuple(seeds[:4])))
        if g2 < min_g2[0]: min_g2 = (g2, ("mix", len(W), tuple(seeds[:4])))
        # Hill climb: flip a bit in one seed
        for _step in range(25):
            idx = rng.randrange(len(seeds))
            s_new = seeds[idx] ^ (1 << rng.randrange(n))
            seeds_try = list(seeds)
            seeds_try[idx] = s_new
            W2 = set()
            for s in seeds_try:
                if s not in orb_cache:
                    orb_cache[s] = orbit(s, H)
                W2.update(orb_cache[s])
            g1_2, g2_2 = eval_W(W2, y, S, logl, n)
            if g1_2 <= g1:
                seeds = seeds_try
                W = W2
                g1, g2 = g1_2, g2_2
                if g1 < min_g1[0]: min_g1 = (g1, ("SA", len(W), tuple(seeds[:4])))
                if g2 < min_g2[0]: min_g2 = (g2, ("SA", len(W), tuple(seeds[:4])))

    print(f"  {name:22s} (n={n:2d}, l={l:3d}, S/logl={S/logl:.4f}): "
          f"min I1={min_g1[0]:+.6f} {min_g1[1]} | min I2={min_g2[0]:+.6f}")
    return min_g1[0], min_g2[0]

def main():
    test_chain_bound()
    print("\n" + "=" * 74)
    print("TEST 2: Hostile SA attack on I1 & I2 for n = 6..10 UC families")
    print("=" * 74)
    rng = random.Random(20261213)
    families = []
    # Fano PG(2,2) (n=7)
    fano = [0b0000111, 0b0011001, 0b1100001, 0b0101010, 0b1010010, 0b1001100, 0b0110100]
    families.append(("Fano_0", 7, union_closure(fano, True)))
    # Cyclic edges C_6, C_7, C_8
    for n in [6, 7, 8]:
        edges = [(1 << i) | (1 << ((i + 1) % n)) for i in range(n)]
        families.append((f"Edges_C{n}", n, union_closure(edges, True)))

    families.append(("Chain_8", 7, [0] + [(1 << k) - 1 for k in range(1, 8)]))
    # Skewed glued family: {0} U ({1} x {0,1}^5)
    families.append(("ShiftCube_n6", 6, [0] + [(1 << 5) | x for x in range(32)]))
    # Chain_4 glued with Cube_4: (Chain_4 x 0) U (111 x {0,1}^4)
    ch4 = [0, 1, 3, 7]
    g_ch_c = ch4 + [7 | (y << 3) for y in range(16)]
    families.append(("Chain4_Glue_Cube4", 7, sorted(set(g_ch_c))))
    # Random non-distributive UC on n=6, 7, 8
    for r in range(12):
        n = rng.choice([6, 7, 8])
        g = rng.randint(5, 9)
        p = rng.uniform(0.25, 0.55)
        gens = []
        for _ in range(g):
            m = sum((1 << b) for b in range(n) if rng.random() < p)
            if m: gens.append(m)
        H = union_closure(gens, True, maxN=256)
        if 6 <= len(H) <= 256:
            families.append((f"RandUC_{r}_n{n}", n, H))

    worst1 = 1e9
    worst2 = 1e9
    for name, n, H in families:
        g1, g2 = attack_H_with_SA(name, H, n, rng, trials=150)
        worst1 = min(worst1, g1)
        worst2 = min(worst2, g2)
    print(f"\nGLOBAL MIN I1 = {worst1:+.8f}, GLOBAL MIN I2 = {worst2:+.8f}")

if __name__ == "__main__":
    main()
