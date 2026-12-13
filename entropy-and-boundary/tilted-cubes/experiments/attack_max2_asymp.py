#!/usr/bin/env python3

import math

def test_conj_maj(k, m, thr):
    # Bits 0..k-1 are k-bits (U0 = all 1s on 0..k-1), bits k..k+m-1 are m-bits (W = sum >= thr), bit k+m is split bit.
    # Notice: U0 = {x_0=...=x_{k-1}=1}. U1 = U0 U {x_0=1 and sum(w)>=thr}.

    from math import comb
    tot_w = 1 << m
    pW = sum(comb(m, i) for i in range(thr, m + 1)) / tot_w  # Pr[W=1]
    pW_not = 1.0 - pW
    # Exact densities:
    # U0: x_0=...=x_{k-1}=1 => m0 = 2^{-k}
    m0 = 2.0 ** (-k)
    # U1: x_0=1 AND (x_1=...=x_{k-1}=1 OR W=1) => m1 = 0.5 * (pW + (1 - pW) * 2^{-(k-1)})
    m1 = 0.5 * (pW + pW_not * (2.0 ** (-(k - 1))))
    mU = 0.5 * (m0 + m1)

    # Exact influences & rho distributions (as list of (prob, r0, r1)) for each j in 0..k+m-1:
    # j = 0 (bit x_0): prefix empty (prob 1).
    #   Inf_0(U0) = 2 * m0 = 2^{1-k}.  Inf_0(U1) = 2 * m1.
    #   r0 = 2*m0, r1 = 2*m1.
    layers = []
    layers.append((2.0 * m0, 2.0 * m1, [(1.0, 2.0 * m0, 2.0 * m1)]))

    # j = 1..k-1 (bit x_j): prefix is (x_0, ..., x_{j-1}).

    #   If x_0=0 (prob 1/2): r0=0, r1=0.

    #   If x_0=...=x_{j-1}=1 (prob 2^{-j}): with x_j=1, remaining k-1-j bits need all 1s:

    for j in range(1, k):
        rem = 2.0 ** (-(k - 1 - j))
        inf0 = 2.0 * m0
        inf1 = 2.0 * pW_not * m0
        dist = []
        if 0.5 - 2.0**(-j) > 0:
            dist.append((0.5 - 2.0**(-j), 0.0, pW))
        dist.append((2.0**(-j), rem, pW + pW_not * rem))
        layers.append((inf0, inf1, dist))

    # j = k..k+m-1 (bit w_t, t = j - k in 0..m-1):

    inf_W_bit = comb(m - 1, thr - 1) / (2.0 ** (m - 1))
    inf1_w = 0.5 * (1.0 - 2.0 ** (-(k - 1))) * inf_W_bit
    for t_idx in range(m):
        rem_m = m - 1 - t_idx
        dist = []
        # Prefix has (x_0..x_{k-1}, w_0..w_{t_idx-1})
        # Case 1: x_0=0 (prob 1/2): r0=0, r1=0
        # Case 2: x_0=...=x_{k-1}=1 (prob 2^{-k}): r0=1, r1=1
        dist.append((2.0**(-k), 1.0, 1.0))
        # Case 3: x_0=1, NOT all x_1..x_{k-1}=1 (prob 0.5 - 2^{-k}): r0=0, r1 = Pr[s + 1 + Bin(rem_m, 1/2) >= thr]
        p_case3 = 0.5 - 2.0**(-k)
        for s in range(t_idx + 1):
            ps = comb(t_idx, s) / (2.0 ** t_idx)
            need = thr - 1 - s
            if need <= 0: r1 = 1.0
            elif need > rem_m: r1 = 0.0
            else: r1 = sum(comb(rem_m, c) for c in range(need, rem_m + 1)) / (2.0 ** rem_m)
            if r1 > 0:
                dist.append((p_case3 * ps, 0.0, r1))
        layers.append((0.0, inf1_w, dist))

    def eval_all(tau):
        # Compute J(U; tau), J(U0; tau), J(U1; tau), J(U1; min(1, 2*tau))
        tau2 = min(1.0, 2.0 * tau)
        def phi(r, tt):
            return 1.0 + (0.5 * math.log2(r / tt) if r > tt else 0.0)
        lhsU = 0.0; lhs0 = 0.0; lhs1 = 0.0; lhs1_2 = 0.0
        for inf0, inf1, dist in layers:
            infU = 0.5 * (inf0 + inf1)
            eU = 0.0; e0 = 0.0; e1 = 0.0; e1_2 = 0.0
            p_seen = 0.0
            for prob, r0, r1 in dist:
                p_seen += prob
                eU += prob * phi(0.5 * (r0 + r1), tau)
                e0 += prob * phi(r0, tau)
                e1 += prob * phi(r1, tau)
                e1_2 += prob * phi(r1, tau2)
            # Remaining prob (1 - p_seen) has r0=0, r1=0 => phi = 1.0
            rem_p = max(0.0, 1.0 - p_seen)
            eU += rem_p; e0 += rem_p; e1 += rem_p; e1_2 += rem_p
            lhsU += 0.25 * infU * eU
            lhs0 += 0.25 * inf0 * e0
            lhs1 += 0.25 * inf1 * e1
            lhs1_2 += 0.25 * inf1 * e1_2
        # Add last-bit term to lhsU:
        lhsU += 0.25 * (m1 - m0) * (1.0 + 0.5 * m1 * math.log2(1.0 / tau))
        jU = lhsU - mU * (1.0 - mU) * (1.0 + 0.5 * math.log2(1.0 / tau))
        j0 = lhs0 - m0 * (1.0 - m0) * (1.0 + 0.5 * math.log2(1.0 / tau))
        j1 = lhs1 - m1 * (1.0 - m1) * (1.0 + 0.5 * math.log2(1.0 / tau))
        j1_2 = lhs1_2 - m1 * (1.0 - m1) * (1.0 + 0.5 * math.log2(1.0 / tau2))
        return jU - 0.5 * j0 - 0.5 * j1, jU - 0.5 * j0 - 0.5 * j1_2

    min_m2 = 1e9; wt = None
    for idx in range(0, 200):
        tau = 2.0 ** (-idx / 10.0)
        g1, g2 = eval_all(tau)
        g = max(g1, g2)
        if g < min_m2: min_m2 = g; wt = (tau, g1, g2)
    print(f"k={k:2d} m={m:2d} thr={thr:2d} | m0={m0:.5f} m1={m1:.5f} | MAX(g1,g2)={min_m2:+.8f} at tau={wt[0]:.4g} (g1={wt[1]:+.6f}, g2={wt[2]:+.6f})")

def main():
    for k in [3, 5, 8, 12]:
        for m in [5, 11, 21]:
            test_conj_maj(k, m, (m + 1) // 2)
    print("--- Skewed threshold (small pW) ---")
    for k in [3, 5, 8]:
        for m, thr in [(11, 8), (15, 11), (21, 15)]:
            test_conj_maj(k, m, thr)

if __name__ == "__main__":
    main()
