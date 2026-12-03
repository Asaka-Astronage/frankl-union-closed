"""Generate orbit inequalities and check integer duals for the four attached trees."""
from itertools import combinations
from collections import Counter

def orbits(d, chosen):
    groups = {}
    for i in range(d):
        signature = tuple(s >> i & 1 for s in chosen)
        groups[signature] = groups.get(signature, 0) | (1 << i)
    cells = tuple(sorted(groups.values()))
    by_key = {}
    for x in range(1 << d):
        key = tuple((x & cell).bit_count() for cell in cells)
        by_key.setdefault(key, []).append(x)
    orbit = tuple(tuple(o) for o in by_key.values())
    ix = {x:j for j,o in enumerate(orbit) for x in o}
    return cells, orbit, ix


def make_system(d, chosen, absent, use_pairs):
    cells, orbit, ix = orbits(d,chosen)
    top=(1<<d)-1
    known=tuple(sorted(set(chosen) | {top^(1<<i) for i in range(d)} | {top}))
    absent = set(absent) | {x for x in range(1<<d) if x.bit_count() in (1,2)}
    assert not (set(known) & absent)
    assert all(not (set(o)&absent) or set(o)<=absent for o in orbit)
    live=[j for j,o in enumerate(orbit) if o[0] not in absent]
    jx={j:i for i,j in enumerate(live)}
    var={x:jx[ix[x]] for x in ix if x not in absent}
    t=len(live)
    inequalities=set()
    def add(terms):
        v=Counter()
        for x, coeff in terms:
            if x in var:
                v[var[x]]+=coeff
        key=tuple(sorted((i,c) for i,c in v.items() if c))
        if key:inequalities.add(key)
    for s in known:
        # tie t (the minimum required positive mass) to its orbit
        inequalities.add(tuple(sorted(((var[s],-1),(t,1)))))
        for x in var:
            if x|s != x:
                add(((x,1),(x|s,-1)))
    if use_pairs:
        # Each stabilizer orbit of W needs just one representative.
        for W in (orbit[q][0] for q in sorted({ix[x] for x in known})):
            subsets=[x for x in var if x!=W and x & ~W==0]
            for x,y in combinations(subsets,2):
                z=x|y
                if z not in (x,y,W):
                    add(((x,1),(y,1),(W,-1),(z,-1)))
    # One aggregate per cell; the stabilizer of the node is transitive there.
    eq=[]
    for cell in cells:
        row=[]
        for j in live:
            o=orbit[j]
            a=(2*(o[0]&cell).bit_count()-cell.bit_count())*len(o)
            if a:row.append((jx[j],a))
        eq.append(tuple(row))
    return sorted(inequalities),eq,var,orbit,t


def verify_dual(inequalities,eq,t,sparse):
    v=[0]*(t+1)
    for i,mul in sparse:
        if i < len(inequalities):
            assert mul>=0
            terms=inequalities[i]
        else:
            terms=eq[i-len(inequalities)]
        for j,a in terms:
            v[j]+=mul*a
    assert min(v)>=0 and v[t]>0, v
