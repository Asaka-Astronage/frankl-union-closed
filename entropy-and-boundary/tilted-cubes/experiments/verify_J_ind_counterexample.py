#!/usr/bin/env python3

import math
from math import comb

def eval_finite_sniper(k, r_gate, m, thr):
    """Exact finite-n (n = m + k + r_gate + 1) evaluation of U0 = Conj(k), U1 = U0 | (Conj(r_gate) & Ball(m, thr))."""
    tot_w = 1 << m
    pW = sum(comb(m, i) for i in range(thr, m + 1)) / tot_w
    m0 = 2.0 ** (-k)
    pg = 2.0 ** (-r_gate)
    pGW = pg * pW
    m1 = m0 + (1.0 - m0) * pGW
    mU = 0.5 * (m0 + m1)

    layers = []
    # 1) Ball bits w_0..w_{m-1} FIRST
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
            dist.append((ps, m0, m0 + (1.0 - m0) * pg * pw_c))
        layers.append((0.0, inf1_w, dist))
    # 2) U0 bits x_0..x_{k-1}
    for j in range(k):
        rem = 2.0 ** (-(k - 1 - j))
        dist = [
            (pW * (2.0 ** (-j)), rem, pg + (1.0 - pg) * rem),
            (pW * (1.0 - 2.0 ** (-j)), 0.0, pg),
            ((1.0 - pW) * (2.0 ** (-j)), rem, rem),
        ]
        layers.append((2.0 * m0, 2.0 * (1.0 - pGW) * m0, dist))
    # 3) Gate bits g_0..g_{r_gate-1}
    for j in range(r_gate):
        rem_g = 2.0 ** (-(r_gate - 1 - j))
        dist = [
            (m0, 1.0, 1.0),
            ((1.0 - m0) * pW * (2.0 ** (-j)), 0.0, rem_g),
        ]
        layers.append((0.0, (1.0 - m0) * pW * 2.0 * pg, dist))

    def eval_exact_J(which):

        ev = []
        inf_tot = 0.0
        for inf0, inf1, dist in layers:
            inf = inf0 if which == 0 else (inf1 if which == 1 else 0.5 * (inf0 + inf1))
            inf_tot += inf
            if inf == 0.0: continue
            for prob, r0, r1 in dist:
                r = r0 if which == 0 else (r1 if which == 1 else 0.5 * (r0 + r1))
                if r > 0.0:
                    ev.append((r, 0.25 * inf * prob))
        if which == 2:
            inf_last = m1 - m0
            inf_tot += inf_last
            ev.append((1.0, 0.25 * inf_last * m1))
        ev.sort(key=lambda x: -x[0])
        mu = m0 if which == 0 else (m1 if which == 1 else mU)
        tgt = mu * (1.0 - mu)
        cur_C = 0.0; neg_int = 0.0; prev_tau = 1.0
        i = 0
        while i < len(ev):
            tau = ev[i][0]
            if prev_tau > tau + 1e-15 and cur_C < tgt:
                neg_int += 0.5 * (tgt - cur_C) * math.log2(prev_tau / tau)
            while i < len(ev) and abs(ev[i][0] - tau) < 1e-15:
                cur_C += ev[i][1]; i += 1
            prev_tau = tau
        return (0.25 * inf_tot - tgt) - neg_int

    j0 = eval_exact_J(0)
    j1 = eval_exact_J(1)
    jU = eval_exact_J(2)
    return m0, m1, jU, j0, j1, jU - 0.5 * (j0 + j1)

def main():
    print("=== 1. NUMERICAL FINITE-n CHECK OF J(U) - 0.5*(J(U0) + J(U1)) ===")
    for k, r, m, thr in [
        (2, 0, 20, 15),
        (2, 0, 30, 22),
        (2, 0, 50, 34),
        (2, 0, 80, 52),
        (2, 0, 120, 74),
        (2, 1, 80, 52),
        (2, 1, 120, 74),
    ]:
        m0, m1, jU, j0, j1, gap = eval_finite_sniper(k, r, m, thr)
        n = m + k + r + 1
        print(f"  n={n:3d} (k={k},r={r},m={m},thr={thr}) | m0={m0:.4f} m1={m1:.5f} | J(U)={jU:+.6f} J0={j0:+.6f} J1={j1:+.6f} | gap={gap:+.7f}")

    print("\n=== 2. STRESS-TEST J(U) >= 0 WHEN W = Conj(m) (SMALL INFLUENCE, thr = m) ===")
    min_JU = (1e9, None)
    min_J1 = (1e9, None)
    for k in range(1, 10):
        for r in range(0, 6):
            for m in range(1, 15):
                for thr in [m, max(1, m - 1), max(1, m - 2)]:
                    m0, m1, jU, j0, j1, gap = eval_finite_sniper(k, r, m, thr)
                    if jU < min_JU[0]: min_JU = (jU, (k, r, m, thr, m0, m1))
                    if j1 < min_J1[0]: min_J1 = (j1, (k, r, m, thr, m0, m1))
                    if jU < -1e-12 or j1 < -1e-12:
                        print(f"  J < 0! k={k} r={r} m={m} thr={thr} | J(U)={jU:+.8f} J1={j1:+.8f}")
    print(f"  MIN J(U) = {min_JU[0]:+.8f} at {min_JU[1]}")
    print(f"  MIN J(U1) = {min_J1[0]:+.8f} at {min_J1[1]}")

if __name__ == "__main__":
    main()
