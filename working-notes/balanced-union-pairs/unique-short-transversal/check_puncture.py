"""Exact union and deletion checks with erased positions; no asymptotic input assumed."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb
from check_sparse import generate


def join(p,q):
    return {a|b for a in p for b in q}


def words(letters, bits, v, r, excluded=frozenset()):
    return {sum(a<<(bits*i) for i,a in enumerate(ws))
            for ws in product([0,*letters],repeat=v)
            if (holes:=tuple(i for i,a in enumerate(ws) if not a)) not in excluded
            and len(holes)<=r}


def menus(v,r):
    sets = list(combinations(range(v),r))
    for mask in range(1<<len(sets)):
        yield {sets[i] for i in range(len(sets)) if mask>>i&1}


def block():
    options = [{j+1 for j in range(3) if mask>>j&1} for mask in range(1,8)]
    options = [p for p in options if p==join(p,p)]
    stats = Counter()
    for p,q in product(options,repeat=2):
        if len(p)!=len(q):
            continue
        for v in (2,3):
            for r in range(1,v):
                right = words(q,2,v,r)
                usual = words(p,2,v,r)
                alphabet = p|q|{0}
                j = join(p,q)
                for excluded in menus(v,r):
                    left = words(p,2,v,r,excluded)
                    assert len(left)==len(usual)-len(excluded)*len(p)**(v-r)
                    assert join(left,left)==left
                    assert words(p,2,v,r-1)<=left
                    for i in range(2*v):
                        assert len(p)*sum(bool(w&(1<<i)) for w in left) <= len(left)*sum(bool(w&(1<<(i%2))) for w in p)
                    for w in join(left,right):
                        ws = [(w>>(2*i))&3 for i in range(v)]
                        assert sum(a not in j for a in ws)<=2*r
                        assert all(a in j or a in alphabet for a in ws)
                    for l in range(r):
                        for slots in combinations(range(v),l):
                            count = sum(all((w>>(2*i))&3==0 for i in slots) and
                                        sum((w>>(2*i))&3==0 for i in range(v))==r-1 for w in left)
                            assert count==comb(v-l,r-1-l)*len(p)**(v-r+1)
                    stats['block_tables']+=1
    print('4- and 6-point letter tables: all equal-size inputs and all boundary deletions',dict(stats))


def assembled():
    # 2+2 physical data bits, plus three tags. Check all masks of the
    # highest allowed layer in the first block, including a one-letter input.
    t=u=2
    sig = (1<<t)-1
    stats = Counter()
    for r0,r1 in product((1,2),repeat=2):
        q = words({1},1,t,r0)
        child = words({1},1,u,r1)
        for excluded in menus(t,r0):
            p = words({1},1,t,r0,excluded)
            base = {(1<<4)|(a<<u)|b for a,b in product(p,child)}
            for tag in (2,4):
                base |= {(tag<<4)|(a<<u)|b for a,b in product(q,child)}
            f = generate(base)
            j0,j1 = join(p,q),join(child,child)
            assert sum(bool(w&16 and w&96) for w in f)==3*len(j0)*len(j1)
            assert sum(w&96==96 for w in f)==(len(q)+len(j0))*len(j1)
            assert sum(w&112==112 for w in f)==len(j0)*len(j1)
            for c in range(128):
                if c&112!=112 and ((c>>u)&sig).bit_count()<=r0-1 and (c&sig).bit_count()<=r1-1:
                    assert any(not (w&c) for w in f)
                    stats['short_set_avoidances']+=1
            stats['families']+=1
    print('7 physical points: full seven-cell closure, all eligible avoiding sets',dict(stats))


def large():
    # Real nonempty two-letter arms P={01,11}, Q={10,11}, J={11}.
    # Compression is real, and the strict marginal condition fails.
    s,v,r = 2,400,5
    M=sum(comb(v,i)*s**(v-i) for i in range(r+1))
    chosen = (M//25)//s**(v-r)
    left = M-chosen*s**(v-r)
    upper = sum(comb(v,i)*(2*s+1)**i for i in range(2*r+1))
    assert upper**2 < M
    exact_lower = comb(v-1,r-2)*s**(v-r+1)
    print('400-position control: log2 lengths M,mixed upper, retained arm ratio,'
          ' retained (r-1)-layer mass after forcing one empty',
          M.bit_length(),upper.bit_length(),float(Fraction(left,M)),float(Fraction(exact_lower,M)))


if __name__=='__main__':
    block()
    assembled()
    large()
