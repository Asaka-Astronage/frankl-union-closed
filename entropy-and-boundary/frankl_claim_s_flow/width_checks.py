"""Marker count, fixed-width controls, and an exact two-type ceiling for the norm proof."""
from fractions import Fraction as Q
from math import comb,isqrt
from itertools import combinations
from certify_exponent import archive
from verify_exponent import entropy,Interval,interval
from verify_obstructions import cyclic

def reciprocal(x):
    assert x.lo>0
    return Interval(1/x.hi,1/x.lo)
def sqrt_lo(x,scale=10**10):
    return Q(isqrt((x*scale*scale).__floor__()),scale)
def floor8(x): return Q((x*10**8).__floor__(),10**8)
def ceiling_type(a,t):
    # A has constant conditional absence a. B equals t with probability b or zero.
    b=(1-a)/t
    ea=entropy(a); eb=b*entropy(t); tot=ea+eb
    # Fixed admissible rational norms, below their envelopes and fibre cap.
    sa=sqrt_lo(min((2*a*ea-entropy(a*a)).lo,ea.lo/Q('4.236068')))
    sb=sqrt_lo(b*b*(2*t*entropy(t)-entropy(t*t)).lo)
    assert Q('4.236068')*sb**2 <= eb.lo
    same=(sa*sa+sb*sb)*reciprocal(tot)
    bias=(2*a-1)*(ea-eb)*reciprocal(tot)
    base=2*bias-same+(2*sa*sb)*reciprocal(tot)
    slope=same-bias
    return floor8(base.lo),floor8(slope.lo)
def models():
    for n in [8,12,20]:
        k=n//2-1
        levels=range(k,n+1)
        uniform_p=Q(sum(i*comb(n,i) for i in levels),n*sum(comb(n,i) for i in levels))
        # Strictly positive law on the same union-closed support: mix in 1/100 uniform
        # on all ranks, then solve for the remaining bottom/top masses to keep p=1/2.
        mix=Q(1,100)
        high=(n*(Q(1,2)-mix*uniform_p)-(1-mix)*k)/(n-k)
        low=1-mix-high
        assert min(low,high)>0
        hpair=lambda i:Q((n-i)*(n-i-1),n*(n-1))
        M=sum(comb(n,i) for i in levels)
        q=low*hpair(k)+mix*sum(comb(n,i)*hpair(i) for i in levels)/M
        assert low*k/n+high+mix*uniform_p==Q(1,2) and q>Q(1,4)
        print('width-one upper tail n,M,uniform p,weighted p,weighted q',n,M,uniform_p,'1/2',q)
    for k in [2,4,8,16]:
        # Two disjoint k-blocks. Rows omit exactly one point from either block or none,
        # and each pure arm lives entirely inside its own block.
        top=(1<<(2*k))-1; left=(1<<k)-1;right=top^left
        arms=[[side^(1<<(i+shift)) for i in range(k)]+[side] for side,shift in [(left,0),(right,k)]]
        mixed={a|b for a in arms[0] for b in arms[1]}
        rows=set(arms[0]+arms[1])|mixed
        assert min(x.bit_count() for x in rows)==k-1
        assert all(a|b in rows for a in rows for b in rows)
        i=0;j=k
        p=Q(sum(a&1!=0 for a in rows),len(rows))
        # Compare output ranges when the third input comes from an existing arm.
        triple={a|b for a in mixed for b in arms[0]}
        assert triple==mixed
        print('two arms k,M,uniform p,mixed and AAB images',k,len(rows),p,len(mixed),len(triple))
if __name__=='__main__':
    c=Q('.38880')
    print('bridge',c/(1-2*c))
    for a,t in [(Q('.618'),Q('.69')),(Q('.99'),Q('.995'))]:
        print('obstruction base and slope',a,t,*ceiling_type(a,t))
    b1,m1=ceiling_type(Q('.618'),Q('.69'))
    b2,m2=ceiling_type(Q('.99'),Q('.995'))
    cross=(b2-b1)/(m1-m2); L=b1+m1*cross
    assert 1<cross<2 and m1>0>m2 and 1/L < Q('2.785')
    print('reciprocal-loss ceiling',1/L,float(1/L),'intersection v',float(cross))
    models()
    cyclic(6)
