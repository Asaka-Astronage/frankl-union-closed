"""Exact finite chain checks. Entropies are sparse rational linear combinations of log primes."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import lcm
from contextlib import redirect_stdout
from io import StringIO
import numpy as np
import families as gen
from families import code
@lru_cache(None)
def factors(x):
    z={};d=2
    while d*d<=x:
        while x%d==0:
            z[d]=z.get(d,0)+1;x//=d
        d=3 if d==2 else d+2
    if x>1:z[x]=1
    return z
class Log(dict):
    def __add__(x,y):
        z=Log(x)
        for k,v in y.items():
            w=z.get(k,0)+v
            if w:z[k]=w
            else:z.pop(k,None)
        return z
    def __mul__(x,y):return Log({k:v*y for k,v in x.items() if v*y})
    __rmul__=__mul__
    def __sub__(x,y):return x+y*(-1)
def log(n):return Log(factors(int(n)))
class Measure:
    def __init__(self,weights):
        self.w=weights;self.den=sum(map(int,weights))
    def counts(self,key):
        dim=int(max(key))+1
        if np.all(self.w==self.w[0]):return np.bincount(key,minlength=dim)*int(self.w[0])
        out=np.zeros(dim,dtype=self.w.dtype);np.add.at(out,key,self.w);return out
    def H(self,*cols):
        bins=Counter(map(int,self.counts(code(*cols))))
        out=log(self.den)
        for n,num in bins.items():
            if n:out-=log(n)*F(n*num,self.den)
        return out
    def ch(self,x,c):return self.H(x,c)-self.H(c)
    def expected_log(self,terms):
        out=Log()
        for n,wt in enumerate(self.counts(terms)):
            if wt:out+=log(n)*F(int(wt),self.den)
        return out
proven=Counter()
def eq(tag,x):
    assert not x,(tag,x);proven[tag]+=1
def audit(Fm,n,V,order):
    N=len(Fm);FF=np.array(Fm);E=(1<<n)-1-V
    id0=np.arange(N*N);x,y=FF[id0//N],FF[id0%N];z=x|y
    native=Measure(np.ones(len(z),dtype=np.int64))
    K=code(x&y&V,z&V);R=code(K,z&E);hv=code(x&V,y&V)
    iota=native.ch(z&E,K)-native.ch(z&E,hv);i0=native.ch(z&E,z&V)-native.ch(z&E,K)
    sites=[];prior=V;us=Log();hs=Log();ds=Log();nu=Log()
    for i in order:
        b=1<<i
        c=code(x&prior,y&prior);bit=(z&b)>0
        pair=((x&b)>0).astype(int)+2*((y&b)>0)
        e=native.ch((x&b)>0,x&prior);u=native.ch(bit,c)
        di=e*(2*F(sum(1 for v in Fm if not v&b),N))-u
        nu+=native.ch(pair,code(c,bit))-native.ch(pair,code(c,R))
        sites.append((prior,b,e,u,di));prior|=b;us+=u;hs+=e;ds+=di
    lam=native.ch(z&E,K)-us;eq('S5 future sum',lam-iota-nu)
    groups=[id0[R==v] for v in set(R)]
    nf=Counter(FF&V)
    for j in [2,3]:
        aj=F(1,2**j)
        common=lcm(*(len(g)**(j-1) for g in groups))
        denom=N*N*common
        weights=np.concatenate([np.full(len(g)**j,common//len(g)**(j-1),dtype=np.int64 if denom<2**62 else object) for g in groups])
        ix=np.concatenate([np.stack(np.meshgrid(*([g]*j),indexing='ij'),axis=-1).reshape(-1,j) for g in groups])
        p=Measure(weights);xx,yy=x[ix],y[ix];k=K[ix[:,0]]
        pool=np.bitwise_or.reduce(xx,axis=1)
        def own(m):return code(xx[:,0]&m,yy[:,0]&m)
        def whole(m):return code(*(a[:,t]&m for t in range(j) for a in [xx,yy]))
        high=whole(V)
        gam=p.ch(own(V),k)*j-p.ch(high,k)
        cf=p.expected_log(np.array([nf[v] for v in pool&V]))
        preall=Log();loss=Log();orient=Log();db=Log();stock=Log()
        for prior,b,e,u,di in sites:
            C=whole(prior);up=prior|b
            t=(z[ix[:,0]]&b)>0;pb=(pool&b)>0
            rp=code(k,z[ix[:,0]]&(prior^V),t)
            before=p.ch(own(prior),rp)*j-p.ch(C,rp)
            after=p.ch(own(up),rp)*j-p.ch(whole(up),rp)
            pre=after-before;preall+=pre
            uu=p.ch(t,C);zz=u-uu;loss+=zz
            po=p.ch(pb,C)
            jj=2*(po-uu*(1-aj));orient+=jj
            cprior=Counter(FF&prior);cn=Counter(FF&up)
            ce=p.expected_log(np.array([cprior[v] for v in pool&prior]))-p.expected_log(np.array([cn[v] for v in pool&up]))
            db+=2*(ce-po)
            stock+=jj*F(1,2*aj)-di+zz+pre*F(2,j)
        eq('prefix telescoping',loss-(j-1)*lam+gam+preall)
        eq('S1 fibre',cf-(1-aj)*(us-(j-1)*lam+gam+preall)-(orient+db)*F(1,2))
        eq('B1 fibre',cf-(1-aj)*us-aj*ds+(j-1)*lam-gam-(1-2*aj/j)*preall-aj*stock-db*F(1,2))
        val=2*cf-p.ch(z[ix[:,0]]&E,code(k,high));t=2*(1-aj)
        eq('S1 (1)',val-(t-1)*us+(1+t*(j-1))*lam-j*iota-(t-1)*gam-t*preall-orient-db)
        # S2 (3). The sum of per-site entropies of the pool cancels identically.
        du=log(N)-cf-p.H(pool&V)
        eq('S2 (3)',Log()-p.H(pool&V)+native.H(x&V)+hs-(1-aj)*(us-(j-1)*lam+gam+preall)-(orient+db)*F(1,2)-du)
    proven['panels']+=1
if __name__=='__main__':
    gen.audit=audit
    with redirect_stdout(StringIO()): gen.main()
    for k,v in proven.items():print(k,v,'exact zero residual')
