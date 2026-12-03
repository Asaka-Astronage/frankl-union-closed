"""Integer verification of balanced main-point degrees in the three-arm example."""
from itertools import combinations
from fractions import Fraction
from math import comb
from random import Random

def layers(v,s):
    return sum(comb(v,j) for j in range(min(v,s)+1))

def minimum_points(s,z):
    lo,hi=-1,1
    while layers(hi,s)<z:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if layers(m,s)>=z:hi=m
        else:lo=m
    return hi

def patterns(v,s,z,lift):
    choices=(sum(1<<(lift+i) for i in subset)
             for j in range(s+1) for subset in combinations(range(v),j))
    return [next(choices) for _ in range(z)]

def mask(offset,length):return ((1<<length)-1)<<offset

def small(m,l,t,q,c,xi):
    d=2*l+q;extra=2*d-2*t;n=m+3*extra
    p=m//3;h=(p+1)**2;a=h+n-(p+1)+xi;b=h+n-1+xi
    top=(1<<n)-1;v=mask(m,d);u=mask(m+d,extra)
    ia=sum(1<<(3*i) for i in range(p//2))
    ib=ia<<(3*p//2);db=6*ia;da=6*ib
    assert b<1<<q
    rows=set();arms=[]
    for j,(singles,doubles) in enumerate(((ia,da),(ib,db))):
        shift=m+j*l
        punctures=patterns(minimum_points(t,a),t,a,shift)
        center=patterns(l,t+1,c,shift)
        assert set(punctures)<=set(center)
        base=singles|doubles|u|v
        arm={base^hole for hole in center}
        for i in range(m):
            if doubles>>i&1:arm|={(base^(1<<i))^hole for hole in punctures}
        arms.append(arm);rows.update(arm)
    r={da|db|mask(m,2*l)|u|(s<<(m+2*l)) for s in range((1<<q)-b,1<<q)}
    rows.update(r)
    # All mixed supports calculated from actual main masks, with full auxiliary bitset.
    mainmask=(1<<m)-1
    types=[{x&mainmask for x in arm} for arm in (*arms,r)]
    for left,right in combinations(types,2):rows|={x|y|u|v for x in left for y in right}
    rows|={x|y|z|u|v for x in types[0] for y in types[1] for z in types[2]}
    rows|={top}|{top^(1<<i) for i in range(n)}
    expect=2*(c+p*a)+b+h+2+n+1
    assert len(rows)==expect
    assert all(2*sum(x>>i&1 for x in rows)==expect-xi for i in range(m))
    assert sum(x&1==0 and (x>> (3*p//2))&1==0 for x in rows)==b
    if len(rows)<3000:
        assert all((x|y) in rows for x,y in combinations(rows,2))
    else:
        rng=Random(301);source=list(rows)
        assert all(rng.choice(source)|rng.choice(source) in rows for _ in range(50000))
    return n,len(rows),min(x.bit_count() for x in rows),2*sum(x.bit_count() for x in rows)<=n*len(rows)

for m,l,t,q,c in ((6,12,3,8,350),(12,12,3,9,500),(24,13,3,10,900)):
    for xi in [0,1]:
        print('materialized m,L,t,q,c,xi,n,M,min,mean<=half:',m,l,t,q,c,xi,*small(m,l,t,q,c,xi))

for k in (16,20,24,32,48,64,80,128):
    m=6*(2**k//6)
    t=(m.bit_length()-1)//4;q=(m*m-1).bit_length();c=m**3//9
    l=minimum_points(t+1,c);p=m//3;h=(p+1)**2;d=2*l+q;extra=2*d-2*t;n=m+3*extra
    for xi in (0,1):
        b=h+n-1+xi;a=h+n-(p+1)+xi;v=minimum_points(t,a)
        assert b<1<<q and v<=l and layers(v,t-1)<a and layers(l,t)<c
        assert -b+h+n-1==-xi and -2*a+b+h-2*(p+1)+2+n-1==-xi
        assert m//6+t+1>=q
        def shortfall(v,s,z):return Fraction(sum((s-j)*comb(v,j) for j in range(s)),z)
        e_c=shortfall(l,t+1,c);e_a=shortfall(v,t,a)
        assert max(e_c,e_a)<Fraction(1,3)
        rest=b+h+2+n+1;M=2*(c+p*a)+rest
        aux_surplus=2*(c*(e_c-1)+p*a*e_a)+rest*Fraction(n-m,2)
        assert aux_surplus<0 and M<n**3
    print('large exact checks at floor(log m) near',k,'m,L,00,11 at xi=1:',m,l,b,h+n-1)
