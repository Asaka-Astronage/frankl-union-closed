"""Exact permutation frequencies and actual product arms for the transfer."""
from fractions import Fraction as F
from itertools import combinations,permutations,product
from math import comb, factorial
from random import Random


def counts(u,e,q):
    r=2*u+e
    v=F(comb(e,q),comb(r,q))
    # Neither type or exactly one type.
    w=1-F(2*comb(u+e,q)-comb(e,q),comb(r,q))
    d=F(e,r)
    assert d>v and w/(d-v)>=F(u,e)
    return v,w


def explicit():
    u=e=1;r=3
    states=[{1,3},{2,3},{0}]
    labels=list(permutations(range(3)))
    p=[]
    for i in range(r):
        choices=[states[z[i]] for z in labels]
        p.append({sum(x<<(2*k) for k,x in enumerate(v)) for v in product(*choices)})
    assert len(set(map(len,p)))==1 and len(p[0])==16
    allrows=set()
    for q in range(1,r+1):
        for js in combinations(range(r),q):
            cur={0}
            for i in js:cur={x|y for x in cur for y in p[i]}
            allrows|=cur
            if q>=2:
                v,w=counts(u,e,q)
                assert len(cur)==2**int((1-v-w)*len(labels))
    assert all(x|y in allrows for x in allrows for y in allrows)
    return len(allrows)


if __name__=='__main__':
    ct=0
    for u in range(1,31):
        for e in range(1,31):
            for q in range(2,2*u+e+1):
                counts(u,e,q);ct+=1
    for u,e in ((1,1),(1,2),(2,1),(2,2),(3,1)):
        r=2*u+e
        cols=list(permutations([0]*u+[1]*u+[2]*e))
        for q in range(2,r+1):
            for js in combinations(range(r),q):
                cs=[{c[i] for i in js} for c in cols]
                v,w=counts(u,e,q)
                assert v==F(sum(c=={2} for c in cs),len(cols))
                assert w==F(sum({0,1}<=c for c in cs),len(cols))
    assert F(1,2)*(1-F(1,7))==F(3,7)
    print('finite inequalities for all u,e<=30 and q>=2:',ct)
    print('all multisymbol permutations checked through r=7 for listed compositions')
    print('explicit full 3-arm product closure, number of rows:',explicit())
