from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from functools import lru_cache
from math import comb
from pathlib import Path
import sys
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import families as fk
def diagnostics(F,n):
    D=1<<n
    v=[1 if x in F else -1 for x in range(D)]
    for i in range(n):
        for x in range(D):
            if not x&(1<<i):
                y=x^(1<<i)
                v[x],v[y]=v[x]+v[y],v[x]-v[y]
    bias=Q(v[0],D)
    a=[Q(v[1<<i],D) for i in range(n)]
    T=sum(Q((s.bit_count()-2)*v[s]**2,D**2) for s in range(D) if s.bit_count()>2)
    energy=T+sum(abs(c)*(1-abs(c)) for c in a)
    # External vertices, their lower neighbours, and cross-label adjacent pairs.
    labels={}
    for x in range(D):
        if x not in F:
            J=[i for i in range(n) if x&(1<<i) and (x^(1<<i)) in F]
            if J: labels[x]=J
    multi=sum(len(j)>1 for j in labels.values())
    cross=sum(1 for x,j in labels.items() for i in range(n) if x&(1<<i)
              and (b:=x^(1<<i)) in labels and len(j)==len(labels[b])==1 and labels[b]!=j)
    # Complement-pair rounding alternative and sparse improvement.
    holes=sum(len(j) for j in labels.values())
    assert len(labels)==fk.upper_shadow_out(F,n)
    d=max(sum(bool(x&(1<<i)) for x in F) for i in range(n))
    return [len(F),d,len(labels),holes,multi,cross,energy-2*bias*bias,
            energy-2*bias*bias+2-4*Q(holes,D)]

def frankl_tests():
    for name,F,n in [*fk.hard_instances(),*fk.gate_worlds()]:
        print("F", name, *diagnostics(F,n))
    print('CL200',fk.chase_lovett_stats(200, samples=2000))
    for n,k,ell in [(12,3,6),(200,111,124),(1000,482,619)]:
        M=comb(n,k)+sum(comb(n,j) for j in range(ell,n+1))
        freq=Q(comb(n-1,k-1)+sum(comb(n-1,j-1) for j in range(ell,n+1)),M)
        bad=comb(n,k)*sum(comb(k,j)*comb(n-k,j)
                          for j in range(1,min(ell-k,k+1,n-k+1)))
        print("CL exact",n,"frequency bracket /10^6",int(freq*10**6),
              "half sign",freq>Q(1,2),"leak positive",bad>0)
        if n==12: print("CL12 pairs outside",bad,"of",M*M)
    # Wang, eqs. 4.1,5.3 for r=2,n=1,t=1 (small parameter specialization).
    # Y1,Y2 are bits 0,1; X1,X2 have two bits each.
    P=[{x for x in range(64) if x & fixed == fixed and not x & outside}
       for fixed,outside in [(12,2),(48,1)]]
    F1={3}
    F2=fk.closure(set.union(F1,*P))
    w={x:(Q(x in F1,2)+Q(1,2*len(F2))) for x in F2}
    assert sum(w.values())==1 and all(w[a|b]>=min(w[a],w[b]) for a in w for b in w)
    print('Wang small', len(F2),[sum(u for a,u in w.items() if a>>i&1) for i in range(6)],diagnostics(F2,6))
    # Theorem 1.4, r=m=4 : implicit generator and exact upper bound of Lemma 2.2
    n=1
    for _ in range(3):
        t=n+4+3
        n=4*(2*n+1)*t
        print("Wang next n",n)
    print("Wang max <=",Q(1,4)+Q(3,16))

def section_bound(F,n):
    allbits=(1<<n)-1
    charge=[0]*(1<<n)
    for mask in range(1,1<<n):
        d=mask.bit_count()
        fibers=defaultdict(list)
        for a in F:
            fibers[a&~mask].append(a&mask)
        charge[mask]=sum(min(1<<(d-1),(1<<d)-len(V),
                             sum(d-x.bit_count() for x in V)) for V in fibers.values())
    dp=[0]*(1<<n)
    pieces=[()]*(1<<n)
    for mask in range(1,1<<n):
        dp[mask]=charge[mask]
        pieces[mask]=(mask,)
        sub=(mask-1)&mask
        while sub:
            rest=mask^sub
            if min(sub.bit_count(),rest.bit_count())>=2 and sub<rest and dp[sub]+dp[rest]<dp[mask]:
                dp[mask]=dp[sub]+dp[rest]
                pieces[mask]=pieces[sub]+pieces[rest]
            sub=(sub-1)&mask
    return charge[allbits],dp[allbits],pieces[allbits]

def covers_and_leaks(F,n):
    covered=[set() for _ in range(n)]
    no_image=[0]*n
    conflicts=0
    for b in F:
        lower=[]
        a=b
        while a:
            a=(a-1)&b
            if a in F and not any(a&c==a for c in lower):
                lower.append(a)
        for i in range(n):
            if b>>i&1:
                parents=[a for a in lower if not a>>i&1]
                conflicts+=int(len(parents)>1)
                covered[i].update(parents)
                no_image[i]+=not parents
    scores=[]
    for i in range(n):
        missing=sum(not a>>i&1 for a in F)-len(covered[i])
        scores.append(no_image[i]-missing)
    leaks=sum((a|b) not in F for a in F for b in F)
    return max(scores),conflicts,leaks

def cube_families():
    for n in range(1,5):
        D=1<<n
        count=0
        for mask in range(1,1<<D):
            F={a for a in range(D) if mask>>a&1}
            if not fk.is_union_closed(F): continue
            M,d,W,B,multi,cross,_,margin=diagnostics(F,n)
            assert (multi,cross)==(0,0) and W==B<=D//2
            numer=[2*(M-2*sum(bool(a>>i&1) for a in F)) for i in range(n)]
            assert margin==Q(sum(abs(x)-x for x in numer),D)
            count+=1
        print("cube",n,"nonempty closed families",count)

if __name__=='__main__':
    from wang import chain
    frankl_tests()
    cube_families()

    # Enumerate Wang stage 2 for t=2 using its actual generators, independent
    # of the generating polynomial. Compare all twelve marked incidences.
    Y=[3,12]
    X=[240,3840]
    generators={15}
    for j in range(2):
        generators.update(x for x in range(4096) if x&X[j]==X[j]
                          and not x&Y[1-j])
    F=fk.closure(generators)
    p=chain(2,2)
    assert len(F)==167
    for i in range(12):
        marginal=Q(sum(bool(a>>i&1) for a in F),len(F))
        assert (int(i<4)+marginal)/2==p[int(i>=4)]
    print("Wang layer 2 enumerated independently:",len(F))

    for name,F,n in [*fk.hard_instances(),*fk.gate_worlds()]:
        print(name, section_bound(F,n), covers_and_leaks(F,n))
