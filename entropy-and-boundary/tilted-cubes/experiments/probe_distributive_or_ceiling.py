#!/usr/bin/env python3

import math
import random
from collections import Counter

def h2(p):
    if p <= 0.0 or p >= 1.0: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def dkl_bern(p, q):
    if p <= 0.0: return -math.log2(1.0 - q) if q < 1.0 else 0.0
    if p >= 1.0: return -math.log2(q) if q > 0.0 else 0.0
    return p * math.log2(p / q) + (1.0 - p) * math.log2((1.0 - p) / (1.0 - q))

DELTA0 = 1.0 - h2(0.75)

def ideals_of_poset(n, down_mask):
    """down_mask[i] = bitmask of elements <= i (including i). Return sorted list of order ideals."""
    ideals = []
    for m in range(1 << n):
        ok = True
        for i in range(n):
            if (m >> i) & 1:
                if (m & down_mask[i]) != down_mask[i]:
                    ok = False
                    break
        if ok:
            ideals.append(m)
    return ideals

def random_poset(n, edge_prob, rng):
    """Generate a random poset on {0..n-1} respecting topological order 0 < 1 < ... < n-1."""
    down = [1 << i for i in range(n)]
    for i in range(n):
        for j in range(i + 1, n):
            if rng.random() < edge_prob:
                down[j] |= down[i]

    for k in range(n):
        for j in range(n):
            if (down[j] >> k) & 1:
                down[j] |= down[k]
    return down

def all_posets_up_to_4():
    """Generate ALL transitive DAGs on n=4 with topological order 0<1<2<3 (covers all isomorphism types!)."""
    pairs = [(i, j) for i in range(4) for j in range(i + 1, 4)]
    seen = set()
    res = []
    for mask in range(1 << len(pairs)):
        down = [1 << i for i in range(4)]
        for idx, (i, j) in enumerate(pairs):
            if (mask >> idx) & 1:
                down[j] |= (1 << i)
        for k in range(4):
            for j in range(4):
                if (down[j] >> k) & 1:
                    down[j] |= down[k]
        t = tuple(down)
        if t not in seen:
            seen.add(t)
            res.append(down)
    return res

def or_dist(F):
    m = len(F)
    c = Counter()
    for a in F:
        for b in F:
            c[a | b] += 1
    m2 = float(m * m)
    return {k: v / m2 for k, v in c.items()}

def dkl_unif(dist, m):
    H = -sum(p * math.log2(p) for p in dist.values() if p > 0)
    return math.log2(m) - H

def check_chain_rule(F, order):
    """Return (min_qdiff, min_ratio_to_2q, c_terms, y_terms)."""
    m = len(F)
    Z = or_dist(F)
    pref_mask = 0
    min_qdiff = 1e9
    min_ratio = 1e9
    c_terms = []
    y_terms = []
    for bit in order:
        x_grp = {}
        for x in F:
            p = x & pref_mask
            if p not in x_grp: x_grp[p] = [0, 0]
            x_grp[p][(x >> bit) & 1] += 1
        z_grp = {}
        for z, pz in Z.items():
            p = z & pref_mask
            if p not in z_grp: z_grp[p] = [0.0, 0.0]
            z_grp[p][(z >> bit) & 1] += pz
        yk = 0.0
        for p, (c0, c1) in x_grp.items():
            tot = c0 + c1
            yk += (tot / m) * h2(c1 / tot)
        ck = 0.0
        for p, (z0, z1) in z_grp.items():
            ztot = z0 + z1
            if ztot <= 0: continue
            c0, c1 = x_grp[p]
            qx = c1 / (c0 + c1)
            qz = z1 / ztot
            ck += ztot * dkl_bern(qz, qx)
            if 0.0 < qx < 1.0:
                if qz - qx < min_qdiff: min_qdiff = qz - qx

                r = (qz - qx) / (qx * (1.0 - qx))
                if r < min_ratio: min_ratio = r
        c_terms.append(ck)
        y_terms.append(yk)
        pref_mask |= (1 << bit)
    return min_qdiff, min_ratio, c_terms, y_terms

def main():
    posets = [(4, d) for d in all_posets_up_to_4()]
    rng = random.Random(42)
    for n in [5, 6, 7]:
        for _ in range(250):
            ep = rng.uniform(0.1, 0.75)
            posets.append((n, random_poset(n, ep, rng)))

    print(f"Testing {len(posets)} distributive lattices J(P) (n=4 exhaustive + 750 random n=5..7)...\n")

    # 1. Top-to-bottom vs Bottom-to-top KL chain rule
    t2b_viol = 0
    t2b_min_qdiff = 1e9
    t2b_min_r = 1e9
    b2t_viol = 0
    b2t_min_qdiff = 1e9
    b2t_min_r = 1e9
    for n, down in posets:
        F = ideals_of_poset(n, down)
        # Topological order 0..n-1 is bottom-to-top; n-1..0 is top-to-bottom
        qd_t, r_t, _, _ = check_chain_rule(F, list(range(n - 1, -1, -1)))
        qd_b, r_b, _, _ = check_chain_rule(F, list(range(n)))
        if qd_t < -1e-12: t2b_viol += 1
        if qd_t < t2b_min_qdiff: t2b_min_qdiff = qd_t
        if r_t < t2b_min_r: t2b_min_r = r_t
        if qd_b < -1e-12: b2t_viol += 1
        if qd_b < b2t_min_qdiff: b2t_min_qdiff = qd_b
        if r_b < b2t_min_r: b2t_min_r = r_b

    print("=== 1. KL Chain Rule Conditional Push-Up on J(P) ===")
    print(f"  TOP-TO-BOTTOM (maximal first): viols(qz<qx)={t2b_viol}, min(qz-qx)={t2b_min_qdiff:+.6f}, min((qz-qx)/(qx(1-qx)))={t2b_min_r:+.6f}")
    print(f"  BOTTOM-TO-TOP (minimal first): viols(qz<qx)={b2t_viol}, min(qz-qx)={b2t_min_qdiff:+.6f}, min((qz-qx)/(qx(1-qx)))={b2t_min_r:+.6f}")

    print("\n=== 2. Peeling a MAXIMAL element b vs a MINIMAL element a of P ===")
    # Check BOTH:
    #  - ratio D_KL(nu_1 || U1) / D_KL(F_1)
    #  - ratio D_KL(X_0 v Y_1 || U1) / D_KL(F_1)
    #  - Inductive target check: if we assume OR-Ceiling on F_0 and F_1 (with 4*delta0),
    #    what is the EXACT gap of the 1-bit split?
    for mode in ["maximal", "minimal", "min_pmax"]:
        min_r_nu1 = 1e9
        min_r_cross = 1e9
        min_r_nu1_lam = 1e9
        min_r_nu1_lam2 = 1e9

        ind_viol = 0
        min_ind_gap = 1e9

        for n, down in posets:
            F = ideals_of_poset(n, down)
            m = len(F)
            if m <= 2: continue
            # Find maximal and minimal elements of P
            max_elts = []
            min_elts = []
            for i in range(n):
                if down[i] == (1 << i):
                    min_elts.append(i)
                is_max = True
                for j in range(n):
                    if j != i and ((down[j] >> i) & 1):
                        is_max = False
                        break
                if is_max:
                    max_elts.append(i)
            freqs = [sum((x >> i) & 1 for x in F) / m for i in range(n)]
            pmax = max(freqs)
            alpha = 1.0 - pmax
            if mode == "maximal":
                picks = max_elts
            elif mode == "minimal":
                picks = min_elts
            else:
                # minimal element achieving p_max
                picks = [max(range(n), key=lambda i: freqs[i])]
            for bit in picks:
                F0 = [x for x in F if not ((x >> bit) & 1)]
                F1 = [x for x in F if (x >> bit) & 1]
                if not F0 or not F1: continue
                q = len(F1) / m
                w = 1.0 - q
                lam = q / (2.0 - q)
                D1 = dkl_unif(or_dist(F1), len(F1)) if len(F1) > 1 else 0.0
                c_cross = Counter()
                for a in F0:
                    for b in F1:
                        c_cross[a | b] += 1
                c_11 = Counter()
                for a in F1:
                    for b in F1:
                        c_11[a | b] += 1
                m01 = float(len(F0) * len(F1))
                m11 = float(len(F1) * len(F1))
                p_cross = {z: c_cross[z] / m01 for z in F1}
                nu1 = {z: (1.0 - lam) * p_cross[z] + lam * (c_11[z] / m11) for z in F1}
                Dnu1 = dkl_unif(nu1, len(F1))
                Dcross = dkl_unif(p_cross, len(F1))
                if D1 > 1e-9:
                    min_r_nu1 = min(min_r_nu1, Dnu1 / D1)
                    min_r_cross = min(min_r_cross, Dcross / D1)
                    min_r_nu1_lam = min(min_r_nu1_lam, Dnu1 / (lam * D1))
                    min_r_nu1_lam2 = min(min_r_nu1_lam2, Dnu1 / (lam * lam * D1))
                # Check inductive step assuming ONLY OR-Ceiling on F_0 and true Dnu1:
                if len(F0) > 1:
                    # alpha(F0)
                    f0_max = max(sum((x >> i) & 1 for x in F0) / len(F0) for i in range(n) if sum((x >> i) & 1 for x in F0) < len(F0))
                    a0 = 1.0 - f0_max
                    D0_ih = 4.0 * DELTA0 * a0 * a0 * math.log2(len(F0))
                else:
                    D0_ih = 0.0
                lhs = dkl_bern(2*q - q*q, q) + w*w*D0_ih + (1.0 - w*w)*Dnu1
                rhs = 4.0 * DELTA0 * alpha * alpha * math.log2(m)
                if lhs - rhs < -1e-9: ind_viol += 1
                min_ind_gap = min(min_ind_gap, lhs - rhs)
        print(f"  mode={mode:8s}: min D(nu1)/D1={min_r_nu1:.5f}, min D(cross)/D1={min_r_cross:.5f}, "
              f"min D(nu1)/(lam*D1)={min_r_nu1_lam:.5f}, min D(nu1)/(lam^2*D1)={min_r_nu1_lam2:.5f}, "
              f"IH_viols={ind_viol} (min_gap={min_ind_gap:+.5f})")

    print("\n=== 3. CHECK TOP-TO-BOTTOM vs GENERAL POSETS & NON-DISTRIBUTIVE! ===")
    # Check what happens if we also test F_1 = J(P \ {a}) vs F_0 = J(P \ up(a)):

    print("  Let's inspect the worst top-to-bottom (qz - qx)/(qx*(1-qx)) cases:")
    worst_cases = []
    for n, down in posets[:100]:
        F = ideals_of_poset(n, down)
        qd_t, r_t, ct, yt = check_chain_rule(F, list(range(n - 1, -1, -1)))
        worst_cases.append((r_t, qd_t, n, len(F), down))
    worst_cases.sort()
    for wc in worst_cases[:5]:
        print(f"    ratio={wc[0]:+.6f}, qd={wc[1]:+.6f}, n={wc[2]}, |J(P)|={wc[3]}, down={wc[4]}")

if __name__ == "__main__":
    main()
