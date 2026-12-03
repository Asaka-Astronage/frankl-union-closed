"""Integer checks for repeated labels, exact outer marginals and full anchor cells."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, combinations_with_replacement
from math import comb, isqrt
from random import Random


def size_parameters(t, copies, b, u, key_size, minimum_key, width):
    n = 2 * (copies * (t - 1) + b + u + minimum_key + width)
    high_keys = 1 << key_size
    m = (high_keys * (t * t - 1) + n) // 2
    return n, m


def balanced_slice(b, u, m):
    U = {x for x in range(1 << b) if x.bit_count() > u}
    remaining = {x for x in range(1 << b) if x.bit_count() == u}
    assert len(U) < m <= len(U) + len(remaining)
    while len(U) < m:
        x = min(remaining)
        orbit = set()
        while x not in orbit:
            orbit.add(x)
            x = ((x << 1) & ((1 << b) - 1)) | (x >> (b - 1))
        remaining -= orbit
        U.update(sorted(orbit)[:m - len(U)])
    return sorted(U)


def build_and_check(t,b,u,copies,width,all_unions):
    masters = (3, 5, 6)
    d = 3
    low_keys = [3,5,6,7]
    high_keys = list(range(8))
    n,m = size_parameters(t,copies,b,u,d,2,width)
    U = balanced_slice(b,u,m)
    outer = t * copies
    start_key = 2 * outer + 2 * b
    dummies = n - start_key - d
    assert dummies >= 3
    full = (1 << outer) - 1
    block = (1 << copies) - 1
    options = [full ^ (block << (i * copies)) for i in range(t)]
    options.append(full)
    old = (1 << b) - 1
    def row(l,r,a,c,k):
        return l | (r << outer) | (a << (2 * outer)) | (c << (2 * outer+b)) | (k << start_key)
    L,R,H = set(),set(),set()
    for i,tag in enumerate(options):
        keys = low_keys if i == t else [masters[i%len(masters)]]
        for key in keys:
            for x in U:
                L.add(row(tag,0,old,x,key))
                R.add(row(0,tag,x,old,key))
    for l in options:
        for r in options:
            for key in high_keys:
                H.add(row(l,r,old,old,key))
    top=(1 << n)-1
    F=L|R|H|{top}|{top^(1<<i) for i in range(n)}|{top^(3<<(n-2))}
    N=len(F)
    assert N==2*(t+len(low_keys))*m+8*(t+1)**2+n+2 < n**3
    assert min(map(int.bit_count,F))==n//2-width
    assert 2*sum(map(int.bit_count,F))<=N*n
    assert all(2*sum(x>>i&1 for x in F)==N for i in range(2*outer))
    rng=Random(20261130)
    allrows=sorted(F)
    pairs=(combinations_with_replacement(allrows,2) if all_unions else
           ((rng.choice(allrows),rng.choice(allrows)) for _ in range(200000)))
    joins=0
    for x,y in pairs:
        assert x|y in F
        joins+=1
    cells=0
    for i in range(t):
        for j in range(t):
            mask=(1<<(i*copies))|(1<<(outer+j*copies))
            f={x for x in F if not x&mask}
            assert len(f)==2*m+8
            protected=masters[i%3]&masters[j%3]
            assert sum((x>>start_key)&protected != protected for x in f) <= 8
            assert {x>>start_key&7 for x in f}==set(high_keys)
            for v in range(b):
                p=2*outer+v
                assert sum(x>>p&1 for x in f)==m+sum(x>>v&1 for x in U)+8
            cells+=1
    # Actual union closures, including rows generated across two different cells.
    mixed_closures=0
    for labels in (((0,0),(1,1)),((0,1),(1,0)),((0,0),(0,1))):
        blocked=[(1<<(i*copies)) | (1<<(outer+j*copies)) for i,j in labels]
        seeds={z for z in F if any(not z&mask for mask in blocked)}
        generated=set(seeds)
        # All longer unions are obtained by folding successive seeds.
        for x in sorted(seeds):
            generated.update([x|z for z in generated])
        shared=7
        for i,j in labels:
            shared &=masters[i%3]&masters[j%3]
        assert shared and generated<=F
        assert sum((z>>start_key)&shared!=shared for z in generated)<=8*9
        assert len(generated)>=m
        projected={z>>(2*outer) for z in generated}
        assert len(projected)>=m
        assert sum((z>>(2*b))&shared!=shared for z in projected)<=8
        mixed_closures+=1
    amin=10**9
    amax=0
    ncell=0
    for y in R:
        groups=defaultdict(list)
        for z in F:groups[z&~y].append(z)
        ky=(y>>start_key)&7
        right_options=t+1 if ((y>>outer)&full)==full else 1
        for i in range(t):
            key=masters[i%3]
            x=row(options[i],0,old,U[0],key)
            g=x&~y
            f=groups[g]
            assert len(f)==m+right_options*(1<<ky.bit_count())
            protected=key&ky
            assert protected
            codes={((z>>start_key)&protected) for z in f}
            assert all(protected^(1<<v) in codes for v in range(3) if protected>>v&1)
            assert sum((z>>start_key)&protected!=protected for z in f)<=len(f)-m
            amin=min(amin,len(f))
            amax=max(amax,len(f))
            ncell+=1
    radius=copies+b-u+d-2
    centers=(row(full,0,old,old,7),row(0,full,old,old,7))
    assert set(centers)<=F
    assert all(min((x^z).bit_count() for z in centers)<=radius for x in L|R)
    print('n M old-slice all-fair-outer min mean radius pure-count pair-cells anchors,anchor-cells min/max union-checks',
          n,N,m,2*outer,n//2-width,Fraction(sum(map(int.bit_count,F)),N),radius,len(L|R),
          cells,len(R),ncell,amin,amax,joins,flush=True)
    print("two-seed closures and uniform projections",mixed_closures,flush=True)


def large_parameters(b,u,copies,width,offset=None):
    d=3
    total=sum(comb(b,j) for j in range(b-u+1))
    above=total-comb(b,u)
    # Choose a multiple of three with m halfway between adjacent tails.
    t=3*(isqrt((total+above)//8)//3)
    n,m=size_parameters(t,copies,b,u,d,2,width)
    assert above<m<=total
    N=2*(t+4)*m+8*(t+1)**2+n+2
    mean_old_num=u*(m-above)+sum((b-j)*comb(b,j) for j in range(b-u))
    # The three master keys have size 2; the four allowed full-profile keys have total size 9.
    pure_sizes=2*((t+4)*(b*m+mean_old_num)
                  +(t*(copies*(t-1)+2)+4*copies*t+9)*m)
    high_sizes=8*(2*copies*t*t*(t+1)+2*b*(t+1)**2)+12*(t+1)**2
    added_sizes=n+n*(n-1)+n-2
    assert 2*(pure_sizes+high_sizes+added_sizes)<=n*N
    assert r_signed(t,m,n)==0
    assert N<n**3
    # Orbit truncation changes a one-point count from the common mean by at most b.
    if offset is not None:
        assert 2*b*b + mean_old_num < b*m*(1+2*offset)/2
    print('b u t n ceil-log2-M M/n^3 upper-millionths, global mean excess upper-zero, one-child almost-one lower-millionths:',
          b,u,t,n,(N-1).bit_length(),(10**6*N+n**3-1)//n**3,
          (2*(pure_sizes+high_sizes+added_sizes)-n*N<=0),
          (10**6*(m-8*b)//(m+8*(t+1))),flush=True)


def r_signed(t,m,n):
    return -2*m+8*(t*t-1)+n


if __name__=='__main__':
    build_and_check(3,7,4,2,9,True)
    build_and_check(6,10,6,2,9,False)
    for b in (120,240,360):
        large_parameters(b,3*b//5,2,90,Fraction(13,100))
    for b in (128,256,1024,4096):
        large_parameters(b,b-4,2,32)

    for h in (6,8,10,12):
        keys=[sum(1<<j for j,w in enumerate(combinations(range(h),h//2)) if i in w) for i in range(h)]
        for k in range(1,h//2+1):
            for idx in combinations(range(h),k):
                common=keys[idx[0]]
                for i in idx[1:]: common &= keys[i]
                assert common.bit_count()==comb(h-k,h//2-k)
        print("master labels, places, largest checked depth", h,comb(h,h//2),h//2,flush=True)
