# Toy brute-force check of PROOF.md section 4 (gate counts, two-stage duplication). Written from the prose.
import itertools, sys
from fractions import Fraction as Fr

def run(seed, npts, t, d, R, m1, dup2):
    # seed: list of frozensets on range(npts), regular, contains empty and full
    L = d - R; K = 3*d
    # alphabet = t-fold product
    letters = []
    for tup in itertools.product(seed, repeat=t):
        letters.append(frozenset((c, y) for c, A in enumerate(tup) for y in A))
    full = frozenset((c, y) for c in range(t) for y in range(npts))
    Q = len(letters); P = len(full)
    pfreq = Fr(sum(1 for A in seed if 0 in A), len(seed))
    # positions: colour i, type
    pos = [(i, 'L') for i in range(3) for _ in range(L)] + [(i, 'R') for i in range(3) for _ in range(R)]
    S3 = frozenset(range(3))
    def lst(j):
        i, ty = pos[j]
        return [frozenset(), frozenset([i]), S3] if ty == 'L' else [frozenset(), S3 - {i}, S3]
    all8 = [frozenset(c) for r in range(4) for c in itertools.combinations(range(3), r)]
    rows = set()   # (exterior frozenset of (pos,pt), trace)
    for w in itertools.product(letters, repeat=K):
        act = [j for j in range(K) if w[j] == full]
        if not act: continue
        ext = frozenset((j, q) for j in range(K) for q in w[j])
        for T in (lst(act[0]) if len(act) == 1 else all8):
            rows.add((ext, T))
    rows.add((frozenset(), S3))
    g = len(rows)
    one = K*(Q-1)**(K-1); two = Q**K - (Q-1)**K - one
    assert g == 3*one + 8*two + 1, "g formula"
    s0 = [sum(1 for e, T in rows if i in T) for i in range(3)]
    assert s0 == [(Q-1)**(K-1)*(4*L+5*R) + 4*two + 1]*3, ("s0 formula", s0)
    outer0 = [(j, q) for j in range(K) for q in full]
    e0 = {x: sum(1 for e, T in rows if x in e) for x in outer0}
    pq = pfreq*Q
    e_pred = 3*(Q-1)**(K-1) + 3*(K-1)*(Q-1)**(K-2)*(pq-1) + 8*(pq*Q**(K-1) - (pq-1)*(Q-1)**(K-1) - (Q-1)**(K-1) - (K-1)*(pq-1)*(Q-1)**(K-2))
    assert set(e0.values()) == {e_pred}, ("e0 formula", set(e0.values()), e_pred)
    s0 = s0[0]; e0 = int(e_pred)
    # closure of the gate
    def closed(R_):
        Rs = set(R_)
        return all((a[0] | b[0], a[1] | b[1]) in Rs for a in R_ for b in R_)
    assert closed(rows), "gate closed"
    # stage 1: pull back to m1 points (surjection onto outer0), triple by colour
    assert m1 >= len(outer0)
    pre1 = {x: [] for x in outer0}
    for idx in range(m1): pre1[outer0[idx % len(outer0)]].append(idx)
    O1 = [(idx, col) for idx in range(m1) for col in range(3)]
    def pull1(e): return frozenset((idx, col) for x in e for idx in pre1[x] for col in range(3))
    rows1 = {(pull1(e), T) for e, T in rows}
    assert len(rows1) == g
    O1s = frozenset(O1)
    for x in O1:
        for T in (S3, S3 - {x[1]}):
            r = (O1s - {x}, T); assert r not in rows1; rows1.add(r)
    assert len(rows1) == g + 6*m1
    assert closed(rows1), "stage 1 closed"
    inn = [sum(1 for e, T in rows1 if i in T) for i in range(3)]
    out = {sum(1 for e, T in rows1 if x in e) for x in O1}
    assert inn == [s0 + 5*m1]*3 and out == {e0 + 6*m1 - 2}, ("stage1 degrees", inn, out)
    # stage 2: duplicate each stage-1 outer point dup2 times, add co-singletons
    O2 = [(x, r) for x in O1 for r in range(dup2)]; k = len(O2); O2s = frozenset(O2)
    def pull2(e): return frozenset((x, r) for x in e for r in range(dup2))
    rows2 = {(pull2(e), T) for e, T in rows1}
    for z in O2:
        r = (O2s - {z}, S3); assert r not in rows2; rows2.add(r)
    M = len(rows2); n = k + 3
    assert M == g + 6*m1 + k
    assert closed(rows2), "stage 2 closed"
    inn = [sum(1 for e, T in rows2 if i in T) for i in range(3)]
    out = {sum(1 for e, T in rows2 if z in e) for z in O2}
    assert inn == [s0 + 5*m1 + k]*3 and out == {e0 + 6*m1 - 2 + k - 1}
    # structure
    sizes = sorted(len(e) + len(T) for e, T in rows2)
    assert sizes[0] == 3 and sizes[1] > 3 and (frozenset(), frozenset()) not in rows2
    assert (O2s, S3) in rows2 and all((O2s, S3 - {i}) in rows2 for i in range(3))
    L2 = list(rows2)
    def reducible(target):
        subs = [r for r in L2 if r != target and r[0] <= target[0] and r[1] <= target[1]]
        return any((a[0] | b[0], a[1] | b[1]) == target for a in subs for b in subs)
    assert all(not reducible((O2s - {z}, S3)) for z in O2), "outer co-singletons irreducible"
    assert all(reducible((O2s, S3 - {i})) for i in range(3)), "inner co-singletons reducible"
    c = s0 - e0 + 2
    print(f"ok Q={Q} K={K} L={L} R={R} g={g} s0={s0} e0={e0} c={c} m1={m1} k={k} n={n} M={M}; "
          f"exact-half would need m1=c+1={c+1}, k={g-2*s0-4*c-4}")

seedA = [frozenset(), frozenset([0])]                       # 1 point, p = 1/2
seedB = [frozenset(), frozenset([0]), frozenset([1]), frozenset([0, 1])]   # 2 points, p = 1/2
seedC = [frozenset(), frozenset([0,1]), frozenset([1,2]), frozenset([0,2]), frozenset([0,1,2])]  # p=3/5 regular
run(seedA, 1, 1, 1, 0, 3, 2)
run(seedA, 1, 1, 1, 1, 4, 2)
run(seedA, 1, 2, 1, 0, 7, 2)
run(seedA, 1, 1, 2, 1, 6, 2)
run(seedB, 2, 1, 1, 1, 6, 2)
run(seedC, 3, 1, 1, 0, 9, 2)
run(seedC, 3, 1, 1, 1, 10, 3)
