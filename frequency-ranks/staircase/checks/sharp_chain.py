# 定理3' の鋭さの族（鎖の族）の厳密検査（主任 12/03 00:4x、Lean とは独立）。
# H=[k-1]、L={p,q,s3..sb}: F = 2^H ∪ {H∪{p}, H∪{q}, H∪{p,q}, H∪{p,q,s3}, …, H∪L}。
# 和閉・分離・台 k-1+b・第k次数 = b・|F| = 2^{k-1}+b+1 を確かめる。
from itertools import combinations
from fractions import Fraction
def check(k, b):
    H = list(range(k-1)); L = list(range(k-1, k-1+b)); Hm = sum(1<<i for i in H)
    F = set()
    for r in range(len(H)+1):
        for c in combinations(H, r): F.add(sum(1<<i for i in c))
    p, q = L[0], L[1]
    F |= {Hm|1<<p, Hm|1<<q, Hm|1<<p|1<<q}
    cur = Hm|1<<p|1<<q
    for s in L[2:]:
        cur |= 1<<s; F.add(cur)
    F = sorted(F); n = k-1+b
    assert all((a|c) in set(F) for a in F for c in F)
    sup = 0
    for a in F: sup |= a
    assert sup == (1<<n)-1
    cols = [tuple((a>>i)&1 for a in F) for i in range(n)]
    assert len(set(cols)) == n
    degs = sorted((sum(c) for c in cols), reverse=True)
    assert degs[k-1] == b and len(F) == 2**(k-1)+b+1
    return Fraction(degs[k-1], len(F))
for k in range(2, 9):
    for b in range(2, k+3):
        r = check(k, b)
        assert r == Fraction(b, 2**(k-1)+b+1)
print("鎖の族: k=2..8, b=2..k+2 で和閉・分離・台 k-1+b・第k次数 b・|F|=2^{k-1}+b+1 を確認")
