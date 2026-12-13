#!/usr/bin/env python3

import math
import random
import numpy as np

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def revz_or_prob(p, eps):
    if p <= 1e-15: return 0.0
    if p >= 1.0 - 1e-15: return 1.0
    pz1 = p + (1.0 - p) * eps
    q1 = p / pz1
    return pz1 * (2.0 * q1 - q1 * q1)

def revz_ratio(p, eps):
    if p <= 1e-15: return 0.0
    if p >= 1.0 - 1e-9: return 1.0 - eps
    return h2(revz_or_prob(p, eps)) / h2(p)

def revz_matrix(n, eps):
    """W[x, z] = Pr[X U R_eps = z | X = x]."""
    N = 1 << n
    W = np.zeros((N, N), dtype=np.float64)
    for x in range(N):
        for z in range(N):
            if (x & z) == x:
                diff = (z ^ x).bit_count()
                zeros_left = n - z.bit_count()
                W[x, z] = (eps ** diff) * ((1.0 - eps) ** zeros_left)
    return W

def entropy(probs):
    p = probs[probs > 1e-15]
    return float(-np.sum(p * np.log2(p)))

def main():
    eps_grid = [1e-4, 0.005, 0.02, 0.05, 0.10, 0.18, 0.28, 0.40, 0.55, 0.72, 0.88, 0.96]
    rng = np.random.default_rng(295)

    print("=== 1. 4-BRANCH MONSTER (B0=00, B1=(a1,0), B2=(1,a2), B3=11) ===")
    best_p = 1.0; best_cfg = None
    for _ in range(400000):
        w = rng.dirichlet([0.5, 1.5, 0.5, 0.3])
        w0, w1, w2, w3 = w
        a1 = rng.uniform(0.05, 0.99)
        a2 = rng.uniform(0.05, 0.999)
        if rng.random() < 0.3: a2 = 1.0 - 1e-12
        pmax = max(w1 * a1 + w2 + w3, w2 * a2 + w3)
        if pmax >= best_p: continue
        rho = math.exp(rng.uniform(-5.0, 5.0))
        h1 = 1.0; h2_b = rho
        HX = w1 * h1 + w2 * h2_b
        if HX < 1e-12: continue
        # Independent (eps = 1):
        # B0 v B1 (2 w0 w1): h1
        # B0 v B2 (2 w0 w2): h2_b
        # B1 v B1 (w1^2): h1 * h2(2a1-a1^2)/h2(a1)
        # B1 v B2 (2 w1 w2): h2_b  (block 1 becomes 1!)
        # B2 v B2 (w2^2): h2_b * (0 if a2~1 else h2(2a2-a2^2)/h2(a2))

        r1 = h2(2*a1 - a1*a1) / h2(a1)
        r2 = 0.0 if a2 > 1 - 1e-9 else h2(2*a2 - a2*a2) / h2(a2)
        H_ind = 2*w0*w1*h1 + 2*w0*w2*h2_b + w1*w1*h1*r1 + 2*w1*w2*h2_b + w2*w2*h2_b*r2
        if H_ind > HX + 1e-12: continue

        ok = True
        for e in eps_grid:
            He = w1 * h1 * revz_ratio(a1, e) + w2 * h2_b * revz_ratio(a2, e)
            if He > HX + 1e-12:
                ok = False; break
        if ok:
            best_p = pmax
            best_cfg = (round(w0,4), round(w1,4), round(w2,4), round(w3,4), round(a1,4), round(a2,4), round(rho,4), round(H_ind/HX,5))
    print(f"  4-branch Monster min p_max = {best_p:.6f} at (w0,w1,w2,w3,a1,a2,rho,Hind/HX) = {best_cfg}")

    print("\n=== 2. SAMPLED FINITE DISTRIBUTIONS P ON {0,1}^n (n=2, 3, 4): HOSTILE SA ON RevZ_eps ===")
    py_rng = random.Random(295)
    for n in [2, 3, 4]:
        N = 1 << n
        or_idx = np.array([[x | y for y in range(N)] for x in range(N)], dtype=np.int32)
        # Include eps = 0.002 .. 1.0 (eps = 1.0 is independent!)
        elist = [0.002, 0.02, 0.08, 0.20, 0.40, 0.70, 0.999999]
        Ws = [revz_matrix(n, e) for e in elist]
        def eval_max_gain(P):
            HX = entropy(P)
            best_g = -1e9
            for W in Ws:
                PW = P[:, None] * W
                PZ = PW.sum(axis=0)
                inv_PZ = np.where(PZ > 1e-15, 1.0 / np.maximum(PZ, 1e-15), 0.0)
                J = (PW * inv_PZ[None, :]) @ PW.T
                PU = np.bincount(or_idx.ravel(), weights=J.ravel(), minlength=N)
                g = entropy(PU) - HX
                if g > best_g: best_g = g
            return best_g

        def get_pmax(P):
            return max(sum(P[x] for x in range(N) if (x >> b) & 1) for b in range(n))

        for p_lim in [0.40, 0.42, 0.45]:
            best = (1e9, None, None)
            for _ in range(30):
                logits = np.array([-1.5 * x.bit_count() + py_rng.gauss(0, 2.0) for x in range(N)])
                def to_P(lg):
                    e = np.exp(lg - lg.max()); return e / e.sum()
                P = to_P(logits)
                if get_pmax(P) > p_lim:
                    logits[0] += 4.0; P = to_P(logits)
                    if get_pmax(P) > p_lim: continue
                cur = eval_max_gain(P)
                for step in range(80):
                    nl = logits.copy()
                    nl[py_rng.randrange(N)] += py_rng.gauss(0, 1.0)
                    nP = to_P(nl)
                    pm = get_pmax(nP)
                    if pm > p_lim or entropy(nP) < 0.05: continue
                    ng = eval_max_gain(nP)
                    if ng < best[0]: best = (ng, pm, nP.copy())
                    if ng < cur or py_rng.random() < math.exp((cur - ng) / 0.002):
                        logits = nl; cur = ng
            print(f"  n={n} p_lim={p_lim:.2f}: min max_eps [H_RevZ(XvY)-H(X)] = {best[0]:+.7f} (at pmax={best[1]:.4f}, H={entropy(best[2]):.4f})")
            if best[0] < -1e-6:
                print(f"    COUNTEREXAMPLE P = {np.round(best[2], 4)}")

if __name__ == "__main__":
    main()
