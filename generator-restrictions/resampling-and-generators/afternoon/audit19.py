"""Independent integer-scaled endpoint check of Note 55 (not the pointwise proof)."""
from fractions import Fraction as R
from pathlib import Path
from hashlib import sha256
import sys

def run(path):
    raw=Path(path).read_bytes()
    assert sha256(raw).hexdigest()=='33eba76aad419539d40186a8a0fb6f0be4e397a2107e9542b7253bfbb47f94b9'
    rows=iter(raw.splitlines())
    def read(k):
        row=list(map(int,next(rows).split()))
        assert len(row)==k
        return row
    G=10**9
    P=10**12
    q=598293480
    delta=598294500-q
    target=1810250001
    assert R(q,G)+R(10042663,25000000)==1
    # ln 2 < 0.6932 by an atanh remainder, h'' <= -4.
    t=R(1,3)
    assert 2*sum(t**j/j for j in range(1,12,2))+2*t**13/(13*(1-t*t)) < R(6932,10000)
    assert R(6932,10000)-2*(R(q,G)-R(1,2))**2<R(674,1000)
    knots=read(156)
    assert knots.pop(0)==155
    sigma=read(155)
    for ix,iy in zip(knots,sigma):
        x=R(ix,G)
        bound=sum((x*(1-x)**k+(1-x)*x**k)/k for k in range(1,37))
        assert 0<=R(iy,P)<=R(9,10)*bound+x/10
        assert R(iy,P)<=bound+R(7,100)
    print('155 knots, 36 terms of -log(1-z), both bounds valid')
    def numerator(c,e,z,B):
        # Scale all means by G. Coefficients are integers divided by P.
        # B is an upper bound on E W in units 1/(G P).
        V=(G,q,e,z)
        k=0
        a=0
        for j in range(4):
            for i in range(j+1):
                a+=c[k]*V[i]*V[j]*(1 if i==j else 2)
                k+=1
        return a-2*delta*B-target*P*e
    low=[];high=[]
    edges=[0,400,1000,2000,3400,4900,7400,9900,14900,19900,39900,59900,
           79900,99900,120000,140000,160000,180000,210000,240000,270000,
           300000,330000,360000,390000]
    assert read(1)==[24]
    for i in range(24):
        n,l,r,_=read(4)
        xs=read(n);c=read(10);w=read(n)
        read(n);read(n)
        assert c[5]<=0 and c[9]<=0
        a,b=edges[i]*1000,edges[i+1]*1000
        minimum=10**5 if i<13 else 10**7
        assert minimum==10**5 or a-7*10**7>=minimum
        for z in (a,b):
            for e in (minimum,366000000):
                low.append(R(numerator(c,e,z,max(w)*G),P*G*e))
    assert 9*366000000+q<=10*390000000
    last=366
    assert read(1)==[4]
    for _ in range(4):
        n,rho,m=read(3)
        grid=read(n)
        for k in range(m):
            a,b=read(2)
            assert last==a<b
            last=b
            c=read(6)+[0]*4
            assert c[5]<=0
            curve=read(n*3)
            assert min(curve[n:])>=0
            W=curve[:n]
            read(n);read(n)
            if a==585:A,B=-5840300000000,-145900000000
            elif a==590:A,B=-5825300000000,-173500000000
            else:A,B=max(W),0
            assert all(G*v<=G*A+B*x for x,v in zip(grid,W))
            for e in [a*10**6,b*10**6]:
                high.append(R(numerator(c,e,0,A*G+B*q),P*G*e))
        for j in range(n*(n-1)):read(7)
    assert next(rows,None)==None and last==674
    assert len(low)==96 and len(high)==68
    assert min(low)==R(419096896782199517,31250000000000000000000)
    assert min(high)==R(5725449970011301,1625000000000000000000000)
    print('all 96+68 endpoints passed; exact minima',min(low),min(high))
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    default=Path(__file__).resolve().parents[3]/'entropy-and-boundary/resampling-401706/cert.txt'
    run(sys.argv[1] if len(sys.argv)>1 else default)
