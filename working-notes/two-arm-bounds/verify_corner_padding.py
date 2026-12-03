"""Exact finite checks of uniform old and tag incidences in the high-row padding."""
from itertools import product
from math import comb
from fractions import Fraction as F


def submasks(v):
    z=v
    while True:
        yield z
        if not z:return
        z=(z-1)&v


def cyclic_bank(bits,rank):
    return {s for s in range(1<<bits) if s.bit_count()<=rank}


def tables(t,d,per,rank,full_check):
    tagbits=4*t
    alltags=(1<<tagbits)-1
    alld=(1<<(d*per))-1
    cells=[((1<<t)-1)<<(a*t) for a in range(4)]
    corner=[alltags^v for v in cells]
    little=cyclic_bank(per,rank)
    K={sum(z<<(per*i) for i,z in enumerate(w)) for w in product(little,repeat=d)}
    L={z<<(per*i) for i in range(d) for z in little}
    # Rows encoded as (tag trace, OLD HOLE). Joins intersect old holes.
    rows={(tag,z) for tag in corner+[alltags] for z in K}
    rows.update((alltags^(1<<i),z) for i in range(tagbits) for z in L)
    joins=lambda a,b:(a[0]|b[0],a[1]&b[1])
    if full_check:
        assert all(joins(x,y) in rows for x in rows for y in rows)
    else:
        # Disjoint fibre check: if any fibre has the small-tag trace, the
        # resulting hole stays in L or the full-tag K. Otherwise it stays in K.
        fibres={a:{z for tag,z in rows if tag==a} for a in {tag for tag,z in rows}}
        for x,U in fibres.items():
            for y,V in fibres.items():
                Z=fibres[x|y]
                assert (U<=Z or V<=Z) and (Z==K or Z==L)
    # Interactions with each horizontal tag or defective vertical tag: if
    # the result is a full-minus-one tag, the vertical hole uses one species.
    hh=(cells[0]|cells[1],cells[2]|cells[3])
    vv=(cells[0]|cells[2],cells[1]|cells[3])
    for tag,z in rows:
        for h in hh:
            dest=tag|h
            for w in [z,0]:assert (dest,w) in rows
        for base in vv:
            targets=[base]+[base^(1<<i) for i in range(tagbits) if base>>i&1]
            for v in targets:
                for i in range(d):
                    w=z&(((1<<per)-1)<<(i*per))
                    assert (tag|v,w) in rows
    tagholes={sum(not((tag>>i)&1) for tag,z in rows) for i in range(tagbits)}
    oldholes={sum(bool(z>>j&1) for tag,z in rows) for j in range(d*per)}
    assert tagholes=={len(K)+len(L)}
    e=sum(z&1 for z in K)
    g=sum(z&1 for z in L)
    assert oldholes=={5*e+tagbits*g}
    print('t,d,width,k; K,L; palette size; omissions per tag and old point',
          t,d,per,rank,len(K),len(L),len(rows),tagholes.pop(),oldholes.pop())


def asymptotic_rate():
    # Rational representative rates after suppressing the pointwise incidence
    # spread. The old-layer baseline from the 4-copy step costs at most 3^k.
    for v,tau,h0,d in [(F(7,10),F(33,100),F(699,1000),80),
                        (F(16,25),F(9,25),F(6399,10000),120),
                        (F(3,4),F(1,25),F(2,3),32)]:
        lam=(max(h0,tau*d/(d-1))+v)/2
        e=(lam-h0)/10
        assert h0+2*e<lam<v and tau+lam/d<lam
    print('strict rational rate chains for 3 symmetric padding profiles')


if __name__=='__main__':
    tables(2,3,2,1,True)
    tables(2,4,2,1,True)
    tables(3,4,3,1,False)
    tables(2,3,6,1,False)
    asymptotic_rate()
