"""Note 68, rigorous checks in natural logarithms. Requires height3.py."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from height3 import F, log_bounds, series, lo2, hi2

def grid(b,n):
    q=F(n,b+n)
    lo,hi=log_bounds(b)
    # Scan by bisection for a usable rho, then check that particular rho.
    def valid(j):
        rho=F(j,10000)
        u=1+q*(1+rho)*lo
        left=series(u)[0] if u<2 else log_bounds(u)[0]
        return rho*hi<=left
    a,c=0,10000
    while a+1<c:
        mid=(a+c)//2
        if valid(mid):a=mid
        else:c=mid
    assert valid(a)
    return F(a,10000)

def verify():
    # A single pivot with a cube of 64 rows and 7 absent rows.
    assert 64**32 < 7**71
    assert 64**(32*27) > 7**(71*26)
    assert 64**2 < (1+F(7*27,71*25)*6*lo2)**25
    print('Fixed pivot (n=7,b=64,rho=2/25): strict separation verified')
    # 1/phi lies between 0.61803 and 0.61804.
    r=F(61803,100000)
    s=F(61804,100000)
    assert r*r+r<1<s*s+s
    alpha=1-s
    for n,start in [(2,7),(3,18),(4,36),(5,62),(6,97),(8,196),(10,341)]:
        h=log_bounds(n)[1]
        b=start
        count=0
        smallest=None
        while True:
            p=F(b,b+n)
            lo,hi=log_bounds(b)
            if p*alpha*lo>=h:break  # monotone tail of Note 54
            delta=lo2-F(1,2)-(hi2-F(1,2)+(1+hi)/12)/(b*b)
            assert delta>0
            S=alpha*lo+r*delta
            rho=grid(b,n)
            lam=rho/(1+rho)
            assert lam*S<hi
            gain=p*S/(1-lam*S/hi)-h
            assert gain>0,(n,b,rho,gain)
            if smallest is None or smallest[0]>gain:smallest=gain,b,rho
            if p*S<h:count+=1
            b+=1
        gap,index,rho=smallest
        print('n',n,'checked',start,'through',b-1,'tail from',b,
              'needed tilt in',count,'cases, smallest certified margin x 1e6',
              int(gap*10**6),'at b',index,'rho',rho)
    print('PASS. Only integer and rational arithmetic.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    verify()
