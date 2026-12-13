"""Actual rows and exact integer tests for note 13. Standard library only."""
from itertools import product,combinations_with_replacement
from fractions import Fraction as Q
from random import Random
from math import prod,lcm
def check(ok):
    if not ok:raise ArithmeticError("failed check")
def join(A,B):return {x|y for x in A for y in B}
def build(options,forced):
    whole={forced};expected=1;W=[]
    for anchor,B,K,G,marker in options:
        b=len(B);k=len(K)
        check(0 in B and K<=B and join(B,K)==K and join(B,B)==B)
        check(all(x==0 or x&anchor for x in B))
        if b>1:W.append((anchor,Q(b)))
        if k:
            check(marker&G and marker.bit_count()==1 and not(marker&forced))
            W.append((marker,Q(b+k,b)))
        whole=join(whole,B|{x|G for x in K})
        expected*=b+k
    check(len(whole)==expected)
    return whole,W
def test(A,B):
    U,W=A;V,X=B
    M=len(join(U,V));D=lcm(len(U),len(V))
    T=Q(1)
    for i,r in W:T*=r**(D//len(V)*sum(not(v&i) for v in V))
    for i,r in X:T*=r**(D//len(U)*sum(not(u&i) for u in U))
    check(M**D*T.denominator>=T.numerator)
    return M**D*T.denominator==T.numerator
def visible3():
    choices=[1,3,5,7]
    for s in range(16):
        B={0}|{x for i,x in enumerate(choices) if s>>i&1}
        if join(B,B)!=B:continue
        for m in range(1<<len(B)):
            K={x for i,x in enumerate(sorted(B)) if m>>i&1}
            if join(K,B)==K:yield B,K
def small():
    fam=[]
    for B,K in visible3():
        for forced in [0,8,16]:
            for G in ([8,16,24] if K else [0]):
                if G&forced:continue
                marker=G&-G
                fam.append(build([(1,B,K,G,marker)],forced))
    count=eq=0
    for A,B in combinations_with_replacement(fam,2):
        eq+=test(A,B);count+=1
    print('single component, labelled constructions',len(fam),'pairs',count,'equality',eq)
def multi():
    rng=Random(104729)
    pool=[(B,K) for B,K in visible3() if len(B)+len(K)<=6]
    def sample(r):
        markers=rng.sample([1<<(12+i) for i in range(6)],r)
        other=[1<<(12+i) for i in range(6) if 1<<(12+i) not in markers]
        forced=sum(v for v in other if rng.random()<.2)
        options=[]
        for i,v in enumerate(markers):
            B,K=rng.choice(pool)
            G=v|sum(h for h in other if rng.random()<.45)
            options.append((1<<(3*i),{x<<(3*i) for x in B},{x<<(3*i) for x in K},G,v))
        return build(options,forced)
    for r,n in ((2,2500),(3,700),(4,45)):
        eq=0;biggest=0
        for _ in range(n):
            a,b=sample(r),sample(r);eq+=test(a,b)
            biggest=max(biggest,len(a[0])*len(b[0]))
        print('components',r,'pairs',n,'largest_input_pair_count',biggest,'equality',eq)
if __name__=='__main__':
    small();multi();print("PASS")
