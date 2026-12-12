"""Two ways of counting corrected splits of a product, in both bottom conventions."""
from functools import cache,reduce
from itertools import product,combinations
from math import prod,comb
from operator import and_
from verify import bits,pc,close,price
from findsplit import check,B
D=8
K=4
G=[10,144,80,192,68,3,33,160,20,140,25,104,98,69,44,134]
F=close(G)
N=len(F)**K
n=D*K

@cache
def slices(m):
    gs={}
    for y in F:gs.setdefault(m&y,set()).add(y&~m)
    return gs

@cache
def calculation(masks,omit):
    parts=[slices(m) for m in masks]
    total=0
    for T in product(*parts):
        blocks=[p[t] for p,t in zip(parts,T)]
        v=prod(map(len,blocks))
        for p,t,h in zip(parts,T,blocks):
            total+=pc(t)*v
            for x in bits(t):total+=len(h&p.get(t^x,set()))*(v//len(h))
        if omit and not any(T):
            # Every block has a nonempty survivor, so the common intersection
            # is still empty. There are no singleton members before splitting.
            assert all(len(g)>1 for g in blocks)
            total+=B(v)
            continue
        stripped=[]
        for h in blocks:
            z=reduce(and_,h)
            total+=pc(z)*v
            stripped.append([y^z for y in h])
        if all(0 in g for g in stripped):total+=B(v)
        else:
            single=sum(sum(pc(x)==1 for x in g) for j,g in enumerate(stripped)
                    if all(i==j or 0 in h for i,h in enumerate(stripped)))
            total+=B(v+1)-single
    return total-B(N-omit)

def main():
    assert N*8>=1<<n>N*4 and all(pc(y)!=1 for y in F)
    assert any(pc(y)==3 and y not in close([v for v in G if v!=y]) for y in G)
    e=price(F,D)[1]*K*len(F)**(K-1)
    print('Split barrier',D,K,len(F),N,e,'gap',N+(1<<(n-2))-e)
    for r in (1,2,3):
        margins=[]
        for T in combinations(range(n),r):
            m=[0]*K
            for t in T:m[t//D]|=1<<(t%D)
            z=tuple(sorted(m))
            margins.append((calculation(z,0),calculation(z,1)))
        assert len(margins)==comb(n,r)
        assert all(a<0 and b<0 and b-a==B(N)-B(N-1) for a,b in margins)
        val=max(margins)
        assert val[0]==check(D,F,K,r)
        print(r,len(margins),val)
    # Larger witnesses for the fixed-arity construction.
    for r in range(1,9):
        d=r+10
        q=(1<<d)-d-2
        a=b=1;k=0
        while 16*a>3*b:a*=q;b<<=d;k+=1
        assert k>=r+2 and a*8>b
        # Lower and upper ratios relative to the average fibre for all masks up to r.
        assert a*(2**(d-r)-(d+2))**r*8>b*(2**(d-r))**r
        assert a*(2**d)**r*4<b*q**r
        assert q**(k-1)>2**r*(d*k+2)
if __name__=='__main__':main()
