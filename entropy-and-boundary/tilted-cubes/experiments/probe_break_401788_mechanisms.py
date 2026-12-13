import math
import numpy as np
from scipy.optimize import minimize_scalar, linprog

LOG2 = math.log(2.0)

def h_nat(x):
    if x <= 0.0 or x >= 1.0:
        return 0.0
    return -x * math.log(x) - (1.0 - x) * math.log(1.0 - x)

def h2(x):
    return h_nat(x) / LOG2

# =====================================================================
# TEST 1: Does allowing k in (0.5, 0.75) in p19's CEILING.md relaxation
#         beat 0.4017887627?
# =====================================================================
def p19_F_col(k, q, x, col_type='I'):

    p = q / x
    e = p * h_nat(x)
    X = 2.0 ** (1.0 / k)
    P = p * p
    v = (1.0 - p) ** 2
    W = P + v
    mixed = p * (1.0 - p) * LOG2 / (2.0 * k)

    if col_type == 'I':
        g = x * x
        a = P * g
        u = P - a
        def obj(logt):
            t = math.exp(logt)
            Y = X + 2.0 * t + t * t
            z = min(1.0, a * Y / W)
            val = (2.0 * P * h_nat(g)
                   + (a * math.log(z) if a > 0 else 0.0)
                   + (u + v) * math.log((Y - z) / ((u + v) ** 2))
                   + (2.0 * u * math.log(u) if u > 0 else 0.0)
                   + (2.0 * v * math.log(v / t) if v > 0 else 0.0)
                   + mixed)
            return val * k / e
    else:
        def obj(logt):
            t = math.exp(logt)
            Y = X + 2.0 * t + t * t
            val = (2.0 * W * math.log((1.0 + math.sqrt(Y - 1.0)) / W)
                   + 2.0 * P * math.log(P)
                   + (2.0 * v * math.log(v / t) if v > 0 else 0.0)
                   + mixed)
            return val * k / e

    res = minimize_scalar(obj, bounds=(-12.0, 2.0), method='bounded')
    return res.fun

def test_k_below_34():
    print("=" * 72)
    print("TEST 1: Mixing k < 3/4 into p19 CEILING.md relaxation")
    print("=" * 72)
    # Test at q_* = 0.5982112373 (p19 ceiling: 1 - q_* = 0.4017887627)
    # and slightly lower q (higher 1-q, e.g. 0.4020, 0.4025)
    x_grid = np.linspace(0.60, 0.82, 45)

    # Check at x=0.64365873431, q=0.5982112373:
    q0 = 0.5982112373
    x0 = 0.64365873431
    print(f"Check units: (q0/x0)*h_nat(x0) = {(q0/x0)*h_nat(x0):.6f}, (q0/x0)*h2(x0) = {(q0/x0)*h2(x0):.6f}")
    # Also check (q0/0.81)*h_nat(0.81):
    print(f"Check x=0.81: (q0/0.81)*h_nat(0.81) = {(q0/0.81)*h_nat(0.81):.6f}")

    for name, k_vals in [
        ("p19 baseline (k in [0.75, 1.0])", np.linspace(0.75, 1.0, 26)),
        ("Extended (k in [0.50, 1.0], T_k = 4qk for k<0.75)", np.linspace(0.50, 1.0, 51)),
        ("Optimistic (k in [0.50, 1.0], T_k = 2q(k+3/4) even for k<0.75)", np.linspace(0.50, 1.0, 51)),
    ]:
        # Binary search for max c = 1 - q where LP has feasible mixture with eps > 0
        # Constraints:
        #   sum_j w_j (T_j - (1 + k_j)) >= eps
        #   sum_j w_j (F_j(x) - (1 + k_j)) >= eps   for all x in grid
        #   sum_j w_j = 1, w_j >= 0
        lo, hi = 0.4015, 0.4050
        for _ in range(30):
            mid = 0.5 * (lo + hi)
            q = 1.0 - mid
            xs = [x for x in np.linspace(q + 1e-4, 0.85, 40) if 0.366 <= (q / x) * h_nat(x) <= 0.674]
            if x0 >= q and 0.366 <= (q / x0) * h_nat(x0) <= 0.674:
                xs.append(x0)
            cols = []
            for k in k_vals:
                for ct in ('I', 'P'):
                    if ct == 'P':
                        Tk = 0.0
                    else:
                        if "Optimistic" in name or k >= 0.75:
                            Tk = 2.0 * q * (k + 0.75)
                        else:
                            Tk = 4.0 * q * k
                    Dk = 1.0 + k
                    Fs = [p19_F_col(k, q, x, ct) for x in xs]
                    cols.append((k, ct, Tk - Dk, [f - Dk for f in Fs]))
            m_cols = len(cols)
            # Maximize eps: variables [w_0..w_{m-1}, eps]
            c_obj = [0.0] * m_cols + [-1.0]
            A_ub = []
            b_ub = []
            # -(sum w_j (T_j - D_j)) + eps <= 0
            A_ub.append([-col[2] for col in cols] + [1.0])
            b_ub.append(0.0)
            for ix in range(len(xs)):
                A_ub.append([-col[3][ix] for col in cols] + [1.0])
                b_ub.append(0.0)
            A_eq = [[1.0] * m_cols + [0.0]]
            b_eq = [1.0]
            bounds = [(0.0, None)] * m_cols + [(None, None)]
            res = linprog(c_obj, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq, bounds=bounds, method='highs')
            if res.success and -res.fun > 1e-12:
                lo = mid
            else:
                hi = mid
        print(f"  {name}: max c = {lo:.10f}")

# =====================================================================
# TEST 2: Asymmetric Resampling (X ~ P, Z ~ G_0) & Tilted P_beta
# =====================================================================
def test_asymmetric_resampling():
    print("\n" + "=" * 72)
    print("TEST 2: Asymmetric Resampling (X ~ P, Z ~ G_0) on {Bern(c)^n, P*}")
    print("=" * 72)
    # Suppose X ~ P, Z ~ Q = Law(X1 v X2).
    # Note:
    #   H(X v Z) = H(X1 v X2 v X3) = H(G^{(3)})
    #   Conditional on F = X v Z, resample X' from P(X | X v Z = F) and Z' from Q(Z | X v Z = F)

    #     (A) Bern(c)^n: P(1)=c, Q(1)=c2 = 2c - c^2, F(1)=c3 = 1 - (1-c)^3
    #     (B) P* = (1-w) delta_0 + w Bern(a)^n with w*a = c (optimize over a in [c, 1])

    #   - X ~ P*, Z ~ Q = (1-w)^2 delta_0 + 2w(1-w) Bern(a) + w^2 Bern(2a-a^2)

    #       H(P*) = w h(a)
    #       H(X v Z) = (2w(1-w)^2 + w(1-w)^2) h(a) + (w^2(1-w) + 2w^2(1-w)) h(2a-a^2) + w^3 h(1-(1-a)^3)

    #         - (0, 0) [prob (1-w)^3]: F = 0^n -> X'=0, Z'=0 -> H=0

    #             With prob 1/3, (X, Z) came from (1, 0) -> X = F, Z = 0
    #             With prob 2/3, (X, Z) came from (0, 1) -> X = 0, Z = F

    #             (which matches P(X|F) P(Y|F)).

    #             Given F ~ Bern(a)^n:
    #               X' = F w.p. 1/3, 0 w.p. 2/3
    #               Z' = F w.p. 2/3, 0 w.p. 1/3

    #               What about (1, 1) [prob 2w^2(1-w)] and (0, 2) [prob w^2(1-w)]?

    #                 From (1, 1) [rel prob 2/3]: X, Z ~ Bern(a) cond on XvZ=F
    #                 From (0, 2) [rel prob 1/3]: X = 0, Z = F

    #                 So for independent (X', Z') given F:
    #                   On each bit where F_i = 1, X'_i, Z'_i are conditionally independent given the 2x2 mode choices:
    #                   - (mode 0, mode 2) [prob 1/3 * 1/3 = 1/9]: X'=0, Z'=F -> X'vZ'=F [ent h(2a-a^2)]
    #                   - (mode 0, mode 1) [prob 1/3 * 2/3 = 2/9]: X'=0, Z'~Bern(a) -> ent h(a)
    #                   - (mode 1, mode 2) [prob 2/3 * 1/3 = 2/9]: X'~Bern(a), Z'=F -> X'vZ'=F [ent h(2a-a^2)]

    #                     Per bit of F=1, P(X'_i v Z'_i = 1 | F_i=1) = 1 - (1 - r)^2 where r = a/(2-a).

    #                     P(X'_i v Z'_i = 1) = (2a - a^2) * (1 - (1 - r)^2)

    #                     (2a-a^2)(1-(1-r)^2) = a(2-a) * [1 - 4(1-a)^2/(2-a)^2] = a * [ (2-a)^2 - 4(1-a)^2 ] / (2-a)
    #                     = a * [ 4a - 3a^2 ] / (2-a) = a^2(4-3a)/(2-a).
    #                     And conditional on F, we just get h( (2a-a^2)*(1-(1-r)^2) )? NO! X'vZ' is i.i.d. across coordinates

    #                 Given F_i=1, P(X_i=1|F_i=1) = a / (1-(1-a)^3) = r1,
    #                 P(Z_i=1|F_i=1) = (2a-a^2) / (1-(1-a)^3) = r2.

    #

    #   what about X' v X'' (resampling TWO copies of X from P(X|X v Z = F))?
    #   AND what about Z' v Z'' (resampling TWO copies of Z from Q(Z|X v Z = F))?

    def eval_rates(a, w):
        # P* = (1-w) d0 + w Bern(a)^n
        HP = w * h2(a)
        a2 = 2*a - a*a
        a3 = 1 - (1-a)**3

        # Standard 2-copy: G0 = X v Y, G1 = X' v Y' | XvY
        G0 = 2*w*(1-w)*h2(a) + w*w*h2(a2)
        # Given XvY ~ Bern(a) [2w(1-w)]: X' = F w.p. 1/2, 0 w.p. 1/2 => X'vY' = F w.p. 3/4
        # Given XvY ~ Bern(a2) [w^2]: r = a/(2-a), bit prob a2*(1-(1-r)^2)
        r = 1.0 / (2.0 - a)
        p_11 = a2 * (1.0 - (1.0 - r)**2)
        G1 = 2*w*(1-w)*(0.75*h2(a)) + w*w*h2(p_11)

        # Asymmetric X ~ P, Z ~ G0:
        # F = X v Z:
        G_XZ = 3*w*(1-w)**2 * h2(a) + 3*w*w*(1-w) * h2(a2) + w**3 * h2(a3)

        # Mode F ~ Bern(a3) [prob w^3]:
        r1 = a / a3 if a3 > 0 else 0.0
        r2 = a2 / a3 if a3 > 0 else 0.0
        p3_XZ = a3 * (1.0 - (1.0 - r1)*(1.0 - r2))
        p3_XX = a3 * (1.0 - (1.0 - r1)**2)
        p3_ZZ = a3 * (1.0 - (1.0 - r2)**2)

        # Careful: in Mode (1, 1) [rel prob 2/3] vs (0, 2) [rel prob 1/3] of F ~ Bern(a2):
        # On (1, 1): X ~ Bern(a), Z ~ Bern(a) cond on X v Z = F -> Pr(X_i=1 | F_i=1) = 1/(2-a) = r,

        # In Mode (1, 1) of (X, Z) where Z = X1 v X2:

        #   In Mode (1, 2): X ~ Bern(a), Z ~ Bern(a2) cond on X v Z = F ~ Bern(a3):

        #     X' = 0 w.p. 1/3, Bern(r) on F w.p. 2/3
        #     Z' = F w.p. 1/3, Bern(r) on F w.p. 2/3
        #   The 4 mode pairs (0,F), (0,r), (r,F), (r,r) are SEPARATED as n -> inf because

        A_XZ = (3*w*(1-w)**2 * (7/9 * h2(a))
                + 3*w*w*(1-w) * ((3/9)*h2(a2) + (2/9)*h2(a) + (4/9)*h2(p_11))
                + w**3 * h2(p3_XZ))
        A_XX = (3*w*(1-w)**2 * (5/9 * h2(a))
                + 3*w*w*(1-w) * ((4/9)*h2(a) + (4/9)*h2(p_11))
                + w**3 * h2(p3_XX))
        A_ZZ = (3*w*(1-w)**2 * (8/9 * h2(a))
                + 3*w*w*(1-w) * ((5/9)*h2(a2) + (4/9)*h2(p_11))
                + w**3 * h2(p3_ZZ))

        return np.array([G0, G1, G_XZ, A_XZ, A_XX, A_ZZ]) / HP

    names = ["G0", "G1", "G_XZ(=G^3)", "A_XZ", "A_XX", "A_ZZ"]
    # Check max c where some convex combination of these 6 observables is > 1 for ALL a in [c, 1]
    best_w = np.zeros(6)
    lo, hi = 0.400, 0.420
    for _ in range(30):
        mid = 0.5 * (lo + hi)
        a_grid = np.linspace(mid, 0.999, 120)
        M = np.array([eval_rates(a, mid / a) for a in a_grid])  # shape (120, 6)
        # Find w >= 0, sum w = 1 maximizing min_a (M @ w)_a
        # LP: max t s.t. M @ w >= t, sum w = 1, w >= 0
        c_obj = [0.0]*6 + [-1.0]
        A_ub = np.hstack([-M, np.ones((len(a_grid), 1))])
        b_ub = np.zeros(len(a_grid))
        A_eq = [[1.0]*6 + [0.0]]
        b_eq = [1.0]
        bounds = [(0.0, None)]*6 + [(None, None)]
        res = linprog(c_obj, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq, bounds=bounds, method='highs')
        if res.success and -res.fun > 1.0 + 1e-9:
            lo = mid
            best_w = res.x[:6]
        else:
            hi = mid
    print(f"  Max c over {names} on P*(a): c* = {lo:.8f}")
    print(f"  Optimal weights: {dict(zip(names, np.round(best_w, 5)))}")

    # Compare against {G0, G1} alone:
    best_w2 = np.zeros(2)
    lo2, hi2 = 0.400, 0.420
    for _ in range(30):
        mid = 0.5 * (lo2 + hi2)
        a_grid = np.linspace(mid, 0.999, 120)
        M = np.array([eval_rates(a, mid / a)[:2] for a in a_grid])
        c_obj = [0.0, 0.0, -1.0]
        A_ub = np.hstack([-M, np.ones((len(a_grid), 1))])
        b_ub = np.zeros(len(a_grid))
        res = linprog(c_obj, A_ub=A_ub, b_ub=b_ub, A_eq=[[1.0, 1.0, 0.0]], b_eq=[1.0],
                      bounds=[(0.0, None), (0.0, None), (None, None)], method='highs')
        if res.success and -res.fun > 1.0 + 1e-9:
            lo2 = mid
            best_w2 = res.x[:2]
        else:
            hi2 = mid
    print(f"  Max c over [G0, G1] alone on P*(a): c* = {lo2:.8f}, weights={np.round(best_w2, 5)}")

# =====================================================================
# TEST 3: Check exact L_01 on the 3-mode asymptotic collision
# =====================================================================
def test_3mode_collision_exact_L01():
    print("\n" + "=" * 72)
    print("TEST 3: Grid of L_01 on 3-mode asymptotic collision (w0 d0 + w1 B(a) + w2 B(a2))")
    print("=" * 72)

    c1 = 0.6476
    c0 = 1.0 - c1
    min_val_U = 1e9
    min_val_UB = 1e9
    best_cfg = None
    for a in np.linspace(0.05, 0.95, 37):
        a2 = 2*a - a*a
        a3 = 1 - (1-a)**3
        a4 = 1 - (1-a)**4
        r11 = 1.0 / (2.0 - a)
        p11 = a2 * (1.0 - (1.0 - r11)**2)
        r12_1 = a / a3
        r12_2 = a2 / a3
        p12 = a3 * (1.0 - (1.0 - r12_1)*(1.0 - r12_2))
        r22 = a2 / a4
        p22 = a4 * (1.0 - (1.0 - r22)**2)
        for w1 in np.linspace(0.01, 0.98, 40):
            for w2 in np.linspace(0.01, 0.99 - w1, 40):
                w0 = 1.0 - w1 - w2
                if w0 < 0:
                    continue
                p_bit = w1 * a + w2 * a2
                if p_bit > 0.4035 or w2 > 0.4035:
                    continue
                H_U = w1 * h2(a) + w2 * h2(a2)
                if H_U < 1e-6:
                    continue
                # G0(U) = G0(U, B) up to O(1/m):
                G0 = (2*w0*w1 * h2(a)
                      + (w1*w1 + 2*w0*w2) * h2(a2)
                      + 2*w1*w2 * h2(a3)
                      + w2*w2 * h2(a4))

                G1_UB = (2*w0*w1 * 0.75 * h2(a)
                         + w1*w1 * h2(p11)
                         + 2*w0*w2 * 0.75 * h2(a2)
                         + 2*w1*w2 * h2(p12)
                         + w2*w2 * h2(p22))

                tot = w1*w1 + 2*w0*w2
                q11 = (w1*w1) / tot
                q02 = (2*w0*w2) / tot
                # Marginal X' given F ~ Bern(a2):
                #   0 w.p. q02/2, F w.p. q02/2, Bern(r11) on F w.p. q11
                # Pair (X', Y') indep:
                #   (0,0): (q02/2)^2 -> 0
                #   (F, *) or (*, F): 1 - (1 - q02/2)^2 -> h2(a2)
                #   (0, r11) or (r11, 0): 2*(q02/2)*q11 -> h2(a)
                #   (r11, r11): q11^2 -> h2(p11)
                coll_term = (1 - (1 - q02/2)**2) * h2(a2) + q02 * q11 * h2(a) + (q11**2) * h2(p11)
                G1_U = (2*w0*w1 * 0.75 * h2(a)
                        + tot * coll_term
                        + 2*w1*w2 * h2(p12)
                        + w2*w2 * h2(p22))
                L_U = (c0 * G0 + c1 * G1_U - H_U) / H_U
                L_UB = (c0 * G0 + c1 * G1_UB - H_U) / H_U
                if L_U < min_val_U:
                    min_val_U = L_U
                if L_UB < min_val_UB:
                    min_val_UB = L_UB
                    best_cfg = (a, w0, w1, w2, p_bit, L_U, L_UB)
    print(f"  min L_01(U)/H(U)   = {min_val_U:+.8f}")
    print(f"  min L_01(U,B)/H(U) = {min_val_UB:+.8f}")
    if best_cfg:
        a, w0, w1, w2, pb, lu, lub = best_cfg
        print(f"  worst cfg: a={a:.3f}, w=({w0:.3f},{w1:.3f},{w2:.3f}), p_bit={pb:.4f}, L_U={lu:+.6f}, L_UB={lub:+.6f}")

if __name__ == "__main__":
    test_k_below_34()
    test_asymmetric_resampling()
    test_3mode_collision_exact_L01()
