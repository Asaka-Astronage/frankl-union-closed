"""Floating-point diagnostics from the original tilted cube draft."""
import math
import numpy as np

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def gen_all_monotone(n):
    """Generate all proper non-empty upsets U of {0,1}^n (as frozensets/masks)."""
    # For n=4, 168 monotone functions (166 proper non-empty).
    # Build recursively in order 0..2^n-1: if x is in U, all supersets of x must be in U.
    # Going from 2^n-1 down to 0: x can be added iff all immediate supersets (x | (1<<b)) are already in U!
    N = 1 << n
    upsets = []
    def rec(x, mask):
        if x < 0:
            if mask != 0 and mask != (1 << N) - 1:
                upsets.append(mask)
            return
        # Branch 0: x not in U
        rec(x - 1, mask)
        # Branch 1: x in U iff all x|(1<<b) > x are in U
        ok = True
        for b in range(n):
            if not ((x >> b) & 1):
                if not ((mask >> (x | (1 << b))) & 1):
                    ok = False
                    break
        if ok:
            rec(x - 1, mask | (1 << x))
    rec(N - 1, 0)
    return upsets

def eval_cube_1256(U_mask, n, t, order):
    """Evaluate exact LHS(t) - RHS(t) for upset U_mask in {0,1}^n with given coordinate order."""
    N = 1 << n
    f = bin(U_mask).count('1')
    mu = f / N
    lam = t - 1.0
    L = 1.0 + lam * mu  # normalized total weight (div by 2^n)
    alpha = (lam * mu) / L

    # v_i = u_i - 0.5
    v = [0.0] * n
    for x in range(N):
        if (U_mask >> x) & 1:
            for i in range(n):
                if (x >> i) & 1:
                    v[i] += 1.0
    for i in range(n):
        v[i] = v[i] / f - 0.5

    pref = 0
    lhs = 0.0
    for bit in order:
        # Group all x in {0..N-1} by x & pref
        grp = {}
        for x in range(N):
            p = x & pref
            if p not in grp: grp[p] = [0.0, 0.0, 0, 0]
            b = (x >> bit) & 1
            in_u = (U_mask >> x) & 1
            grp[p][b] += (t if in_u else 1.0)
            if in_u: grp[p][2 + b] += 1
        H_i = 0.0
        H_cross = 0.0
        tot_W = N * L
        for W0, W1, U0, U1 in grp.values():
            W = W0 + W1
            if W0 > 0 and W1 > 0:
                H_i += (W / tot_W) * h2(W1 / W)
                if U0 > 0: H_cross += (U0 / f) * math.log2(W / W0)
                if U1 > 0: H_cross += (U1 / f) * math.log2(W / W1)
        lhs += v[bit] * (alpha * H_cross + H_i)
        pref |= (1 << bit)

    rhs = ((1.0 - mu) / L) * (1.0 + 0.5 * math.log2(t))
    return lhs - rhs, lhs, rhs, v

def eval_1256_jp(A, U_set, n, t, order=None):
    a = len(A)
    f = len(U_set)
    s = a - f
    if f == 0 or s == 0:
        return None
    L = s + t * f
    q = [0.0] * n
    c = [0] * n
    for x in A:
        in_u = (x in U_set)
        w = t if in_u else 1.0
        for i in range(n):
            if (x >> i) & 1:
                q[i] += w
                if in_u: c[i] += 1
    if order is None:
        order = sorted(range(n), key=lambda i: (-round(q[i], 11), -c[i], i))
    pref_mask = 0
    lhs = 0.0
    for bit in order:
        grp = {}
        for x in A:
            p = x & pref_mask
            if p not in grp: grp[p] = [0.0, 0.0, 0, 0]
            b = (x >> bit) & 1
            in_u = (x in U_set)
            grp[p][b] += (t if in_u else 1.0)
            if in_u: grp[p][2 + b] += 1
        h_a = 0.0
        h_cross = 0.0
        for W0, W1, U0, U1 in grp.values():
            W = W0 + W1
            if W0 > 0 and W1 > 0:
                h_a += (W / L) * h2(W1 / W)
                if U0 > 0: h_cross += (U0 / f) * math.log2(W / W0)
                if U1 > 0: h_cross += (U1 / f) * math.log2(W / W1)
        pi = q[bit] / L
        ui = c[bit] / f
        lhs += pi * h_cross - (1.0 - ui) * h_a
        pref_mask |= (1 << bit)
    rhs_base = s / L
    rhs_log = rhs_base * (1.0 + 0.5 * math.log2(t))
    return lhs - rhs_base, lhs - rhs_log, lhs, rhs_base, rhs_log

def main():
    print("=== 1. VERIFY LEMMA 1 (EXACT IDENTITY LHS_bits - s/(s+tf) == (G - R) / (mu*(1+lam*mu))) ===")
    ups3 = gen_all_monotone(3)
    A3 = list(range(8))
    max_err_L1 = 0.0
    for U in ups3:
        U_set = {x for x in range(8) if (U >> x) & 1}
        for t in [1.0, 1.5, 4.0, 25.0]:
            for order in [(0,1,2), (2,1,0), (1,2,0)]:
                gb, _, lhs_jp, rb_jp, _ = eval_1256_jp(A3, U_set, 3, t, order=list(order))
                g_cube, lhs_c, rhs_c, _ = eval_cube_1256(U, 3, t, order)
                # Notice eval_cube_1256 returns lhs_c - rhs_c = (G - R) / (mu*(1+lam*mu))!
                err = abs(gb - g_cube)
                max_err_L1 = max(max_err_L1, err)
                assert gb >= -1e-12, f"Theorem A violated: {gb}"
    assert max_err_L1 < 1e-11
    print(f"  Lemma 1 max identity error across {len(ups3)*12} cases: {max_err_L1:.3e}  [PASS]")

    print("=== 2. VERIFY LEMMA 2 (Psi(a, b) >= 1 + 0.5*log2(b) AND exact derivative) ===")
    max_dpsi_err = 0.0
    for a in [1.0, 1.3, 2.5, 10.0]:
        for b in [a, a + 0.5, 3*a, 50*a]:
            psi = lambda x: 0.5 * ((2*x - 1)*math.log2((x+b)/x) + (2*b - 1)*math.log2((x+b)/b))
            eps = 1e-7
            num_d = math.log(2.0) * (psi(a + eps) - psi(a - eps)) / (2*eps)
            ana_d = math.log(1.0 + b/a) + (b - a)/(2*a*(a + b))
            max_dpsi_err = max(max_dpsi_err, abs(num_d - ana_d))
            assert psi(a) >= 1.0 + 0.5*math.log2(b) - 1e-12
    assert max_dpsi_err < 1e-5
    print(f"  Lemma 2 derivative max error: {max_dpsi_err:.3e}  [PASS]")

    print("=== 3. VERIFY STEP 3 (EXACT 9-ATOM IDENTITY FOR 4*Delta) ===")
    rng = np.random.default_rng(1256)
    max_err_S3 = 0.0
    for _ in range(5000):
        p = rng.dirichlet(np.ones(9) * 0.5)
        P = p.reshape(3, 3)
        L = float(10.0 ** rng.uniform(-2, 2))
        t = 2.0 ** L
        g = lambda x: math.log2(1.0 + (t - 1.0)*x)
        u0 = P[2,:].sum(); u1 = P[1:,:].sum(); v0 = P[:,2].sum(); v1 = P[:,1:].sum()
        c00 = P[2,2]; c11 = P[1:,1:].sum(); c01 = P[2,1:].sum(); c10 = P[1:,2].sum()
        u = 0.5*(u0+u1); v = 0.5*(v0+v1); c = 0.5*(c00+c11); w = u + v - c
        w00 = u0+v0-c00; w11 = u1+v1-c11; w01 = u0+v1-c01; w10 = u1+v0-c10
        def phi(uu, vv, cc, ww):
            return 2*cc*(1-ww)*(2+L) + (uu-cc)*(L - g(uu)) + (vv-cc)*(L - g(vv))
        bit1 = 0.25*((u1-u0)*(2+g(v1)) + (v1-v0)*(2+g(u1)))
        delta_direct = bit1 + 0.25*(phi(u0,v0,c00,w00)+phi(u1,v1,c11,w11)+phi(u0,v1,c01,w01)+phi(u1,v0,c10,w10)) - phi(u,v,c,w)

        p00,p01,p02 = P[0]; p10,p11,p12 = P[1]; p20,p21,p22 = P[2]
        Q4 = p01*(1-p21) + p21*(1-p01) + p10*(1-p12) + p12*(1-p10) + 2*p11*(p02+p20)
        L4 = 2*p11*(p02+p20) - 2*p01*p21 - 2*p10*p12
        GU4 = (2*p20+p21)*(2*g(u)-g(u0)-g(u1)) + (p01+p21)*g(u1) - 2*p10*(g(u1)-g(u))
        GV4 = (2*p02+p12)*(2*g(v)-g(v0)-g(v1)) + (p10+p12)*g(v1) - 2*p01*(g(v1)-g(v))
        delta4_id = 2*Q4 + L4*L + GU4 + GV4
        max_err_S3 = max(max_err_S3, abs(4*delta_direct - delta4_id))
        assert delta_direct >= -1e-12
    assert max_err_S3 < 1e-11
    print(f"  Step 3 exact 9-atom identity max error (5000 trials): {max_err_S3:.3e}  [PASS]")

    print("=== 4. VERIFY STEP 5 (CUBIC POLYNOMIAL & SHIFTED IDENTITY AROUND z = 1/3) ===")
    max_err_S5 = 0.0
    for y in np.linspace(0.0, 0.5, 1001):
        lhs = 7*(6*y-4)*(2-y) + 20*y*(1-y)*(2-y) + 20*(1-2*y+2*y**2)*(3-4*y)
        poly = 4 - 48*y + 178*y**2 - 140*y**3
        z = 2*y
        h = z - 1.0/3.0
        shifted = 16.0/27.0 - h/3.0 + 54*h**2 - 35*h**3
        max_err_S5 = max(max_err_S5, abs(lhs - poly), abs(2*poly - shifted))
        assert shifted > 0.5, f"Failed at y={y}: {shifted}"
    assert max_err_S5 < 1e-11
    print(f"  Step 5 polynomial identity max error: {max_err_S5:.3e}  [PASS]")
    print("\nAll sampled comparisons passed.")

if __name__ == "__main__":
    main()
