from itertools import combinations as comb, combinations_with_replacement as rep,product
from math import prod
from functools import reduce,cache
from operator import and_
def B(n):return (n.bit_length()+1)*n-(1<<n.bit_length()) if n else 0
def check(d,P,k,r):
    @cache
    def local(m):
        records=[]
        for s in range(1<<d):
            if s&~m:continue
            rows=[x^s for x in P if x&m==s]
            if not rows:continue
            p=reduce(and_,rows)
            records.append((len(rows),s.bit_count()+p.bit_count(),p in rows,sum((x^p).bit_count()==1 for x in rows)))
        return records
    N=len(P)**k
    @cache
    def edges(m):
        return sum(1 for x in P for j in range(d) if (x&m)>>j&1 and x^(1<<j) in P)
    best=-10**99
    for ms in ([(a,) for a in range(1<<d) if a.bit_count()==r]+
        [(a,b) for a in range(1<<d) for b in range(1,1<<d) if a and a.bit_count()+b.bit_count()==r and a<=b and k>=2]+
        ([tuple(1<<i for i in v) for v in rep(range(d),3)] if k>=3 and r==3 else [])):
        z=sum(map(edges,ms))*(N//len(P))-B(N)
        for rows in product(*(local(m) for m in ms)):
            n=prod(x[0] for x in rows)*len(P)**(k-len(ms))
            z+=n*sum(x[1] for x in rows)
            bad=[x for x in rows if not x[2]]
            z+=B(n+bool(bad))-(bad[0][3] if len(bad)==1 else 0)
        best=max(z,best)
    return best
