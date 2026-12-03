"""Exhaustive simultaneous decoding with a marked window and exact dyadic weights."""
from collections import Counter, defaultdict
from functools import cache, reduce
from itertools import combinations, product
from operator import or_
from check_moments import closed, subsets, six, rows
from check_cells import leaves, sections


@cache
def profile(arm, w):
    fibres = defaultdict(list)
    for x in arm:
        fibres[x & ~w].append(x)
    reps = {t:min(group, key=lambda x: ((x&w).bit_count(),x)) for t,group in fibres.items()}
    centres = {}
    for t in fibres:
        options = [x for u,x in reps.items() if not t&u]
        if options:
            centres[t] = min(options, key=lambda x: ((x&w).bit_count(),x))
    def cost(x):
        return (x&w).bit_count()
    total = sum(len(fibres[t]) << (2*w.bit_count()-cost(reps[t])-cost(c))
                for t,c in centres.items())
    return fibres,reps,centres,total


def check(a,b,w,zero,counts,weight=1,decode=False):
    j = {x|y for x in a for y in b}
    masks = {s for s in zero if not s & ~w} | {0}
    aa,ra,ca,wa = profile(a,w)
    bb,rb,cb,wb = profile(b,w)
    assert len(masks)*wa*wb <= len(j)**3 << (4*w.bit_count())
    counts['windows'] += weight
    if wa*wb:
        counts['nonempty projected leaf populations'] += weight
    if wa*wb and len(masks)>1:
        counts['multiple masks with both projected leaf populations'] += weight
    if len(masks)*wa*wb == len(j)**3 << (4*w.bit_count()) and len(masks)>1:
        counts['equality with multiple masks'] += weight
    if all(x & ~w in a for x in a) and all(y & ~w in b for y in b):
        assert len(masks)*len(leaves(a))*len(leaves(b)) <= len(j)**3
        counts['jointly erasable windows'] += weight
    if not decode:
        return
    boxes = set()
    for t,c in ca.items():
        for v,d in cb.items():
            first = {ra[t]|rb[v]|s for s in masks}
            second = {x|d for x in aa[t]}
            third = {c|y for y in bb[v]}
            assert first|second|third <= j
            loss = sum((x&w).bit_count() for x in (ra[t],rb[v],c,d))
            assert len(first)*len(second)*len(third) * (1<<loss) >= len(masks)*len(aa[t])*len(bb[v])
            for z,u,vv in product(first,second,third):
                assert (z&u&~w,z&vv&~w) == (t,v)
                assert (z,u,vv) not in boxes
                boxes.add((z,u,vv))
    counts['decoded triples'] += weight*len(boxes)


def fair_cases():
    cnt = Counter()
    for mask,wt,m in six():
        f = rows(mask)
        if len(f)!=2*m or any(2*sum(1 for x in f if x & (1<<i))!=len(f) for i in range(6)):
            continue
        for i,k in combinations(range(6),2):
            zero,a,b,h = sections(f,i,k)
            if not a:
                continue
            wshort = reduce(or_, (s for s in zero if s.bit_count() <= 2), 0)
            kval = len({s for s in zero if s|wshort==wshort} | {0})
            assert all(x & ~wshort in g for g in (a,b) for x in g)
            assert (1<<wshort.bit_count()) <= kval**2
            bits = 63 ^ ((1<<i)|(1<<k))
            for w in range(64):
                if not w & ~bits:
                    check(a,b,w,zero,cnt,wt)
            cnt['short-mask support checks'] += wt
    print('six-point physical windows',dict(cnt),flush=True)


def star_model(b, fresh):
    d = 1<<b
    l = d-1
    r,u,v = l<<b, (d*d-1)<<(2*b), (d*d-1)<<(4*b)
    def subs(mask):
        x = mask
        while x:
            yield x
            x = (x-1)&mask
        yield 0
    left = {r}|{p|t|v|f for p in subs(l) for t in subs(u) for f in (0,r)}
    right = {l}|{q|t|u|f for q in subs(r) for t in subs(v) for f in (0,l)}
    j = {x|y for x in left for y in right}
    a,barm = left|j, right|j
    smallest = min(j,key=int.bit_count)
    zero = (j-{smallest})|{0}
    assert closed(zero) and len(zero)==len(j)
    # Ordinary leaves with nonempty small and variable traces have a unique centre.
    lx = [p|t|v for p in subs(l) for t in subs(u) if p and t]
    ry = [q|t|u for q in subs(r) for t in subs(v) if q and t]
    assert all({c for c in a if not c&x}=={r} for x in lx)
    assert all({c for c in barm if not c&y}=={l} for y in ry)
    assert all(x|y|r|l==l|r|u|v for x in lx for y in ry)
    print('base star, leaf pairs with no extension of first output',b,len(lx)*len(ry),flush=True)
    area = (1<<fresh)-1
    w = area<<(6*b)
    def lift(f):
        return tuple(sorted(x|(s<<(6*b)) for x in f for s in range(area+1)))
    a,barm,zero,top = map(lift,(a,barm,zero,j))
    assert all(closed(g) for g in map(set,(a,barm,zero,top)))
    # Check all ten cell products with hash membership.
    cells = list(map(set,(zero,a,barm,top)))
    for i,k in combinations(range(4),2):
        assert all(x|y in cells[i|k] for x in cells[i] for y in cells[k])
    assert len(a)==len(barm) and len(zero)==len(top)
    assert len({x|y for x in a for y in barm})==len(top)
    cnt = Counter()
    check(a,barm,w,zero,cnt)
    assert len({s for s in zero if not s&~w}) == 1<<fresh
    assert (len(leaves(a))>>(fresh)) >= (d-1)*(d*d-1)
    print('closed tag-balanced model b,fresh,a,h,leaves per arm,k(W)',b,fresh,len(a),
          len(top),len(leaves(a)),1<<fresh,flush=True)


if __name__ == '__main__':
    for n in (1,2,3):
        fs = [g for g in subsets(range(1<<n)) if closed(g)]
        mult = {g:{s for s in range(1<<n) if all(x|s in g for x in g)} for g in fs}
        cnt = Counter()
        for a,b in product(fs,repeat=2):
            for w in range(1<<n):
                check(a,b,w,mult[a]&mult[b],cnt,decode=(n<=2))
        print('all closed arm pairs, maximum common multipliers n =',n,len(fs)**2,dict(cnt),flush=True)
    fair_cases()
    for b,k in ((1,2),(2,2),(3,1)):
        star_model(b,k)
