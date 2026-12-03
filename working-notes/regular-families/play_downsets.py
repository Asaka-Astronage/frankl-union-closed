"""Compare masked supports, overlap degrees and two encodings on four points."""
from collections import Counter
from functools import lru_cache
from itertools import product

@lru_cache(None)
def ideals(d):
    if not d:
        return (0,1)
    low=ideals(d-1)
    return tuple(a|(b<<(1<<(d-1))) for a in low for b in low if b & ~a==0)

def rows(mask):
    return tuple(i for i in range(mask.bit_length()) if mask>>i&1)

def main():
    for d in (3,4):
        cases=[(u, rows(u)) for u in ideals(d) if u]
        degree={u:[sum(x>>i&1 for x in xs) for i in range(d)] for u,xs in cases}
        bad=0
        powers=Counter()
        first=None
        for (u,xs),(v,ys) in product(cases, repeat=2):
            nout=(u&v).bit_count()
            ab=len(xs)*len(ys)
            target=4*sum(x*y for x,y in zip(degree[u],degree[v]))
            if nout**ab < 1<<target:
                bad+=1
                if first is None:
                    first=[xs,ys,nout,target,ab]
            if nout**ab == 1<<target:
                powers[nout]+=1
        print(d,'ordered pairs',len(cases)**2,'failures',bad,'first',first,'equality output sizes',sorted(powers.items()))
    # Test complementary threshold arms of different sizes and asymmetry in
    # the private bits. The two core projections have three overlapping axes.
    d=3
    for t in range(d+1):
        x=[s for s in range(1<<d) if s.bit_count()<=t]
        means=[sum(bool(s>>i&1) for s in x) for i in range(d)]
        print('downward slice',t,'count',len(x),'per-point incidence',means,'total double mean',2*sum(means),'/',len(x))

if __name__=='__main__':
    main()
