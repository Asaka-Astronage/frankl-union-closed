#!/usr/bin/env python3

import math
import random
from itertools import combinations

DELTA0 = 1.0 - (-0.75 * math.log2(0.75) - 0.25 * math.log2(0.25))

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def dkl_bern(p, q):
    if p <= 0.0: return -math.log2(1.0 - q) if q < 1.0 else 0.0
    if p >= 1.0: return -math.log2(q) if q > 0.0 else 0.0
    return p * math.log2(p / q) + (1.0 - p) * math.log2((1.0 - p) / (1.0 - q))

def phi_fn(v):
    # Phi(1-u) where v = 1-u -> u = 1-v
    u = 1.0 - v
    if u <= 1e-15 or u >= 1.0 - 1e-15: return 0.0
    return u * u * math.log2(u) + (1.0 - u * u) * math.log2(1.0 + u)

def ideals_of_poset(n, down):
    ideals = [0]
    for j in range(n):
        dj = down[j]
        ideals.extend([mk | (1 << j) for mk in ideals if (mk & dj) == dj])
    return ideals

def dkl_or(F):
    m = len(F)
    if m <= 1: return 0.0
    cnt = {}
    for x in F:
        for y in F:
            z = x | y
            cnt[z] = cnt.get(z, 0) + 1
    m2 = m * m
    H = 0.0
    for c in cnt.values():
        q = c / m2
        H -= q * math.log2(q)
    return math.log2(m) - H

def dkl_cond_or(F, S_set):
    """D_KL(Z | Z in S || Unif(S)) where Z = X v Y, X,Y ~ Unif(F)."""
    cnt = {}
    tot = 0
    for x in F:
        for y in F:
            z = x | y
            if z in S_set:
                cnt[z] = cnt.get(z, 0) + 1
                tot += 1
    if tot == 0 or len(S_set) <= 1:
        return 0.0
    H = 0.0
    for c in cnt.values():
        q = c / tot
        H -= q * math.log2(q)
    return math.log2(len(S_set)) - H

def alpha_of(F, n):
    m = len(F)
    if m <= 1: return 0.5
    pmax = 0.0
    for j in range(n):
        c = sum(1 for x in F if (x >> j) & 1)
        p = c / m
        if p > pmax: pmax = p
    return 1.0 - pmax

def gen_posets(count=600, max_n=8):
    rng = random.Random(2701)
    posets = []
    # Add structured posets first: products of chains, crowns, brooms, binary trees
    # 1. C_k x C_l
    for k in range(1, 6):
        for l in range(1, 5):
            if k + l <= 8:
                n = k + l
                down = [0] * n
                for i in range(1, k): down[i] = down[i-1] | (1 << (i-1))
                for i in range(1, l): down[k+i] = down[k+i-1] | (1 << (k+i-1))
                posets.append((f"C{k}xC{l}", n, down))
    # 2. C_2^3 and C_2^4
    for m_c in [2, 3, 4]:
        n = 2 * m_c
        down = [0] * n
        for r in range(m_c): down[2*r+1] = 1 << (2*r)
        posets.append((f"C2^{m_c}", n, down))
    # 3. Crown of size 6 and 8
    for half in [3, 4]:
        n = 2 * half
        down = [0] * n
        for i in range(half):
            down[half + i] = (1 << i) | (1 << ((i + 1) % half))
        posets.append((f"Crown({half})", n, down))
    # 4. Random DAGs
    for idx in range(count):
        n = rng.randint(3, max_n)
        pe = rng.uniform(0.1, 0.7)
        adj = [0] * n
        for i in range(n):
            for j in range(i + 1, n):
                if rng.random() < pe:
                    adj[i] |= (1 << j)
        down = [0] * n
        for j in range(n):
            for i in range(j):
                if (adj[i] >> j) & 1:
                    down[j] |= (1 << i) | down[i]
        posets.append((f"Rand_{idx}", n, down))
    return posets

def main():
    posets = gen_posets(500, 8)
    print(f"Testing {len(posets)} posets (structured + random, n<=8)...")

    # Track stats for each engine
    e1_min_slack = (1e9, None)
    e1_ratio_U = (1e9, None)         # D_KL(Z|U || Unif(U)) / D_KL(X_U v Y_U || Unif(U))
    e1_ratio_U_vs_mix = (1e9, None)  # D_KL(Z|U || Unif(U)) / (((1-u)/(1+u))^2 * D_KL(U))
    e2_ratio_F1 = (1e9, None)        # D_KL(Z|(Za=1) || Unif(F1)) / D_KL(F1)
    e2_ratio_F1_vs_mix = (1e9, None) # D_KL(Z|(Za=1) || Unif(F1)) / (((1-w)/(1+w)) * D_KL(F1))
    e3_max_alpha_drop = (1e9, None)  # alpha(F0_max) - alpha(P) for b in max(P)
    e3_max_slack = (1e9, None)       # Check exact 1-bit split on b in max(P)!
    e4_U_alpha_check = (1e9, None)   # alpha(U) - alpha(P)

    # Exact 1-bit KL chain rule on Z_b:

    #   When we take X0 in F0 and Y1 in F1:

    e3_ratio_F1 = (1e9, None)
    e3_ratio_F1_vs_1 = (1e9, None)

    e3_diff_log = (1e9, None)

    tested = 0
    for name, n, down in posets:
        F = ideals_of_poset(n, down)
        m = len(F)
        if m < 3 or m > 120:
            continue
        tested += 1
        dkl_P = dkl_or(F)
        # Marginals
        ps = [sum(1 for x in F if (x >> j) & 1) / m for j in range(n)]
        # Minimal elements: down[j] == 0
        mins = [j for j in range(n) if down[j] == 0]
        # Maximal elements: no k has (down[k] >> j) & 1
        maxs = [j for j in range(n) if not any((down[k] >> j) & 1 for k in range(n))]

        # Pick a in min(P) maximizing p_a (minimizing w = 1 - p_a = alpha)
        a = max(mins, key=lambda j: ps[j])
        w = 1.0 - ps[a]
        alpha = w
        u = 2.0 * w

        F0 = [x for x in F if not ((x >> a) & 1)]
        F1 = [x for x in F if ((x >> a) & 1)]
        C_set = set(F0) | {x | (1 << a) for x in F0}
        U_list = [x for x in F if x not in C_set]
        U_set = set(U_list)

        dkl_F0 = dkl_or(F0)
        dkl_F1 = dkl_or(F1)
        alpha_F0 = alpha_of(F0, n)

        if len(U_list) >= 1:
            dkl_ZU = dkl_cond_or(F, U_set)

            lhs1 = phi_fn(1.0 - u) + DELTA0 * u * u * math.log2(u) + (1.0 - u * u) * dkl_ZU
            rhs1 = 4.0 * DELTA0 * alpha * alpha * (1.0 - 4.0 * alpha_F0 * alpha_F0) * math.log2(len(F0))
            slack1 = lhs1 - rhs1
            if slack1 < e1_min_slack[0]:
                e1_min_slack = (slack1, (name, m, alpha, alpha_F0, len(F0), len(U_list), dkl_ZU, lhs1, rhs1))
            if len(U_list) >= 2:
                dkl_U_self = dkl_or(U_list)
                if dkl_U_self > 1e-9:
                    rU = dkl_ZU / dkl_U_self
                    if rU < e1_ratio_U[0]:
                        e1_ratio_U = (rU, (name, m, u, len(U_list), dkl_ZU, dkl_U_self))
                    mix_fac = ((1.0 - u) / (1.0 + u)) ** 2
                    rUm = dkl_ZU / (mix_fac * dkl_U_self)
                    if rUm < e1_ratio_U_vs_mix[0]:
                        e1_ratio_U_vs_mix = (rUm, (name, m, u, len(U_list), dkl_ZU, dkl_U_self))
                # Check alpha(U) vs alpha(P)

                p_U = [sum(1 for x in U_list if (x >> j) & 1) / len(U_list) for j in range(n)]
                p_U_act = [pv for pv in p_U if pv < 1.0 - 1e-12]
                alpha_U = 1.0 - max(p_U_act) if p_U_act else 0.5
                if alpha_U - alpha < e4_U_alpha_check[0]:
                    e4_U_alpha_check = (alpha_U - alpha, (name, alpha, alpha_U, len(U_list)))

        # Engine 2: Z | (Za = 1) on F1
        if len(F1) >= 2 and dkl_F1 > 1e-9:
            dkl_ZF1 = dkl_cond_or(F, set(F1))
            rF1 = dkl_ZF1 / dkl_F1
            if rF1 < e2_ratio_F1[0]:
                e2_ratio_F1 = (rF1, (name, m, w, dkl_ZF1, dkl_F1))
            w_mix = (1.0 - w) / (1.0 + w)
            rF1m = dkl_ZF1 / (w_mix * dkl_F1)
            if rF1m < e2_ratio_F1_vs_mix[0]:
                e2_ratio_F1_vs_mix = (rF1m, (name, m, w, dkl_ZF1, dkl_F1))

        # Engine 3: Maximal element b in max(P) (try MIN p_b and MAX p_b among max(P))
        b = min(maxs, key=lambda j: ps[j])
        q = ps[b]
        F0_b = [x for x in F if not ((x >> b) & 1)]
        F1_b = [x for x in F if ((x >> b) & 1)]
        alpha_F0_b = alpha_of(F0_b, n)
        if alpha_F0_b - alpha < e3_max_alpha_drop[0]:
            e3_max_alpha_drop = (alpha_F0_b - alpha, (name, alpha, alpha_F0_b, q))
        if len(F1_b) >= 2:
            dkl_F1_b = dkl_or(F1_b)
            dkl_ZF1_b = dkl_cond_or(F, set(F1_b))
            if dkl_F1_b > 1e-9:
                r3 = dkl_ZF1_b / dkl_F1_b
                if r3 < e3_ratio_F1[0]:
                    e3_ratio_F1 = (r3, (name, m, q, dkl_ZF1_b, dkl_F1_b))
        # Check direct inductive step via b in max(P):
        # D_KL(P) = d_KL(2q - q^2 || q) + (1-q)^2 * D_KL(F0_b) + (2q - q^2) * D_KL(Z|Zb=1 || Unif(F1_b))

        dkl_F0_b = dkl_or(F0_b)
        dkl_ZF1_b = dkl_cond_or(F, set(F1_b)) if len(F1_b) >= 2 else 0.0
        # If we only use induction on F0_b (D_KL(F0_b) >= 4*delta0*alpha(F0_b)^2*log2|F0_b|)
        # AND D_KL(Z|Zb=1 || Unif(F1_b)) >= 0:
        lhs3 = dkl_bern(2*q - q*q, q) + (1-q)*(1-q) * 4*DELTA0*alpha_F0_b*alpha_F0_b * math.log2(len(F0_b)) + (2*q - q*q) * dkl_ZF1_b
        rhs3 = 4*DELTA0*alpha*alpha * math.log2(m)
        if lhs3 - rhs3 < e3_max_slack[0]:
            e3_max_slack = (lhs3 - rhs3, (name, m, q, alpha, alpha_F0_b, dkl_ZF1_b, lhs3, rhs3))

    print(f"\nTested {tested} distributive lattices.")
    print(f"  [E1] Min-elem inductive slack (want >= 0):        {e1_min_slack[0]:+.6f} at {e1_min_slack[1]}")
    print(f"  [E1] min D_KL(Z|U) / D_KL(U):                     {e1_ratio_U[0]:.6f} at {e1_ratio_U[1]}")
    print(f"  [E1] min D_KL(Z|U) / (((1-u)/(1+u))^2 * D_KL(U)): {e1_ratio_U_vs_mix[0]:.6f} at {e1_ratio_U_vs_mix[1]}")
    print(f"  [E1] min alpha(U) - alpha(P):                     {e4_U_alpha_check[0]:+.6f} at {e4_U_alpha_check[1]}")
    print(f"  [E2] min D_KL(Z|Za=1) / D_KL(F1):                 {e2_ratio_F1[0]:.6f} at {e2_ratio_F1[1]}")
    print(f"  [E2] min D_KL(Z|Za=1) / (((1-w)/(1+w))*D_KL(F1)): {e2_ratio_F1_vs_mix[0]:.6f} at {e2_ratio_F1_vs_mix[1]}")
    print(f"  [E3] max-elem min (alpha(F0_b) - alpha(P)):       {e3_max_alpha_drop[0]:+.6f} at {e3_max_alpha_drop[1]}")
    print(f"  [E3] max-elem min D_KL(Z|Zb=1) / D_KL(F1_b):      {e3_ratio_F1[0]:.6f} at {e3_ratio_F1[1]}")
    print(f"  [E3] max-elem inductive slack (want >= 0):        {e3_max_slack[0]:+.6f} at {e3_max_slack[1]}")

if __name__ == "__main__":
    main()
