#!/usr/bin/env python3
# F-e: 分離的な和閉族（union 閉包）で、6番目に大きい点の次数 / 行数 < 鎖値 b/(32+b+1)
# k=6, 頭 h=5 点, 台 n=17..21 (b=12..16)。焼きなまし（行追加＋増分閉包のみ）。fractions で厳密比較。
import random, time, math, itertools
from fractions import Fraction

HEAD = [0, 1, 2, 3, 4]          # 頭 5 点
HEAD_SIZE = 5
IDX = 5                          # 6番目に大きい点（0-indexed）

def is_union_closed(rows):
    s = set(rows)
    for a in s:
        for b in s:
            if (a | b) not in s:
                return False
    return True

def check_positive_control():
    fam = [1 << 0, 1 << 1]  # {0}, {1}
    s = set(fam)
    closed = all((a | b) in s for a in s for b in s)
    assert not closed, "positive control failed: {{0},{1}} should NOT be union-closed"
    print("positive control OK: {{0},{1}} correctly detected as NOT union-closed")

def make_initial(n):
    # 頭5点の冪集合32行 ＋ 頭全体の上に3点の立方体7行 ＋ 鎖
    rows = []
    headmask = 0
    for x in HEAD:
        headmask |= 1 << x
    for sub in itertools.chain.from_iterable(itertools.combinations(HEAD, i) for i in range(HEAD_SIZE + 1)):
        m = 0
        for x in sub:
            m |= 1 << x
        rows.append(m)
    extra = [5, 6, 7]
    for sub in itertools.chain.from_iterable(itertools.combinations(extra, i) for i in range(1, len(extra) + 1)):
        m = headmask
        for x in sub:
            m |= 1 << x
        rows.append(m)
    # 鎖: 8 以降の点を累積
    chain_pts = list(range(8, n))
    acc = 0
    for p in chain_pts:
        acc |= 1 << p
        rows.append(acc)
    return list(set(rows))

def incremental_closure(C, x):
    if x in C:
        return C
    result = set(C)
    for c in C:
        result.add(x | c)
    result.add(x)
    return result

def full_closure(gens):
    C = set()
    for g in gens:
        C = incremental_closure(C, g)
    return C

def degrees(rows, n):
    d = [0] * n
    for m in rows:
        x = 0
        mm = m
        while mm:
            if mm & 1:
                d[x] += 1
            x += 1
            mm >>= 1
    return d

def separated_ok(rows, n):
    cols = []
    for x in range(n):
        col = tuple(1 if (m >> x) & 1 else 0 for m in rows)
        if sum(col) == 0:
            return False
        cols.append(col)
    return len(set(cols)) == n

def kth_fraction(rows, n, idx=IDX):
    d = sorted(degrees(rows, n), reverse=True)
    L = len(rows)
    return Fraction(d[idx], L) if idx < len(d) and d[idx] > 0 else Fraction(0)

def assert_valid(rows, n, label=""):
    assert len(rows) >= 1, label
    assert is_union_closed(rows), f"not union-closed {label}"
    assert separated_ok(rows, n), f"not separated {label}"
    for m in rows:
        assert m < (1 << n), f"point out of ground set {label}"

def mask_to_set(m):
    return frozenset(x for x in range(24) if (m >> x) & 1)

def anneal(n, b, seed, iters=6000, t0=0.3, t1=0.01, cap=4000):
    target = Fraction(b, 32 + b + 1)
    rng = random.Random(seed)
    rows = full_closure(make_initial(n))
    assert_valid(rows, n, "initial")
    cur = kth_fraction(rows, n)
    best = (cur, list(rows))
    found = None
    temp = t0
    cool = (t1 / t0) ** (1.0 / iters)
    dcur = degrees(list(rows), n)
    topk = set(sorted(range(n), key=lambda x: -dcur[x])[:IDX + 1])
    for it in range(iters):
        if it % 50 == 0:
            dcur = degrees(list(rows), n)
            topk = set(sorted(range(n), key=lambda x: -dcur[x])[:IDX + 1])
        if rng.random() < 0.5 and n > IDX + 1:
            avail = [x for x in range(n) if x not in topk]
            if avail:
                sz = rng.randint(1, min(6, len(avail)))
                x = 0
                for _ in range(sz):
                    x |= 1 << rng.choice(avail)
            else:
                x = 1 << rng.randrange(n)
        else:
            sz = rng.randint(1, min(6, n))
            x = 0
            for _ in range(sz):
                x |= 1 << rng.randrange(n)
        rows2 = incremental_closure(rows, x)
        if len(rows2) > cap:
            temp *= cool
            continue
        s2 = kth_fraction(rows2, n)
        d_s = s2 - cur
        if d_s < 0 or rng.random() < math.exp(-d_s / temp):
            rows = rows2
            cur = s2
            if cur < best[0]:
                best = (cur, list(rows))
                if cur < target:
                    found = (it, cur, list(rows))
                    break
        temp *= cool
    assert_valid(best[1], n, "best-result")
    return best, target, found

if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("b", type=int, choices=range(12, 17))
    parser.add_argument("seed", type=int, choices=range(8))
    args = parser.parse_args()
    (value, family), target, found = anneal(args.b + 5, args.b, args.seed)
    print("rows", len(family), "sixth", value, "target", target)
