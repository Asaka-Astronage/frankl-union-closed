import math
import numpy as np

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def test_last_bit_arbitrary_semilattice(c1=0.6476):

    print("=== TEST 1: LAST-BIT INEQUALITY FOR INJECTIVE phi(u,v) = {u,v} (GRID OF 2-POINT MIXTURES!) ===")
    c0 = 1.0 - c1
    for p0 in [0.400, 0.4017, 0.402, 0.403, 0.4035]:
        q = 1.0 - p0
        min_gap_inj = (1e9, None)
        min_gap_const = (1e9, None)
        for x1 in np.linspace(0.0, q - 1e-4, 60):
            for x2 in np.linspace(q + 1e-4, 1.0, 60):
                p2 = (q - x1) / (x2 - x1); p1 = 1.0 - p2
                ps = [p1, p2]; xs = [x1, x2]
                HB = p1 * h2(x1) + p2 * h2(x2)
                if HB < 1e-9: continue
                for mode in ["inj", "const"]:
                    # Compute P(U=u, U'=u') and P(U=u, U'=u', B=0, B'=0)
                    tot_uu = np.zeros((2, 2))
                    p00_uu = np.zeros((2, 2))
                    HG0_W = 0.0
                    if mode == "inj":
                        # W takes 3 values: (0,0), (1,1), {0,1}
                        buckets = [[(0, 0)], [(1, 1)], [(0, 1), (1, 0)]]
                    else:
                        buckets = [[(0, 0), (0, 1), (1, 0), (1, 1)]]
                    for pairs in buckets:
                        Pw = sum(ps[u]*ps[v] for u, v in pairs)
                        if Pw <= 1e-15: continue
                        Z0 = sum(ps[u]*ps[v]*xs[u]*xs[v] for u, v in pairs)
                        Z1 = Pw - Z0
                        HG0_W += Pw * h2(Z0 / Pw)
                        # g = 0
                        if Z0 > 1e-15:
                            A00 = np.zeros(2)
                            for u, v in pairs:
                                A00[u] += ps[u]*ps[v]*xs[u]*xs[v]
                            add0 = np.outer(A00, A00) / Z0
                            tot_uu += add0; p00_uu += add0
                        # g = 1
                        if Z1 > 1e-15:
                            A0 = np.zeros(2); A1 = np.zeros(2)
                            for u, v in pairs:
                                A0[u] += ps[u]*ps[v]*xs[u]*(1.0 - xs[v])
                                A1[u] += ps[u]*ps[v]*(1.0 - xs[u])
                            tot_uu += np.outer(A0 + A1, A0 + A1) / Z1
                            p00_uu += np.outer(A0, A0) / Z1
                    HG1_uu = 0.0
                    for u in (0, 1):
                        for u2 in (0, 1):
                            if tot_uu[u, u2] > 1e-15:
                                HG1_uu += tot_uu[u, u2] * h2(p00_uu[u, u2] / tot_uu[u, u2])
                    gap = (c0 * HG0_W + c1 * HG1_uu - HB) / HB
                    if mode == "inj" and gap < min_gap_inj[0]:
                        min_gap_inj = (gap, (round(x1, 4), round(x2, 4), round(p2, 4)))
                    if mode == "const" and gap < min_gap_const[0]:
                        min_gap_const = (gap, (round(x1, 4), round(x2, 4), round(p2, 4)))
        print(f"  p0={p0:.4f} | INJECTIVE phi min={min_gap_inj[0]:+.6f} at {min_gap_inj[1]} | CONST phi min={min_gap_const[0]:+.6f} at {min_gap_const[1]}")

    print("\n=== TEST 2: ARBITRARY SYMMETRIC phi: {0..K-1}^2 -> {0..M-1} (K=3,4) AT p0=0.402, 0.403 ===")
    rng = np.random.default_rng(2906)
    for p0 in [0.402, 0.403]:
        q = 1.0 - p0
        min_gap = (1e9, None)
        for trial in range(5000):
            K = int(rng.integers(2, 5))
            # Random symmetric phi mapping unordered pairs {u, v} to buckets 0..M-1
            M = int(rng.integers(1, K*(K+1)//2 + 1))
            phi = np.zeros((K, K), dtype=int)
            for u in range(K):
                for v in range(u, K):
                    b = int(rng.integers(0, M))
                    phi[u, v] = phi[v, u] = b
            # Random p_u, x_u with sum p_u x_u = q
            ps = rng.dirichlet(np.ones(K) * 0.4)
            xs = rng.uniform(0.0, 1.0, size=K)
            # Adjust xs to have mean q
            mean_x = float(np.dot(ps, xs))
            if mean_x > q:
                xs *= q / mean_x
            elif mean_x < q:
                xs = 1.0 - (1.0 - xs) * ((1.0 - q) / (1.0 - mean_x))
            HB = sum(float(ps[u]) * h2(float(xs[u])) for u in range(K))
            if HB < 1e-6: continue
            tot_uu = np.zeros((K, K)); p00_uu = np.zeros((K, K)); HG0_W = 0.0
            for w in range(M):
                pairs = [(u, v) for u in range(K) for v in range(K) if phi[u, v] == w]
                if not pairs: continue
                Pw = sum(ps[u]*ps[v] for u, v in pairs)
                if Pw <= 1e-15: continue
                Z0 = sum(ps[u]*ps[v]*xs[u]*xs[v] for u, v in pairs)
                Z1 = Pw - Z0
                HG0_W += Pw * h2(Z0 / Pw)
                if Z0 > 1e-15:
                    A00 = np.zeros(K)
                    for u, v in pairs: A00[u] += ps[u]*ps[v]*xs[u]*xs[v]
                    add0 = np.outer(A00, A00) / Z0
                    tot_uu += add0; p00_uu += add0
                if Z1 > 1e-15:
                    A0 = np.zeros(K); A1 = np.zeros(K)
                    for u, v in pairs:
                        A0[u] += ps[u]*ps[v]*xs[u]*(1.0 - xs[v])
                        A1[u] += ps[u]*ps[v]*(1.0 - xs[u])
                    tot_uu += np.outer(A0 + A1, A0 + A1) / Z1
                    p00_uu += np.outer(A0, A0) / Z1
            HG1_uu = 0.0
            for u in range(K):
                for u2 in range(K):
                    if tot_uu[u, u2] > 1e-15:
                        HG1_uu += tot_uu[u, u2] * h2(p00_uu[u, u2] / tot_uu[u, u2])
            gap = (c0 * HG0_W + c1 * HG1_uu - HB) / HB
            if gap < min_gap[0]:
                min_gap = (gap, (K, M, np.round(ps, 3).tolist(), np.round(xs, 3).tolist()))
        print(f"  p0={p0:.4f} (5000 random symmetric phi): min gap = {min_gap[0]:+.6f} at {min_gap[1]}")

if __name__ == "__main__":
    test_last_bit_arbitrary_semilattice()
