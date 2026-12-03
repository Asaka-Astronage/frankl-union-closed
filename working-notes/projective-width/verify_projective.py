"""Enumerate witnesses and every top-block mask with exact multiplicities."""
from fractions import Fraction
from itertools import combinations_with_replacement, product
from functools import reduce
from operator import and_


def projective(q,r):
    def normalized(v):
        for x in v:
            if x:return x == 1
        return False
    points=[v for v in product(range(q),repeat=r+1) if normalized(v)]
    hyperplanes=[sum(1<<j for j,p in enumerate(points) if sum(a*b for a,b in zip(v,p))%q==0)
                 for v in points]
    w=(q**r-1)//(q-1)
    assert all(h.bit_count()==w for h in hyperplanes)
    assert all(reduce(and_,seq)>0 for seq in combinations_with_replacement(hyperplanes,r))
    return hyperplanes


def verify(q,r,N,d):
    planes=projective(q,r)
    v=len(planes)
    sizes=[0]*(v+1)
    forced=[0]*v
    containing=[0]*v
    total=0
    for m in range(1<<v):
        witnesses=[z for z in planes if z&m==z]
        if not witnesses:continue
        essential=reduce(and_,witnesses)
        choices=(N-1)**(v-m.bit_count())
        total+=choices
        for j in range(v):
            forced[j]+=choices*(essential>>j&1)
            containing[j]+=choices if m>>j&1 else choices*(d-1)//(N-1)
    assert len(set(forced))==len(set(containing))==1
    theta=Fraction(forced[0],total)
    p=Fraction(containing[0],total)
    assert p==Fraction(d,N)+(1-Fraction(d,N))*theta
    assert theta<=Fraction(planes[0].bit_count(),v)<Fraction(1,q)
    print('q,r,N,d,blocks,rows,theta,p after',q,r,N,d,v,total,theta,p)


if __name__=='__main__':
    for q,r in ((2,2),(3,2),(2,3)):
        for N,d in ((2,1),(4,2),(5,3)):
            verify(q,r,N,d)
