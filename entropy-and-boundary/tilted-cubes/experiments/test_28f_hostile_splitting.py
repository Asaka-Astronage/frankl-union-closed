#!/usr/bin/env python3

import math
import random
import numpy as np

def xlog2x(c):
    return 0.0 if c <= 0 else c * math.log2(c)

def eval_E(A, n, order=None):
    N = len(A)
    if N <= 1: return 0.0, [0.0]*n, []
    p = [sum(1 for x in A if (x >> i) & 1) / N for i in range(n)]
    if order is None:
        order = sorted([i for i in range(n) if 0.0 < p[i] < 1.0], key=lambda i: (-round(p[i], 12), i))
    blocks = [list(A)]
    E = 0.0
    for b in order:
        nxt = []
        hb = 0.0
        for B in blocks:
            B0 = [x for x in B if not ((x >> b) & 1)]
            B1 = [x for x in B if ((x >> b) & 1)]
            if B0 and B1:
                hb += (xlog2x(len(B)) - xlog2x(len(B0)) - xlog2x(len(B1))) / N
                nxt.append(B0); nxt.append(B1)
            else:
                nxt.append(B)
        E += (2.0 * p[b] - 1.0) * hb
        blocks = nxt
    return E, p, order

def union_closure(gens, inc_empty=True, maxN=2048):
    S = {0} if inc_empty else set()
    for g in gens:
        S = S | {g} | {x | g for x in S}
        if len(S) > maxN: return []
    return sorted(S)

def downsets_from_edges(n, edges, maxN=4096):
    req = [1 << i for i in range(n)]
    for u, v in edges: req[v] |= (1 << u)
    for _ in range(n):
        for v in range(n):
            for u in range(n):
                if (req[v] >> u) & 1: req[v] |= req[u]

    # Order elements topologically (u < v => u < v already if edges u < v)
    res = [0]
    for v in range(n):
        rv = req[v] ^ (1 << v)
        add = [m | (1 << v) for m in res if (m & rv) == rv]
        res.extend(add)
        if len(res) > maxN:
            return []
    return res

def test_family(name, A, n):
    N = len(A)
    if N <= 2: return None
    E_F, p_F, ord_F = eval_E(A, n)
    active = [i for i in range(n) if 0.0 < p_F[i] < 1.0]
    if not active: return None
    x_max = max(active, key=lambda i: p_F[i])
    x_min = min(active, key=lambda i: p_F[i])

    def split_gap(b):
        F0 = [m for m in A if not ((m >> b) & 1)]
        F1 = [m for m in A if ((m >> b) & 1)]
        E0, _, _ = eval_E(F0, n)
        E1, _, _ = eval_E(F1, n)
        pb = len(F1) / N
        return E_F - (pb * E1 + (1.0 - pb) * E0), pb, E0, E1

    g_max, _, _, _ = split_gap(x_max)
    g_min, _, _, _ = split_gap(x_min)
    g_all = [split_gap(b)[0] for b in active]
    return g_max, g_min, min(g_all), max(g_all), E_F

def main():
    rng = random.Random(20261213)
    print("=" * 84)
    print("PART A: HOSTILE LARGE POSETS J(P) (n = 8..16)")
    print("=" * 84)
    posets = []

    for k in [1, 2, 3, 4]:
        for m in [4, 6, 8]:
            # Chain 0 < 1 < ... < k-1, all below k..k+m-1
            n = k + m
            edges = [(i, i+1) for i in range(k-1)] + [(k-1, k+j) for j in range(m)]
            posets.append((f"Chain{k}_below_Anti{m}", n, edges))
            # Dual: antichain m below chain k
            edges2 = [(j, m) for j in range(m)] + [(m+i, m+i+1) for i in range(k-1)]
            posets.append((f"Anti{m}_below_Chain{k}", n, edges2))

            edges3 = [(0, 1+j) for j in range(m)] + [(1+m+i, 1+m+i+1) for i in range(k-1)]
            posets.append((f"Star{m}_plus_Chain{k}", 1+m+k, edges3))

    # 2. Asymmetric bipartite / crown / broom / double-star posets
    for a in [2, 3, 4]:
        for b in [4, 6, 8]:
            # Complete bipartite K_{a, b} (a minimals below b maximals)
            edges = [(i, a+j) for i in range(a) for j in range(b)]
            posets.append((f"K_{a}_{b}", a+b, edges))
            # Reverse K_{b, a}
            edges2 = [(i, b+j) for i in range(b) for j in range(a)]
            posets.append((f"K_{b}_{a}", a+b, edges2))

    # 3. 200 random posets on n = 8..14
    for r in range(200):
        n = rng.randint(8, 14)
        pe = rng.uniform(0.15, 0.65)
        edges = [(i, j) for i in range(n) for j in range(i+1, n) if rng.random() < pe]
        posets.append((f"RandP_{r}_n{n}", n, edges))

    min_gmax, min_gmin, min_gall, min_best = 1e9, 1e9, 1e9, 1e9
    w_gmax, w_gmin, w_gall = None, None, None
    tested = 0
    for nm, n, edges in posets:
        A = downsets_from_edges(n, edges, maxN=2048)
        if len(A) <= 2: continue
        tested += 1
        res = test_family(nm, A, n)
        if res is None: continue
        gmax, gmin, gall_min, gall_max, EF = res
        if gmax < min_gmax: min_gmax, w_gmax = gmax, (nm, len(A), gmax, EF)
        if gmin < min_gmin: min_gmin, w_gmin = gmin, (nm, len(A), gmin, EF)
        if gall_min < min_gall: min_gall, w_gall = gall_min, (nm, len(A), gall_min, EF)
        if gall_max < min_best: min_best = gall_max

    print(f"Tested {tested} large posets (|J(P)| up to 2048):")
    print(f"  min M1(argmax p_i) = {min_gmax:+.8f}  worst={w_gmax}")
    print(f"  min X1(argmin p_i) = {min_gmin:+.8f}  worst={w_gmin}")
    print(f"  min M1(any bit)    = {min_gall:+.8f}  worst={w_gall}")
    print(f"  min max_bit M1     = {min_best:+.8f}")

    print("\n" + "=" * 84)
    print("PART B: GENERAL NON-DISTRIBUTIVE UC FAMILIES (n = 3..12)")
    print("=" * 84)
    fams = [
        ("M3_0", 3, [0, 3, 5, 6, 7]),
        ("M3_no0", 3, [3, 5, 6, 7]),
        ("N5_0", 4, union_closure([0b0011, 0b0101, 0b1010, 0b1100], True)),
        ("Fano_0", 7, union_closure([0b0000111, 0b0011001, 0b1100001, 0b0101010, 0b1010010, 0b1001100, 0b0110100], True)),
        ("Fano_no0", 7, union_closure([0b0000111, 0b0011001, 0b1100001, 0b0101010, 0b1010010, 0b1001100, 0b0110100], False)),
    ]
    for n in [5, 6, 7, 8, 9]:
        edges = [(1 << i) | (1 << ((i + 1) % n)) for i in range(n)]
        fams.append((f"Edges_C{n}_0", n, union_closure(edges, True)))
        fams.append((f"Edges_C{n}_no0", n, union_closure(edges, False)))
    for r in range(150):
        n = rng.randint(4, 10)
        g = rng.randint(4, 10)
        p = rng.uniform(0.15, 0.65)
        gens = [sum((1 << b) for b in range(n) if rng.random() < p) for _ in range(g)]
        gens = [m for m in gens if m > 0]
        A = union_closure(gens, r % 2 == 0, maxN=512)
        if 4 <= len(A) <= 512:
            fams.append((f"RandUC_{r}_n{n}_N{len(A)}", n, A))

    min_gmax, min_gmin, min_gall, min_best = 1e9, 1e9, 1e9, 1e9
    w_gmax, w_gmin, w_best = None, None, None
    for nm, n, A in fams:
        res = test_family(nm, A, n)
        if res is None: continue
        gmax, gmin, gall_min, gall_max, EF = res
        if gmax < min_gmax: min_gmax, w_gmax = gmax, (nm, len(A), gmax, EF)
        if gmin < min_gmin: min_gmin, w_gmin = gmin, (nm, len(A), gmin, EF)
        if gall_min < min_gall: min_gall = gall_min
        if gall_max < min_best: min_best, w_best = gall_max, (nm, len(A), gall_max, EF)

    print(f"Tested {len(fams)} general UC families:")
    print(f"  min M1(argmax p_i) = {min_gmax:+.8f}  worst={w_gmax}")
    print(f"  min X1(argmin p_i) = {min_gmin:+.8f}  worst={w_gmin}")
    print(f"  min M1(any bit)    = {min_gall:+.8f}")
    print(f"  min max_bit M1     = {min_best:+.8f}  worst={w_best}")

if __name__ == "__main__":
    main()
