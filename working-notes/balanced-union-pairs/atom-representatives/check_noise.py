"""Exact bit-addition kernels, conditional entropy, inversion and a flat-lift control."""
from fractions import Fraction as Q
from itertools import product
from math import log2
from collections import Counter
from check_fibres import bits,binary_entropy,entropy,cells,stats
from check_projection import closed_families


def check(k,counts,q):
    volume=1<<k
    n=sum(counts.values())
    den=q.denominator
    r=q.numerator
    kernel=[r**s.bit_count()*(den-r)**(k-s.bit_count()) for s in range(volume)]
    image=Counter()
    for s,num in counts.items():
        for t,w in enumerate(kernel):
            image[s|t]+=num*w
    assert sum(image.values())==n*den**k and image.keys()<=counts.keys()
    hin=entropy(counts.values())
    hout=entropy(image.values())
    f=k-log2(len(counts))
    d=log2(len(counts))-hin
    inversion=sum(num*log2(num/min(counts[v] for v in counts if s|v==v))
                  for s,num in counts.items())/n
    tau=float(q)
    mu=sum(num*s.bit_count() for s,num in counts.items())/(n*k)
    g=binary_entropy(tau+(1-tau)*mu)-(1-tau)*binary_entropy(mu)
    assert hout-hin<=min(d,inversion)+1e-10
    assert hout>=(1-tau)*hin+k*g-1e-10
    # The second derivative and the mean marginal error give the finite
    # one-fibre version, also when its coordinates are not fair.
    assert f+d <= min(d,inversion)/tau + tau*k+3*k*max(0,mu-0.5)+1e-9
    return inversion, d


def flat(u):
    k=2*u
    P=(1<<k)-1
    v=(1<<u)-1
    l=v<<k
    r=v<<(k+u)
    x=1<<(k+2*u)
    y=x<<1
    D={s|l|r for s in range(1<<k)}
    A={s|l|(t<<(k+u)) for s in range(1<<k) for t in range(1<<u)}
    B={s|r|(t<<k) for s in range(1<<k) for t in range(1<<u)}
    F=D|{z|x for z in A}|{z|y for z in B}|{z|x|y for z in D}
    assert all(a|b in F for a in F for b in F)
    assert all(2*sum(bool(a&i) for a in F)==len(F) for i in bits(P|x|y))
    assert all(2*sum(bool(a&i) for a in F)>len(F) for i in bits(l|r))
    tab,he,f,d,L=stats(A,0,P)
    assert he==f==d==0 and L==u and max(tab[0].values())==min(tab[0].values())
    assert len(D)**3==len(A)**2
    print('flat model',u,'rows',len(F),'a,h,L',len(A),len(D),L)


if __name__=='__main__':
    for k in (1,2,3):
        total=positive=0
        for U in closed_families(k):
            if not all((s|(1<<i)) in U for i in range(k) for s in U):
                continue
            for multiplicities in product((1,2,3),repeat=len(U)):
                for q in (Q(1,8),Q(1,4)):
                    j,d=check(k,dict(zip(U,multiplicities)),q)
                    positive+=j>1e-10 and d>1e-10
                    total+=1
        print('weighted noise tests',k,total,'both costs positive',positive,flush=True)
    for u in (1,2,3):
        flat(u)
