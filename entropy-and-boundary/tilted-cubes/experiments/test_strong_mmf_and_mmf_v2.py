import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_flow

def uc_closure(gens, limit=3000):
    F = set(gens)
    frontier = list(F)
    while frontier:
        new_elems = []
        cur = list(F)
        for a in frontier:
            for b in cur:
                u = a | b
                if u not in F:
                    F.add(u)
                    new_elems.append(u)
                    if len(F) > limit:
                        return None
        frontier = new_elems
    return F

def cover_edges(F_list):
    m = len(F_list)
    by_pop = sorted(range(m), key=lambda i: F_list[i].bit_count())
    edges = []
    for pos_i, i in enumerate(by_pop):
        xi = F_list[i]
        covers = []
        for pos_j in range(pos_i + 1, m):
            j = by_pop[pos_j]
            xj = F_list[j]
            if (xi & xj) == xi:
                if not any((F_list[c] & xj) == F_list[c] for c in covers):
                    covers.append(j)
                    edges.append((i, j))
    return edges

def min_upset_linear_exact(F_list, edges, weights):
    m = len(F_list)
    top_mask = 0
    for x in F_list:
        top_mask |= x
    top_i = F_list.index(top_mask)
    w = np.asarray(weights, dtype=np.float64)
    lam = float(np.mean(w))
    best_U = list(range(m))
    SCALE = 10**6
    INF = 10**13
    S, T = m, m + 1
    for _ in range(25):
        rows, cols, caps = [], [], []
        for i in range(m):
            wi = w[i] - lam
            if i == top_i:
                rows.append(S); cols.append(i); caps.append(INF)
            elif wi > 0:
                rows.append(i); cols.append(T); caps.append(int(round(wi * SCALE)))
            elif wi < 0:
                rows.append(S); cols.append(i); caps.append(int(round(-wi * SCALE)))
        for i, j in edges:
            rows.append(i); cols.append(j); caps.append(INF)
        G = csr_matrix((np.array(caps, dtype=np.int64), (rows, cols)), shape=(m + 2, m + 2))
        mf = maximum_flow(G, S, T)
        res = (G - mf.flow).tocsr()
        visited = np.zeros(m + 2, dtype=bool)
        stack = [S]; visited[S] = True
        while stack:
            u = stack.pop()
            for k in range(res.indptr[u], res.indptr[u + 1]):
                if res.data[k] > 0:
                    v = res.indices[k]
                    if not visited[v]:
                        visited[v] = True
                        stack.append(v)
        U = [i for i in range(m) if visited[i]]
        if not U:
            break
        new_lam = float(np.mean(w[U]))
        if new_lam < lam - 1e-10:
            lam = new_lam
            best_U = U
        else:
            break
    return lam, best_U

def cyclic_orbit(mask, n):
    out = set()
    x = mask
    full = (1 << n) - 1
    for _ in range(n):
        out.add(x)
        x = ((x << 1) | (x >> (n - 1))) & full
    return out

def main():
    print("=== PART 1: STRONG MMF (min_U p_0(U)) vs MMF (min_U avg_size(U)/n) ON TRANSITIVE FAMILIES ===")
    cases = []
    # Cycles C_5 .. C_9 (union-closure of edges)
    for n in [5, 6, 7, 8, 9]:
        F = uc_closure([0] + list(cyclic_orbit((1<<0)|(1<<1), n)), limit=3000)
        if F: cases.append((f"Cycle C_{n} edges + 0", F, n))
    # Petersen graph (10 vertices, 15 edges)
    pet_edges = [(0,1),(1,2),(2,3),(3,4),(4,0),
                 (5,7),(7,9),(9,6),(6,8),(8,5),
                 (0,5),(1,6),(2,7),(3,8),(4,9)]
    F_pet = uc_closure([0] + [(1<<u)|(1<<v) for u, v in pet_edges], limit=3000)
    if F_pet: cases.append(("Petersen edges + 0", F_pet, 10))
    # Petersen 5-cycles (12 five-cycles, or complements of 5-cycles)
    # Fano, AG(2,3), PG(2,3), Paley(11), cyclic 3/4/5-sets
    cases.append(("Fano PG(2,2) + 0", uc_closure([0] + list(cyclic_orbit((1<<0)|(1<<1)|(1<<3), 7))), 7))
    cases.append(("Fano PG(2,2) no 0", uc_closure(list(cyclic_orbit((1<<0)|(1<<1)|(1<<3), 7))), 7))
    cases.append(("PG(2,3) + 0", uc_closure([0] + list(cyclic_orbit((1<<0)|(1<<1)|(1<<3)|(1<<9), 13)), limit=3000), 13))
    ag23_lines = [(0,1,2),(3,4,5),(6,7,8),(0,3,6),(1,4,7),(2,5,8),(0,4,8),(1,5,6),(2,3,7),(0,5,7),(1,3,8),(2,4,6)]
    cases.append(("AG(2,3) + 0", uc_closure([0] + [sum(1<<b for b in L) for L in ag23_lines], limit=3000), 9))
    cases.append(("Paley QR(11) + 0", uc_closure([0] + list(cyclic_orbit(sum(1<<b for b in [1,3,4,5,9]), 11)), limit=3000), 11))
    # Cyclic 3-sets, 4-sets, 5-sets
    for n, bits in [
        (6, (0,1,3)), (7, (0,1,2)), (8, (0,1,3)), (8, (0,1,4)),
        (9, (0,1,3)), (9, (0,2,5)), (10, (0,1,3,6)), (10, (0,1,2,5)),
        (11, (0,1,3,7)), (12, (0,1,3,7)), (12, (0,1,4,7)),
        (10, (0,1,2,3,5)), (12, (0,1,2,4,7)),
    ]:
        F = uc_closure([0] + list(cyclic_orbit(sum(1<<b for b in bits), n)), limit=3000)
        if F: cases.append((f"Cyc({n}) {bits}", F, n))

    # Complement of a matching / K_n minus edges? Try: 2-sets forming a disjoint union of K_3's?

    for n in [7, 8, 9]:
        ind3 = [ (1<<i)|(1<<j)|(1<<k)
                 for i in range(n) for j in range(i+1, n) for k in range(j+1, n)
                 if (j-i)%n not in (1, n-1) and (k-j)%n not in (1, n-1) and (k-i)%n not in (1, n-1) ]
        F = uc_closure([0] + ind3, limit=3000)
        if F: cases.append((f"Ind3(C_{n}) + 0", F, n))

    for name, F, n in cases:
        if F is None: continue
        Fl = sorted(list(F))
        edges = cover_edges(Fl)
        sizes = np.array([x.bit_count() for x in Fl], dtype=np.float64)
        w0 = np.array([x & 1 for x in Fl], dtype=np.float64)
        unif = float(np.mean(sizes)) / n
        mmf, U_mmf = min_upset_linear_exact(Fl, edges, sizes)
        mmf /= n
        smmf, U_s = min_upset_linear_exact(Fl, edges, w0)
        tag = ""
        if smmf < 0.5 - 1e-7: tag += " *** STRONG-MMF FAIL! ***"
        if mmf < unif - 1e-7: tag += " [TRANS-ANTI-FKG!]"
        if mmf < 0.5 - 1e-7: tag += " ! MMF FAIL !"
        print(f"  {name:24s} | |F|={len(F):4d} | unif={unif:.5f} | mmf={mmf:.5f} | strong={smmf:.5f} (|U_s|={len(U_s):4d}){tag}")

    print("\n=== PART 2: SPECIFIC ATTACK ON STRONG MMF VIA NON-CONCURRENT / DISJOINT-CORE CONSTRUCTIONS ===")
    # How could we force min_U p_0(U) < 1/2 in a symmetric family?

    # TEST: Take a cyclic family of k-sets where MANY k-sets avoid 0 (ratio (n-k)/n),

    # To make unions with sets through 0 collapse to [n], sets through 0 should be LARGE,

    # What if we take TWO cyclic orbits:
    #   Orbit 1: SMALL sets (size 2 or 3) -> lots of subsets avoiding 0?

    rng = np.random.default_rng(2940)
    best_smmf = (1.0, None)
    best_ratio = (1.0, None)
    for n in [7, 8, 9, 10, 11]:
        for k in range(2, n - 1):
            for _ in range(30):
                bits = sorted(rng.choice(n, size=k, replace=False).tolist())
                orb = cyclic_orbit(sum(1 << b for b in bits), n)
                # Also optionally add a second orbit or miss<=1
                gens = list(orb)
                if rng.random() < 0.3:
                    gens.append(0)
                if rng.random() < 0.3:
                    full = (1 << n) - 1
                    gens += [full ^ (1 << i) for i in range(n)]
                F = uc_closure(gens, limit=500)
                if F is None or len(F) < 4: continue
                Fl = sorted(list(F))
                edges = cover_edges(Fl)
                sizes = np.array([x.bit_count() for x in Fl], dtype=np.float64)
                w0 = np.array([x & 1 for x in Fl], dtype=np.float64)
                unif = float(np.mean(sizes)) / n
                mmf, U_mmf = min_upset_linear_exact(Fl, edges, sizes)
                mmf /= n
                smmf, U_s = min_upset_linear_exact(Fl, edges, w0)
                if smmf < best_smmf[0] - 1e-9:
                    best_smmf = (smmf, (n, k, bits, len(F), round(unif, 5), round(mmf, 5), len(U_s)))
                if mmf / unif < best_ratio[0] - 1e-9:
                    best_ratio = (mmf / unif, (n, k, bits, len(F), round(unif, 5), round(mmf, 5), len(U_mmf)))
    print(f"  Best Strong-MMF over cyclic scan: {best_smmf}")
    print(f"  Best Anti-FKG ratio over cyclic scan: {best_ratio}")

if __name__ == "__main__":
    main()
