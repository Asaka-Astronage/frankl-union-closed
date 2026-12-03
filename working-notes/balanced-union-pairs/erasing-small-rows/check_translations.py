"""Count every allowed change to the first of the three mixture outputs."""
from collections import Counter
from itertools import product
from check_moments import subsets, closed, six, rows
from check_cells import sections
from itertools import combinations


def audit(a,b,zero,cnt,weight=1):
    outputs = {x|y for x in a for y in b}
    masks = set(zero)|{0}
    old = new = 0
    used = set()
    for x,y in product(a,b):
        z = x|y
        us = {x|d for d in b if not d&y}
        vs = {c|y for c in a if not c&x}
        old += len(us)*len(vs)
        for u,v in product(us,vs):
            guard = (u|v) & ~z
            zs = {z|s for s in masks if not s & guard}
            assert zs <= outputs
            for w in zs:
                assert (w&u,w&v)==(x,y)
                assert (w,u,v) not in used
                used.add((w,u,v))
            new += len(zs)
    assert old <= new == len(used) <= len(outputs)**3
    cnt['pairs'] += weight
    cnt['old triples'] += weight*old
    cnt['extended triples'] += weight*new
    cnt['strict increase'] += weight*(new>old)


if __name__=='__main__':
    for n in (1,2,3):
        fs = [f for f in subsets(range(1<<n)) if closed(f)]
        m = {f:{s for s in range(1<<n) if all(x|s in f for x in f)} for f in fs}
        cnt=Counter()
        for a,b in product(fs,repeat=2):
            audit(a,b,m[a]&m[b],cnt)
        print('all closed arm pairs, common multipliers n =',n,dict(cnt),flush=True)
    cnt = Counter()
    for mask,weight,m in six():
        f=rows(mask)
        if len(f)!=2*m or any(sum(1 for x in f if x & (1<<i))!=m for i in range(6)):
            continue
        for i,k in combinations(range(6),2):
            zero,a,b,_=sections(f,i,k)
            if a:
                audit(a,b,zero,cnt,weight)
    print('physical fair non-twin tag pairs n = 6',dict(cnt),flush=True)
