"""Exact checks for finite cyclic ball envelopes, including centers outside the family."""
from collections import Counter
from itertools import combinations
from functools import reduce
from operator import or_
from random import Random
from os import getloadavg
from time import sleep


def rot(d,x,i):
    return ((x<<i)|(x>>(d-i)))&((1<<d)-1)


def all_cyclic(d):
    orbs={tuple(sorted({rot(d,x,i) for i in range(d)})) for x in range(1<<d)}
    orbs=sorted(orbs)
    for i in range(1,1<<len(orbs)):
        f=set().union(*(set(o) for j,o in enumerate(orbs) if i>>j&1))
        if all(x|y in f for x in f for y in f):
            yield f


def check(d,f,c,r):
    m=len(f)
    orbit={rot(d,c,i) for i in range(d)}
    balls={z:{x for x in f if (x^z).bit_count()<=r} for z in orbit}
    a=len(balls[c])
    if not a:return False
    remaining=orbit.copy()
    parts=[]
    while remaining:
        vertices={remaining.pop()}
        while True:
            new={z for z in remaining if any((z^u).bit_count()<=2*r for u in vertices)}
            if not new:break
            vertices.update(new)
            remaining-=new
        parts.append(vertices)
    t=len(parts)
    assert t*a<=m
    masks=[]
    for vertices in parts:
        v=next(iter(vertices))
        diameter=max((v^z).bit_count() for z in vertices)
        assert diameter*a<=4*m*r
        active=set().union(*(balls[z] for z in vertices))
        mask=reduce(or_,active,0)
        extra=(mask&~v).bit_count()
        assert 2**extra<=(m+1)**(r+diameter)
        masks.append(mask)
    p=masks[0].bit_count()
    b=sum(x&~masks[0]==0 for x in f)
    assert all(y.bit_count()==p and sum(x&~y==0 for x in f)==b for y in masks)
    assert b>=a and m**(d*t)>=b**(2*(d-p)*t+d)
    return True


if __name__=='__main__':
    for d in range(2,7):
        fs=list(all_cyclic(d))
        count=0
        for f in fs:
            while getloadavg()[0]>18:sleep(10)
            for c in range(1<<d):
                if c!=min(rot(d,c,j) for j in range(d)):continue
                for r in range(d+1):
                    count+=check(d,f,c,r)
        print('cyclic families, center-orbit/radius instances',d,len(fs),count,flush=True)
    rng=Random(301000)
    for d in (8,12,16,24):
        count=0
        for j in range(30):
            while getloadavg()[0]>18:sleep(10)
            high=((1<<d)-1)^sum(1<<i for i in rng.sample(range(d),rng.randint(1,5)))
            f={rot(d,high,k) for k in range(d)}
            for x in list(f):f.update(x|y for y in list(f))
            for c in list(sorted(f))[:8]:
                for r in (0,1,2,3):count+=check(d,f,c,r)
        print('cyclic generated families and radii',d,count,flush=True)
