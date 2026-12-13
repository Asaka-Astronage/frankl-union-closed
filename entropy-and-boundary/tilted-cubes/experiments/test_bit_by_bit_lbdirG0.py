import math
import numpy as np

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def test_general_2pt_L01(c1=0.6476):
    print("=== 1. ASYMPTOTIC L_01 ON SAMPLED 2-POINT MIXTURES w1*Bern(1-x1)^m + w2*Bern(1-x2)^m ===")
    c0 = 1.0 - c1
    for p0 in [0.400, 0.4017, 0.402, 0.403, 0.4034]:
        q = 1.0 - p0
        min_gap = (1e9, None)
        for x1 in np.linspace(0.0, q - 1e-4, 80):
            for x2 in np.linspace(q + 1e-4, 1.0, 80):
                w2 = (q - x1) / (x2 - x1); w1 = 1.0 - w2
                # Omission probs x1, x2:
                HX = w1 * h2(x1) + w2 * h2(x2)
                if HX < 1e-9: continue
                # G0: (1,1) -> x1^2, (2,2) -> x2^2, (1,2) & (2,1) -> x1*x2

                if x1 <= 1e-12:
                    # 1^m mixture (already derived exact formula!)
                    HG0 = w2*w2*h2(x2*x2)
                    HG1 = w2*w2*h2(2*x2*x2/(1.0+x2)) + (w2*w2*(1.0-w2)/(1.0+w2))*h2(x2*x2)
                else:

                    HG0 = w1*w1*h2(x1*x1) + 2*w1*w2*h2(x1*x2) + w2*w2*h2(x2*x2)
                    # For G1:
                    # - (1,1) [prob w1^2]: q_g1 = 2*x1^2/(1+x1)
                    # - (2,2) [prob w2^2]: q_g1 = 2*x2^2/(1+x2)
                    # - {1,2} [prob 2*w1*w2]: given G0 (with bit omission x1*x2), X is mode 1 w.p. 1/2, mode 2 w.p. 1/2.
                    #   Given G0_i = 1 (prob 1 - x1*x2):
                    #     - If X in mode 1: Pr(X_i=0 | G0_i=1, mode 1) = x1*(1-x2)/(1-x1*x2) =: r1
                    #     - If X in mode 2: Pr(X_i=0 | G0_i=1, mode 2) = x2*(1-x1)/(1-x1*x2) =: r2

                    w12 = 1.0 - x1 * x2
                    r1 = x1 * (1.0 - x2) / w12
                    r2 = x2 * (1.0 - x1) / w12
                    q11 = x1*x2 + w12 * r1 * r1
                    q22 = x1*x2 + w12 * r2 * r2
                    q12 = x1*x2 + w12 * r1 * r2
                    h_cross = 0.25 * h2(q11) + 0.25 * h2(q22) + 0.5 * h2(q12)
                    HG1 = w1*w1*h2(2*x1*x1/(1.0+x1)) + w2*w2*h2(2*x2*x2/(1.0+x2)) + 2*w1*w2*h_cross
                gap = (c0 * (HG0 - HX) + c1 * (HG1 - HX)) / HX
                if gap < min_gap[0]:
                    min_gap = (gap, (round(x1, 4), round(x2, 4), round(w2, 4)))
        print(f"  p0={p0:.4f} | min L_01 over sampled 2-pt mixtures = {min_gap[0]:+.6f} at (x1,x2,w2)={min_gap[1]}")

def eval_bit_i(P, n, i, c1=0.6476):
    N = 1 << n
    c0 = 1.0 - c1
    xs = np.arange(N)[:, None]; ys = np.arange(N)[None, :]
    OR = xs | ys
    P_xy = np.outer(P, P)
    flat_idx = (xs * N + OR).ravel()
    J0 = np.bincount(flat_idx, weights=P_xy.ravel(), minlength=N * N).reshape(N, N)
    pg0 = np.sum(J0, axis=0)
    mg0 = pg0 > 1e-15
    P_xx1 = (J0[:, mg0] / pg0[None, mg0]) @ J0[:, mg0].T

    shift = n - 1 - i
    n_pref = 1 << i
    P_r = P.reshape(n_pref, 2, 1 << shift)
    px_pr = P_r.sum(axis=(1, 2)); px_1 = P_r[:, 1, :].sum(axis=1)
    nz = px_pr > 1e-15; pp = px_pr[nz]; qb = px_1[nz] / pp
    HXi = sum(float(pp[k]) * h2(float(qb[k])) for k in range(len(pp)))
    if HXi < 1e-9: return 1e9, 1e9, 0.0

    comb = qb[:, None] + qb[None, :] - qb[:, None] * qb[None, :]
    cs = np.clip(comb, 1e-15, 1.0 - 1e-15)
    hm = np.where((comb > 1e-15) & (comb < 1.0 - 1e-15), -cs*np.log2(cs) - (1-cs)*np.log2(1-cs), 0.0)
    HG0_xy = float(pp @ hm @ pp)

    pg0_r = pg0.reshape(n_pref, 2, 1 << shift)
    g0_pr = pg0_r.sum(axis=(1, 2)); g0_1 = pg0_r[:, 1, :].sum(axis=1)
    HG0_pref = sum(float(g0_pr[k]) * h2(float(g0_1[k] / g0_pr[k])) for k in range(n_pref) if g0_pr[k] > 1e-15)

    P_xx1_r = P_xx1.reshape(n_pref, 2, 1 << shift, n_pref, 2, 1 << shift).sum(axis=(2, 5))
    tot = P_xx1_r.sum(axis=(1, 3))
    p00 = P_xx1_r[:, 0, :, 0]
    nz2 = tot > 1e-15
    q1 = 1.0 - p00[nz2] / tot[nz2]
    cs2 = np.clip(q1, 1e-15, 1.0 - 1e-15)
    h2_vec = np.where((q1 > 1e-15) & (q1 < 1.0 - 1e-15), -cs2*np.log2(cs2) - (1-cs2)*np.log2(1-cs2), 0.0)
    HG1_xx1 = float(np.sum(tot[nz2] * h2_vec))

    Ti_G0 = (c0 * HG0_pref + c1 * HG1_xx1 - HXi) / HXi
    Ti_xy = (c0 * HG0_xy + c1 * HG1_xx1 - HXi) / HXi
    return Ti_G0, Ti_xy, HXi

def test_bit_by_bit_SA(c1=0.6476):
    print("\n=== 2. HOSTILE SA DIRECTLY MINIMIZING A SINGLE COORDINATE T_i(P) (WITH ONLY Pr(X_i=1) <= p0!) ===")
    rng = np.random.default_rng(2905)
    for n in [2, 3, 4]:
        N = 1 << n
        bits = np.array([[(x >> (n - 1 - k)) & 1 for k in range(n)] for x in range(N)], dtype=float)
        # Test target coordinate i = n-1 (last bit, richest prefix!) AND i = 1 (middle bit, BOTH prefix AND suffix!)
        for target_i in ([1] if n == 2 else [1, n - 1]):
            for p0 in [0.402, 0.403]:
                best_G0 = (1e9, None); best_xy = (1e9, None)

                for mode_name, all_bits in [("all_p<=p0", True), ("only_pi<=p0", False)]:
                    bG0 = 1e9; bxy = 1e9; wP = None
                    for r in range(25):
                        P = rng.dirichlet(np.ones(N) * (0.2 if r % 2 == 0 else 1.0))
                        if all_bits:
                            pm = float(np.max(P @ bits))
                            if pm > p0: al = p0 / pm; P = al * P; P[0] += 1.0 - al
                        else:
                            pm = float(P @ bits[:, target_i])
                            if pm > p0:
                                if pm >= 1.0 - 1e-12: continue
                                mask1 = bits[:, target_i] > 0.5
                                P[mask1] *= p0 / pm
                                P[~mask1] *= (1.0 - p0) / (1.0 - pm)
                        vG0, vxy, hx = eval_bit_i(P, n, target_i, c1)
                        if vG0 < bG0: bG0 = vG0; wP = P.copy()
                        if vxy < bxy: bxy = vxy
                        for step in range(220):
                            P2 = P.copy()
                            idx = int(rng.integers(0, N))
                            P2[idx] = max(0.0, P2[idx] * math.exp(rng.normal(0, 0.5)) + (0.01 if rng.random() < 0.1 else 0.0))
                            if rng.random() < 0.25: P2[int(rng.integers(0, N))] = 0.0
                            s = P2.sum()
                            if s < 1e-12: continue
                            P2 /= s
                            if all_bits:
                                pm = float(np.max(P2 @ bits))
                                if pm > p0: al = p0 / pm; P2 = al * P2; P2[0] += 1.0 - al
                            else:
                                pm = float(P2 @ bits[:, target_i])
                                if pm > p0:
                                    if pm >= 1.0 - 1e-12: continue
                                    mask1 = bits[:, target_i] > 0.5
                                    P2[mask1] *= p0 / pm
                                    P2[~mask1] *= (1.0 - p0) / (1.0 - pm)
                            nG0, nxy, nhx = eval_bit_i(P2, n, target_i, c1)
                            if nhx < 1e-4: continue
                            if nG0 < bG0: bG0 = nG0; wP = P2.copy()
                            if nxy < bxy: bxy = nxy
                            if nG0 < vG0 or rng.random() < math.exp((vG0 - nG0) / (0.005*(1-step/220)+1e-4)):
                                P, vG0 = P2, nG0
                    print(f"  n={n}, i={target_i}, p0={p0:.3f} ({mode_name:11s}) | min T_i(G0)={bG0:+.6f} | min T_i(xy)={bxy:+.6f}")

if __name__ == "__main__":
    test_general_2pt_L01()
    test_bit_by_bit_SA()
