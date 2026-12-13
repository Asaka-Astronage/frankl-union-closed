import math
import random
from collections import Counter

def h2(p):
    if p <= 0.0 or p >= 1.0: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

DELTA0 = 1.0 - h2(0.75)
TARGET_C = 4.0 * DELTA0

def eval_uc(F, n=None):
    """Evaluate OR-Ceiling on bitmask union-closed family F (representing a lattice)."""
    m = len(F)
    if m <= 1:
        return None
    if n is None:
        all_or = 0
        for x in F: all_or |= x
        n = all_or.bit_length()
    # Non-constant coordinate max frequency
    best = 0
    for i in range(n):
        c = sum((x >> i) & 1 for x in F)
        if c < m and c > best:
            best = c
    if best == 0:
        return None
    pmax = best / m
    alpha = 1.0 - pmax
    # Exact OR distribution
    cnt = Counter()
    for a in F:
        for b in F:
            cnt[a | b] += 1
    m2 = float(m * m)
    H = -sum((v / m2) * math.log2(v / m2) for v in cnt.values())
    dkl = math.log2(m) - H
    c_eff = dkl / (alpha * alpha * math.log2(m))
    return (c_eff, pmax, dkl / math.log2(m), H / math.log2(m), m)

def eval_lattice_join(join_table, leq_table):
    """Evaluate OR-Ceiling on an abstract finite lattice given join_table[i][j] and leq_table[i][j]."""
    m = len(join_table)
    if m <= 1:
        return None
    # Meet-irreducibles: elements x != top that have a UNIQUE upper cover (equivalently:
    # the meet of all elements strictly above x is strictly above x).

    down_size = [sum(leq_table[y][x] for y in range(m)) for x in range(m)]
    # Find top (down_size == m)
    meet_irreds = []
    for x in range(m):
        if down_size[x] == m:
            continue
        strict_up = [y for y in range(m) if y != x and leq_table[x][y]]
        # Check if strict_up has a unique minimum element
        mins = [y for y in strict_up if all(leq_table[y][z] for z in strict_up)]
        if len(mins) == 1:
            meet_irreds.append(x)
    alpha = min(down_size[x] for x in meet_irreds) / m
    pmax = 1.0 - alpha
    cnt = Counter()
    for i in range(m):
        row = join_table[i]
        for j in range(m):
            cnt[row[j]] += 1
    m2 = float(m * m)
    H = -sum((v / m2) * math.log2(v / m2) for v in cnt.values())
    dkl = math.log2(m) - H
    c_eff = dkl / (alpha * alpha * math.log2(m))
    return (c_eff, pmax, dkl / math.log2(m), H / math.log2(m), m, len(meet_irreds))

def random_closure_system(n, num_gens, rng):
    """Generate a random union-closed family on {0..n-1} from num_gens generators."""
    gens = set()
    for _ in range(num_gens):
        # Mix weights so we get diverse densities
        p = rng.uniform(0.15, 0.75)
        x = 0
        for i in range(n):
            if rng.random() < p:
                x |= (1 << i)
        gens.add(x)
    F = set(gens)
    # Close under union with size cap
    while True:
        fl = list(F)
        new = set(F)
        for i in range(len(fl)):
            a = fl[i]
            for j in range(i + 1, len(fl)):
                new.add(a | fl[j])
                if len(new) > 160:
                    return None
        if len(new) == len(F):
            break
        F = new
    return sorted(F)

def lattice_of_flats_uniform_matroid(k, n):

    from itertools import combinations
    flats = []
    for r in range(k):
        for comb in combinations(range(n), r):
            mask = 0
            for i in comb: mask |= (1 << i)
            flats.append(mask)
    full = (1 << n) - 1
    flats.append(full)
    m = len(flats)
    idx = {f: i for i, f in enumerate(flats)}
    # Join in flats: A v B = A U B if |A U B| < k else full
    join_t = [[0]*m for _ in range(m)]
    leq_t = [[False]*m for _ in range(m)]
    for i, a in enumerate(flats):
        for j, b in enumerate(flats):
            leq_t[i][j] = ((a & b) == a)
            u = a | b
            if u.bit_count() < k:
                join_t[i][j] = idx[u]
            else:
                join_t[i][j] = idx[full]

    join_d = [[0]*m for _ in range(m)]
    leq_d = [[False]*m for _ in range(m)]
    for i, a in enumerate(flats):
        for j, b in enumerate(flats):
            leq_d[i][j] = ((a & b) == b)
            join_d[i][j] = idx[a & b]
    return (join_t, leq_t), (join_d, leq_d)

def lattice_of_fano_flats():
    """Fano plane PG(2,2): 7 points, 7 lines of size 3. Flats: empty, 7 points, 7 lines, full (16 elements)."""
    lines = [
        {0,1,2}, {0,3,4}, {0,5,6},
        {1,3,5}, {1,4,6}, {2,3,6}, {2,4,5}
    ]
    flats = [0] + [1 << i for i in range(7)] + [sum(1 << i for i in L) for L in lines] + [127]
    m = len(flats)
    idx = {f: i for i, f in enumerate(flats)}
    def cl(mask):
        # smallest flat containing mask
        for f in flats:
            if (mask & f) == mask:
                return f
        return 127
    join_t = [[idx[cl(a | b)] for b in flats] for a in flats]
    leq_t = [[(a & b) == a for b in flats] for a in flats]
    join_d = [[idx[a & b] for b in flats] for a in flats]
    leq_d = [[(a & b) == b for b in flats] for a in flats]
    return (join_t, leq_t), (join_d, leq_d)

def lattice_of_graphic_matroid(edges, num_verts):
    """Lattice of flats of a graph (equivalently partitions of vertices induced by connected components)."""
    # Enumerate subsets of edges, take transitive closure of vertex partitions
    def flat_of(emask):
        parent = list(range(num_verts))
        def find(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x
        for i, (u, v) in enumerate(edges):
            if (emask >> i) & 1:
                ru, rv = find(u), find(v)
                if ru != rv: parent[ru] = rv
        # canonical flat = all edges with both endpoints in same component
        f = 0
        for i, (u, v) in enumerate(edges):
            if find(u) == find(v):
                f |= (1 << i)
        return f
    flats = sorted({flat_of(m) for m in range(1 << len(edges))})
    m = len(flats)
    idx = {f: i for i, f in enumerate(flats)}
    join_t = [[idx[flat_of(a | b)] for b in flats] for a in flats]
    leq_t = [[(a & b) == a for b in flats] for a in flats]
    join_d = [[idx[a & b] for b in flats] for a in flats]
    leq_d = [[(a & b) == b for b in flats] for a in flats]
    return (join_t, leq_t), (join_d, leq_d)

def all_uc(n):
    res = []
    def dfs(x, mask):
        if x < 0:
            if mask and (mask & (mask - 1)):
                res.append([i for i in range(1 << n) if (mask >> i) & 1])
            return
        dfs(x - 1, mask)
        m = mask
        ok = True
        while m:
            lsb = m & -m
            y = lsb.bit_length() - 1
            u = x | y
            if u != x and not ((mask >> u) & 1):
                ok = False
                break
            m ^= lsb
        if ok:
            dfs(x - 1, mask | (1 << x))
    dfs((1 << n) - 1, 0)
    return res

def main():
    print(f"Target 4*delta0 = {TARGET_C:.8f},  h2(1/4) = {h2(0.25):.8f}\n")

    print("=== 1. ALL n=4 UC families with p_max = 1/2 ===")
    uc4 = all_uc(4)
    assert len(uc4) == 4943
    p50_fams = []
    for F in uc4:
        r = eval_uc(F, 4)
        if r is None: continue
        c_eff, pm, dkl_r, h_r, m = r
        if abs(pm - 0.5) < 1e-12:
            p50_fams.append((c_eff, dkl_r, h_r, m, F))
    p50_fams.sort()
    print(f"  Total n=4 UC families with p_max = 1/2: {len(p50_fams)}")
    by_size = Counter(x[3] for x in p50_fams)
    print(f"  Sizes present: {dict(sorted(by_size.items()))}")
    print(f"  Smallest 5 C_eff among p_max=1/2:")
    for item in p50_fams[:5]:
        print(f"    C_eff={item[0]:.6f} (D_KL/log={item[1]:.6f}, H/log={item[2]:.6f}), |F|={item[3]}, F={item[4]}")
    print(f"  Largest 5 C_eff among p_max=1/2:")
    for item in p50_fams[-5:]:
        print(f"    C_eff={item[0]:.6f} (D_KL/log={item[1]:.6f}, H/log={item[2]:.6f}), |F|={item[3]}, F={item[4]}")

    print("\n=== 2. Exhaustive r-fold OR-Ceiling (r=2,3,4) on ALL 4,943 n=4 UC families ===")
    for r in [2, 3, 4]:
        dr = 1.0 - h2(2.0 ** (-r))
        target = dr * (2.0 ** r)
        min_c = 1e9
        viols = 0
        worst = None
        for F in uc4:
            m = len(F)
            best = 0
            for i in range(4):
                c = sum((x >> i) & 1 for x in F)
                if c < m and c > best: best = c
            if best == 0: continue
            alpha = 1.0 - best / m
            # r-fold OR via repeated squaring / convolution
            cur = {x: 1.0 / m for x in F}
            for _ in range(r - 1):
                nxt = Counter()
                for a, pa in cur.items():
                    for b in F:
                        nxt[a | b] += pa / m
                cur = nxt
            H = -sum(p * math.log2(p) for p in cur.values() if p > 0)
            dkl = math.log2(m) - H
            c_eff = dkl / ((alpha ** r) * math.log2(m))
            if c_eff < target - 1e-7:
                viols += 1
            if c_eff < min_c:
                min_c = c_eff
                worst = (c_eff, 1.0 - alpha, m, F)
        print(f"  r={r}: viols={viols}, min C_eff = {min_c:.6f} (target 2^r*delta_r = {target:.6f}), worst |F|={worst[2]} pm={worst[1]:.4f}")

    print("\n=== 3. Non-distributive Geometric / Matroid / Graphic Lattices & Duals ===")
    matroid_tests = []
    for (k, n) in [(2,4),(2,5),(2,6),(3,4),(3,5),(3,6),(4,5),(4,6),(3,7)]:
        L, Ld = lattice_of_flats_uniform_matroid(k, n)
        matroid_tests.append((f"U_{{{k},{n}}}", L))
        matroid_tests.append((f"U_{{{k},{n}}}^*", Ld))
    Lf, Lfd = lattice_of_fano_flats()
    matroid_tests.append(("Fano PG(2,2)", Lf))
    matroid_tests.append(("Fano^*", Lfd))
    # K_4, K_4 minus edge, Petersen-like small graphs (W_4 wheel, K_{2,3})
    k4_edges = [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
    Lg, Lgd = lattice_of_graphic_matroid(k4_edges, 4)
    matroid_tests.append(("Flats(K4)", Lg))
    matroid_tests.append(("Flats(K4)^*", Lgd))
    w4_edges = [(0,1),(0,2),(0,3),(0,4),(1,2),(2,3),(3,4),(4,1)]
    Lw, Lwd = lattice_of_graphic_matroid(w4_edges, 5)
    matroid_tests.append(("Flats(W4)", Lw))
    matroid_tests.append(("Flats(W4)^*", Lwd))

    m_viols = 0
    for name, (jt, lt) in matroid_tests:
        c_eff, pm, dkl_r, h_r, m, nmi = eval_lattice_join(jt, lt)
        flag = "  <-- VIOLATION!" if c_eff < TARGET_C - 1e-7 else ""
        if flag: m_viols += 1
        print(f"  {name:14s} |L|={m:3d} |M|={nmi:2d} p_max={pm:.4f} D_KL/log={dkl_r:.5f} C_eff={c_eff:.5f}{flag}")
    print(f"  Matroid/geometric lattice violations: {m_viols}")

    print("\n=== 4. 5,000 Random Closure Systems / Lattices (n=5..14, |F|<=160) ===")
    rng = random.Random(20261213)
    tested = 0
    viols = 0
    min_c = 1e9
    worst = None
    for trial in range(8000):
        n = rng.randint(5, 14)
        ng = rng.randint(3, min(14, n + 3))
        F = random_closure_system(n, ng, rng)
        if F is None or len(F) < 3:
            continue
        r = eval_uc(F, n)
        if r is None: continue
        tested += 1
        c_eff, pm, dkl_r, h_r, m = r
        if c_eff < TARGET_C - 1e-7:
            viols += 1
            print(f"  VIOLATION! C_eff={c_eff:.6f}, pm={pm:.4f}, |F|={m}, n={n}")
        if c_eff < min_c:
            min_c = c_eff
            worst = (c_eff, pm, dkl_r, m, n)
        if tested >= 5000:
            break
    print(f"  Tested {tested} random UC closure systems: viols={viols}, min C_eff={min_c:.6f} (target {TARGET_C:.6f}), worst={worst}")

    print("\n=== 5. Litmus Test: Non-uniform Bern(p)^n (MUST FAIL OR-Ceiling!) ===")
    # On Bern(p)^n: H(X) = n*h2(p), H(X v Y) = n*h2(2p - p^2)
    # Does H(X) - H(X v Y) >= 4*delta0*(1-p)^2 * H(X) hold?
    for p in [0.1, 0.2, 0.3, 0.382, 0.4, 0.45, 0.5, 0.6, 0.75]:
        lhs = h2(p) - h2(2*p - p*p)
        rhs = TARGET_C * ((1 - p)**2) * h2(p)
        print(f"  Bern({p:.3f})^n: (H(X)-H(XvY))/H(X) = {lhs/h2(p):+.6f}  vs  4*delta0*(1-p)^2 = {rhs/h2(p):.6f}  -> {'FAILS (GOOD!)' if lhs < rhs else 'holds'}")

if __name__ == "__main__":
    main()
