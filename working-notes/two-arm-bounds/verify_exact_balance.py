"""Check level sets, cyclic products, and exact complementary selectors in (23)."""
from fractions import Fraction as F
from itertools import product
from math import lcm,prod
from verify_leakage import log_bounds,linlower


def level_table(weights):
    layers=[]
    prev=0
    total=sum(weights.values())
    for t in sorted(set(weights.values())):
        layer=frozenset(x for x,v in weights.items() if v>=t)
        layers.append((F((t-prev)*len(layer),total),layer))
        prev=t
    for x,v in weights.items():
        assert sum((p/len(u) for p,u in layers if x in u),F())==F(v,total)
    return layers


def symbol(raw,d,block=1):
    fam=tuple(raw)
    assert all(x|y in raw and raw[x]<=raw[x|y] for x in fam for y in fam)
    mul={sum(z<<(d*j) for j,z in enumerate(row)):prod(raw[z] for z in row)
         for row in product(fam,repeat=block)}
    table=level_table(mul)
    assert len(table)<=(block+1)**len(raw)
    entropy=[(F(1),log_bounds(sum(raw.values())))]
    entropy.extend((-F(v,sum(raw.values())),log_bounds(v)) for v in raw.values())
    h_lower=linlower(entropy)
    upper= -linlower([(-z,h) for z,h in entropy])
    avg_lower=linlower([(p,log_bounds(len(u))) for p,u in table])
    # Finite H(J) correction with directed logs (in the singleton case it is zero).
    full_h= -linlower([(-F(1),log_bounds(len(table)))])
    assert avg_lower+full_h>=block*upper-F(1,2048)
    return mul,table,h_lower,avg_lower


def cyclic(raw,d,block=1,enumerate_rows=False,balanced=False):
    old,table,h_lower,avg=symbol(raw,d,block)
    db=d*block
    den=lcm(*(p.denominator for p,u in table))
    r=den
    multiplicities=[int(r*p) for p,u in table]
    assert sum(multiplicities)==r
    marg=[tuple(F(sum(bool(x>>k&1) for x in u),len(u)) for k in range(db)) for _,u in table]
    marg_expected=[F(sum(v for x,v in raw.items() if x>>k&1),sum(raw.values())) for k in range(d)]
    for k in range(db):
        v=sum(p*marg[h][k] for h,(p,u) in enumerate(table))
        assert v==marg_expected[k%d]
        if balanced: assert v+marg_expected[(k%d+d//2)%d]==1
    for k in (1,r//2,max(1,r-1)):
        if k<r: assert F(r-k,r)+F(k,r)==1
    print('block,letters,number of levels,r,log(V) lower,h_lower,conditional_lower',
          block,len(raw),len(table),r,r*avg,h_lower,avg)
    if not enumerate_rows:return
    ids=[j for j,nj in enumerate(multiplicities) for _ in range(nj)]
    V=prod(len(table[j][1]) for j in ids)
    A=set()
    for j in range(r):
        label=((1<<j)-1)<<(db*r)
        for row in product(*(table[ids[(i+j)%r]][1] for i in range(r))):
            A.add(label|sum(x<<(i*db) for i,x in enumerate(row)))
    def reflected(x):
        result=0
        for k in range(db*r):
            result|=((x>>k)&1)<<(k-k%d+(k%d+d//2)%d)
        for k in range(r-1):
            result|=((x>>(db*r+k))&1)<<(db*r+r-2-k)
        return result
    B=set(map(reflected,A))
    assert len(A)==len(B)==r*V and all(reflected(reflected(x))==x for x in A)
    assert all(x|y in A for x in A for y in A)
    assert all(x|y in B for x in B for y in B)
    for k in range(db*r+r-1):
        v=F(sum(x>>k&1 for x in A)+sum(x>>k&1 for x in B),r*V)
        expected=1 if k>=db*r else marg_expected[k%d]+marg_expected[(k%d+d//2)%d]
        assert v==expected
    oldC={x|reflected(y) for x in old for y in old}
    c=len({x|y for x in A for y in B})
    assert c<=r*r*len(oldC)**r
    print('full row sets: m,c,total coordinates',len(A),c,db*r+r-1)


def strict_coatom_example():
    # Four ordinary bits, a mirrored fourth-power block, and all eight coatoms.
    d=8
    raw={x:100+x.bit_count() for x in range(16)}
    for i in range(d): raw[255^(1<<i)]=105
    raw[255]=182
    return raw


if __name__=='__main__':
    cyclic({0:1,3:3},2,enumerate_rows=True)
    cyclic({0:1,1:1,2:1,3:3},2,enumerate_rows=True)
    cyclic({0:1,3:1},2,enumerate_rows=True,balanced=True)
    cyclic({0:2,1:3,2:3,3:4,15:5},4,balanced=True)
    raw=strict_coatom_example()
    for b in (1,2): cyclic(raw,8,b,balanced=True)
    D=(14,93,43,39,95,47,479,4031,127,511,4095)
    E=(2048,1792,3072,2752,1968,3840,3776,4016,4032,4080,4095)
    assert 70==len({x|y for x in D for y in E})
    assert len(D)==len(E)==11 and not any((x^y)==4095 for x in D for y in E)
    assert all(sum(x>>i&1 for x in D+E)==11 for i in range(12))
    assert all(x|y in arm for arm in (D,E) for x in arm for y in arm)
    print('no-complement factor: original m=11,c=70; symmetric m=121,c=4900')


def closure_check(holes):
    hs=set(holes)
    for h in hs:
        for point in h:
            smaller=h-{point}
            assert not smaller or smaller in hs


def clone_cluster(selected):
    lines=[tuple(7*a+(v+k*a)%7 for a in range(6)) for k in range(6) for v in range(7)]
    holes={frozenset([x]) for x in range(42)}
    for j,vertices in enumerate(lines):
        for tri in (vertices[:3],vertices[3:]):
            for i in range(3):
                holes.add(frozenset((tri[i],tri[(i+1)%3])))
        if j<selected:
            for p,q in zip(vertices[:3],vertices[3:]): holes.add(frozenset((p,q)))
        else:
            holes.update((frozenset(vertices[:3]),frozenset(vertices[3:])))
    assert len(holes)==378+selected
    assert {sum(x in h for h in holes) for x in range(42)}=={19}
    closure_check(holes)
    return holes


def coarse_orbits(n,k):
    from itertools import combinations
    used=set()
    for s in combinations(range(n),k):
        if s in used:continue
        orb={tuple(sorted((x+j)%n for x in s)) for j in range(n)}
        assert not used & orb and len(orb)*k%n==0
        used.update(orb)
        yield orb


def exact_scores():
    for t in range(43):clone_cluster(t)
    print('single 42-clone cluster: all 43 budgets, 378..420 holes, degree always 19')
    n=7
    base=378*n-38
    orbs=[o for k in (2,3) for o in coarse_orbits(n,k)]
    increments=[42*len(o)-2*len(o)*len(next(iter(o)))//n for o in orbs]
    seen=set()
    for step in range(len(increments)+1):
        start=base+sum(increments[:step])
        seen.update(range(start,start+42*n+1))
    assert len(seen)==max(seen)-min(seen)+1
    print('global residual targets with seven old points:',min(seen),max(seen),'without a gap')
    for budget in (base,base+37,base+42*n+1,max(seen)-21):
        value=base
        chosen=[]
        for orb,step in zip(orbs,increments):
            if value+step>budget:break
            value+=step
            chosen.append(orb)
        rem=budget-value
        holes=set()
        for i in range(n):
            t=min(42,rem)
            rem-=t
            holes.update(frozenset(42*i+x for x in h) for h in clone_cluster(t))
        assert rem==0
        for orb in chosen:
            for s in orb:
                for j in range(42):holes.add(frozenset(42*i+j for i in s))
        closure_check(holes)
        deg={sum(x in h for h in holes) for x in range(42*n)}
        h,=deg
        assert len(holes)-2*h==budget
        # Original rows contain or omit complete clone blocks.
        assert all(not all(42*(next(iter(s))//42)+j in s for j in range(42)) for s in holes)
        print('materialized exact target, high rows, hole degree',budget,len(holes),h)


if __name__=='__main__': exact_scores()


def paired_parity():
    # An independent finite construction of bulk and middle holes.  Each pair
    # of base points with the same colour receives the same target deficiency.
    # The actual arm totals are placeholders for testing the incidence identity.
    from itertools import combinations
    oldn=4
    n=4*oldn
    full=(1<<n)-1
    H={1<<j for j in range(n)}
    # All points come in four clones, the edges of selected blocks add degree 1.
    for i in range(oldn):
        if i%2:
            for j in (0,2):H.add((1<<(4*i+j))|(1<<(4*i+j+1)))
    S={j for j in range(n) if j//4 in (0,2)}
    # |H| even; k=1+|S|/2 odd. Add a whole 3-edge with its subedges so
    # the total has the required parity, preserving the four-clone symmetry.
    if (len(H)+1+len(S)//2)%2:
        # Add the full 4-set of the last block and all its still absent subfaces.
        unit=15<<(4*(oldn-1))
        H.update(t for t in range(1,full+1) if t & ~unit==0)
    G1={j for j in S if j%4<2}
    G2=S-G1
    k=1+len(G1)
    assert len(G1)==len(G2) and (len(H)+k)%2==0
    def middle(pts):return {0}|{1<<x for x in pts}
    positions={0:{0}|H,3:{0}|H,1:middle(G1),2:middle(G2)}
    # Every possible join is in the declared row type (holes meet).
    for t,u in product(positions,repeat=2):
        assert {h&g for h in positions[t] for g in positions[u]}<=positions[t|u]
    data=[(t,h) for t,hs in positions.items() for h in hs if h or t in (1,2)]
    J=len(data)
    assert J==2*len(H)+2*k
    for bit in (1,2):assert 2*sum(bool(t&bit) for t,h in data)==J
    deficits=[]
    for j in range(n):
        holecount=sum(bool(h&(1<<j)) for t,h in data)
        delta=J//2-holecount
        assert delta%2==(j in S)
        tot=2*len(H)+2*k-4*sum(bool(h&(1<<j)) for h in H)-2*(j in S)
        assert tot==2*delta==J-2*holecount
        deficits.append(delta)
    assert all(len(set(deficits[4*i:4*i+4]))==1 for i in range(oldn))
    print('two auxiliary bits: common extra rows, old deficiencies, per-arm auxiliary counts',
          J,deficits[::4],[sum(bool(t&bit) for t,h in data) for bit in (1,2)])


if __name__=='__main__':paired_parity()
