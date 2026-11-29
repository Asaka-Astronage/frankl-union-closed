"""One-peel construction with protected W points in each upper tag context.

Two counts of dense cones are computed, by inclusion-exclusion and by the
support of the omissions. Columns in the census are rows and incidences at one
specified C-point and one specified non-C W-point.
"""
from math import comb
from itertools import product
r,g,u,c,h,k,b,e,z,M=3,5,49,5,2,10,178,4,22,3603989
v=g*(u+c)
G=2**g-1
baseline=[(1<<j)|(1<<((j+1)%g)) for j in range(g)]

def sums(n,k):return sum(comb(n,i) for i in range(min(n,k)+1))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,n):return tuple(x*n for x in a)
def choices(box):
    for j in range(g):
        if box>>j&1:yield j
def merge(J):
    mask=0
    for j in choices(J):mask|=baseline[j]
    return mask

def dense_single(groupmask):
    """Dense sets containing the baseline of a specified union of tag modes."""
    d=v-u*groupmask.bit_count()
    rows=1+r*(sums(d,k)-1)
    misses=sums(d-1,k-1)
    return rows,rows-misses,rows-(0 if groupmask&1 else misses)

def dense_union(modes):
    ans=(0,0,0)
    for J in range(1,1<<len(modes)):
        mask=0
        for j,mode in enumerate(modes):
            if J>>j&1:mask|=baseline[mode]
        ans=add(ans,mul(dense_single(mask),(-1)**(J.bit_count()+1)))
    return ans

def conv(a,b):
    return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(k+1)]
def poly(n,nonempty=False):
    return [int(not nonempty)]+[comb(n,i) if i<=n else 0 for i in range(1,k+1)]
def dense_by_support(modes):
    ans=[1,1,1]
    for i in range(r):
        for hit in range(G+1):
            if not any(not hit&baseline[j] for j in modes):continue
            factors=[poly(g*c)]+[poly(u,True) for j in choices(hit)]
            def total(factors):
                p=[1]+[0]*k
                for f in factors:p=conv(p,f)
                return sum(p[1:])
            n=total(factors)
            absent_c=0;absent_d=0
            if i==0:
                absent_c=total([[0]+poly(g*c-1)[:-1],*factors[1:]])
                if hit&1:absent_d=total([factors[0],[0]+poly(u-1)[:-1],*factors[2:]])
            ans=add(ans,(n,n-absent_c,n-absent_d))
    return tuple(ans)

def sparse_cube(base,free):
    size=2**(r*c*free.bit_count())
    return size,(size//2 if free&1 else 0),(size if base&1 else 0)

def high(modes):
    dense=dense_union(modes)
    assert dense==dense_by_support(modes)
    cubes=set()
    for J in range(1,1<<len(modes)):
        base=free=0
        for j,mode in enumerate(modes):
            if J>>j&1:base|=baseline[mode];free|=G^(1<<mode)
        cubes.add((base,free))
    # In these parameters different unions with the same baseline have the same free mask.
    assert len(cubes)==len({a for a,_ in cubes})
    ans=dense
    for base,free in cubes:
        ans=add(ans,sparse_cube(base,free))
        if base==G:  # overlap with the dense part: omissions lie entirely in C.
            assert free==G
            ans=add(ans,mul(dense_single(G),-1))
    return ans

def census():
    P=sums(v,k)-1;a=sums(b,e)
    local=r*P*a
    L=local+(1+a)**r
    lowmiss=sums(v-1,k-1)*a
    full=high(list(range(g)))
    localsum=(0,0,0)
    for j in range(g):localsum=add(localsum,high([j]))
    H,HC,HD=add(full,mul(localsum,M))
    F=L+H
    candidates={M}|{(M>>(i+1)<<(i+1))+(1<<i)-1 for i in range(z) if M>>i&1}
    maxomit={x for x in candidates if not any(x!=y and x&y==x for y in candidates)}
    assert len(maxomit)==(M+1).bit_count()
    removed=1+r*comb(v,k)*comb(b,e)
    D=F-removed-g*len(maxomit)
    removedW=removed-comb(v-1,k-1)*comb(b,e)
    afterC=L-lowmiss+HC-removedW
    afterD=L-lowmiss+HD-removedW-h*len(maxomit)
    B=sums(b-1,e)*(P+(a+1)**(r-1))+H
    assert 2*max(B,H)<F and 2*max(afterC,afterD)<D
    return dict(points=r*(v+b)+g*z,F=F,D=D,B=B,Z_upper=H,W_C_after=afterC,W_nonC_after=afterD,
                margin_first=F-2*max(B,H),margin_second=D-2*max(afterC,afterD))
if __name__=='__main__':
    for key,val in census().items():print(key,val)
