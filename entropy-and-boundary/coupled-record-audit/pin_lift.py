"""Finite checks for the two conditional lift lemmas. No assumed sub-half seed."""
from itertools import product, combinations
from collections import defaultdict, Counter
from math import sqrt, log, exp
from fractions import Fraction as F
import numpy as np

def tv(a,b):
    return sum(abs(a.get(x,0)-b.get(x,0)) for x in set(a)|set(b))/2

def exact(M,k,labels,extra=False):
    # chain of M elements, top=M-1. Independent slots, k per label.
    # optional label pair code, not a private tag.
    n=k*len(labels)
    tags=[sum(1<<t for t,ij in enumerate(combinations(range(len(labels)),2)) if i in ij)
          for i in range(len(labels))]
    rows=set()
    for z in product(range(M),repeat=n):
        words={None}
        for i,j in enumerate(z):
            if j==M-1:
                l=i//k
                words|={(labels[l]|(w or 0)|((tags[l]<<3) if extra else 0)) for w in words}
        rows|={(w,z) for w in words if w!=None}
    return sorted(rows)
def check(M,k,labels,extra=False):
    R=exact(M,k,labels,extra)
    S=set(R)
    n=len(R)
    def plus(a,b): return tuple(map(max,a,b))
    hist=Counter(x&7 for x,z in R)
    joint=Counter()
    for (x,u),(y,v) in product(R,repeat=2):
        z=plus(u,v)
        assert (x|y,z) in S
        joint[(x&7,y&7,z)]+=1
    assert n==sum(hist.values())
    nz=Counter()
    for (x,y,z),cnt in joint.items():nz[z]+=cnt
    err=sum(abs(joint[x,y,z]*n**2-hist[x]*hist[y]*nz[z]) for x,y in product(hist,repeat=2) for z in nz)
    print('chain',M,'k',k,'codes',extra,'N',n,'projection TV',float(tv({x:F(t,n) for x,t in hist.items()},{x:F(t,len(labels)) for x,t in Counter(labels).items()})),
          'pair vs independent added OR TV',float(F(err,2*n**4)))
    if extra:
        ds=defaultdict(set)
        for x,u in R:ds[u].add(x)
        clean=[(x,u) for x,u in R if u.count(M-1)==1]
        seen=set()
        for (x,u),(y,v) in product(clean,repeat=2):
            i=u.index(M-1); j=v.index(M-1)
            if i==j:continue
            z=plus(u,v)
            assert z.count(M-1)==2
            assert x>>3!=y>>3
            assert (x&y)>>3 and ((x&y)>>3).bit_count()==1
            key=(x|y,z)
            if key in seen:continue
            seen.add(key)
            J=Counter(s for s,t in R if s|key[0]==key[0] and plus(t,z)==z)
            r=np.prod([a+1 for a in z if a<M-1])
            assert J=={x:r*M,y:r*M,x|y:r}
        print('clean distinct pair ideals',len(seen),'expected weights',M,M,1)
def sparse():
    # exact single-slot likelihood ratios. Neutral fair-bit seed, top=1.
    for r in (10,25,50,100,250,500,1000):
        rho=.13
        c=2*((1-rho)**2+rho**2)
        beta=4/3
        # use 6 labels, K slots per label, log K/r about ln(1.8)
        K=int(1.8**r)
        D=6*K
        a=2.**(-r)
        # non-singleton representations / planted total <= (1+a)^(D-1)-1
        bad=np.expm1((D-1)*a)
        pair_or=sqrt((beta**r-1)/K)/2
        noise=sqrt((c**r-1)/K)/2
        # same label mixture of two distinct slot shifts:
        var=beta**r-1
        same=0.5*sqrt(4*var/K+2*(var/K)*(var/(K-1)))
        print('fair seed r',r,'D alpha',D*a,'extra bound',bad,'OR one',pair_or,'BSC one',noise,'OR same label distinct slots',same)
    # Check a general seed's channel constant by explicit summation for 3 bits.
    B=[0,1,2,3,7]
    for delta in (.13,.01):
        def W(x,y):
            d=(x^y).bit_count()
            return delta**d*(1-delta)**(3-d)
        c=sum(W(7,y)**2/(sum(W(x,y) for x in B)/len(B)) for y in range(8))
        beta=sum((x|y)==7 for x,y in product(B,repeat=2))/len(B)**2
        print('code143 M',len(B),'OR LR second',1/beta,'BSC',delta,'LR second',c)
        assert max(c,1/beta)<len(B)
    # Exact small fair-seed TV for repeated labels, by 1 or 2 binomial counts
    from scipy.stats import binom
    for r in [4,8,12,16,20]:
        K=int(1.8**r)
        beta=.75**r
        xs=np.arange(int(binom.ppf(1-1e-14,K,beta))+2)
        pm=binom.pmf(xs,K,beta)
        ratio=xs*(xs-1)/(float(K)*(K-1)*beta**2)
        err=pm@abs(ratio-1)/2
        print('same-label TV truncated (tail omitted)',r,err)
def projection():
    # noisy planted slots are nearly invisible on the OR, yet U's full slot values
    # determine the original visible label except for collisions.
    for x in [(2,1,[0,1,1,2],False),(2,2,[0,1,2],False),(3,1,[0,1,2,1],True)]:check(*x)
    # upper tail exact obstruction
    for n,k in [(8,3),(10,4)]:
        layer={x for x in range(1<<n) if x.bit_count()==k}
        S=layer.copy()
        while True:
            U=S|{x|y for x in S for y in layer}
            if U==S:break
            S=U
        assert S=={x for x in range(1<<n) if x.bit_count()>=k}
        print('payload',n,k,len(layer),len(S),'frequency after closure',F(sum(x&1 for x in S),len(S)))
    sparse()
if __name__=='__main__': projection()
