"""Exhaustive verification of Wiesner's exponential average (c=2) for ALL finite distributive lattices!
Our paper proof reduces ALL finite distributive lattices to connected posets with
(k, r) in {(2,1), (2,2), (3,2), (2,3), (3,3), (2,4), (3,4)} (n <= 7), since k=1, r=0, r>=6,
and all other (k,r) are proved analytically!
Here we exhaustively enumerate ALL connected posets for each of those 7 (k, r) pairs (using exact integer arithmetic!)
and check BOTH c = 2 (Wiesner) and exact critical base c*!"""
import itertools
from fractions import Fraction
import math

def upsets_and_degs(n, adj):
    """Given transitive-closed DAG adj[i] (bitmask of j > i with i < j), return (m, degs)."""
    upsets = []
    def gen(idx, cur, forbid):
        if idx == n:
            upsets.append(cur)
            return
        if not ((cur >> idx) & 1):
            gen(idx + 1, cur, forbid | (1 << idx))
        need = (1 << idx) | adj[idx]
        if (need & forbid) == 0:
            gen(idx + 1, cur | need, forbid)
    gen(0, 0, 0)
    m = len(upsets)
    degs = [sum((u >> i) & 1 for u in upsets) for i in range(n)]
    return m, degs

def check_exact_c2(degs, m):
    """Exact integer check of (sum 2^{d_i})^2 >= n^2 * 2^m."""
    n = len(degs)
    lhs = sum(1 << d for d in degs)
    return lhs * lhs >= n * n * (1 << m)

def critical_c(degs, m):
    if 2 * sum(degs) >= len(degs) * m:
        return 1.0
    lo, hi = 0.0, 1.0
    def f(lc):
        vs = [(d - 0.5 * m) * lc for d in degs]
        mx = max(vs)
        return mx + math.log(sum(math.exp(v - mx) for v in vs) / len(degs))
    while f(hi) < 0: hi *= 2.0
    for _ in range(70):
        mid = 0.5 * (lo + hi)
        if f(mid) < 0: lo = mid
        else: hi = mid
    return math.exp(lo)

def enum_connected_posets_kr(k, r):
    """Enumerate all transitively-closed posets on n = r + k elements where
    {r, ..., r+k-1} is the EXACT set of maximal elements M (antichain),
    {0, ..., r-1} is B (every i in B has some edge to M, and edges inside B go i -> j with i < j),
    and the poset is connected."""
    n = r + k
    # First enumerate all DAGs on B = {0..r-1} (only r <= 4, so at most 2^{C(r,2)} <= 64, tiny!)
    b_pairs = [(i, j) for i in range(r) for j in range(i + 1, r)]
    b_posets = set()
    for mask in range(1 << len(b_pairs)):
        adjB = [0] * r
        for idx, (i, j) in enumerate(b_pairs):
            if (mask >> idx) & 1:
                adjB[i] |= (1 << j)
        # Transitive closure on B
        for t in range(r):
            for i in range(r):
                if (adjB[i] >> t) & 1:
                    adjB[i] |= adjB[t]
        b_posets.add(tuple(adjB))

    # For each poset on B, assign nonempty subsets of M to each i in B such that:
    # if i < j in B then M(j) subset M(i) (transitivity)!
    # And every a in M is in at least one M(i) (otherwise a is isolated -> disconnected)!
    total = 0
    viol = 0
    max_c = 1.0
    worst = None
    m_full = (1 << k) - 1
    nonempty_M = list(range(1, 1 << k))
    for adjB in b_posets:
        # Backtrack M_map[0..r-1] from r-1 down to 0 so M_map[i] >= OR_{j in adjB[i]} M_map[j]
        M_map = [0] * r
        def bt(i):
            nonlocal total, viol, max_c, worst
            if i < 0:
                # Check every a in M is hit
                unionM = 0
                for x in M_map: unionM |= x
                if unionM != m_full: return
                # Check connectedness of comparability graph
                adj_undir = [0] * n
                adj = [0] * n
                for u in range(r):
                    adj[u] = adjB[u] | (M_map[u] << r)
                    adj_undir[u] |= adj[u]
                    for v in range(n):
                        if (adj[u] >> v) & 1:
                            adj_undir[v] |= (1 << u)
                # BFS from 0
                vis = 1
                q = [0]
                while q:
                    u = q.pop()
                    nb = adj_undir[u] & ~vis
                    while nb:
                        v = (nb & -nb).bit_length() - 1
                        nb &= nb - 1
                        vis |= (1 << v)
                        q.append(v)
                if vis != (1 << n) - 1: return
                total += 1
                m, degs = upsets_and_degs(n, adj)
                if not check_exact_c2(degs, m):
                    viol += 1
                c = critical_c(degs, m)
                if c > max_c:
                    max_c = c
                    worst = (m, sorted(degs), adj)
                return
            req = 0
            b = adjB[i]
            while b:
                j = (b & -b).bit_length() - 1
                b &= b - 1
                req |= M_map[j]
            for s in nonempty_M:
                if (s & req) == req:
                    M_map[i] = s
                    bt(i - 1)
        bt(r - 1)
    return total, viol, max_c, worst

if __name__ == "__main__":
    cases = [(2, 1), (2, 2), (3, 2), (2, 3), (3, 3), (2, 4), (3, 4)]
    print("=== Exhaustive verification of remaining (k, r) cases for Distributive Lattices ===")
    for k, r in cases:
        tot, viol, mc, worst = enum_connected_posets_kr(k, r)
        print(f"  (k={k}, r={r}, n={k+r}): checked {tot} labeled connected posets, c=2 violations={viol}, max c*={mc:.8f}, worst={worst[:2] if worst else None}")
