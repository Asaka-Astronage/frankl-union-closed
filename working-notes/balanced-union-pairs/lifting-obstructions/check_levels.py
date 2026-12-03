"""Reconstruct every superlevel size and its physical degrees by integer types."""
from collections import Counter
from fractions import Fraction as F
from math import comb, lcm
from check_probe import high_size, weight_parameters


def verify(r,q,s):
    n=8; N=n*r; b=2*(s+1)
    # P consists of the lower four-cube, eight coatoms, and the top.
    # Non-top masses 1, top mass 2 before the coatom perturbation.
    delta=F(1,10000*r)
    p0,p1,p2=F(1,26),F(1,26)+delta,F(2,26)-8*delta
    low=[]
    for i in range(r+1):
        for j in range(r-i+1):
            k=r-i-j
            if i+j<=b: continue
            count=comb(r,i)*comb(r-i,j)*16**i*8**j
            act=count*F(4*i+7*j+8*k,8*r)
            ina=count*F(7*j+8*k,8*r)
            assert act.denominator==ina.denominator==1
            low.append((p0**i*p1**j*p2**k,count,int(act),int(ina)))
    bulk=sum(p*c for p,c,_,_ in low)
    old_mean=sum(p*(x+y) for p,_,x,y in low)/bulk
    L=high_size(N//2,1+(q-1)**2,s+1)
    U=high_size(N,q,s)
    V=high_size(r,q**n,b)
    T=high_size(N+s,q,s)
    mid=(q-2)**s
    rest=q**s-mid-1
    high=L+mid*V+rest*U
    lowF=(q-1)*high_size(N//2-1,1+(q-1)**2,s)
    midF=q**(n-1)*high_size(r-1,q**n,b-1)
    Fh=lowF+mid*midF+rest*high_size(N-1,q,s-1)
    Ft=high_size(N+s-1,q,s-1)
    gamma=weight_parameters(N,s,q)
    mass=high+gamma*T
    high_mean=2-q*(Fh+gamma*Ft)/mass
    lam=(1-old_mean)/(high_mean-old_mean)
    # Features: size, left/right data-point occurrences, left/right flag occurrences.
    hist=Counter()
    from itertools import product
    for v in product(range(q),repeat=s):
        size=L if max(v)==0 else V if min(v)>0 and max(v)<q-1 else U
        hist[v[0]]+=size
    face=[high_size(N+s-1,q,s-int(t!=q-1)) for t in range(q)]
    widths=1+4*(q-1)
    levels={}
    def add(key,features):
        dest=levels.setdefault(key,[0]*widths)
        for z,c in enumerate(features):dest[z]+=c
    for p,c,x,y in low:
        vec=[c]
        for h in range(1,q):
            vec.extend((x,y,c*int(1>=h),c*int(q-2>=q-h)))
        add((1-lam)*p/bulk,vec)
    for is_face in (False,True):
        c=T if is_face else high-T
        f=Ft if is_face else Fh-Ft
        guard=face if is_face else [hist[t]-face[t] for t in range(q)]
        vec=[c]
        for h in range(1,q):
            vec.extend((c-h*f,c-(q-h)*f,sum(guard[h:]),sum(guard[q-h:])))
        key=lam*(1+gamma*is_face)/mass
        add(key,vec)
    ordered=sorted(levels)
    assert levels[ordered[-1]][0]==T
    cum=[0]*widths
    av=[F() for _ in cum]
    common=1
    for idx in reversed(range(len(ordered))):
        p=ordered[idx]
        cum=[a+b for a,b in zip(cum,levels[p])]
        step=p-(ordered[idx-1] if idx else 0)
        common=lcm(common,(step*cum[0]).denominator)
        for z,c in enumerate(cum):av[z]+=step*c
    assert av[0]==1
    assert all(av[i]+av[i+1]==1 for i in range(1,widths,2))
    print('cyclic uniformization',r,q,s,'distinct levels',len(ordered),'support rows',cum[0],
          'all paired marginals equal one','common denominator bits',common.bit_length())


if __name__=='__main__':
    verify(20,3,1)
    verify(64,4,2)
