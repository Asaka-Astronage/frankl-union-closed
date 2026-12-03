"""Exhaustive finite checks of signed traces and the random-coordinate count."""
from collections import defaultdict
from itertools import combinations,product
from math import comb
from random import Random


def directed(inputs, full):
    return {a|(full^b) for a in inputs for b in inputs}


def transform(x, perm, full):
    return full ^ sum(((x>>i)&1)<<j for i,j in enumerate(perm))


def small():
    for n in range(1,5):
        full=(1<<n)-1
        permutations=[tuple(range(n)),tuple(reversed(range(n)))]
        tested=0
        for mask in range(1,1<<(1<<n)):
            fam=[x for x in range(1<<n) if mask>>x&1]
            for perm in permutations:
                other=[transform(x,perm,full) for x in fam]
                upper={x|y for x in fam for y in other}
                lower={x&y for x in fam for y in other}
                assert len(upper)==len(lower)>=len(fam)
                assert {transform(x,perm,full) for x in lower}==upper
                tested+=1
        print('all nonempty families n, self-dual image checks',n,tested,flush=True)


def buckets_check(rows,n,k,s):
    full=(1<<n)-1
    # For sampled positions (with replacement), the expected number of
    # ordered near-antipodal pairs that agree in every position is bounded.
    pairs=[(a,b) for a in rows for b in rows if (a^(full^b)).bit_count()<s]
    numerator=sum((n-(a^b).bit_count())**k for a,b in pairs)
    assert numerator<=len(rows)**2*s**k
    if len(rows)*2*s**k>n**k:
        return 0
    # Produce a witness by enumerating all multisets of positions. Random
    # expectations above count in tuple order, but existence needs no weights.
    from itertools import combinations_with_replacement
    for sample in combinations_with_replacement(range(n),k):
        frozen=sum(1<<i for i in set(sample))
        bad=[(a,b) for a,b in pairs if (a^b)&frozen==0]
        if 2*len(bad)>len(rows):
            continue
        removed={a for a,_ in bad}
        classes=defaultdict(list)
        for a in set(rows)-removed:
            classes[a&frozen].append(a)
        keep=max(classes.values(),key=len)
        assert (1<<(k+1))*len(keep)>=len(rows)
        assert all((x^(full^y)).bit_count()>=s for x in keep for y in keep)
        joins=directed(keep,full)
        assert len(joins)>=len(keep)
        return 1
    raise AssertionError('expected a witness')


def random_tests():
    rng=Random(20261130)
    count=witnesses=0
    for _ in range(3500):
        n=rng.randrange(2,15)
        rows=rng.sample(range(1<<n),rng.randrange(1,min(32,1<<n)+1))
        k=rng.randrange(1,6)
        s=rng.randrange(1,n+1)
        witnesses+=buckets_check(rows,n,k,s)
        count+=1
    print('random families and parameters',count,'satisfying the nonvacuous deletion condition',witnesses,flush=True)


if __name__=='__main__':
    small()
    random_tests()
