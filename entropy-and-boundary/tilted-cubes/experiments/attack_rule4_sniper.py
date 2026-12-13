#!/usr/bin/env python3

import math
from math import comb

def test_sniper(k, r_gate, m, thr):
    tot_w = 1 << m
    pW = sum(comb(m, i) for i in range(thr, m + 1)) / tot_w
    m0 = 2.0 ** (-k)
    pg = 2.0 ** (-r_gate)

    pGW = pg * pW
    m1 = m0 + (1.0 - m0) * pGW
    mU = 0.5 * (m0 + m1)

    layers = []

    inf_W = comb(m - 1, thr - 1) / (2.0 ** (m - 1))
    inf1_w = (1.0 - m0) * pg * inf_W
    for t_idx in range(m):
        rem_m = m - 1 - t_idx
        dist = []
        for s_cnt in range(t_idx + 1):
            ps = comb(t_idx, s_cnt) / (2.0 ** t_idx)
            need = thr - 1 - s_cnt
            if need <= 0: pw_c = 1.0
            elif need > rem_m: pw_c = 0.0
            else: pw_c = sum(comb(rem_m, c) for c in range(need, rem_m + 1)) / (2.0 ** rem_m)
            r0 = m0
            r1 = m0 + (1.0 - m0) * pg * pw_c
            dist.append((ps, r0, r1))
        layers.append((0.0, inf1_w, dist))

    for j in range(k):
        rem = 2.0 ** (-(k - 1 - j))
        # Prefix has (w_0..w_{m-1}, x_0..x_{j-1})
        # W=1 (prob pW):
        #   - x_0..x_{j-1} all 1 (prob 2^{-j}): r0 = rem, r1 = pg + (1-pg)*rem
        #   - not all 1 (prob 1 - 2^{-j}): r0 = 0, r1 = pg
        # W=0 (prob 1-pW):
        #   - x_0..x_{j-1} all 1 (prob 2^{-j}): r0 = rem, r1 = rem
        #   - not all 1: r0 = 0, r1 = 0
        dist = [
            (pW * (2.0 ** (-j)), rem, pg + (1.0 - pg) * rem),
            (pW * (1.0 - 2.0 ** (-j)), 0.0, pg),
            ((1.0 - pW) * (2.0 ** (-j)), rem, rem),
        ]
        layers.append((2.0 * m0, 2.0 * (1.0 - pGW) * m0, dist))

    for j in range(r_gate):
        rem_g = 2.0 ** (-(r_gate - 1 - j))
        # Prefix has (w, x, g_0..g_{j-1})
        # Case U0=1 (prob m0): r0=1, r1=1
        # Case U0=0, W=1, g_<j all 1 (prob (1-m0)*pW*2^{-j}): r0=0, r1=rem_g
        # Else: r0=0, r1=0
        dist = [
            (m0, 1.0, 1.0),
            ((1.0 - m0) * pW * (2.0 ** (-j)), 0.0, rem_g),
        ]
        layers.append((0.0, (1.0 - m0) * pW * 2.0 * pg, dist))

    def eval_at(tau, tau0, tau1):
        def phi(r, tt): return 1.0 + (0.5 * math.log2(r / tt) if r > tt else 0.0)
        lU = l0 = l1 = 0.0
        for inf0, inf1, dist in layers:
            infU = 0.5 * (inf0 + inf1)
            eU = e0 = e1 = ps = 0.0
            for prob, r0, r1 in dist:
                ps += prob
                eU += prob * phi(0.5*(r0+r1), tau)
                e0 += prob * phi(r0, tau0)
                e1 += prob * phi(r1, tau1)
            rem = max(0.0, 1.0 - ps)
            eU += rem; e0 += rem; e1 += rem
            lU += 0.25 * infU * eU
            l0 += 0.25 * inf0 * e0
            l1 += 0.25 * inf1 * e1
        lU += 0.25 * (m1 - m0) * (1.0 + 0.5 * m1 * math.log2(1.0 / tau))
        jU = lU - mU*(1.0 - mU)*(1.0 + 0.5*math.log2(1.0/tau))
        j0 = l0 - m0*(1.0 - m0)*(1.0 + 0.5*math.log2(1.0/tau0))
        j1 = l1 - m1*(1.0 - m1)*(1.0 + 0.5*math.log2(1.0/tau1))
        return jU, j0, j1

    taus = [2.0 ** (-i / 30.0) for i in range(0, 450)]
    JU_min = min((eval_at(t, t, t)[0], t) for t in taus)
    J0_min = min((eval_at(t, t, t)[1], t) for t in taus)
    J1_min = min((eval_at(t, t, t)[2], t) for t in taus)

    min_r4 = (1e9, None)
    for t in taus:
        jU, j0, j1 = eval_at(t, t, t)
        _, _, j1_2 = eval_at(t, t, min(1.0, 2.0 * t))
        g1 = jU - 0.5*j0 - 0.5*j1
        h2 = jU - 0.5*j1_2
        v = max(g1, h2)
        if v < min_r4[0]: min_r4 = (v, (t, g1, h2, jU, j0, j1, j1_2))
    true_gap = JU_min[0] - 0.5*J0_min[0] - 0.5*J1_min[0]
    print(f"k={k} r={r_gate} m={m:2d} thr={thr:2d} | m0={m0:.4f} m1={m1:.4f} | Rule4={min_r4[0]:+.6f} (t={min_r4[1][0]:.4f} g1={min_r4[1][1]:+.5f} h2={min_r4[1][2]:+.5f}) | true_gap={true_gap:+.6f} (JU={JU_min[0]:.5f}@{JU_min[1]:.3f}, J1={J1_min[0]:.5f}@{J1_min[1]:.3f})")

def main():
    print("=== SNIPER ATTACK ON RULE 4 (Ball FIRST + Gate Conj(r) + U0=Conj(k)) ===")
    for k, r_gate, m, thr in [
        (2, 1, 21, 11),
        (2, 1, 51, 26),
        (2, 1, 101, 51),
        (2, 1, 101, 55),
        (2, 2, 101, 51),
        (3, 1, 101, 51),
        (3, 2, 101, 51),
        (4, 2, 101, 51),
        (4, 3, 101, 51),
        (1, 1, 101, 51),
        (1, 2, 101, 51),
    ]:
        test_sniper(k, r_gate, m, thr)

if __name__ == "__main__":
    main()
