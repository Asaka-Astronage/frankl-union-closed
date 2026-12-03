"""Finite test for parallel powers of a library, after the marginal equalities split.

Input to critical_rays is a list of four cell counts (00,10,01,11).
Use it only for individually union-closed tagged tables whose data columns have
p00+p11=p10+p01=1.  It also works purely arithmetically, as in the first test.
The subset enumeration is intended for small libraries.
"""
from fractions import Fraction
from functools import reduce
from itertools import combinations
from math import gcd, lcm, prod
from check_tables import census, rows, slope_and_sizes


def factors(n):
    result={}
    p=2
    while p*p<=n:
        while n%p==0:
            n//=p
            result[p]=result.get(p,0)+1
        p+=1
    if n>1:
        result[n]=1
    return result


def null_ray(matrix, columns):
    width=len(columns)
    a=[[Fraction(row[j]) for j in columns] for row in matrix]
    pivots=[]
    for col in range(width):
        pos=len(pivots)
        k=next((k for k in range(pos,len(a)) if a[k][col]),None)
        if k is None:
            continue
        a[pos],a[k]=a[k],a[pos]
        scale=a[pos][col]
        a[pos]=[v/scale for v in a[pos]]
        for k in range(len(a)):
            if k!=pos and a[k][col]:
                scale=a[k][col]
                a[k]=[x-scale*y for x,y in zip(a[k],a[pos])]
        pivots.append(col)
    if len(pivots)!=width-1:
        return None
    free=next(i for i in range(width) if i not in pivots)
    v=[Fraction(1)]*width
    for k,col in enumerate(pivots):
        v[col]=-a[k][free]
    if min(v)<=0:
        return None
    scale=lcm(*(x.denominator for x in v))
    integers=[int(scale*x) for x in v]
    divisor=reduce(gcd,integers)
    return tuple(x//divisor for x in integers)


def critical_rays(profiles):
    # Equal profiles give identical exponents and balance equations.
    profiles=list(dict.fromkeys(profiles))
    if not profiles:
        return []
    vals=[[factors(x) for x in v] for v in profiles]
    primes=sorted(set().union(*(set(w) for v in vals for w in v)))
    matrix=[[v[i].get(p,0)-v[j].get(p,0) for v in vals]
            for i,j in [(0,3),(1,2)] for p in primes]
    rays=[]
    for size in range(1,min(len(matrix)+1,len(profiles))+1):
        for cols in combinations(range(len(profiles)),size):
            vector=null_ray(matrix,cols)
            if vector is None:
                continue
            d,a,b,h=(prod(profiles[j][t]**v for j,v in zip(cols,vector)) for t in range(4))
            assert d==h and a==b
            rays.append((cols,vector,a,h))
    return rays


def catalogue(n):
    profiles=set()
    # Consider all pairs on the representatives and both orientations.
    for mask,_,_ in census(n):
        if not mask>>(2**n-1):
            continue
        f=rows(mask)
        for i,j in combinations(range(n),2):
            rest=[k for k in range(n) if k not in (i,j)]
            table=[[] for _ in range(4)]
            for x in f:
                tag=(x>>i&1)+2*(x>>j&1)
                table[tag].append(sum((x>>k&1)<<p for p,k in enumerate(rest)))
            slope,v=slope_and_sizes(tuple(tuple(cell) for cell in table))
            if slope=='all':
                d,a,b,h=v
                profiles.update([v,(d,b,a,h)])
    # A multiplicative one-sided inequality, checked before using it to prune.
    assert all(d<=h for d,a,b,h in profiles)
    residual=sorted(v for v in profiles if v[0]==v[3])
    rays=critical_rays(residual)
    assert all(h>=a for _,_,a,h in rays)
    print('data bits',n-2,'all-slope profiles',len(profiles),'after pruning',residual,
          'rays',rays,flush=True)


if __name__=='__main__':
    # Arithmetic controls.  These counts do not assert realisable fair UC gadgets.
    profiles=[(2,8,4,1),(1,2,8,4),(3,3,3,3)]
    rays=critical_rays(profiles)
    assert any(v==(2,1) and a==128 and h==4 for _,v,a,h in rays)
    assert len(rays)==2
    print('arithmetic only',profiles,rays)
    for n in range(2,6):
        catalogue(n)
