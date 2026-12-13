import math
import numpy as np
from scipy.optimize import linprog

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def m_arm_stats_bern(c, m, k_union=2):

    x = 1.0 - c
    qG = x ** m
    r0 = x * (1.0 - x ** (m - 1)) / (1.0 - qG)
    qU = qG + (1.0 - qG) * (r0 ** k_union)
    return h2(qG), h2(qU)

def pstar_m_arm_exact(w, m, s_copies, eps=1e-6):

    tot = 0.0
    for k in range(1, m + 1):
        pk = math.comb(m, k) * (w ** k) * ((1.0 - w) ** (m - k))
        if k == 1:
            contrib = 1.0 - ((m - 1.0) / m) ** s_copies
        else:
            # j = 1 out of s_copies chooses a Bern(1-eps) arm (prob k/m)
            p_b = k / m
            contrib = s_copies * p_b * ((1.0 - p_b) ** (s_copies - 1))
        tot += pk * contrib
    return tot / w

def main():
    print("=== 1. m-ARM RESAMPLING (m = 2..7, s = 2..3) AT c = 0.402 vs 2-ARM BASELINE ===")
    c0 = 0.402
    h_c0 = h2(c0)
    print(f"  Baseline Bern({c0}): h(c) = {h_c0:.6f}")
    print(f"  {'(m, s)':8s} | {'Bern H(G^m)/h(c)':16s} | {'Bern H(U)/h(c)':14s} | {'P* H(G^m)/H(X)':14s} | {'P* H(U)/H(X)':12s}")
    for m in range(2, 8):
        pG = m * ((1.0 - c0) ** (m - 1))
        for s in [2, 3]:
            hG, hU = m_arm_stats_bern(c0, m, s)
            pU = pstar_m_arm_exact(c0, m, s)
            print(f"  m={m}, s={s}  | {hG/h_c0:16.6f} | {hU/h_c0:14.6f} | {pG:14.6f} | {pU:12.6f}")

    print("\n=== 2. NUMERICAL LP THRESHOLD ON (Bern(c)^n, P*) USING ALL m-ARM OBSERVABLES (G^(m) and U^(m, s) for m=2..M, s=2..min(m,5)) ===")
    for M in [2, 3, 4, 6, 10]:
        lo, hi = 0.39, 0.50
        best_w = None
        names = []
        for m in range(2, M + 1):
            names.append(f"G({m})")
            for s in range(2, min(m, 5) + 1):
                names.append(f"U({m},{s})")
        K = len(names)
        for _ in range(45):
            mid = 0.5 * (lo + hi)
            hm = h2(mid)
            a_bern = []
            a_pstar = []
            for m in range(2, M + 1):
                hG, _ = m_arm_stats_bern(mid, m, 2)
                a_bern.append(hG / hm)
                a_pstar.append(m * ((1.0 - mid) ** (m - 1)))
                for s in range(2, min(m, 5) + 1):
                    _, hU = m_arm_stats_bern(mid, m, s)
                    a_bern.append(hU / hm)
                    a_pstar.append(pstar_m_arm_exact(mid, m, s))
            c_obj = np.zeros(K + 1); c_obj[-1] = -1.0
            A_ub = np.zeros((2, K + 1))
            A_ub[0, :K] = -np.array(a_bern); A_ub[0, -1] = 1.0
            A_ub[1, :K] = -np.array(a_pstar); A_ub[1, -1] = 1.0
            b_ub = np.array([-1.0, -1.0])
            A_eq = np.zeros((1, K + 1)); A_eq[0, :K] = 1.0
            b_eq = np.array([1.0])
            bounds = [(0.0, 1.0)] * K + [(-10.0, 10.0)]
            res = linprog(c_obj, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq, bounds=bounds, method="highs")
            if res.success and res.x[-1] >= 0:
                lo = mid; best_w = res.x[:K]
            else:
                hi = mid
        nz = [(names[i], round(float(best_w[i]), 4)) for i in range(K) if best_w[i] > 1e-4]
        print(f"  Max arms M={M:2d} | max c* on (Bern, P*) = {lo:.6f} | weights = {nz}")

if __name__ == "__main__":
    main()
