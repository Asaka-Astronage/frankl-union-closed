"""Check the pairwise construction using seeded input families and explicit set unions."""
import itertools, random
from fractions import Fraction
def closure(gens):
    F=set(gens)
    while True:
        new={a|b for a in F for b in F}-F
        if not new: return F
        F|=new
random.seed(1); bad=0; tested=0
for trial in range(300):
    n=random.randint(2,4)
    gens=[frozenset(x for x in range(n) if random.random()<0.5) for _ in range(random.randint(1,4))]
    V=closure([g for g in gens if g])
    if not V: continue
    U=frozenset().union(*V); b=len(V)
    for t in range(1,4):
        K=[w for w in itertools.product(sorted(V,key=sorted),repeat=t) if any(s==U for s in w)]
        rows=[frozenset((i,x) for i,s in enumerate(w) for x in s) for w in K]
        R=set(rows)
        assert len(R)==len(rows)==b**t-(b-1)**t
        assert all((a|c) in R for a in R for c in R)  # 和閉
        assert all(a&c for a in R for c in R)          # 交差
        for x in U:
            d=sum(1 for s in V if x in s)
            deg=sum(1 for r in R if (0,x) in r)
            assert deg==d*b**(t-1)-(d-1)*(b-1)**(t-1)
            pV=Fraction(d,b); pK=Fraction(deg,len(R))
            assert pK>=pV  # 頻度は上から近づく
        tested+=1
print("OK", tested)
