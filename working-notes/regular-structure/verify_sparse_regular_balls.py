"""Finite models and integer counts for the regular two-ball construction with many labels."""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt, comb
from random import Random


def orbit(mask, k):
    full = (1 << k) - 1
    return {((mask << j) | (mask >> (k-j))) & full for j in range(k)}


def core_seed(mask,r,h):
    # Consecutive coordinates go through group indices before increasing in-block position.
    spared = [all(not(mask >> (r*q+j) & 1) for q in range(h)) for j in range(r)]
    return any(spared[::2]) and any(spared[1::2])


def fill(seed, k, target):
    family = set(seed)
    degrees = [sum(x >> i & 1 for x in family) for i in range(k)]
    assert len(set(degrees)) == 1 and degrees[0] <= target
    degree = degrees[0]
    for weight in range(1,k+1):
        for group in combinations(range(k),weight):
            x = sum(1<<j for j in group)
            if x in family:
                continue
            orb = orbit(x,k)
            increment = len(orb)*weight//k
            if degree+increment > target:
                assert target-degree < k+1
                return family,target-degree
            family.update(orb)
            degree += increment
    assert degree == target
    return family,0


def symbolic(r,h):
    u = r//2
    k = r*h
    s = 1<<h
    # D_core^0 consists of hole patterns disjoint from at least one block of each sign.
    seed = (s**u-(s-1)**u)**2
    low = 2*(s**u)*((s+1)**u-s**u)
    special_excess = s**u*(s+1)**(u-1)
    return k,seed,low,special_excess


def test(r,h,exhaustive):
    k, seed_size, low_size, es = symbolic(r,h)
    u = r//2
    ec = es//2
    small = range(1<<k)
    seed = {x for x in small if core_seed(x,r,h)}
    assert len(seed)==seed_size
    core,vc = fill(seed,k,ec)
    special,vs = fill({0},k,es)
    # Give each ordinary point a singleton and one edge. Each logical variable owns its twins.
    n_ordinary = max(2*(k+1),k*(vc+vs+4)+2)
    if n_ordinary%2:n_ordinary+=1
    spell=[1<<i for i in range(k)]
    width=u-1
    special_cells=[]
    first_ordinary=k
    for i in range(k):
        cell_width=width+int(i<r)
        special_cells.append(((1<<cell_width)-1)<<first_ordinary)
        first_ordinary+=cell_width
    while (first_ordinary+n_ordinary)%3 or 3*n_ordinary<2*(first_ordinary+n_ordinary):n_ordinary+=2
    ords=[1<<(first_ordinary+i) for i in range(n_ordinary)]
    full=(1<<(first_ordinary+n_ordinary))-1
    def expanded(mask,cells):return sum(a for i,a in enumerate(cells) if mask>>i&1)
    tag=[sum(special_cells[r*q+j] for q in range(h)) for j in range(r)]
    hemisphere=[sum(ords[i::2])+sum(tag[j] for j in range(r) if j%2!=i) for i in range(2)]
    low=set()
    for sign in (0,1):
        for mask in range(1,1<<u):
            subset=[2*i+sign for i in range(u) if mask>>i&1]
            main=hemisphere[sign]|sum(tag[j] for j in subset)
            force=sum(1<<(q*r+j) for j in subset for q in range(h))
            for core_row in small:
                if core_row&force==force:low.add(main|core_row)
    assert len(low)==low_size
    holes={expanded(x,spell) for x in core}|{expanded(x,special_cells) for x in special}|set(ords)
    idx=0
    for cells,delta in ((spell,vc),(special_cells,vs)):
        for cell in cells:
            for _ in range(delta+2):
                holes.add(cell|ords[idx])
                idx+=1
    for j in range(idx,len(ords),2):holes.add(ords[j]|ords[j+1])
    family=low|{full^x for x in holes}
    assert len(family)==len(low)+len(holes)
    n=full.bit_length()
    degrees=[sum(row>>j&1 for row in family) for j in range(n)]
    assert len(set(degrees))==1 and 2*degrees[0]>len(family)
    assert 2*min(row.bit_count() for row in family)>n
    if exhaustive:
        for x in family:
            for y in family:assert x|y in family
        trials=len(family)**2
    else:
        rng=Random(r*631+h);table=sorted(family);trials=120000
        for _ in range(trials):assert rng.choice(table)|rng.choice(table) in family
    # Doubling separates every old nonempty hole from the added physical singleton holes.
    lifted={x|(x<<n) for x in family}
    unit={(full|(full<<n))^(1<<i) for i in range(2*n)}
    assert lifted.isdisjoint(unit)
    lifted.update(unit)
    assert min(x.bit_count() for x in lifted)>n
    assert len({sum(x>>i&1 for x in lifted) for i in range(2*n)})==1
    left=[(first_ordinary+j)+layer*n for layer in range(2) for j in range(0,n_ordinary,2)][:2*n//3]
    right=[(first_ordinary+j)+layer*n for layer in range(2) for j in range(1,n_ordinary,2)][:2*n//3]
    # A cyclic offset avoiding forbidden ordinary pairs suffices for these explicit tests.
    allowed={(l% n,q%n) for l in left for q in right if ((1<<(l%n))|(1<<(q%n))) not in holes}
    for offset in range(len(right)):
        candidate=right[offset:]+right[:offset]
        if all((l%n,q%n) in allowed for l,q in zip(left,candidate)):break
    else:raise AssertionError("no tested matching")
    rest=sorted(set(range(2*n))-set(left)-set(right))
    triples=[(1<<a)|(1<<b)|(1<<c) for a,b,c in zip(left,candidate,rest)]
    assert len(triples)==2*n//3 and all(x&g for g in triples for x in lifted)
    assert all((full|(full<<n))^(1<<j) in lifted for j in range(2*n))
    print("finite r,h; final points,rows; old union tests; degree spread:",r,h,2*n,len(lifted),trials,0)
    return lifted, triples


if __name__ == '__main__':
    test(4,2,True)
    test(4,3,False)
    test(6,2,False)

    for r in (12,32,64,128,512,1024):
        h=4*(r-1).bit_length()
        k,seed,low,es=symbolic(r,h)
        ec=es//2
        assert seed<=ec//4
        assert es<(1<<(k-1))
        assert es*r<=2*low and 2*es*r>=low
        # Number of shallow hole patterns up to k/4, bounded using a tilted binomial.
        assert 2**(k//4)*3**k < (1<<k)*ec
        # Near-linear version chooses main hemisphere size at least the exceptional blocks and rounding.
        m=low//(4*r)
        assert m>k**3 and 4*m+2*k<=2*low//r
        max_high=2*es*4+2*ec*4+8*m+4*k*k
        assert max_high*r<20*low
    print("large exact sparse parameters including both asymptotic scales:",6)
