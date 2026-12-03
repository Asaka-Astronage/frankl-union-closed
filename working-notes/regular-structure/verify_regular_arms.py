"""Regular two-arm examples. Large parameter checks use only integer counts."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import comb,isqrt
from random import Random


def mask(items):
    return sum(1<<i for i in items)


def counts(k,w):
    s,t=k//2-w-1,k//2+w
    assert k%2==0 and 0<=s<=t<=k
    def above(d,lo):
        return sum(comb(d,i) for i in range(max(0,lo),d+1))
    a,b=above(k,s),above(k,t)
    x,y=above(k-1,s-1),above(k-1,t-1)
    target=x*b+y*a-a*b+1
    assert b*(b-y)<=target<(1<<(2*k-1))
    # Include room for all distinct ends of correction edges, also at the
    # small parameters for which sqrt(ab) does not provide it automatically.
    m=max(isqrt(a*b),k*(2*k+1),2*k)
    m+=(-k-m)%3
    return s,t,a,b,target,m


def regular_downset(k,t,target):
    d=2*k
    allbits=(1<<d)-1
    even=mask(range(0,d,2))
    odd=allbits^even
    down={v for v in range(1<<d) if (v&even).bit_count()<=k-t and (v&odd).bit_count()<=k-t}
    deg=sum(v&1 for v in down)
    for size in range(1,d+1):
        for selected in combinations(range(d),size):
            v=mask(selected)
            if v in down:
                continue
            orbit={v}
            x=(v<<1 & allbits)|(v>>(d-1))
            while x!=v:
                orbit.add(x)
                x=(x<<1 & allbits)|(x>>(d-1))
            step=len(orbit)*size//d
            if deg+step>target:
                assert 0<=target-deg<d
                return down,deg
            down.update(orbit)
            deg+=step
    raise AssertionError('target smaller than degree of full cube')


def explicit(k,w,all_pairs):
    s,t,a,b,target,m=counts(k,w)
    d,n=2*k,2*k+2*m
    down,deg=regular_downset(k,t,target)
    assert len({sum(z>>i&1 for z in down) for i in range(d)})==1
    assert all(v^(1<<i) in down for v in down for i in range(d) if v>>i&1)
    full=(1<<n)-1
    left_bulk=((1<<m)-1)<<d
    right_bulk=left_bulk<<m
    def patterns(start,cut):
        return [mask(c) for j in range(cut,k+1) for c in combinations(range(start,d,2),j)]
    ul,ur=patterns(0,s),patterns(1,s)
    vl,vr=patterns(0,t),patterns(1,t)
    left={left_bulk|x|y for x in ul for y in vr}
    right={right_bulk|x|y for x in vl for y in ur}
    missing=set(down)|{1<<j for j in range(d,n)}
    pos=d
    for i in range(d):
        for _ in range(target-deg+1):
            missing.add((1<<i)|(1<<pos))
            pos+=1
    assert pos<=n and (n-pos)%2==0
    for j in range(pos,n,2):
        missing.add(3<<j)
    high={full^v for v in missing}
    family=left|right|high
    assert len(family)==2*a*b+len(missing)
    assert min(v.bit_count() for v in family)==n//2-1
    rates={sum(x>>i&1 for x in family) for i in range(n)}
    assert len(rates)==1
    rate=F(rates.pop(),len(family))
    assert rate==1-F(a*b+2,len(family)) and rate>F(1,2)
    assert {full^(1<<i) for i in range(n)}<=family
    arm_fraction=F(2*a*b,len(family))
    # Use a left and a right marker in every transversal triple.
    triples=n//3
    lhs=list(range(d,d+triples)); rhs=list(range(d+m,d+m+triples))
    remaining=sorted(set(range(n))-set(lhs)-set(rhs))
    blockmasks=[mask(triple) for triple in zip(lhs,rhs,remaining,strict=True)]
    assert len(blockmasks)==triples and sum(blockmasks)==full
    assert all(all(x&block for block in blockmasks) for x in family)
    states=sorted(family)
    if all_pairs:
        pairs=combinations_with_replacement(states,2)
    else:
        rng=Random(100*k+w)
        pairs=(rng.choices(states,k=2) for _ in range(150000))
    assert all((x|y) in family for x,y in pairs)
    assert {x|y for x in left for y in right}=={left_bulk|right_bulk|x|y for x in vl for y in vr}
    print('explicit k,w,n,M,arm mass,point rate',k,w,n,len(family),arm_fraction,rate,flush=True)


def coarse(k,w):
    s,t,a,b,e,m=counts(k,w)
    d,n=2*k,2*(k+m)
    r=2*d//5
    low=sum(comb(d,j) for j in range(r))
    # Sum of degrees of the completed core downset is at most d e.
    # Correction edges are m+k*(gap+1), and bulk singletons number 2m.
    nh=low+d*e//r+3*m+k*(2*k+1)
    ub_rows=2*a*b+nh
    assert 9*ub_rows<20*a*b
    rate_ub=1-F(a*b+2,ub_rows)
    precision=10**6
    lower_mass=(2*a*b*precision)//ub_rows
    upper_rate=-( (-rate_ub.numerator*precision)//rate_ub.denominator)
    assert ub_rows<n**2
    print('symbolic k,w; n bit length; lower arm mass / 10^6; upper point rate / 10^6; M<n^2',k,w,n.bit_length(),lower_mass,upper_rate,flush=True)


if __name__=='__main__':
    explicit(4,1,True)
    explicit(6,2,True)
    explicit(8,3,False)
    coarse(256,16)
    coarse(1024,32)
