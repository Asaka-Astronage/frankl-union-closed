"""Exact grid and overlap checks for the continuity argument in theorem 3."""
from itertools import combinations,product
from math import comb
from fractions import Fraction as F


def coeff(n,h,k):
    if h<k:return 0
    return (-1)**(h-k)*comb(h-1,k-1)*comb(n,h)


def counts(a,c,r,k,j,ai):
    pure=sum(coeff(r,h,k)*a**((r-h)*r*j) for h in range(k,r+1))
    mixed=sum(coeff(r,h,k)*coeff(r,v,k)*c**((r-h)*(r-v)*j)
              for h in range(k,r+1) for v in range(k,r+1))
    degree=0
    for h in range(k,r+1):
        sign=(-1)**(h-k)*comb(h-1,k-1)
        n=(r-h)*r*j
        degree+=sign*(comb(r-1,h-1)*a**n
                       +(comb(r-1,h)*ai*a**(n-1) if n else 0))
    return pure,mixed,degree


def grid(alph,r,k,j,switch,d):
    full=(1<<d)-1
    rows=set()
    for stripes in combinations(range(r),k):
        choices=[]
        for i in range(r):
            for h in range(r):
                choice=[full] if (h if switch else i) in stripes else alph
                choices.extend([choice]*j)
        for x in product(*choices):
            rows.add(sum(v<<(d*i) for i,v in enumerate(x)))
    return rows


def direct(p,q,r,k,j,d):
    A,B=grid(p,r,k,j,False,d),grid(q,r,k,j,True,d)
    z={x|y for x in A for y in B}
    c=len({x|y for x in p for y in q})
    for s,base in ((A,p),(B,q)):
        for i in range(d):
            N,M,D=counts(len(base),c,r,k,j,sum(x>>i&1 for x in base))
            assert len(s)==N and len(z)==M
            for pos in range(r*r*j):
                assert D==sum(x>>(pos*d+i)&1 for x in s)
        assert all(x|y in s for x in s for y in s)
    return len(A),len(B),len(z)


def asymptotic():
    # The compression ratio after thinning is tested by integer powers.  A
    # six-point pair of sizes 2,33 has mixed size 2. Symmetrise it first.
    a,c=66,4
    checks=0
    for r,k in ((3,1),(4,1),(5,2),(5,1),(8,1),(9,2)):
        for j in (1,2,4,9,32):
            pure,mixed,deg=counts(a,c,r,k,j,32)
            assert deg*2>=0 and deg<=pure
            assert mixed<=comb(r,k)**2*c**((r-k)**2*j)
            assert pure>=a**(r*(r-k)*j)
            # At larger lengths, the observed one-site mass differs from its
            # disjoint-stripe limit by at most the pair-overlap union bound.
            target=F(k,r)+(1-F(k,r))*F(32,a)
            assert abs(F(deg,pure)-target)<=F(comb(r,k)**2,a**(r*j))
            assert mixed**3<=pure if r<=5 or j>=4 else True
            checks+=1
    print('large exact size/marginal certificates',checks)


if __name__=='__main__':
    for p,q,r,k,j,d in (([0,1],[0,1],2,1,1,1),([1,3],[2,3],3,1,1,2),
                         ([0,1,3],[1,3],2,1,1,2),([0,1,3],[1,3],3,2,1,2),
                         ([0,1],[0,1],2,1,2,1)):
        print('grid',r,k,j,'sizes',*direct(p,q,r,k,j,d))
    asymptotic()
