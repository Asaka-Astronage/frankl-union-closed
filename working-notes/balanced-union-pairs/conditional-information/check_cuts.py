"""Exhaustive support and entropy checks. Earlier catalogues are read only."""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations, product
from math import log2
from pathlib import Path
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / 'atom-representatives'))
from check_fibres import bits, cells, census, closed_families, entropy, rows, six, submasks, union_all

EPS = 2e-9


def slices(f, p, t):
    groups = defaultdict(set)
    for x in f:
        groups[x & t].add(x & p)
    return groups


@cache
def trace_entropy(f, mask):
    return entropy(Counter(x & mask for x in f).values())


def plus_div(q, s):
    if q <= s:
        return 0.
    return q * log2(q / s) + ((1-q)*log2((1-q)/(1-s)) if q < 1 else 0.)


def predicted(f, mask, bit, theta):
    bands = defaultdict(list)
    for x in f:
        bands[x & mask].append(x)
    return sum(min(len(group), sum(not x & bit for x in group)/theta)
               for group in bands.values()) / len(f)


def charges(a, b, p, t, real_h, th):
    prefix = p
    total = 0.
    for bit in bits(t):
        c = trace_entropy(a, prefix | bit) - trace_entropy(a, prefix)
        q = predicted(b, prefix, bit, th)
        total += plus_div(q, 2**(-max(0., c)))
        prefix |= bit
    budget = log2(real_h) + p.bit_count() - trace_entropy(a,p) - trace_entropy(b,p)
    assert th * total <= budget + EPS
    return total


def examine(a, b, p, t, target, out, w, detailed=True):
    la, lb, lh = (slices(f,p,t) for f in (a,b,target))
    cap = len({x & (p|t) for x in target})
    volume = 1 << p.bit_count()
    mats = defaultdict(int)
    pairs = Counter()
    for i, l in la.items():
        for j, r in lb.items():
            z = i | j
            mats[z] = max(mats[z], len(l)*len(r))
            if detailed:
                assert {x|y for x in l for y in r} <= lh[z]
                pairs[z] += sum(x&t == i for x in a)*sum(x&t == j for x in b)
    assert all(v <= volume*len(lh[z]) for z,v in mats.items())
    assert sum(mats.values()) <= volume*cap
    out['cuts'] += w
    if detailed:
        ca = p.bit_count() - trace_entropy(a,p|t) + trace_entropy(a,t)
        cb = p.bit_count() - trace_entropy(b,p|t) + trace_entropy(b,t)
        ce = sum(v*log2(cap/len(lh[z])) for z,v in pairs.items()) / sum(pairs.values())
        assert entropy(pairs.values()) <= ce + EPS
        assert ce <= log2(cap/volume) + ca + cb + EPS
        out['independent entropy checks'] += w
    for side, other in ((a,b),(b,a)):
        oop = {x & p for x in other if x & t == 0}
        if oop:
            down = set().union(*(set(submasks(v)) for v in oop))
            distinct = len({x & (p|t) for x in side})
            assert distinct*len(oop) <= cap*len(down)
            out['avoidance checks'] += w
            out['downward denominator smaller'] += w*(len(down)<volume)
        if detailed:
            for th in (1/4, 1/2, 1.):
                value = charges(side, other,p,t,cap,th)
                out['sequential selector checks'] += w
                if value>EPS:
                    out['positive selector loss'] += w


def independent():
    for n in (1,2,3):
        fam = list(closed_families(n))
        out = Counter()
        for a,b in product(fam,repeat=2):
            target = {x|y for x in a for y in b}
            for p in submasks((1<<n)-1):
                for t in submasks(((1<<n)-1)^p):
                    examine(a,b,p,t,target,out,1)
        print('ordered arm pairs',n,len(fam)**2,dict(out),flush=True)


def actual():
    for n in (2,3,4,5,6):
        total = (1<<n)-1
        out = Counter()
        if n==6:
            families=((tuple(rows(mask)),w) for mask,w,_ in six()
                      if all(2*sum(bool(x&i) for x in rows(mask))==mask.bit_count()
                             for i in bits(total)))
        elif n==5:
            families=((tuple(rows(mask)),w) for mask,w,_ in census(n) if mask>>total)
        else:
            families=((f,1) for f in closed_families(n) if total in f)
        for f,w in families:
            out['families'] += w
            fair=[i for i in bits(total) if 2*sum(bool(x&i) for x in f)==len(f)]
            for x,y in combinations(fair,2):
                d,a,b,h=cells(f,x,y)
                if not a:
                    continue
                out['tag pairs']+=w
                out['h<a']+=w*(len(h)<len(a))
                out['all fair pairs']+=w*(len(fair)==n)
                data=total^(x|y)
                for p in submasks(union_all(d)):
                    if len({z&p for z in d}) != 1<<p.bit_count():
                        continue
                    for t in submasks(data^p):
                        examine(a,b,p,t,h,out,w,detailed=False)
                    if len(d)!=1<<p.bit_count() or p.bit_count()<2:
                        continue
                    atoms={z&p:z for z in d}
                    for j in submasks(p):
                        if j.bit_count()<2:
                            continue
                        masks=[atoms[i] for i in bits(j)]
                        common=data
                        for mask in masks:
                            common &= mask
                        for side,other in ((a,b),(b,a)):
                            for opp in other:
                                buckets=defaultdict(set)
                                for u in side:
                                    key=tuple(u|mask for mask in masks)+(u|opp,)
                                    buckets[key].add(u & ~(common & opp))
                                assert all(len(vals)==1 for vals in buckets.values())
                                assert len(buckets)==len({u & ~(common&opp) for u in side})
                                out['simultaneous masks']+=w
                                before=len({u & ~common for u in side})
                                out['opponent increases observations']+=w*(len(buckets)>before)
                                out['remaining collision']+=w*(len(buckets)<len(side))
        print('tagged',n,dict(out),flush=True)


if __name__=='__main__':
    actual()
    independent()
