"""Decimal diagnostics for the formulas in entropy.md; the grid is sampled and rounding is nearest."""
from decimal import Decimal, getcontext

getcontext().prec = 60


def d_sqrt(x: Decimal) -> Decimal:
    return x.sqrt()


def d_ln(x: Decimal) -> Decimal:
    return x.ln()


LN2 = Decimal(2).ln()


def H_bin(p: Decimal) -> Decimal:
    if p <= 0 or p >= 1:
        return Decimal(0)
    return -(p * d_ln(p) + (1 - p) * d_ln(1 - p)) / LN2


def check_ahs_inequality():
    phi = (Decimal(1) + d_sqrt(Decimal(5))) / Decimal(2)
    c_star = phi / Decimal(2)
    p_star = (Decimal(3) - d_sqrt(Decimal(5))) / Decimal(2)

    u = 2 * p_star - p_star * p_star
    lhs = H_bin(u)
    rhs = c_star * (2 * (1 - p_star) * H_bin(p_star))
    diff_crit = lhs - rhs
    assert abs(diff_crit) < Decimal("1e-50"), f"Critical point mismatch: {diff_crit}"

    min_ratio = Decimal("10")
    argmin = None
    N_grid = 200
    for i in range(1, N_grid):
        a = Decimal(i) / Decimal(N_grid)
        ha = H_bin(a)
        for j in range(i, N_grid):
            b = Decimal(j) / Decimal(N_grid)
            hb = H_bin(b)
            denom = (1 - b) * ha + (1 - a) * hb
            if denom > 0:
                ratio = H_bin(a + b - a * b) / denom
                if ratio < min_ratio:
                    min_ratio = ratio
                    argmin = (float(a), float(b))
    assert min_ratio >= c_star - Decimal("1e-12"), f"Grid violation: {min_ratio} < {c_star}"
    print(f"[AHS/Chase-Lovett] phi/2 = {c_star:.15f}, critical pt p* = {p_star:.15f}")
    print(f"  Critical point residual |LHS - RHS| = {abs(diff_crit):.2e}")
    print(f"  Sampled interior grid min ratio = {min_ratio:.15f} at {argmin} (>= phi/2 PASS)")
    return phi


def evaluate_k4_polygap(phi: Decimal):
    theta4 = (Decimal(3) * d_sqrt(Decimal(5)) - Decimal(2)) / Decimal(5)
    print(f"\n=== Numerical finite-size estimates for k = 4 ===")
    print(f"Exact asymptotic exponent theta_4 = (3*sqrt(5) - 2) / 5 = {theta4:.15f}")

    def is_feasible_k4(N_val: int, Delta_val: int) -> bool:
        N = Decimal(N_val)
        D = Decimal(Delta_val)
        W_tight = (Decimal(5) * N - Decimal(10) * D - Decimal(18)) / Decimal(3)
        if W_tight <= 15:
            return True  # Delta is already Theta(N), trivial
        A_wt = W_tight / Decimal(5)
        p_max = (2 * N + D) / (5 * N - 10 * D - 18)
        if p_max >= 1:
            return True
        p0 = Decimal("0.5") + D / (4 * A_wt)
        if p0 >= 1:
            return True
        G_max = D / Decimal(6)
        if G_max < 1:
            return False
        lhs = phi * (1 - p_max) * (d_ln(A_wt / Decimal(3)) / LN2)
        rhs = H_bin(p0) + p0 * (d_ln(A_wt + G_max) / LN2) + (1 - p0) * (d_ln(G_max) / LN2)
        return lhs <= rhs

    print(f"{'N':>14s} | {'Trial Delta_4':>14s} | {'Delta_4 / N^theta4':>18s} | {'Trial b/N':>10s}")
    print("-" * 66)
    for exp in [3, 4, 5, 6, 8, 10, 12, 15, 18]:
        N_val = 10 ** exp
        lo, hi = 12, N_val // 2
        while lo < hi:
            mid = (lo + hi) // 2
            if is_feasible_k4(N_val, mid):
                hi = mid
            else:
                lo = mid + 1
        ratio = Decimal(lo) / (Decimal(N_val) ** theta4)
        max_b_over_N = (2 * N_val - lo) / (3 * N_val)
        print(f"10^{exp:<11d} | {lo:14d} | {ratio:18.8f} | {max_b_over_N:10.6f}")


def evaluate_k5_polygap(phi: Decimal):
    theta5 = (Decimal(95) * d_sqrt(Decimal(5)) - Decimal(86)) / Decimal(180)
    print(f"\n=== Numerical finite-size estimates for k = 5 ===")
    print(f"Exact asymptotic exponent theta_5 = (95*sqrt(5) - 86) / 180 = {theta5:.15f}")

    def is_feasible_k5(N_val: int, D_val: int) -> bool:
        N = Decimal(N_val)
        D = Decimal(D_val)
        five_A1 = (Decimal(19) * N) / Decimal(21) - (Decimal(67) * D) / Decimal(84)
        if five_A1 <= 5:
            return True
        A1 = five_A1 / Decimal(5)
        p_max = ((Decimal(9) * N) / Decimal(21) + D / Decimal(7)) / five_A1
        if p_max >= 1:
            return True
        beta1 = ((Decimal(20) * N) / Decimal(7) + (Decimal(10) * D) / Decimal(7)) / (Decimal(30) * A1)
        if beta1 >= 1:
            return True
        p0 = beta1 * beta1 + (1 - beta1) * (1 - beta1) if beta1 >= Decimal("0.5") else beta1
        if p0 >= 1:
            return True
        G_max = D / Decimal(12)
        if G_max < 1:
            return False
        lhs = phi * (1 - p_max) * (d_ln(A1) / LN2)
        rhs = H_bin(p0) + p0 * (d_ln(A1 + G_max) / LN2) + (1 - p0) * (d_ln(G_max) / LN2)
        return lhs <= rhs

    print(f"{'N':>14s} | {'Trial Delta_5':>14s} | {'Delta_5 / N^theta5':>18s} | {'Trial b/N':>10s}")
    print("-" * 66)
    for exp in [4, 5, 6, 8, 10, 12, 15, 18]:
        N_val = 10 ** exp
        lo, hi = 63, N_val // 2
        while lo < hi:
            mid = (lo + hi) // 2
            if is_feasible_k5(N_val, mid):
                hi = mid
            else:
                lo = mid + 1
        ratio = Decimal(lo) / (Decimal(N_val) ** theta5)
        max_b_over_N = (19 * N_val - lo) / (21 * N_val)
        print(f"10^{exp:<11d} | {lo:14d} | {ratio:18.8f} | {max_b_over_N:10.6f}")


def check_ordinary_frankl_k4():
    fibers = []
    def dfs(s, cur):
        if s < 0:
            fibers.append(cur)
            return
        dfs(s - 1, cur)
        ok = True
        tmp = cur
        while tmp:
            t = (tmp & -tmp).bit_length() - 1
            tmp &= tmp - 1
            if not (cur & (1 << (s | t))):
                ok = False
                break
        if ok:
            dfs(s - 1, cur | (1 << s))
    dfs(14, 1 << 15)
    assert len(fibers) == 4542

    below_half = []
    for m in fibers:
        r = m.bit_count()
        I = sum(s.bit_count() for s in range(16) if (m >> s) & 1)
        if I < 2 * r:  # avg < 1/2  <=>  I / (4*r) < 1/2  <=>  I < 2*r
            below_half.append((I / (4 * r), r, I, m))
    assert len(below_half) == 98
    below_half.sort()
    print(f"\n=== Direct Ordinary Frankl Fiber Audit on [4] (4,542 top-containing UC fibers) ===")
    print(f"Total fibers with avg < 1/2 (I < 2r): {len(below_half)} / 4542")
    by_ri = {}
    for avg, r, I, m in below_half:
        by_ri[(r, I)] = by_ri.get((r, I), 0) + 1
    for (r, I), cnt in sorted(by_ri.items(), key=lambda kv: kv[0][1] / kv[0][0]):
        print(f"  r={r:2d}, I={I:2d}, avg={I/(4*r):.4f}, deficit 2r-I={2*r-I:+d}: {cnt} fibers")


if __name__ == "__main__":
    phi = check_ahs_inequality()
    evaluate_k4_polygap(phi)
    evaluate_k5_polygap(phi)
    check_ordinary_frankl_k4()
