"""Exact rational verification of both ranks. Run with ordinary Python 3."""
import json
from fractions import Fraction as F
from functools import cache
from itertools import product
from pathlib import Path

ROOT=Path(__file__).resolve().parent

def require(v,msg):
    if not v: raise ArithmeticError(msg)

# Bounds on log x from the positive atanh series, after reduction to [1,2].
@cache
def mantissa(x):
    z=(x-1)/(x+1)
    require(0<=z<=F(1,3),'log domain')
    N=14
    lo=2*sum(z**(2*j+1)/(2*j+1) for j in range(N))
    return lo,lo+2*z**(2*N+1)/((2*N+1)*(1-z*z))

@cache
def logs(x):
    x=F(x)
    if x<1:
        require(x>0,'log positivity')
        a,b=logs(1/x)
        return -b,-a
    k=x.numerator.bit_length()-x.denominator.bit_length()
    if x<2**k:k-=1
    a,b=mantissa(x/2**k);c,d=mantissa(F(2))
    return a+k*c,b+k*d

def H(p):
    """Lower and upper bounds for binary entropy, in nats."""
    a,b=logs(1/p);c,d=logs(1/(1-p))
    return p*a+(1-p)*c,p*b+(1-p)*d

def sawin(beta,ell):
    require(0<beta<1 and beta**2-3*beta+1>0,'Sawin range')
    require(ell>0 and ell*H(beta)[1] <= H(2*beta-beta*beta)[0],'growth')

def bounds_three():
    cert=json.loads((ROOT/'entropy_certificate.json').read_text())
    start=60
    margins=[]
    for entry in cert:
        lo,hi=entry['lo'],entry['hi']
        require(lo==start and (hi is None or hi>=lo),'cover')
        r=F(entry['r'],100);ell=F(entry['ell'],100000)
        require(0<r<1,'mixing mass')
        sawin((1-r)*F(4*(lo+4),11*lo),ell)
        L=ell/(1+r);u=2*r/(1+r)
        w=[F(x,100000) for x in entry['w']]
        g=[[F(x,100000) for x in v] for v in entry['g']]
        require(len(w)==len(g)==4 and all(len(v)==3 for v in g),'shape')
        s=[L*logs(i+1)[1]+v/(i+1)-u*logs(v)[0] for i,v in enumerate(w)]
        C=max((s[i]+s[j])/2-1-(1-u)*logs(w[k])[0]+sum(a*b for a,b in zip(g[i],g[j]))
              for i,j,k in product(range(4),repeat=3) if (i+1)*(j+1)<=4*(k+1))
        upper=C+(H(r*r)[1]-ell*H(r)[0])/(1-r*r)
        if L>=1:lower=(L-1)*logs(lo)[0]
        else:
            require(hi is not None,'unbounded decreasing segment')
            lower=(L-1)*logs(hi)[1]
        margin=lower-upper
        require(margin>0,('third cap',lo))
        margins.append(margin)
        print('  m',lo,'..',hi if hi is not None else 'infinity',
              'gap >',int(margin*10**6),'/ 1000000')
        start=None if hi is None else hi+1
    require(start is None,'infinite tail')
    print('rank 3: nonempty-tail rows <= 59, M <= 63, d <= 22')

def bounds_five():
    C=16;w=[F(i+9,5) for i in range(1,C+1)];ell=F(31,25)
    sawin(F(5,22),ell)
    s=[ell*logs(i+1)[1]+v/(i+1) for i,v in enumerate(w)]
    upper=max((s[i]+s[j])/2-1-logs(w[k])[0] for i,j,k in product(range(C),repeat=3)
              if (i+1)*(j+1)<=C*(k+1))
    require(upper<F(119,100)<(ell-1)*logs(150)[0],'fifth cap')
    print('rank 5: M <= 149, d <= 33')

def constant_weight_cap(C,alpha,ell,w,limit):
    sawin(alpha,ell)
    upper=max(ell*logs(i)[1]+w/i-1-logs(w)[0] for i in range(1,C+1))
    require(upper<(ell-1)*logs(limit)[0],('constant weight',C,alpha))
    return (alpha*(limit-1)).__floor__()

def integer_table(h,bmin,cap,a,strong=False):
    C=2**h
    borderline=set();count=0
    for d in range(1,cap+1):
        for t in range(1,d.bit_length()+1):
            for q in range(max(0,bmin-t),d-2**(t-1)+1):
                B=d-2**(t-1)-q
                for s in (range(B+1) if strong and t>=3 else [0]):
                    extras=t*B
                    if strong and t>=3:
                        other=(C*2**q)*(t-1+B-s)//(1+s)
                        X=min(t*s,s+other-(t-1))
                        extras=(t*B+X)//2
                    M=C+2**t-1+q+extras
                    count+=1
                    if a*M>=d:borderline.add((d,t,q,s,M))
    print('  h,bmin,dmax=',h,bmin,cap,' tuples=',count,' survivors=',sorted(borderline))
    return borderline

def witnesses():
    for rec in json.loads((ROOT/'witnesses.json').read_text()):
        n=rec['n'];rows=set(rec['rows'])
        require(all(0<=x<2**n for x in rows) and len(rows)==rec['M']==len(rec['rows']),'rows')
        require(all((x|y) in rows for x,y in product(rows,repeat=2)),'closure')
        cols=[frozenset(x for x in rows if (x>>i)&1) for i in range(n)]
        require(all(cols) and len(set(cols))==n,'support and separation')
        deg=sorted(map(len,cols),reverse=True)
        require(deg==rec['degrees'] and rec['d']==deg[rec['k']-1] and F(rec['f'])==F(rec['d'],len(rows)),'rank')
    print('all 10 search witnesses verified')

if __name__=='__main__':
    bounds_three()
    require(integer_table(2,3,22,F(4,11),True)=={(4,3,0,0,11),(5,3,0,1,14)},'third finite table')
    bounds_five()
    require(integer_table(4,5,33,F(5,22))=={(5,2,3,0,22)},'fifth finite table')
    for h,b,a,l,w,limit in [(4,2,F(2,19),F(148481,100000),F(43912,10000),52),
                            (4,3,F(3,20),F(139712,100000),F(41319,10000),75),
                            (4,4,F(4,21),F(132279,100000),F(39121,10000),122),
                            (2,2,F(2,7),F(115823,100000),F(21409,10000),12)]:
        cap=constant_weight_cap(2**h,a,l,w,limit)
        require(integer_table(h,b,cap,a)=={(b,2,b-2,0,2**h+b+1)},'smaller threshold')
    witnesses()
