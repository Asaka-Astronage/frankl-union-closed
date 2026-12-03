"""Complete exact integer & rational verification of F17 Theorem 17.2:
No exact-half normal form with M <= 11n exists for any n <= 57 (pushing the previous n <= 53 barrier to n <= 57).

Uses ONLY Python standard library exact `int` and `fractions.Fraction`.
Note: For 40 <= n <= 57, this proves q <= 11 unconditionally, and then invokes the known
14-point theorem (Konarik-Teska 2025) on the (q+3)-point core family, identically to
the coefficient-11 reduction.
"""

import sys

from fractions import Fraction
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations, product
from math import comb, prod

from check_certificates import CERTIFICATES, POINTS, S, absorbs, colours, imbalance
from finite_sieve import MIXED_COST, possible_states
from pair_certificate import LARGE_WEIGHTS, SMALL_WEIGHTS, TYPES, dot, independence_caps

# Five new exact integer 12-component orbit dual weights (all w[0] > 0, w[8:] <= 0):
NEW_WEIGHTS = (
    (75, 380, 244, 182, 0, 6, 9, 6, 0, 0, 0, 0),
    (79, 373, 236, 189, 0, 6, 9, 13, 0, 0, 0, 0),
    (111, 347, 323, 176, 3, 10, 7, 11, -503, -100, -100, -108),
    (1558, 4954, 3995, 2580, 38, 28, 120, 223, -18800, 0, -5300, -6301),
    (312, 993, 798, 514, 8, 8, 25, 40, -3760, 0, -1060, -1260),
)
ALL_WEIGHTS = LARGE_WEIGHTS + SMALL_WEIGHTS + NEW_WEIGHTS
CAPS6 = independence_caps()


@lru_cache(maxsize=256)
def orbit_minima_all(q, missing):
    sizes = (q - sum(missing), *missing)
    lower = [0] * len(ALL_WEIGHTS)
    for b in product(*(range(m + 1) for m in sizes)):
        omitted = {i for i, t, m in zip(POINTS, b[1:], missing) if t < m}
        if not any(b):
            choices = ({S},)
        elif b == sizes:
            choices = (set(range(8)),)
        else:
            choices = [h for h in TYPES if not colours(h) & omitted]
            if sum(b) == q - 1:
                choices = [h for h in choices if absorbs(h, set(POINTS) - omitted)]
            else:
                choices.append(frozenset())
        vectors = []
        for h in choices:
            u = colours(h)
            mixed = tuple(int(u == set(POINTS) - {i} and t + 2 <= m)
                          for i, t, m in zip(POINTS, b[1:], missing))
            vectors.append((len(h), *(imbalance(h, i) for i in POINTS),
                            *(len(h) * (2 * t - m) for t, m in zip(b, sizes)),
                            int(len(h) == 8 and b != sizes), *mixed))
        c = prod(comb(m, t) for m, t in zip(sizes, b))
        for j, w in enumerate(ALL_WEIGHTS):
            lower[j] += c * min(dot(v, w) for v in vectors)
    return lower


def weight_gaps_all(n, q, missing, J, rank):
    M = 2 * (11 * n // 2)
    k = n - 3
    sizes = (q - sum(missing), *missing)
    target = (M - k, -k, -k, -k, *((2 - k) * m for m in sizes), rank,
              *(int(i in J) for i in range(3)))
    return [v - dot(w, target) for v, w in zip(orbit_minima_all(q, missing), ALL_WEIGHTS)]


def stratified_pair_cut_6(n, q, missing, J, rank):
    """Exact stratified 6-vertex 3-color pair-graph cut for s in {2, 3} when a = r = 6 and rem_b < 4."""
    a = q - sum(missing)
    if a != 6 or rank != 6:
        return False, None
    M = 2 * (11 * n // 2)
    b = M // 2 - 5 * n + 6
    rem_b = b - (q + 3 * a + len(J))
    if rem_b >= 4:
        return False, None
    K = [i for i in range(3) if missing[i] > 0]
    s = len(K)
    if s < 2:
        return False, None
    D, alpha, _, _, lam, fixed, _, _, constant = CERTIFICATES[s]
    full_cost = (0, 6, 30, 24)[s] * rank
    mixed_cost = sum(MIXED_COST[s][0 if j in K else 1] for j in J)
    residual = alpha * M - fixed * n + constant - D * q - full_cost - mixed_cost
    ordinary = [max(0, n - 2 - b + 4 * a + 2 * missing[i] + 2 * int(i in J)) for i in range(3)]

    def color_cost(i, cap_val):
        other_K = [missing[j] for j in K if j != i]
        bins = {}
        for ts in product(*(range(m + 1) for m in other_K)):
            cost = sum(Fraction(6 * lam * t, m) for t, m in zip(ts, other_K))
            ways = cap_val * prod(comb(m, t) for t, m in zip(ts, other_K))
            bins[cost] = bins.get(cost, 0) + ways
        rem = ordinary[i]
        tot = Fraction(0)
        for c in sorted(bins):
            u = min(rem, bins[c])
            tot += u * c
            rem -= u
            if rem == 0:
                break
        return None if rem > 0 else tot

    ccache = [[color_cost(i, CAPS6[e]) for e in range(16)] for i in range(3)]
    best = None
    for e0 in range(16):
        v0 = ccache[0][e0]
        if v0 is None:
            continue
        for e1 in range(16 - e0):
            v1 = ccache[1][e1]
            if v1 is None:
                continue
            v2 = ccache[2][15 - e0 - e1]
            if v2 is None:
                continue
            tot = v0 + v1 + v2
            if best is None or tot < best:
                best = tot
    return (best is None or best > residual), (residual, best)


@lru_cache(maxsize=4)
def get_valid_sigs_m4(K_max):
    """Pareto-maximal signatures (#size0, #size1, #size2) for S0, S1 subset {U subset [4] : |U| <= 2}
    with |{U0 | U1 : U0 in S0, U1 in S1, |U0 | U1| <= 2}| <= K."""
    subs = [frozenset(c) for r in range(3) for c in combinations(range(4), r)]
    L = len(subs)  # 11
    idx_map = {u: i for i, u in enumerate(subs)}
    union_idx = [[-1] * L for _ in range(L)]
    for i, u in enumerate(subs):
        for j, v in enumerate(subs):
            w = u | v
            if len(w) <= 2:
                union_idx[i][j] = idx_map[w]
    perms = list(permutations(range(4)))
    canon_s0 = set()
    for m in range(1 << L):
        best = None
        for p in perms:
            m2 = 0
            for i, u in enumerate(subs):
                if m & (1 << i):
                    m2 |= 1 << idx_map[frozenset(p[x] for x in u)]
            if best is None or m2 < best:
                best = m2
        canon_s0.add(best)
    sig_of = [((m & 1), ((m >> 1) & 0xF).bit_count(), ((m >> 5) & 0x3F).bit_count())
              for m in range(1 << L)]
    valid = {K: set() for K in range(1, K_max + 1)}
    for m0 in canon_s0:
        s0_idx = [i for i in range(L) if m0 & (1 << i)]
        w_by_j = [0] * L
        for j in range(L):
            wm = 0
            for i in s0_idx:
                u = union_idx[i][j]
                if u != -1:
                    wm |= 1 << u
            w_by_j[j] = wm
        sig0 = sig_of[m0]
        w_arr = [0] * (1 << L)
        for m1 in range(1, 1 << L):
            lsb = m1 & -m1
            j = lsb.bit_length() - 1
            wm = w_arr[m1 ^ lsb] | w_by_j[j]
            w_arr[m1] = wm
            cnt = wm.bit_count()
            if cnt <= K_max:
                sig1 = sig_of[m1]
                for K in range(max(1, cnt), K_max + 1):
                    valid[K].add((sig0, sig1))
        for K in range(1, K_max + 1):
            valid[K].add((sig0, (0, 0, 0)))
    out = {}
    for K in range(1, K_max + 1):
        ps = list(valid[K])
        out[K] = [a for a in ps if not any(
            b != a and all(b[0][i] >= a[0][i] for i in range(3))
            and all(b[1][i] >= a[1][i] for i in range(3)) for b in ps)]
    return out


def two_color_union_cut(n, q, missing, J, rank):
    """Exact 2-color union cut (M_01):
    Case A: m=(1,1,4), a=r=6, J={2}, K_max <= 4 (uses |W| <= K + 6-vertex pair graph).
    Case B: m=(1,1,3), a=r=7, J={2}, K_max = 1 (uses K=1 disjoint-support bound, no caps7 needed!).
    """
    a = q - sum(missing)
    M = 2 * (11 * n // 2)
    b = M // 2 - 5 * n + 6
    K_max = b - (q + 3 * a)
    # Case B: m=(1,1,3), a=r=7, J={2}, K_max = 1
    if missing == (1, 1, 3) and a == 7 and rank == 7 and J == frozenset({2}) and K_max == 1:
        ord0 = n - 2 - b + 4 * a + 2
        residual = 3 * M - 24 * n + 42 - 24 * q - 24 * rank - 14 * 1
        # Case 1 (W empty): either S0 or S1 empty (cost >= 4*ord0), or {} not in S0 and {} not in S1 (cost >= 2*ord0 + 2*ord0 = 4*ord0)
        lb_case1 = 4 * ord0
        # Case 2 (W = {{u}}): at least one of S0, S1 omits {} => cost >= 2*ord0
        lb_case2 = 2 * ord0
        # Case 3 (W = {{}}): S0 = S1 = {{}}, |A0({})| <= 2^{d0}, |A1({})| <= 2^{d1}, d0 + d1 <= 7, all other masks cost >= 4
        lb_case3 = min(4 * (max(0, ord0 - (1 << d0)) + max(0, ord0 - (1 << (7 - d0)))) for d0 in range(8))
        lb = min(lb_case1, lb_case2, lb_case3)
        return (lb > residual), ("K=1-disjoint", residual, lb)

    # Case A: m=(1,1,4), a=r=6, J={2}, 1 <= K_max <= 4
    if missing == (1, 1, 4) and a == 6 and rank == 6 and J == frozenset({2}) and 1 <= K_max <= 4:
        valid_sigs = get_valid_sigs_m4(K_max)

        def c01_cost(sig, cap_val, need):
            bins = {}
            for sz, cnt in ((0, sig[0]), (1, sig[1]), (2, sig[2]), (3, 4), (4, 1)):
                if cnt == 0:
                    continue
                c = Fraction(3 * sz, 2)
                bins[c] = bins.get(c, 0) + cnt * cap_val
                bins[c + 6] = bins.get(c + 6, 0) + cnt * cap_val
            rem = need
            tot = Fraction(0)
            for c in sorted(bins):
                u = min(rem, bins[c])
                tot += u * c
                rem -= u
                if rem == 0:
                    break
            return None if rem > 0 else tot

        def c2_cost(cap_val, need):
            bins = {Fraction(0): cap_val, Fraction(6): 2 * cap_val, Fraction(12): cap_val}
            rem = need
            tot = Fraction(0)
            for c in sorted(bins):
                u = min(rem, bins[c])
                tot += u * c
                rem -= u
                if rem == 0:
                    break
            return None if rem > 0 else tot

        margins = []
        for K in range(1, K_max + 1):
            ord0 = n - 2 - b + 24 + 2
            ord2 = n - 2 - b + 24 + 8 + 2 * K
            residual = 3 * M - 24 * n + 42 - 24 * q - 24 * rank - 14 * K
            assert K_max - K < 4
            c2c = {e: c2_cost(CAPS6[e], ord2) for e in range(16)}
            sigs = valid_sigs[K]
            c0c = {}
            for s0, s1 in sigs:
                for sig in (s0, s1):
                    for e in range(16):
                        if (sig, e) not in c0c:
                            c0c[(sig, e)] = c01_cost(sig, CAPS6[e], ord0)
            best = None
            for e0 in range(16):
                for e1 in range(16 - e0):
                    v2 = c2c[15 - e0 - e1]
                    if v2 is None:
                        continue
                    for s0, s1 in sigs:
                        v0 = c0c[(s0, e0)]
                        v1 = c0c[(s1, e1)]
                        if v0 is not None and v1 is not None:
                            tot = v0 + v1 + v2
                            if best is None or tot < best:
                                best = tot
            if best is not None and best <= residual:
                return False, (K, residual, best)
            margins.append((K, residual, best))
        return True, ("M01-union", margins)

    return False, None


def main():
    assert all(w[0] > 0 and max(w[8:]) <= 0 for w in ALL_WEIGHTS)
    print(f"Loaded {len(ALL_WEIGHTS)} exact integer orbit dual weights (10 prior + {len(NEW_WEIGHTS)} new).")
    for n in range(52, 59):
        M = 2 * (11 * n // 2)
        total = k_orb = k_str = k_uni = 0
        rem = []
        for q in range(12, min((n - 3) // 2, (3 * n + 14) // 8) + 1):
            for missing in combinations_with_replacement(range(q + 1), 3):
                for J, rank in possible_states(n, M, q, missing):
                    total += 1
                    if max(weight_gaps_all(n, q, missing, J, rank)) > 0:
                        k_orb += 1
                        continue
                    ok1, info1 = stratified_pair_cut_6(n, q, missing, J, rank)
                    if ok1:
                        k_str += 1
                        continue
                    ok2, info2 = two_color_union_cut(n, q, missing, J, rank)
                    if ok2:
                        k_uni += 1
                        continue
                    rem.append((q, missing, sorted(J), rank))
        print(f"n={n} (M={M}): checked={total:3d} | orbit={k_orb:3d}, strat_pair={k_str:2d}, 2col_union={k_uni:2d} | REMAINING={len(rem)}")
        if n <= 57:
            assert len(rem) == 0, f"Unexpected survivor at n={n}: {rem}"
        else:
            print(f"   n=58 frontier survivors ({len(rem)}): {rem[:8]}{'...' if len(rem)>8 else ''}")
    print("\n=== VERIFIED: ZERO SURVIVORS FOR ALL 52 <= n <= 57 (COMBINED WITH PRIOR n <= 51 => NO M <= 11n FOR n <= 57!) ===")


if __name__ == "__main__":
    main()
