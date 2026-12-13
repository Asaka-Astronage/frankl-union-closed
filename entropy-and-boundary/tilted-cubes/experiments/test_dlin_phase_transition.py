#!/usr/bin/env python3

import math

def h2(p):
    if p <= 0.0 or p >= 1.0: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def M_upper(beta, theta):
    """max_{q in [beta, 1]} (h2(q) + theta * q) if beta >= 0.5 else 0.0."""
    if beta == 0.0:
        return 0.0
    # Unconstrained maximizer of h2(q) + theta*q is q* = 1 / (1 + 2^{-theta})
    if theta > 500: q_star = 1.0
    elif theta < -500: q_star = 0.0
    else: q_star = 1.0 / (1.0 + (2.0 ** (-theta)))
    q = max(beta, q_star)
    return h2(q) + theta * q

def compute_dlin_2block(beta, rho, u):

    if rho < 0.5 or rho >= 1.0 or beta < 0.5 or beta > 1.0:
        return None
    d0 = 1.0
    d1 = (1.0 - h2(beta)) / h2(rho)
    p0 = (1.0 - u) * 0.5 + u * beta
    p1 = u * rho
    pmax = max(p0, p1)
    r0 = 2.0 * p0 - p0 * p0
    r1 = 2.0 * p1 - p1 * p1

    # Maximize f(t0, t1) = d0*t0*r0 + d1*t1*r1 - max( M(0.5, t0) - 1.0,  M(beta, t0) + d1*M(rho, t1) - 1.0 )
    # The coarse grid is refined locally. Values are numerical estimates.
    def obj(t0, t1):
        val0 = M_upper(0.5, t0) - 1.0
        val1 = M_upper(beta, t0) + d1 * M_upper(rho, t1) - 1.0
        return d0 * t0 * r0 + d1 * t1 * r1 - max(val0, val1)

    best = 0.0
    bt0, bt1 = 0.0, 0.0
    for i0 in range(-20, 60):
        t0 = i0 * 0.25
        for i1 in range(-20, 60):
            t1 = i1 * 0.25
            v = obj(t0, t1)
            if v > best:
                best = v; bt0, bt1 = t0, t1
    step = 0.25
    for _ in range(30):
        improved = False
        for dt0 in [-step, 0.0, step]:
            for dt1 in [-step, 0.0, step]:
                if dt0 == 0 and dt1 == 0: continue
                v = obj(bt0 + dt0, bt1 + dt1)
                if v > best + 1e-12:
                    best = v; bt0 += dt0; bt1 += dt1; improved = True
        if not improved:
            step *= 0.5
    return pmax, best, d1

def main():
    print("=== TWO-BLOCK NUMERICAL SEARCH OF D_lin(F) / log2|F| vs p_max ===")
    # Bucket p_max in bins of width 0.025 from 0.50 to 0.85
    bins = {}
    for iu in range(1, 50):
        u = iu / 50.0
        for ib in range(50, 100, 2):
            beta = ib / 100.0
            for ir in range(50, 99, 4):
                rho = ir / 100.0
                res = compute_dlin_2block(beta, rho, u)
                if res is None: continue
                pmax, dlin_r, d1 = res
                b_idx = int(math.floor(pmax * 40))  # width 0.025
                if b_idx not in bins or dlin_r < bins[b_idx][0]:
                    bins[b_idx] = (dlin_r, pmax, beta, rho, u, d1)
    for b_idx in sorted(bins):
        dlin_r, pmax, beta, rho, u, d1 = bins[b_idx]
        lo = b_idx / 40.0
        hi = (b_idx + 1) / 40.0
        ceff = dlin_r / ((1.0 - pmax) ** 2) if pmax < 1.0 else 0.0
        print(f"  p_max in [{lo:.3f}, {hi:.3f}): min D_lin/log = {dlin_r:.6f}  (C_eff={ceff:.5f}) "
              f"at p_max={pmax:.4f}, beta={beta:.2f}, rho={rho:.2f}, u={u:.2f}")

    # Analytically: D_lin = 0 iff there exists lam in [0,1], q0 in [0.5, 1], q1 in [beta, 1], q2 in [rho, 1]
    #   with H_rate = (1-lam)*h2(q0) + lam*(h2(q1) + d1*h2(q2)) = 1.0  (= full rate!)

    #   AND THEN THE MEAN CONSTRAINTS ARE:
    #     (1 - lam)*0.5 + lam*beta = r0 = 2*p0 - p0^2
    #     lam * rho                = r1 = 2*p1 - p1^2

    print("\n=== GRID SEARCH OF D_lin == 0 THRESHOLD FOR 2-BLOCK UC FAMILIES ===")
    # From eq 2: lam * rho = u * rho * (2 - u * rho)  ==>  lam = u * (2 - u * rho)  (need lam <= 1!)
    # Plug lam into eq 1:

    #   Let x = beta - 0.5 in (0, 0.5], so p0 = 0.5 + u*x:
    #   2*p0 - p0^2 = 1 - (0.5 - u*x)^2 = 0.75 + u*x - u^2*x^2
    #   LHS = 0.5 + u*(2 - u*rho)*x = 0.5 + 2*u*x - u^2*rho*x
    #   Set LHS == RHS:
    #     0.25 = u*x - u^2*x*(rho - x) = u*x*(1 - u*rho + u*x)

    best_pmax_zero = 1.0
    best_sol = None
    for iu in range(1, 2000):
        u = iu / 2000.0
        for ir in range(500, 1001):
            rho = ir / 1000.0
            lam = u * (2.0 - u * rho)
            if lam > 1.0 + 1e-12: continue
            # Solve quadratic in y = u*x: y^2 + (1 - u*rho)*y - 0.25 = 0
            B = 1.0 - u * rho
            y = (-B + math.sqrt(B*B + 1.0)) / 2.0
            x = y / u
            if x <= 0.5 + 1e-12:
                pm = max(0.5 + y, u * rho)
                if pm < best_pmax_zero:
                    best_pmax_zero = pm
                    best_sol = (pm, u, 0.5 + x, rho, lam)
    print(f"  SMALLEST GRID VALUE OF p_max WHERE 2-BLOCK D_lin == 0:  p_max = {best_pmax_zero:.8f}")
    print(f"    attained at: p_max={best_sol[0]:.6f}, u={best_sol[1]:.5f}, beta={best_sol[2]:.5f}, rho={best_sol[3]:.5f}, lam={best_sol[4]:.5f}")

if __name__ == "__main__":
    main()
