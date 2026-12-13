"""Finite support audit for notes 39 and 40, independent of the bounding formulas.
All comparisons use integers. Floats propose bounds that are checked by powers.
Active nonzero labels on each axis are numbered from 1.
"""
from itertools import product
from functools import cache
from fractions import Fraction as Q
D=10000
T=[(710,16545,14830,216),(715,16364,14789,216),(720,16187,14749,216),
   (725,16014,14685,216),(730,15844,14622,216),(735,15678,14559,216),
   (740,15515,14497,215),(745,15355,14438,212),(750,15198,14379,212)]
def need(b):
    if not b:raise ArithmeticError("support bound")
def subsets(candidates):
    cand=tuple(candidates)
    for mask in range(1<<len(cand)):
        yield {p for i,p in enumerate(cand) if mask&(1<<i)}
def two():
    hist=[set(),set()]
    count=[0,0]
    for k,l in product(range(4),repeat=2):
        axes={(x,0) for x in range(1+k)}|{(0,y) for y in range(1+l)}
        for pairs in subsets(product(range(1,k+1),range(1,l+1))):
            S=axes|pairs
            for F in subsets(range(1+k)):
                for G in subsets(range(1+l)):
                    extra={(x,0) for x in F}|{(0,y) for y in G}
                    n=len(S)+len(extra)
                    for priv in (0,1):
                        if priv and ((F and 0 not in F) or (G and 0 not in G)):continue
                        terms=[0]*9
                        for x,y in S:
                            m=(x!=0)+(y!=0)
                            j=(2*int(x in F and y in G) if priv else (x in F)+(y in G))
                            terms[3*m+j]+=1
                        hist[priv].add((n,tuple(terms)))
                        count[priv]+=1
    for t,c,b,_ in T:
        for priv,coeff in enumerate((14000,b)):
            weights=[c**m*coeff**j*D**(4-m-j) for m,j in product(range(3),repeat=2)]
            mx={}
            for n,terms in hist[priv]:
                mx[n]=max(mx.get(n,0),sum(a*b for a,b in zip(terms,weights)))
            for n,u in mx.items():
                p=Q(t,1000)
                need(u**p.numerator<=D**(4*p.numerator)*n**p.denominator)
    print('two axes, ordinary/private support and flag assignments',*count)
@cache
def power(x,p):
    if x==1:return (D**3,D**3)
    k=D**3
    y=int(float(x)**float(p)*k)
    # Interval in units 1/k. Exact comparisons certify both endpoints.
    r,s=p.numerator,p.denominator
    n=x.numerator**r*k**s
    d=x.denominator**r
    need((y-1)**s*d<=n<=(y+2)**s*d)
    return y-1,y+2
def three():
    hist=set()
    count=faces=0
    for i,j,k in product(range(3),repeat=3):
        box=list(product(range(i+1),range(j+1),range(k+1)))
        dim=lambda v: sum(x>0 for x in v)
        fixed={v for v in box if dim(v)<=1}
        for picked in subsets(v for v in box if dim(v)==2):
            boundary=fixed|picked
            # All possible interiors raise the LHS while leaving the RHS unchanged.
            interior={v for v in box if dim(v)==3 and
                     all(tuple(0 if a==b else y for a,y in enumerate(v)) in boundary for b in range(3))}
            count+=1<<len(interior)
            faces+=1
            S=boundary|interior
            outputs={tuple(0 if a==b else y for a,y in enumerate(v)) for v in S for b in range(3)}
            need(outputs==boundary)
            slices=[]
            for x in range(i+1):
                row=[(y!=0)+(z!=0) for a,y,z in S if a==x]
                slices.append((row.count(1),row.count(2)))
            hist.add((len(outputs),slices[0],tuple(sorted(slices[1:]))))
    for t,c,_,b in T:
        p=Q(1000,t)
        b=Q(b,100)
        def upper(pair):
            r,q=pair
            return power(1+b*r+b*b*q,p/2)[1]
        for n,zero,others in hist:
            need(D*upper(zero)+c*sum(upper(s) for s in others)<=D*power(Q(n),p)[0])
    print('three axes, supports including all interior subsets',count,'distinct boundaries',faces)
if __name__=='__main__':
    two()
    three()
    print('PASS',len(T),'sets of constants')
