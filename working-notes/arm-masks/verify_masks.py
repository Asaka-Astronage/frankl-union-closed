"""Finite tests for saturated rows, exact fair-cell repairs and matroid counts."""
from itertools import combinations,product
from math import comb
from random import Random

def put(seq):
    return sum(x<<(3*i) for i,x in enumerate(seq))

def punctured(t,r,marker):
    alphabet=[marker,marker|4]
    base={put(z) for z in product(alphabet,repeat=t)}
    for k in range(t):
        for z in product(alphabet,repeat=r):
            row=[0 if j==k else z[(j-(j>k))%r] for j in range(t)]
            base.add(put(row))
    return base

def seed_check(t,r,q,p):
    left=punctured(t,r,1);right=punctured(t,r,2)
    top=(1<<(3*t))-1
    mix={x|y for x in left for y in right}
    g=left|right|mix|{0}
    groups=[sum(7<<(3*j) for j in range(t) if j%q==i) for i in range(q)]
    seed=set(mix)
    masks={top^sum(I) for k in range(p+1) for I in combinations(groups,k)}
    for z in masks:seed.update(z|x for x in g)
    assert masks<=seed and not seed&(left|right)
    for z in seed:
        assert all(z|x in seed for x in (left|right|masks))
    for z in left: assert all(z|x in left for x in left)
    for z in right: assert all(z|x in right for x in right)
    assert all(sum((x>>i)&1 for arm in (left,right) for x in arm)==len(left)-2**r for i in range(3*t))
    print('frames, puncture-free groups, mask groups, chosen groups, arm, mixed, seed, centers',t,r,q,p,len(left),len(mix),len(seed),len(masks))

def repairs(q,p):
    # Real relative families of holes, saturated under intersection. Each group
    # has four points. The seed already has non-uniform hole degrees.
    n=q*4;top=(1<<n)-1
    groups=[15<<(4*i) for i in range(q)]
    holes={sum(group) for k in range(p+1) for group in combinations(groups,k)}
    holes.add(3);holes.add(1)
    ball={0}|{1<<i for i in range(n)}
    base=holes|ball
    assert all(x&y in base for x in base for y in base)
    rng=Random(n+p)
    for degree in range(4,12):
        for _ in range(300):
            d=[degree-sum(x>>i&1 for x in base) for i in range(n)]
            if min(d)<0 or sum(d)%2:continue
            edges=set()
            while max(d)>0:
                i=max(range(n),key=lambda v:(d[v],rng.random()))
                js=[j for j in range(n) if j!=i and d[j]>0 and (1<<i|1<<j) not in base]
                if len(js)<d[i]:break
                for j in sorted(js,key=lambda v:(d[v],rng.random()),reverse=True)[:d[i]]:
                    edges.add(1<<i|1<<j);d[j]-=1
                d[i]=0
            if any(d):continue
            h=base|edges
            # Extra pairs meet the planted holes in an existing pair, singleton or empty.
            assert all(x&y in h for x in h for y in h)
            v=[sum(x>>i&1 for x in h) for i in range(n)]
            assert set(v)=={degree}
            target=len(h)-2*degree
            assert target>0
            D=2*target
            assert all(4*(len(h)-z)-2*len(h)==D for z in v)
            print('exact masked repair, q,p,d,seed+ball,added pairs,target',q,p,n,len(base),len(edges),target)
            return
    raise AssertionError('could not realize degree target')

def independent(f,n):
    if 0 not in f:return False
    for x in f:
        for i in range(n):
            if x>>i&1 and x^(1<<i) not in f:return False
    for x in f:
        for y in f:
            if x.bit_count()<y.bit_count() and not any(x|1<<i in f for i in range(n) if (y&~x)>>i&1):return False
    return True

def matroids():
    checks=0
    for n in range(1,5):
        mats=[]
        for m in range(1,1<<(1<<n),2):
            f={x for x in range(1<<n) if m>>x&1}
            if independent(f,n):mats.append(f)
        for q,p in ((2,1),(3,1),(3,2),(4,3)):
            # Every assignment of points to groups, including empty groups as
            # can occur after projection; equal-size groups are unnecessary.
            for lab in product(range(q),repeat=n):
                masks={sum(1<<j for j,a in enumerate(lab) if a in I) for I in combinations(range(q),p)}
                for f in mats:
                    if masks<=f:
                        assert len(f)**q*p**(p*n)>=(p+q)**(p*n)
                        checks+=1
        print('cover search n, matroids',n,len(mats))
    print('admissible labelled group-cover matroid cases',checks)
    assert 5**7>2**16 # log2(5/2)>9/7.
    print('cubic loss strictly above one sixth, integer comparison passed')

if __name__=='__main__':
    for args in ((3,1,3,1),(3,2,3,2),(4,2,2,1),(4,2,4,3),(6,2,3,2)):
        seed_check(*args)
    for q,p in ((2,1),(3,1),(3,2),(4,2),(4,3)): repairs(q,p)
    matroids()
