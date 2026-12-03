"""Exact structural and arithmetic checks, including tests that drop one infeasible premise."""
from itertools import combinations
from math import comb
from random import Random
from verify_intersect import closed, common


def clone(x,n,r):
    return sum(((1<<r)-1) << (r*i) for i in range(n) if x>>i&1)


def hole_orbits(n,j):
    remaining={sum(1<<i for i in S) for S in combinations(range(n),j)}
    allbits=(1<<n)-1
    while remaining:
        x=min(remaining)
        orbit={(x<<i | x>>(n-i)) & allbits for i in range(n)}
        remaining-=orbit
        yield orbit


def balanced_edges(old, guard, gap):
    assert guard%2==0
    used=gap+guard
    rest=old-used
    assert rest>guard
    for x in range(used):
        for y in range(old,old+guard):
            yield (1<<x)|(1<<y)
    for x in range(rest):
        for j in range(1,guard//2+1):
            yield (1<<(used+x))|(1<<(used+(x+j)%rest))


def physical(n,guard_n,g,h,r):
    all_old=(1<<(2*n))-1
    input_f={x | (x<<n) for x in range(1<<n)}
    M=len(input_f)
    f=M//2
    assert closed(g) and closed(h) and g<=h and common(h,r)
    def deg(fam):
        d={sum(x>>i&1 for x in fam) for i in range(guard_n)}
        assert len(d)==1
        return d.pop()
    dg,dh=deg(g),deg(h)
    holes={0}
    gap=(M-1)*dg+dh-((f-1)*len(g)+len(h))
    assert gap>=0
    stop=False
    for j in range(1,n+1):
        for orbit in hole_orbits(n,j):
            inc=2*len(orbit)*(len(h)-dh)-len(h)*(len(orbit)*j//n)
            if inc>gap:
                stop=True
                break
            holes.update(orbit)
            holes.update(x<<n for x in orbit)
            gap-=inc
        if stop:
            break
    cap={all_old^z for z in holes}
    assert cap & input_f=={all_old}
    raw={(x<<(guard_n))|z for x in input_f for z in g}
    raw|={(x<<guard_n)|z for x in cap for z in h}
    assert closed(raw)
    degrees=[sum(x>>i&1 for x in raw) for i in range(2*n+guard_n)]
    assert len(set(degrees[:guard_n]))==len(set(degrees[guard_n:]))==1
    assert degrees[0]-degrees[-1]==gap
    assert len(raw)-2*degrees[0]==(M-1)*(len(g)-2*dg)+len(cap)*(len(h)-2*dh)
    guardcopies=max(4,2*r)
    s=guard_n*guardcopies
    oldcopies=max(3,(gap+2*s+1)//(2*n)+1)
    N=2*n*oldcopies
    top=(1<<(N+s))-1
    mask=(1<<guard_n)-1
    final={clone(x>>guard_n,2*n,oldcopies)|(clone(x&mask,guard_n,guardcopies)<<N) for x in raw}
    holes2={1<<i for i in range(N+s)}
    holes2.update(balanced_edges(N,s,gap))
    extra={top^z for z in holes2}
    assert final.isdisjoint(extra)
    final|=extra
    d={sum(x>>i&1 for x in final) for i in range(N+s)}
    assert len(d)==1
    assert common({x>>N for x in final},r)
    assert closed(final) and all(top^(1<<i) in final for i in range(N+s))
    print('physical toy: n0, guard0, r, cap, raw, gap, final n, rows, common degree, tested ordered unions',
          n,guard_n,r,len(cap),len(raw),gap,N+s,len(final),d.pop(),len(final)**2)


def formal():
    # Formal degree data (M,f) and catalog counts; no putative Frankl witness is used.
    rng=Random(1201)
    for t in range(400):
        n=rng.randrange(12,51)
        m=2*n**3
        delta=2*rng.randrange(n*n,2*n*n)
        g=2*rng.randrange(2,8)
        h=g+2*rng.randrange(2,12)
        dh=rng.randrange(g//2,h//2)
        gap=(delta+1)*g//2-(h-dh)
        count=1
        miss=0
        hit=False
        for j in range(1,6):
            # Count representative orbit sizes via periods; equivalent orbits can be batched.
            from math import gcd
            primitive={}
            for s in range(1,n+1):
                if n%s or j*s%n:continue
                primitive[s]=comb(s,j*s//n)-sum(v for p,v in primitive.items() if s%p==0)
                z=s
                orbit_count=primitive[s]//z
                gain=2*z*(h-dh)-h*(j*z//n)
                assert gain>0
                take=min(orbit_count,gap//gain)
                count+=take*2*z; miss+=take*j*z//n;gap-=take*gain
                if take<orbit_count:
                    hit=True
                    break
            if hit:break
        assert hit and 0<=gap<2*n*(h-dh)
        rows=(m-1)*g+count*h
        dguard=(m-1)*g//2+count*dh
        dold=((m-delta)//2-1)*g+(count-miss)*h
        assert rows-2*dguard==count*(h-2*dh) and dguard-dold==gap
    print('formal integer deficit and orbit stopping tests',400)


if __name__=='__main__':
    physical(4,5,{x for x in range(32) if x.bit_count()>=4},
             {x for x in range(32) if x.bit_count()>=3},2)
    physical(3,5,{31},{x for x in range(32) if x.bit_count()>=4},3)
    formal()
