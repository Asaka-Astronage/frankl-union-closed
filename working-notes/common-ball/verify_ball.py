from itertools import combinations, product
from random import Random
from fractions import Fraction
from collections import Counter
from math import comb

def bitset(items): return sum(1<<i for i in items)

def typical_rectangles():
    left=(14,93,43,39,95,47,479,4031,127,511,4095)
    right=(2048,1792,3072,2752,1968,3840,3776,4016,4032,4080,4095)
    top=4095
    assert all(x|y in A for A in (left,right) for x in A for y in A)
    assert all(sum(x>>i&1 for x in left+right)==11 for i in range(12))
    assert not {top^x for x in left}&set(right)
    for t in (1,2,3):
        # Exact average cutoffs can have no word at the very first length.
        keep=[]
        for alphabet in (left,right):
            total=sum(x.bit_count() for x in alphabet)
            keep.append([w for w in product(alphabet,repeat=t) if 8*abs(11*sum(x.bit_count() for x in w)-t*total)<=11*t])
        counts=Counter(sum((top^(x|y)).bit_count() for x,y in zip(w,v)) for w in keep[0] for v in keep[1])
        assert not counts or 8*min(counts)>=t
        print('typical rectangle blocks,sides,pairs,min holes',t,*map(len,keep),sum(counts.values()),min(counts,default=None))
    rng=Random(99)
    checked=0
    for _ in range(1000):
        t=64
        w=rng.choices(left,k=t)
        v=rng.choices(right,k=t)
        if any(8*abs(11*sum(x.bit_count() for x in a)-t*sum(x.bit_count() for x in alphabet))>11*t for a,alphabet in ((w,left),(v,right))): continue
        assert 8*sum((top^(x|y)).bit_count() for x,y in zip(w,v))>=t
        checked+=1
    print('random retained pairs at length 64',checked)

def layer(d,k): return {bitset(c) for c in combinations(range(d),k)}

def boundary(d,high_count,seed):
    # Construct a completed family first, and independently recover all
    # required corrections from the initial common family and its target.
    rng=Random(seed)
    old={0,(1<<5)-1,(1<<8)-1}
    ball=layer(d,0)|layer(d,1)
    triples={7<<(3*i) for i in range(high_count)}
    shadows={s^(1<<i) for s in triples for i in range(d) if s>>i&1}
    fixed=old|ball|triples|shadows
    for z in range(5,12):
        need=[z-sum(h>>i&1 for h in fixed) for i in range(d)]
        if min(need)<0 or sum(need)%2: continue
        for _ in range(200):
            deg=need.copy()
            edges=set()
            while max(deg)>0:
                i=max(range(d),key=lambda j:(deg[j],rng.random()))
                options=[j for j in range(d) if j!=i and deg[j]>0 and (1<<i|1<<j) not in shadows]
                if len(options)<deg[i]: break
                for j in sorted(options,key=lambda j:(deg[j],rng.random()),reverse=True)[:deg[i]]:
                    edges.add(1<<i|1<<j)
                    deg[j]-=1
                deg[i]=0
            if any(deg): continue
            complete=fixed|edges
            target=len(complete)-2*z
            if target<=0 or target%2: break
            assert all(sum(h>>i&1 for h in complete)==z for i in range(d))
            assert all((x&y) in complete for x in complete for y in complete)
            base=old|ball
            residual=[target-len(base)+2*sum(h>>i&1 for h in base) for i in range(d)]
            a=d//2-2
            S=sum(residual)//2
            J=(S+a-1)//a
            J+=(residual[0]-J)%2
            y=a*J-S
            assert (y,J-y)==(len(triples),len(edges|shadows))
            predicted=[(J-di)//2 for di in residual]
            assert predicted==[sum(h>>i&1 for h in complete-base) for i in range(d)]
            D=2*target
            s=D+173
            assert all(s-D+4*(len(complete)-w)==s+2*len(complete) for w in [z]*d)
            print('two-layer repair d,upper holes,lower holes,target,D',d,y,J-y,target,D)
            return True
    return False

if __name__=='__main__':
    typical_rectangles()
    success=sum(boundary(d,y,d+y) for d in (12,14,16,18,20) for y in (0,1,2,3) if 3*y<d)
    assert success>=3
    print('completed distinct exact repairs',success)
