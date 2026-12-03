"""Independent finite checks for rectangles, holes, and the one-blank lift."""
from collections import Counter
from itertools import combinations, product
from math import isqrt
from operator import and_, or_
from random import Random
rng=Random(71007)

def grid(q):
    A=[sum(((x>>i)&1)<<(q*i+j) for i in range(q) for j in range(q)) for x in range(2**q)]
    B=[sum(((y>>j)&1)<<(q*i+j) for i in range(q) for j in range(q)) for y in range(2**q)]
    assert all(sum((x>>i)&1 for x in A+B)==len(A) for i in range(q*q))
    for U in [A,B]:
        assert {x|y for x in U for y in U}==set(U)
    return A,B

def slices(U,V,a,c):
    counts=[]
    for op in (and_,or_):
        table=Counter(op(x[0],y[0]) for x in set(U) for y in set(V))
        groups=Counter((x[0],y[0]) for x in U for y in V)
        images=Counter(op(x,y) for x,y in groups)
        support={(op(x,y),op(p,q)) for x,p in U for y,q in V}
        assert len(support)>=len(table)
        counts.append((len(support),max(images.values())))
    (I,hi),(J,hj)=counts
    assert I*hi*c>=len(U)*len(V)
    assert I*J*hi*hj*a*a>=(len(U)*len(V))**2

def check_slices():
    tests=0
    # Exhaust every nonempty rectangle on two grid letters times a two-letter base.
    A,B=grid(1)
    rows=list(product(A,[1,3]));cols=list(product(B,[2,3]))
    for i,j in product(range(1,16),repeat=2):
        slices([x for z,x in enumerate(rows) if i>>z&1],
               [x for z,x in enumerate(cols) if j>>z&1],2,1)
        tests+=1
    for q in (2,3,4):
        A,B=grid(q)
        # This base has a compressed join and is intentionally not balanced.
        P,Q=[4,6,7],[1,3,7]
        c=len({x|y for x in P for y in Q})
        rows=list(product(A,P));cols=list(product(B,Q))
        for _ in range(60):
            slices(rng.sample(rows,rng.randrange(1,len(rows)+1)),rng.sample(cols,rng.randrange(1,len(cols)+1)),3,c)
            tests+=1
    print('rectangles exhaust/random:',225,tests-225)
    A,B=grid(2)
    count=0
    for op,exception in [(and_,0),(or_,3)]:
        out=Counter()
        for z in product(range(4),repeat=3):
            if z.count(exception)>1:continue
            for w in product(range(4),repeat=3):
                if w.count(exception)>1:continue
                out[tuple(op(A[i],B[j]) for i,j in zip(z,w))]+=1
        assert max(out.values())<=7**2
        print('length three restricted inverse max / bound:',max(out.values()),7**2)
        count+=len(out)
    print('observed word images for both outputs:',count)

def holes(w):
    l=(isqrt(8*w+1)-1)//2
    e=w-l*(l+1)//2
    n=8*(l+1)
    H={sum(1<<((i+j)%n) for j in range(k)) for k in range(1,l+1) for i in range(n)}
    for delta in range(2,2+e//2):
        H.update((1<<i)|(1<<((i+delta)%n)) for i in range(n))
    if e%2:H.update((1<<i)|(1<<(i+n//2)) for i in range(n//2))
    assert len(H)==n*l+n*e//2
    assert all(sum(h>>i&1 for h in H)==w for i in range(n))
    return n,H

def check_holes():
    for w in list(range(1,100))+[170,510]:
        n,H=holes(w)
        assert max(z.bit_count() for z in H)<n
        if w<=32:
            assert all(not (x&y) or (x&y) in H for x in H for y in H)
        else:
            for _ in range(200):
                x,y=rng.choices(sorted(H),k=2)
                assert not (x&y) or (x&y) in H
    # Actual integers on a nonclosed old matrix. The old top is included.
    p=18
    old=set([0,(1<<p)-1])
    for k in (1,2,3):
        old.update(sum(1<<i for i in cut) for cut in combinations(range(p),k))
    old.remove(1)
    ds=[len(old)-2*sum(x>>i&1 for x in old) for i in range(p)]
    target=max(ds)+2; pivot=ds.index(max(ds))
    groups=[]; joined_holes=set(); pos=0
    for i in [j for j in range(p) if j!=pivot]+[pivot]:
        w=(target-ds[i])//2
        if i==pivot:
            n=target-len(joined_holes); assert n>=2 and w==1
            H={1<<j for j in range(n)}
        else:n,H=holes(w)
        groups.append((i,((1<<n)-1)<<pos))
        joined_holes.update(z<<pos for z in H);pos+=n
    top=(1<<pos)-1
    old2={sum(mask for i,mask in groups if x>>i&1) for x in old}
    new={top^h for h in joined_holes}
    assert len(new)==target and not old2&new
    F=old2|new
    assert all(2*sum(x>>i&1 for x in F)==len(F) for i in range(pos))
    assert all((x|y) in F for x in new for y in F)
    print('uniform hole degrees: 1..99,170,510')
    print('old rows, deficit range, new rows, physical points, common degree (old not closed):',
          len(old),min(ds),max(ds),len(new),pos,len(F)//2)

def blank(t,a,b):
    # One varying data bit per letter and opposite fixed tags.
    def words(alpha):
        out=set(product(alpha,repeat=t))
        for j in range(t):
            for x in alpha:out.add(tuple(0 if j==i else x for i in range(t)))
        return {sum(x<<(3*i) for i,x in enumerate(word)) for word in out}
    P,Q=words(a),words(b)
    M={x|y for x in P for y in Q}; F=P|Q|M
    assert not (P&Q or P&M or Q&M)
    assert all((x|y) in F for x in F for y in F)
    for i in range(3*t):
        assert sum((x>>i)&1 for x in P|Q)==2**t+(t-1)*2
    assert all((x&3)!=3 for x in P|Q)
    print('genuine balanced one-blank construction t,pure size,mixed size:',t,len(P),len(M))

if __name__=='__main__':
    for q in range(1,5):
        A,B=grid(q)
        print('grid q,size,join,meet:',q,len(A),len({x|y for x in A for y in B}),len({x&y for x in A for y in B}))
    check_slices()
    blank(3,(1,5),(2,6))
    check_holes()
    from fractions import Fraction as Q
    for D in (100,300,1000):
        # Integer alphabet sizes used only to audit the exponent arithmetic.
        d=Q(1,D); r=Q(1,3)-d; v=4*d
        seed_bits=3*D; grid_bits=int(seed_bits*v)
        loss=Q(4*(grid_bits+1),2**grid_bits*(seed_bits+grid_bits))
        j=(1-r+2*v)/(1+v)
        i=(1+r+2*v)/(1+v)-loss
        slack=2*v/(1+v)-2*loss
        assert i>Q(4,3) and j<1 and slack>0
        print('formal 1/d,join exponent,meet > 4/3,AD gain positive:',D,j,i>Q(4,3),slack>0)
    for G in range(3,101):
        R=Q(1,G)
        assert (1+3*R)/(1+R)==1+Q(2,G+1)
