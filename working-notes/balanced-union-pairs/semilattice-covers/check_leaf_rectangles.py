"""Enumerate every coordinate cut and measure the largest rectangle through each edge."""
from collections import Counter, defaultdict
from itertools import combinations, product
from check_covers import rows, six
from check_centres import subsets


def check(a,b,counts,weight=1, compare_centres=True):
    left = {x: tuple(c for c in a if not c&x) for x in a}
    right = {y: tuple(c for c in b if not c&y) for y in b}
    outputs = {x|y for x,y in product(a,b)}
    j = len(outputs)
    fibres = defaultdict(list)
    for x,cs in left.items():
        for y,ds in right.items():
            if cs and ds:
                fibres[x|y].append((x,y))
    counts['pairs'] += weight
    for z,edges in fibres.items():
        ax,bx = [{pair[s] for pair in edges} for s in (0,1)]
        assert max(len(ax),len(bx))<=j
        lower = [w for w in outputs if w!=z and w & z == w]
        coatoms = [w for w in lower if not any(w!=v and w & v == w for v in lower)]
        watch = 0
        for w in coatoms:
            difference = z ^ w
            watch |= difference & -difference
        assert watch.bit_count()==len(coatoms)
        for x,y in product(ax,bx):
            assert ((x|y)==z) == ((x|y)&watch==watch)
        best=Counter()
        fixed=Counter()
        cut_images=set()
        for w in subsets(z):
            p=[x for x in ax if not (z & ~x) & ~w]
            q=[y for y in bx if not w & ~y]
            if p:
                cut_images.add(tuple(sorted(p)))
            if not p or not q:
                continue
            size=min(len(p),len(q))
            if compare_centres:
                la={x:max(sum(not v&c for v in p) for c in left[x]) for x in p}
                rb={y:max(sum(not v&c for v in q) for c in right[y]) for y in q}
            for x,y in product(p,q):
                assert x|y==z
                best[x,y]=max(best[x,y],size)
                if compare_centres:
                    fixed[x,y]=max(fixed[x,y],min(la[x],rb[y]))
        counts['outputs']+=weight
        counts['edges']+=weight*len(edges)
        assert set(best)==set(edges)
        if compare_centres:
            counts['strictly larger through edge']+=weight*sum(best[e]>fixed[e] for e in edges)
            for e in edges:
                gain=best[e]-fixed[e]
                if gain>counts['max gain']:
                    counts['max gain']=gain
                    counts['example']=(a,b,z,e,fixed[e],best[e])
        # An intersection of a nonempty subset equals the intersection of all
        # original rows containing it, so cuts with nonempty axis are counted once.
        meets={z}
        for x in ax:
            meets.update(x&v for v in tuple(meets))
        if z not in ax:
            meets.discard(z)
        assert len(meets)==len(cut_images)
        # Distinct left cuts using only lower-cover witnesses; row identities
        # are kept even when several rows have the same projected bit set.
        projected_cuts = {frozenset(x for x in ax if not (watch & ~x) & ~w)
                          for w in subsets(watch)}
        cut_count = min(len(meets),len(projected_cuts - {frozenset()}))
        assert cut_count <= 2**len(coatoms)
        for s in range(1,min(len(ax),len(bx))+1):
            bad = sum(best[e]<=s for e in edges)
            for t in (1,2,3,4):
                assert bad**t <= s*j**(2*t-1)+cut_count*(s*j)**t
                # Stronger, unpadded form with actual axis sizes.
                assert (bad**t <= s*len(ax)**t*len(bx)**(t-1)
                        +cut_count*(s*len(bx))**t)
                counts['integer comparisons in each form']+=weight


if __name__=='__main__':
    for n in range(1,4):
        fams=[tuple(rows(mask)) for mask in range(1,1<<(1<<n))]
        fams=[f for f in fams if len(f)>=2 and all(x|y in f for x,y in combinations(f,2))]
        cnt=Counter()
        for a,b in product(fams,repeat=2):
            if len(a)==len(b):
                check(a,b,cnt)
        print('all equal-size arms n',n,dict(cnt),flush=True)
    cnt=Counter()
    for mask,weight,m in six():
        f=rows(mask)
        if len(f)!=2*m or any(sum(bool(x&(1<<i)) for x in f)!=m for i in range(6)):
            continue
        for i,k in combinations(range(6),2):
            u,v=1<<i,1<<k
            a,b=[tuple(x^bit for x in f if x&(u|v)==bit) for bit in (u,v)]
            if a:
                check(a,b,cnt,weight,False)
    print('actual six-point fair families, non-twin tags', dict(cnt),flush=True)
