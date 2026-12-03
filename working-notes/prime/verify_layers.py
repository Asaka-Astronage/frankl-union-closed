"""Exact checks for the degree repair with layers and its co-doubleton obstruction."""
from itertools import combinations, product
from collections import Counter
from math import comb
from random import Random

def mask(xs):
    return sum(1<<x for x in xs)

def orbits(n, j):
    seen=set()
    for c in combinations(range(n),j):
        if c in seen:
            continue
        orbit={tuple(sorted((i+s)%n for i in c)) for s in range(n)}
        seen.update(orbit)
        yield sorted(orbit)

def holes(n,L,delta):
    assert L%42==0
    score=3*n*L-14
    assert score<=delta
    layers=[]
    for j in range(2,n+1):
        done=False
        for orbit in orbits(n,j):
            inc=len(orbit)*L-2*(len(orbit)*j//n)
            if score+inc>delta:
                done=True
                break
            score+=inc
            layers.extend(orbit)
        if done:break
    switches=delta-score
    assert 0<=switches<=n*L
    bank={tuple([i]) for i in range(n*L)}
    counter=0
    for i,unit in product(range(n),range(0,L,42)):
        for slope,shift in product(range(6),range(7)):
            line=[i*L+unit+7*a+(shift+slope*a)%7 for a in range(6)]
            sets=zip(line[:3],line[3:]) if counter<switches else (line[:3],line[3:])
            bank.update(tuple(sorted(s)) for s in sets)
            counter+=1
    bank.update(tuple(i*L+a for i in c) for c in layers for a in range(L))
    degrees=Counter(i for hole in bank for i in hole)
    assert len(degrees)==n*L and len(set(degrees.values()))==1
    v=degrees[0]
    assert len(bank)-2*v==delta
    pair_max=max(Counter(pair for hole in bank for pair in combinations(hole,2)).values())
    jfull=max((j for j in range(2,n+1) if sum(len(c)==j for c in layers)==comb(n,j)),default=1)
    if jfull>=2:
        assert v-pair_max>=comb(n-2,jfull-1)
    return bank,v,jfull,switches,2*(v-pair_max)

def validate(n,L,delta,old=None):
    bank,v,j,r,sep=holes(n,L,delta)
    hm={mask(c) for c in bank}|{0}
    if len(hm)<3700:
        assert all(x&y in hm for x,y in combinations(hm,2))
    else:
        rng=Random(delta)
        vals=sorted(hm)
        assert all((rng.choice(vals)&rng.choice(vals)) in hm for _ in range(50000))
    if old is None:
        # Complete old cube. Its complements are unions of full blocks.
        for c in bank:
            if len(c)>1 and len({x//L for x in c})>1:
                for j0 in range(1<<len(c)):
                    assert mask(x for a,x in enumerate(c) if j0>>a&1) in hm
    else:
        count,freq,common=old
        assert 2*(freq+len(bank)-v)==count+len(bank)
        print('degree-only example: rows,points,frequency,tag joint range',
              count+len(bank),n*L,(count+len(bank))//2,(common+delta,common+len(bank)))
    print('n,L,delta,J,v,last complete layer,switches,min added-column distance',n,L,delta,len(bank),v,j,r,sep)

def projection_census():
    n,L=3,4
    blocks=[((1<<L)-1)<<(i*L) for i in range(n)]
    top=(1<<(n*L))-1
    old={sum(blocks[i] for i in range(n) if subset>>i&1) for subset in range(1<<n)}
    allowed=set(old)
    for block in blocks:
        h=block
        while h:
            allowed.add(h)
            h=(h-1)&block
    for a in range(L):
        allowed.update(mask(i*L+a for i in range(n) if s>>i&1) for s in range(1<<n))
    family={top^h for h in allowed}
    assert all(x|y in family for x,y in combinations(family,2))
    for name,f in [('full',family),('non00',{x for x in family if x & (1|1<<L)})]:
        good=bad=cuts=0
        for s in range(1,top+1):
            if name=='non00' and s&(1|1<<L):
                continue
            if sum((s&block).bit_count()>=3 for block in blocks)<2:
                continue
            p={s&x for x in f}
            # First test the absent co-doubletons directly, then every product cut.
            assert all(s^(1<<i) in p for i in range(n*L) if s>>i&1)
            vertices=[i for i in range(n*L) if s>>i&1]
            for i,j in combinations(vertices,2):
                if i//L!=j//L and i%L!=j%L and max((s&blocks[a//L]).bit_count() for a in (i,j))>=2:
                    assert (s^(1<<i)^(1<<j)) not in p
            good+=1
            part=(s-1)&s
            while part:
                if part&(s&-s):
                    cuts+=1
                    bad += len({x&part for x in p})*len({x&(s^part) for x in p})==len(p)
                part=(part-1)&s
        assert not bad
        print('actual UC model, projections,cuts,products',name,good,cuts,bad)

if __name__=='__main__':
    for L in (42,84):
        n=5
        for extra in (0,1,31,117,L*n-1,2*L*n+19):
            validate(n,L,3*n*L-14+extra)
    n,k=19,6
    N,f,h=comb(n,k)+1,comb(n-1,k-1)+1,comb(n-2,k-2)+1
    validate(n,42,N-2*f,(N,f,h))
    projection_census()
