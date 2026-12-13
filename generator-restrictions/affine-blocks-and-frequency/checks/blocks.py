"""Independent exact check on four binary coordinates, plus a larger test.
Proof of (F1) is in FRANKL.md. This is a finite check, not that proof.
"""
from functools import lru_cache
from collections import Counter
from itertools import product
from math import prod
from fractions import Fraction as Q
import sys
if not __debug__:sys.exit('Use Python without -O')

def tuples(mask):
    while mask:
        i=mask&-mask
        yield i.bit_length()-1
        mask-=i

def uniform(rows,n):
    return tuple(sum((r>>i)&1 for r in rows) for i in range(n))

def interval(rows,mask):
    for y in rows:
        for x in rows:
            if (x&y)!=x:continue
            for z in rows:
                if y&z==y and not mask>>(x|(z&~y))&1:return False
    return True

def affine(rows,mask):
    # translate by a chosen element to test linear closure
    if len(rows)&(len(rows)-1):return False
    v=rows[0]
    return all(mask>>(x^y^v)&1 for x in rows for y in rows)

def log_products(rows,order):
    t=len(rows)**len(rows)
    key=0;out=[]
    for i in order:
        key|=1<<i
        b=Counter(r&key for r in rows)
        m=prod(k**k for k in b.values())
        out.append(Q(t,m))
        t=m
    assert t==1
    return tuple(out)

@lru_cache(maxsize=150000)
def d_info(rows,order):
    return log_products(rows,order)

def compare(D,U,d,u,n):
    # The least favorable tie order has the d_i ascending inside each tie.
    order=tuple(sorted(range(n),key=lambda i:(-u[i],d[i])))
    a=log_products(U,order)
    b=d_info(D,order)
    ratio=Q(1)
    for i,left,right in zip(order,a,b):
        ratio*=left**d[i]/right**(len(U)-u[i])
    assert ratio>=1,(D,U,d,u,order)
    return int(ratio==1)

def main():
    n=4
    fixed=[]
    for mask in range(1,1<<(1<<n)):
        rows=tuple(tuples(mask))
        if all(mask>>(x|y)&1 for x in rows for y in rows):
            freq=uniform(rows,n)
            classes={}
            for i in range(n):
                t=sum((1<<j) for j,r in enumerate(rows) if r>>i&1)
                if t:classes[t]=classes.get(t,0)|(1<<i)
            active=sum(1<<k for k in classes.values())
            fixed.append((mask,rows,freq,active))
    assert len(fixed)==4959
    @lru_cache(maxsize=None)
    def valid(s):
        return tuple((d,v,a) for m,d,v,a in fixed if not m&~s)
    totals=Counter()
    for m in range(1,1<<(1<<n)):
        U=tuple(tuples(m))
        u=uniform(U,n)
        s=sum(1<<a for a in range(1<<n) if all(m>>(x|a)&1 for x in U))
        lin=affine(U,m)
        inter=interval(U,m)
        assert not lin or inter
        for D,d,a in valid(s):
            good=not a&~s
            assert not inter or good
            totals['all']+=1
            totals['affine']+=lin
            totals['interval']+=inter
            totals['block']+=good
            if inter:
                totals['equal']+=compare(D,U,d,u,n)
    assert totals['all']==4393461
    print('All ordered family pairs D,U on four labeled coordinates, including unused coordinates.')
    print('Block = all active D blocks can be added to U. Interval and affine refer to U.')
    print('Equality is tested on interval pairs using a least favorable order of tied coordinates.')
    print(dict(totals))
    # U is an affine parity code on each of three 4-bit blocks.
    # D is neither a chain nor a product over its individual blocks.
    even=[x for x in range(16) if x.bit_count()%2==0]
    U=tuple(x+16*y+256*z for x,y,z in product(even,repeat=3))
    D=(0,255,3855,4080,4095)
    assert all(x|y in D for x in D for y in D)
    assert all(x|y in U for x in D for y in U)
    assert compare(D,U,uniform(D,12),uniform(U,12),12)==0
    print('12 coordinates, |U|=512, |D|=5, strict (F1).')
    # Log support count really fails to be submodular even for a union-closed family.
    W=(0,1,3,5,7)
    assert all(x|y in W for x in W for y in W)
    size=lambda s:len({x&s for x in W})
    assert size(3)*size(5)==9<10==size(1)*size(7)
    print('PASS. All comparisons use integers.')
if __name__=='__main__':main()
