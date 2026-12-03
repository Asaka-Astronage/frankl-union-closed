"""Finite tagged instances, a finite strict grid violation, and its phase closure."""
from fractions import Fraction
from itertools import combinations, product
from math import comb
from play import small_families


def phase(inputs, labels):
    return {(tag, row) for tag, label in enumerate(labels)
            for row in product(*(inputs[i] for i in label))}


def mixed(left, right):
    return {(i | j, tuple(x | y for x, y in zip(a, b)))
            for i,a in left for j,b in right}


def check_pair(a, b, n, t):
    m=len(a)
    c=len(a & b)
    assert {x|y for x in a for y in b} == a & b
    p=phase((a,b), [(0,)*t, (1,)*t])
    alternating=(0,)*(t//2)+(1,)*(t//2)
    q=phase((a,b),[alternating,tuple(1-x for x in alternating)])
    for arm in (p,q):
        assert len(arm)==2*m**t and mixed(arm,arm)==arm
        assert sum(tag for tag,row in arm)==m**t
        for j in range(t):
            for i in range(n):
                d=sum(row[j] >> i & 1 for tag,row in arm)
                expected=m**(t-1)*sum(x>>i & 1 for f in (a,b) for x in f)
                assert d==expected
    got = len(mixed(p,q))
    assert got == 4*(m*c)**(t//2) - 2*c**t
    return got,4*(m*c)**(t//2)


def grid(k):
    b=comb(k,2*k//3)
    m=4*b**12
    # Fraction has log increasing, so this implies the physical image < m^(5/6).
    bound=16*2**(9*k)
    # More precise: a single cell output can have a hole of any size between k/3 and 2k/3.
    w=sum(comb(k,j) for j in range(k//3,2*k//3+1))
    # Positive lower minimum k/3 makes the row and column phases identifiable in every output.
    exact=16*w**9
    assert exact<=bound
    assert Fraction(3,4)*Fraction(2*k//3,k)==Fraction(1,2)
    return m,exact,bound


def main():
    for n in (1,2,3):
        fam=[set(f) for f in small_families(n) if 1<=len(f)<=3]
        count=0; fair_count=0
        for a,b in combinations(fam,2):
            if len(a)!=len(b) or not a&b: continue
            if {x|y for x in a for y in b}!=a&b: continue
            got,bound=check_pair(a,b,n,2)
            assert got<=bound
            fair_count+=all(sum(x>>i&1 for f in (a,b) for x in f)==len(a)
                            for i in range(n))
            count+=1
        print('distinct equal upper pairs checked, jointly fair',n,count,fair_count)
    cube={0,1}
    print('neutral fair input t=4',check_pair(cube,cube,1,4))
    a,b={1,3},{2,3}
    print('unbalanced positive compression structural test t=4',check_pair(a,b,2,4))
    assert 3**30>2**47
    first_exact=next(k for k in range(3,5000,3) if grid(k)[1]**6<grid(k)[0]**5)
    first_rough=next(k for k in range(3,5000,3) if grid(k)[2]**6<grid(k)[0]**5)
    print('first multiples of 3 with c^6<m^5: exact, rough',first_exact,first_rough)
    k=3
    holes={x for x in range(1<<k) if x.bit_count()==2*k//3}
    actual={x&y for x in holes for y in holes}
    assert len(actual)==sum(comb(k,j) for j in range(k//3,2*k//3+1))
    print('3-bit cell input holes and attainable intersections', sorted(holes), sorted(actual))
    for k in (3,6,9,12,30):
        # Compare the first arm with closure of one active phase, hence union of those subfamilies.
        trunc=sum(comb(k,j) for j in range(2*k//3+1))
        avg=Fraction(sum(j*comb(k,j) for j in range(2*k//3+1)),k*trunc)
        assert avg<Fraction(1,2)
        print('k, active-closure size, hole marginal in uniform active closure', k,trunc,avg)


if __name__=='__main__':
    main()
