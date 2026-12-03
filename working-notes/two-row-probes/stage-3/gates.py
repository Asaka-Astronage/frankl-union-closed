"""Enumerate the tag construction and independently verify its limiting constants."""
from fractions import Fraction as Q
from itertools import product
from math import comb
from pair_check import check

def fibre(a,b,c,d,j,u,v):
    return [i for i,ok in enumerate((u or v, j or (a and b), j or (c and d), j or (a and c))) if ok]

def formula(m,L):
    r=Q(1,2**m)
    s=r*r
    q=2*s-s*s
    singleton=(1-q)*(1-s)*s*(1-r)**2
    fork=(1-q)*(s+(1-s)*r**4)
    tie=Q(comb(L-1,(L-1)//2),2**(L-1))
    return Q(1,2)+3*(1-s)*tie/(8*(2-s)), Q(1,4)-min(singleton,fork)/(4*q)

def distribution(m,L):
    probs=[Q(1,2**m)]*4+[Q(1,2**(2*m))]*3
    tie=Q(comb(L-1,(L-1)//2),2**(L-1))
    M=d=S=T=0
    freqs=[0]*7
    occurrences=[0]*4
    for state in product((0,1),repeat=7):
        mass=Q(1)
        for b,p in zip(state,probs):
            mass*=p if b else 1-p
        pat=fibre(*state)
        for j in pat: occurrences[j]+=mass
        M+=len(pat)*mass
        d+=(3 in pat)*mass
        S+=(pat==[3])*mass
        T+=(pat==[1,2,3])*mass
        # P(a tag bit = 1 | gate true) and complement by total probability
        for k,(b,p) in enumerate(zip(state,probs)):
            cond=(1+tie)/2 if b else (1-p*(1+tie))/(2*(1-p))
            freqs[k]+=len(pat)*mass*cond
    assert len(set(occurrences))==1
    return max(freqs)/M,(d-min(S,T))/M

def explicit():
    rows=[]
    for tag in range(1024):
        bits=[bool(tag>>i&1) for i in range(10)]
        pat=fibre(*bits[:4],bits[4] and bits[5],bits[6] and bits[7],bits[8] and bits[9])
        rows.extend(tag*4+x for x in pat)
    family=set(rows)
    assert all((a|b) in family for a in rows for b in rows)
    assert len({tuple(x for x in rows if x>>i&1) for i in range(12)})==12
    ret=check(rows,1,2)
    pmax=Q(max(sum(x>>i&1 for x in rows) for i in range(12)),len(rows))
    assert (pmax,Q(max(ret[1:3])-ret[3],len(rows)))==formula(1,1)
    print('explicit',len(rows),'pmax',pmax,'inertia',ret)

if __name__=='__main__':
    explicit()
    for m,L in [(1,1),(3,225),(4,1001),(8,10001)]:
        p,c=formula(m,L)
        assert (p,c)==distribution(m,L)
        print('m,L',m,L,'pmax',float(p),'positive certificate/M',float(c))
