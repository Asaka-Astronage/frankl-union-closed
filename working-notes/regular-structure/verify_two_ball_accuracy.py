"""Exact checks of support defects, dilution, upper closures and frequency preservation."""
from fractions import Fraction as F
from itertools import product
from random import Random

from entropy_intervals import log_bounds
from search_block_entropy import supports


def freq(rows,i):
    return F(sum(x >> i & 1 for x in rows),len(rows))


rng=Random(75750)
tried=0
for dim in (1,2,3,4):
    fs=supports(dim)
    for _ in range(450):
        rows=rng.choice(fs)[0]
        x,y=rng.choice(rows),rng.choice(rows)
        r=rng.randrange(dim+1)
        lball={z for z in rows if (z^x).bit_count() <= r}
        rball={z for z in rows if (z^y).bit_count() <= r}
        a={z for z in rows if any(t&z==t for t in lball)}
        b={z for z in rows if any(t&z==t for t in rball)}
        meet=a&b
        assert meet=={s|t for s in a for t in b}
        k=F(len(meet),len(rows))
        s=F(len(set(rows)-a-b),len(rows))
        mu=F(len(set(rows)-lball-rball),len(rows))
        assert s<=mu
        delta=max(F(0),max(freq(rows,i) for i in range(dim))-F(1,2))
        w=F(len(a),len(a)+len(b))
        p=max(w*freq(a,i)+(1-w)*freq(b,i) for i in range(dim))
        assert p <= (F(1,2)+delta+k)/(1-s+k)
        d=max(F(0),1-1/(2*p)) if p else F(0)
        assert (1-d)*p<=F(1,2)
        parents=[a,b,{0}]; law=[(1-d)*w,(1-d)*(1-w),d]
        # Compare coefficients before taking arbitrary logarithms.
        co={}
        for block,v in zip(parents,law):
            co[len(block)]=co.get(len(block),0)+v
        for (left,u),(right,v) in product(zip(parents,law),repeat=2):
            j=len({x|y for x in left for y in right})
            co[j]=co.get(j,0)-u*v
        expect={}
        for size,weight in ((len(a),1),(len(b),1),(len(meet),-2)):
            expect[size]=expect.get(size,0)+(1-d)**2*w*(1-w)*weight
        for size,v in ((len(a),w),(len(b),1-w)):
            expect[size]=expect.get(size,0)-d*(1-d)*v
        assert all(co.get(j,0)==expect.get(j,0) for j in (set(co)|set(expect))-{1})
        tried+=1
print("finite choices of two balls, upper closures and exact empty-parent dilution identities:",tried)

from math import comb
# Exact grouped orbit increments for several cyclic grounds; check both strict crossing and row cost.
crossings = 0
for m in range(4, 15):
    seen = set()
    moves = []
    for z in sorted(range(1, 1<<m),key=int.bit_count):
        j=z.bit_count()
        if j>m//2:break
        if z in seen:continue
        cyc={((z<<t)|(z>>(m-t)))&((1<<m)-1) for t in range(m)}
        seen.update(cyc)
        rows=2*len(cyc)
        inc=rows*(m-j)//m
        assert inc*m==rows*(m-j) and rows/2<=inc<=2*m
        moves.append((rows,inc))
    for deficit in range(0,min(1500,sum(i for _,i in moves))):
        count=total=0
        for rows,inc in moves:
            total+=inc
            count+=rows
            if total>deficit:break
        assert 0<total-deficit<=2*m and count<=2*deficit+4*m
        crossings+=1
print("two-layer regular increments at first strictly positive signed degree:",crossings)
