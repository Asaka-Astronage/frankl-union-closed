"""Independent enumeration of generator unions, cube edges and shifted root coefficients."""
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import random,json
rng=random.Random(401730)
def close(gens):
    family={0}
    for g in gens:family |= {a|g for a in family}
    return family
def B(n):
    return (n.bit_length()+1)*n-(1<<n.bit_length()) if n else 0
def cost(f,n):
    return sum(x.bit_count()+sum((x^(1<<i)) in f for i in range(n) if x>>i&1) for x in f)
def checked(n,edges,marks,stats):
    gens=[1<<i for i in range(n) if marks>>i&1]+list(edges)
    family=close(gens)
    N=len(family);U=1<<n
    neighbors=[0]*n
    for g in edges:
        a=g&-g;b=g^a
        neighbors[a.bit_length()-1]|=b
        neighbors[b.bit_length()-1]|=a
    h=[0]*(n+1)
    mult=[0]*U if n<=8 else []
    parity_delta=[0]*n
    missing=next((p for p in combinations(range(n),2) if not neighbors[p[0]]>>p[1]&1),None)
    for x in range(U):
        r=x&~marks
        for i in range(n):
            if x&neighbors[i]:r &= ~(1<<i)
        assert (r==0)==(x in family)
        k=r.bit_count();h[k]+=1
        if missing and all(x>>i&1 for i in missing):
            after=r & ~sum(1<<i for i in missing)
            parity_delta[0]+=(-1)**after.bit_count()-(-1)**k
        if mult:
            s=r
            while True:
                mult[s]+=(-1)**(k-s.bit_count())
                if s==0:break
                s=(s-1)&r
    coeff=[sum(comb(k,j)*(-1)**(k-j)*h[k] for k in range(j,n+1)) for j in range(n+1)]
    assert min(coeff)>=0 and (not mult or min(mult)>=0)
    assert sum(coeff)==N and sum(j*c for j,c in enumerate(coeff))==h[1]
    assert sum((1<<j)*c for j,c in enumerate(coeff))==U
    C=cost(family,n)
    assert C>=B(N) and C+h[1]==n*N
    if N>1:assert cost(family-{0},n)>=B(N-1)
    assert parity_delta[0]>=0
    stats['graphs']+=1;stats['all_multivariate']+=bool(mult)
    stats['edge_insertions']+=missing is not None
    stats['empty_removed']+=N>1
def main():
    counts=Counter();seen=set()
    for n in range(1,12):
        pairs=[(1<<i)|(1<<j) for i,j in combinations(range(n),2)]
        for rep in range(455):
            marks=rng.getrandbits(n)
            mode=rep%12
            if mode==0: edges=[]
            elif mode==1:edges=pairs
            elif mode==2:edges=[p for p in pairs if p&1]
            elif mode==3:edges=[3<<i for i in range(n-1)]
            elif mode==4:edges=[3<<i for i in range(0,n-1,2)]
            elif mode==5:edges=[p for p in pairs if any(p & ~(7<<i)==0 for i in range(0,n-2,2))]
            else:
                rate=rng.random()
                edges=[p for p in pairs if rng.random()<rate]
            if rep%15==0:marks=0
            if rep%15==1:marks=(1<<n)-1
            checked(n,edges,marks,counts)
            seen.add((n,tuple(edges),marks))
    counts['distinct_labelled_inputs']=len(seen)
    print(json.dumps(counts,indent=1))
if __name__=='__main__':main()
