"""Exact component tests for the separation construction; no compressed example is assumed."""
from itertools import combinations, product
from math import comb
from fractions import Fraction
from random import Random


def closed(rows):
    return all((x | y) in rows for x in rows for y in rows)


def test_local():
    left=(14,93,43,39,95,47,479,4031,127,511,4095)
    right=(2048,1792,3072,2752,1968,3840,3776,4016,4032,4080,4095)
    A={x | (y<<12) for x in left for y in right}
    B={x | (y<<12) for x in right for y in left}
    assert closed(A) and closed(B)
    cols=[tuple(x>>i&1 for x in sorted(A)+sorted(B)) for i in range(24)]
    use=[i for i,s in enumerate(cols) if i==cols.index(s) and 0<sum(s[:121])<121]
    def proj(x):return sum(((x>>j)&1)<<i for i,j in enumerate(use))
    C={x|y for x in A for y in B}
    A={proj(x) for x in A};B={proj(x) for x in B}
    assert len(A)==len(B)==121 and len({proj(x) for x in C})==len(C) and 0 not in A|B
    assert {x|y for x in A for y in B}=={proj(x) for x in C}
    rows=list(A)+list(B)
    assert all(sum(x>>i&1 for x in rows)==121 for i in range(len(use)))
    pairs=[(sum(((x>>i)^(x>>j))&1 for x in rows),
            sum((x>>i)&(x>>j)&1 for x in rows)) for i,j in combinations(range(len(use)),2)]
    assert min(min(p) for p in pairs)>0
    print('symmetrized real alphabet: a,mixed,coordinates,min distance,min joint',
          len(A),len(C),len(use),min(p[0] for p in pairs),min(p[1] for p in pairs))


def overlap_test():
    # Nonempty, nonconstant union-closed letters; this toy does not assume balance.
    # Two ordinary and two auxiliary blocks permit a complete core-support audit.
    offsets=(0,2,4,6)
    def put(values):return sum(x<<i for x,i in zip(values,offsets))
    def make(alphabet):
        f={}
        def add(values,free):
            p=put(values)
            assert p not in f
            f[p]=frozenset(free)
        for vals in product(alphabet,repeat=4):add(vals,range(64))
        for j in range(4):
            for a,b in product(alphabet,repeat=2):
                vals=[a,a,b,b]; vals[j]=0
                bits=[(x if j!=2 else 0)|((x<<3) if j!=3 else 0) for x in range(8)]
                add(vals,bits)
        return f
    P=make((1,3))
    Q=make((2,3))
    assert all(len(s) in (8,64) for s in P.values())
    c=set(P)
    mixed={x|y for x in c for y in Q}
    assert closed(c)
    assert all((x|y) in mixed for x in mixed for y in c|set(Q))
    # Check fiberwise union closure including correlated auxiliary bits.
    pair_count=0
    types={x:s for x,s in P.items()}
    tested=set()
    for x,s in types.items():
        for y,u in types.items():
            key=(s,u,types[x|y])
            if key not in tested:
                assert all((i|j) in key[2] for i in s for j in u)
                tested.add(key)
            pair_count+=1
    for k in (0,1,2,3):
        ball={x for x in range(1<<14) if 14-x.bit_count()<=k}
        S=mixed|{p for p in c|set(Q) if 8-p.bit_count()<=k}
        H=ball|{p|(bits<<8) for p in S for bits in range(64)}
        pure={p|(bits<<8) for p,fiber in P.items() for bits in fiber}
        overlap=pure&H
        assert overlap=={p|(bits<<8) for p in S&c for bits in P[p]}
        assert len(overlap)%8==0
        counts=[sum(x>>i&1 for x in overlap) for i in range(14)]
        assert all(d%4==0 for d in counts)
        right={p|(bits<<8) for p,fiber in Q.items() for bits in fiber}
        assert len(right&H)==len(overlap)
        tags=(set(H),pure|H,right|H,set(H))
        for i in range(14):
            actual=sum(sum(x>>i&1 for x in f) for f in tags)
            expected=sum(x>>i&1 for x in pure)+sum(x>>i&1 for x in right)+4*sum(x>>i&1 for x in H)-counts[i]-sum(x>>i&1 for x in right&H)
            assert actual==expected
        print('fiber/cell audit: k,core ordered joins,pure,cylinder overlap,raw ball overlap',
              k,pair_count,len(pure),len(overlap),len(pure&ball))
    # Repeat the absorption test on a different asymmetric mirror.
    A={1,3,7};B={4,6,7}
    C={x|y for x in A for y in B}
    assert closed(A) and closed(B)
    f={a|(b<<3) for a in A for b in B};g={b|(a<<3) for a in A for b in B}
    mix={a|b for a in f for b in g}
    for k in (0,1,2):
        sat=mix|{p for p in f|g if 6-p.bit_count()<=k}
        assert len(sat&f)==len(sat&g)
        assert all(x|y in sat for x in sat for y in f|g|sat)
    print('asymmetric supports: pure sizes,mixed',len(f),len(g),len(mix))


def layers():
    # Check using actual integer binomials; the density proof itself is analytic.
    for a,v,num,den in [(3,4,1,20),(5,6,1,25),(11,12,1,40)]:
        rho=Fraction(num,den); eta=(1-2*rho)/100
        for t in (4000,6000,8000):
            d=v*(t+2)+6;k0=int(rho*d)
            b=comb(d-1,k0);power=4*a;r=0
            while power<=b:power*=a;r+=1
            for j in range(1600):
                k=k0+j
                while power<=(1+eta)*b:power*=a;r+=1
                if power<(1+2*eta)*b and 0<r<t:break
                b=b*(d-1-k)//(k+1)
            else:raise AssertionError((a,t))
            assert power==4*a**(r+1) and b==comb(d-1,k)
            print('integer rotation audit: a,t,k-k0,r',a,t,j,r)


def repair_test():
    # Reverse-generated integer instances, with forbidden holes and prescribed shadows.
    count=0
    for d in range(10,20,2):
        field=range(d)
        old={0,*[1<<i for i in field]}
        forbid={3,5,17}
        triples=[sum(1<<i for i in u) for u in combinations(field,3)]
        edges={sum(1<<i for i in u) for u in combinations(field,2)}
        rng=Random(d)
        for y in range(min(4,d-4)):
            large=set(rng.sample([u for u in triples if all((u&e)!=e for e in forbid)],y))
            shadows={u & ~(1<<i) for u in large for i in field if u>>i&1}
            lower=shadows|set(rng.sample(sorted(edges-shadows-forbid),d))
            added=lower|large
            assert all(x&z in old|added for x in old|added for z in old|added)
            J=len(added);deg=[sum(u>>i&1 for u in added) for i in field]
            ri=[J-2*h for h in deg]
            s=sum(ri)//2;a0=d//2-2
            predicted=(s+a0-1)//a0
            predicted+=(ri[0]-predicted)%2
            assert predicted==J and a0*J-s==y
            count+=1
    print('two-layer reconstructions, forbidden edges, all pairwise intersections',count)



def forward_repairs():
    """Construct holes from prescribed unequal target scores and a forbidden list."""
    rng=Random(1442)
    for d in (14,18,22,26):
        pts=list(range(d))
        layer=lambda j:{sum(1<<i for i in c) for c in combinations(pts,j)}
        base={0}|layer(1)|layer(2)
        base|={(1<<6)-1,((1<<5)-1)<<6}
        forbidden={7<<i for i in range(d-2)}|{15<<i for i in range(d-3)}
        top4=sorted(layer(4)-forbidden)
        allowed=layer(3)-forbidden
        for trial in range(3):
            target=[2*((comb(d-1,2)+5*d)//2)+2*((i*i+trial*i)%3) for i in pts]
            r=[s-len(base)+2*sum(h>>i&1 for h in base) for i,s in enumerate(target)]
            a0=d//2-3
            total=sum(r)//2
            J=(total+a0-1)//a0
            J+=(r[0]-J)%2
            y=a0*J-total
            goal=[(J-x)//2 for x in r]
            for attempt in range(20):
                upper=set()
                while len(upper)<y:
                    h=rng.choice(top4)
                    if all(h^(1<<i) in allowed for i in pts if h>>i&1):upper.add(h)
                shadows={h^(1<<i) for h in upper for i in pts if h>>i&1}
                lower=shadows|set(rng.sample(sorted(allowed-shadows),J-y-len(shadows)))
                deg=[sum(z>>i&1 for z in upper|lower) for i in pts]
                for _ in range(J*d):
                    if deg==goal:break
                    u=max(pts,key=lambda i:deg[i]-goal[i])
                    v=max(pts,key=lambda i:goal[i]-deg[i])
                    available=allowed-lower
                    holes=[h for h in sorted(lower-shadows) if (h>>u&1) and not(h>>v&1)
                           and h^(1<<u)^(1<<v) in available]
                    if not holes:break
                    h=rng.choice(holes);lower.remove(h);lower.add(h^(1<<u)^(1<<v))
                    deg[u]-=1;deg[v]+=1
                if deg==goal:break
            assert deg==goal
            final=base|upper|lower
            assert len(final)==len(base)+J and not (final&forbidden)
            assert all(x&z in final for x in final for z in final)
            assert [len(final)-2*sum(h>>i&1 for h in final) for i in pts]==target
            print('forward: dimension, added, upper, target range',d,J,y,min(target),max(target))

def combined_checks():
    # Closure and joint counting with a genuinely fair extra alphabet.
    A=(14,93,43,39,95,47,479,4031,127,511,4095)
    B=(2048,1792,3072,2752,1968,3840,3776,4016,4032,4080,4095)
    fair=range(4)
    ap={a|(g<<12) for a in A for g in fair}; bp={b|(g<<12) for b in B for g in fair}
    assert len(ap)==len(bp)==44 and len({a|b for a in ap for b in bp})==280
    assert all(sum(x>>i&1 for x in list(ap)+list(bp))==44 for i in range(14))
    # Width check on a different model that does have a positive minimum row size.
    alphabet=(3,5,6,7)
    base=set(product(alphabet,repeat=3))
    words=base|{tuple(0 if j==i else x for j in range(3)) for i in range(3) for x in alphabet}
    assert min(sum(a.bit_count() for a in w) for w in words)==4
    assert all(tuple(a|b for a,b in zip(u,v)) in words for u in words for v in words)
    # Directly verify the factor test without assuming the existence of a Frankl counterexample.
    P,Q,H={1,3},{2,3},{3}
    rows={r|(s<<2) for s,f in enumerate((H,P|H,Q|H,H)) for r in f}
    assert closed(rows)
    m=len(rows)//2
    assert len(rows)==2*m and all(sum(r>>i&1 for r in rows)==m for i in (2,3))
    assert 2*len(H)!=m
    for i in (0,1):
        assert len(rows)*sum(x>>i&1 for x in H)!=len(H)*sum(x>>i&1 for x in rows)
    for mask in range(1,15):
        assert len({x&mask for x in rows})*len({x&(15^mask) for x in rows})>len(rows)
    print('extra alphabet: size,mixed,balanced degrees; width model: words,min hits; prime model: rows,oriented splits',
          len(ap),280,44,len(words),4,len(rows),14)

if __name__=='__main__':
    test_local()
    overlap_test()
    repair_test()
    forward_repairs()
    layers()
    combined_checks()
