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

def downsets_from_adj(adj, maxN=2048):
    n = len(adj)
    req = [1 << i for i in range(n)]
    for v in range(n):
        for u in range(n):
            if adj[u][v]: req[v] |= (1 << u)

    res = [0]
    for v in range(n):
        rv = req[v] ^ (1 << v)
        add = [m | (1 << v) for m in res if (m & rv) == rv]
        res.extend(add)
        if len(res) > maxN:
            return []
    return res

def tc(adj):
    n = len(adj)
    a = [row[:] for row in adj]
    for k in range(n):
        for i in range(n):
            if a[i][k]:
                for j in range(n):
                    if a[k][j]: a[i][j] = True
    return a

def test_poset_sa():
    print("=" * 84)
    print("TEST 1: Hostile SA attack on JP-Split (E(J(P)) >= p_b E(F1) + (1-p_b) E(F0))")
    print("=" * 84)
    rng = random.Random(28061)
    # Try to minimize:
    #  (a) min_b [ E(J(P)) - p_b E(F1) - (1-p_b) E(F0) ]
    #  (b) E(J(P)) - p_{argmax} E(F1) - (1-p_{argmax}) E(F0)
    #  (c) E(J(P)) - p_{argmin} E(F1) - (1-p_{argmin}) E(F0)

    min_any = (1e9, None)
    min_argmax = (1e9, None)
    min_argmin = (1e9, None)
    min_argmax_fixF1 = (1e9, None)
    min_argmax_fixF = (1e9, None)

    for n in [6, 8, 10, 12]:
        for restart in range(25):
            # Start with random upper-triangular poset
            pe = rng.uniform(0.1, 0.55)
            edges = [[(i < j and rng.random() < pe) for j in range(n)] for i in range(n)]
            adj = tc(edges)
            A = downsets_from_adj(adj, maxN=1024)
            if len(A) <= 2: continue

            def eval_poset(A_cur):
                E_F, p_F, ord_F = eval_E(A_cur, n)
                N = len(A_cur)
                active = [i for i in range(n) if 0.0 < p_F[i] < 1.0]
                if not active: return 1e9, 1e9, 1e9, 1e9, 1e9
                b_max = max(active, key=lambda i: p_F[i])
                b_min = min(active, key=lambda i: p_F[i])
                g_any = 1e9
                g_max = 1e9
                g_min = 1e9
                g_max_f1 = 1e9
                g_max_f = 1e9
                for b in active:
                    F0 = [m for m in A_cur if not ((m >> b) & 1)]
                    F1 = [m for m in A_cur if ((m >> b) & 1)]
                    E0, _, _ = eval_E(F0, n)
                    E1, _, ord1 = eval_E(F1, n)
                    pb = len(F1) / N
                    g = E_F - (pb * E1 + (1.0 - pb) * E0)
                    if g < g_any: g_any = g
                    if b == b_max:
                        g_max = g
                        # Fixed order pi = ord_F without b:
                        pi_F = [i for i in ord_F if i != b]
                        E0_f, _, _ = eval_E(F0, n, pi_F)
                        E1_f, _, _ = eval_E(F1, n, pi_F)
                        g_max_f = E_F - (pb * E1_f + (1.0 - pb) * E0_f)
                        # Fixed order pi = ord1:
                        E0_1, _, _ = eval_E(F0, n, ord1)
                        E_F_1, _, _ = eval_E(A_cur, n, [b] + ord1)
                        g_max_f1 = E_F_1 - (pb * E1 + (1.0 - pb) * E0_1)
                    if b == b_min:
                        g_min = g
                return g_any, g_max, g_min, g_max_f, g_max_f1

            cur = eval_poset(A)

            for step in range(40):
                i = rng.randrange(n - 1)
                j = rng.randrange(i + 1, n)
                edges2 = [row[:] for row in edges]
                edges2[i][j] = not edges2[i][j]
                adj2 = tc(edges2)
                A2 = downsets_from_adj(adj2, maxN=1024)
                if len(A2) <= 2: continue
                nxt = eval_poset(A2)
                if nxt[0] < min_any[0]: min_any = (nxt[0], (n, len(A2), edges2))
                if nxt[1] < min_argmax[0]: min_argmax = (nxt[1], (n, len(A2)))
                if nxt[2] < min_argmin[0]: min_argmin = (nxt[2], (n, len(A2)))
                if nxt[3] < min_argmax_fixF[0]: min_argmax_fixF = (nxt[3], (n, len(A2)))
                if nxt[4] < min_argmax_fixF1[0]: min_argmax_fixF1 = (nxt[4], (n, len(A2)))
                if nxt[0] <= cur[0] or rng.random() < 0.05:
                    edges = edges2
                    cur = nxt

    print(f"  min JP-Split (ANY bit b in P):       {min_any[0]:+.8f}")
    print(f"  min JP-Split (b = argmax p_i):       {min_argmax[0]:+.8f}")
    print(f"  min JP-Split (b = argmin p_i):       {min_argmin[0]:+.8f}")
    print(f"  min JP-Split (b=argmax, pi=desc(F)): {min_argmax_fixF[0]:+.8f}")
    print(f"  min JP-Split (b=argmax, pi=desc(F1)):{min_argmax_fixF1[0]:+.8f}")
    if min_any[0] < -1e-9:
        print(f"  *** JP-Split(ANY) VIOLATION FOUND! n={min_any[1][0]}, N={min_any[1][1]} ***")

def union_closure(gens, inc_empty=True, maxN=2048):
    S = {0} if inc_empty else set()
    for g in gens:
        S = S | {g} | {x | g for x in S}
        if len(S) > maxN: return []
    return sorted(S)

def test_vt_uc():
    print("\n" + "=" * 84)
    print("TEST 2: Check UC-BestSplit on VERTEX-TRANSITIVE UC families (all bits identical!)")
    print("=" * 84)

    min_vt = (1e9, None)
    for n in [5, 6, 7, 8, 9, 10]:
        full = (1 << n) - 1
        rot = lambda m, k: ((m << k) | (m >> (n - k))) & full
        seeds = []
        for a in range(1, n): seeds.append(1 | (1 << a))
        for a in range(1, n):
            for b in range(a+1, n):
                if len(seeds) < 40: seeds.append(1 | (1 << a) | (1 << b))
        for s in seeds:
            gens = [rot(s, k) for k in range(n)]
            for emp in [False, True]:
                A = union_closure(gens, emp, maxN=1024)
                if len(A) < 4: continue
                E_F, p_F, _ = eval_E(A, n)
                F0 = [m for m in A if not (m & 1)]
                F1 = [m for m in A if (m & 1)]
                E0, _, _ = eval_E(F0, n)
                E1, _, _ = eval_E(F1, n)
                pb = len(F1) / len(A)
                g = E_F - (pb * E1 + (1.0 - pb) * E0)
                if g < min_vt[0]:
                    min_vt = (g, (n, s, emp, len(A), pb, E_F, E0, E1))
                    if g < -1e-9:
                        print(f"  [VIOL!] n={n} s={s} emp={emp} N={len(A)} p={pb:.4f}: gap={g:+.6f} (EF={E_F:.4f}, E0={E0:.4f}, E1={E1:.4f})")
    print(f"  min VT UC-Split = {min_vt[0]:+.8f}, worst={min_vt[1]}")

if __name__ == "__main__":
    test_poset_sa()
    test_vt_uc()
