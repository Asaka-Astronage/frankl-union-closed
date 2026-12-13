"""Exact finite inequalities of note 11. No third-party packages.
All certified comparisons use integer or rational arithmetic.
"""
import itertools
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter
from math import prod

def need(b):
    if not b:
        raise ArithmeticError('failed check')

def compositions(n,b):
    if n==0:
        yield ()
    else:
        for i in range(1,min(n,b)+1):
            for rest in compositions(n-i,b):
                yield (i,)+rest

def orders(n):
    # Principal ideals in a fixed linear extension of a poset with n classes.
    if n==0:
        yield ()
        return
    for earlier in orders(n-1):
        for a in range(1<<(n-1)):
            if all(not(a>>j&1) or v&a==v for j,v in enumerate(earlier)):
                yield earlier+(a|(1<<(n-1)),)

def alpha(t):
    return F(1,2)-F(1,2**(max(3,t)-1))

def easy(s):
    n=sum(s)
    g=-F(n,2)
    a=0
    for c in s:
        g+=c*min((n-t)*alpha(t)-F(int(t>=2),4) for t in range(c,n-a+1))
        a+=c
    return g

def full(s,I):
    # For row r against j, use any trace contained in r but not j.
    n=sum(s)
    supersets=[sum(c for c,L in zip(s,I) if L>>i&1) for i in range(len(s))]
    g=-F(n,2)
    for L,b,t in zip(I,s,supersets):
        if t>=2:g-=F(b,4)
        for M,c in zip(I,s):
            if L&~M:
                u=max(w for r,w in enumerate(supersets) if (L&~M)>>r&1)
                g+=b*c*alpha(u)
    return g

@lru_cache(None)
def loglo(k,j):
    # Largest n such that 2^n <= (k/j)^100000. Binary search.
    need(1<=j<=k<=10)
    x=k**100000
    y=j**100000
    low,hi=0,400000
    while hi>low+1:
        mid=(low+hi)//2
        if y<<mid<=x:low=mid
        else:hi=mid
    return F(low,100000)

def prefix(k,b):
    if k==1:return F(0)
    worst=1000
    detailed=0
    for s in compositions(k,b):
        g=easy(s)
        if k==8 and b==3 and g<F(3,4):
            need(len(s)<=4)
            g=min(full(s,I) for I in orders(len(s)))
            detailed+=1
        worst=min(worst,g)
    z=F(k,2)-worst/k
    need(1<=z<=k)
    r=min(k-1,int(z))
    lower=k*((r+1-z)*loglo(k,r)+(z-r)*loglo(k,r+1))
    T=F(int(1000*lower),1000)
    print(' b',b,'k',k,'min_g',str(worst),'poset_refinements',detailed,'T',str(T))
    return T

def upper(d,T):
    increments=[d-1+y-x for x,y in zip(T,T[1:])]
    need(min(increments)>0)
    return sum(1/x for x in increments)

def graphs(n):
    # Label by nonincreasing degree. Deleting this filter only repeats cases.
    possible=[(1<<i)|(1<<j) for i in range(n) for j in range(i)]
    for m in range(1<<len(possible)):
        E=[v for j,v in enumerate(possible) if m>>j&1]
        d=[sum(v>>i&1 for v in E) for i in range(n)]
        if d!=sorted(d,reverse=True):continue
        yield E,[1<<i for i in range(n) if d[i]==0],[1<<i for i in range(n) if d[i]==1]

def graph_test(n,target):
    # Nonempty selections of size 1, 2, >=3 carry weight 3, 2, 1.
    choices=[(s,max(1,4-s.bit_count())) for s in range(1,1<<n)]
    m=sum(r for s,r in choices)
    def entropy_factor(F):
        cnt=Counter()
        for s,r in choices:cnt[tuple(e for e in F if e&s)]+=r
        return m**m,prod(f**f for f in cnt.values())
    den=2**n
    exps=[1,den//2-1-5*den//16,5*den//16]
    count=0
    for E,I,J in graphs(n):
        count+=1
        x=y=1
        for A,power in zip((E,E+I,E+I+J),exps):
            a,b=entropy_factor(A)
            x*=a**power
            y*=b**power
        need(x**target.denominator >= y**target.denominator << (den*m*target.numerator))
    print('graph_order',n,'cases',count,'selection_weight',m,'alpha>=',str(target))
    return count

def main():
    T={}
    for b in (3,4,5):
        d=b+5
        T[b]=[F(0)]+[prefix(k,b) for k in range(1,d+1)]
        U=upper(d,T[b])
        need(U<1)
        print('b',b,'d0',d,'load',str(U),'decimal_upper',F(int(U*10**7)+1,10**7))
    for n,t,c in ((4,F(7,5),16),(5,F(7,4),84),(6,F(2),936)):
        need(graph_test(n,t)==c)
    # log2(20/13)>3/5; log2(8/5)>1/3
    need(20**5>2**3*13**5 and 8**3>2*5**3)
    # A class of size 4 at d=8, another of size 4 or a remainder of size 4.
    c4=F(4,7+F(7,5))
    for b,d,v in [(4,8,c4),(5,8,F(59,100)),(5,9,F(53,100))]:
        if b==5:
            w=(F(1,2)-v/b)/(1-F(1,b))
            # vY+p/2 = (v-w)(Y+p/b)+w(Y+p)
            need(0<=w<=v)
            need((v-w)*(d-1+F(3,5))+w*(d-1+F(7,4))>=b)
        rem=d-b
        rest=upper(d,T[3][:rem+1])
        if rem==4:rest=max(rest,F(4,d-1+F(7,5)))
        print('exception b,d',b,d,'v',v,'rest',rest,'total',v+rest)
        need(v+rest<1)
    need(F(6,13)+3*(F(1,11)+F(1,11+F(1,2)))<1)
    print('PASS')

if __name__=='__main__':
    main()
