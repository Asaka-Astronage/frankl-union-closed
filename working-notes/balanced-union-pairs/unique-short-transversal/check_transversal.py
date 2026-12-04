"""Check independent threshold cells, minimal transversals, and finite binomial counts."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb, prod
from check_sparse import generate


def minima(rows):
    return {r for r in rows if not any(v!=r and v&r==v for v in rows)}


def small(banks, m, k):
    # A letter is the actual Boolean one-point family, empty or full.
    a = [len(group) for group in banks]
    A = sum(a)
    n = m*A
    all_data = range(1<<n)
    tag = [1<<(n+i) for i in range(3)]
    test = (1<<m)-1
    ok = [{w for w in all_data if any(((w>>(m*b))&test).bit_count()>=k for b in group)}
          for group in banks]
    rows = generate({w|tag[i] for i,g in enumerate(ok) for w in g})
    p = Fraction(sum(comb(m,j) for j in range(k,m+1)),1<<m)
    si = [1-(1-p)**a_i for a_i in a]
    for mask in range(1,8):
        assert sum(w>>n==mask for w in rows) == (1<<n)*prod(si[i] for i in range(3) if mask>>i&1)
    min_rows = minima(rows)
    expected = {tag[i] | sum(1<<(m*b+j) for j in ks) for i,group in enumerate(banks)
                for b in group for ks in combinations(range(m),k)}
    assert expected==min_rows
    trans = set()
    for c in range(1<<(n+3)):
        hits = all(w&c for w in min_rows)
        criterion = all(c & tag[i] or all(((c>>(b*m))&test).bit_count()>=m-k+1 for b in group)
                        for i,group in enumerate(banks))
        assert hits == bool(criterion)
        if hits:
            trans.add(c)
    actual = Counter(c.bit_count() for c in minima(trans))
    theory = Counter()
    for mask in range(8):
        d = sum(a[i] for i in range(3) if mask>>i&1)
        theory[3-mask.bit_count()+(m-k+1)*d] += comb(m,k-1)**d
    assert actual==theory
    return len(rows), len(min_rows), dict(sorted(actual.items()))


def certify(q, a, m, k):
    # D is the powerset of log2(q) independent points; all data marginals 1/2.
    r = Fraction(1,q)
    masses = [comb(m,j)*r**j*(1-r)**(m-j) for j in range(k,m+1)]
    pi = sum(masses)
    conditional = sum(j*v for j,v in enumerate(masses,k))/(m*pi)
    si = [1-(1-pi)**n for n in a]
    sizes = {t:prod(si[i] for i in range(3) if t>>i&1) for t in range(1,8)}
    Z = sum(sizes.values())
    px = sum(v for t,v in sizes.items() if t&1)/Z
    multi = sum(v for t,v in sizes.items() if t.bit_count()>1)/Z
    # A datum in a triggered bank is the largest possible uniform conditional
    # marginal in any of the seven cells, by independence across groups.
    pdat = conditional+(1-conditional)*(Fraction(1,2)-r)/(1-r)
    assert pdat < px and px < Fraction(3,5) and min(sizes[1],sizes[2],sizes[4]) > Z/6
    N = (q**(sum(a)*m))*Z
    assert N.denominator==1
    print('exact binomial certificate: m,k,N bit length, p_x,data upper,multi/N,'
          ' smallest other minimal transversal',m,k,int(N).bit_length(),float(px),
          float(pdat),float(multi),2+(m-k+1)*min(a))


if __name__=='__main__':
    # All labeled nonempty assignments of 3 or 4 one-slot banks to 3 tags
    # fit on at most seven ground points.
    count = Counter()
    for b in (3,4):
        for owner in product(range(3),repeat=b):
            if len(set(owner))!=3:
                continue
            banks = [[j for j,x in enumerate(owner) if x==i] for i in range(3)]
            N, _, _ = small(banks,1,1)
            count['assignments'] += 1
            count['hitting_sets_tested_including_nonhits'] += 2**(b+3)
    print('6-7 points: all labeled one-slot assignments',dict(count))
    for m in (2,3):
        for k in range(1,m+1):
            print('all actual cells and hitting sets m,k,N,minimal rows,transversal spectrum',
                  m,k,*small([[0],[1],[2]],m,k))
    for m in (120,240):
        certify(256,(5,2,2),m,m//16)
