"""Finite checks of the sparse-projection coding and two-sided entropy bounds."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from random import Random
from verify_pinning import entropy_linear, add, normalize, positive
from verify_rectangles import all_small, join_closure


def entropy_sum_test(a,b,n,u):
    ha=entropy_linear(Counter({x:1 for x in a}))
    hb=entropy_linear(Counter({x:1 for x in b}))
    # In natural logs, the term +sigma bits is +sigma ln(2).
    sigma=sum(min(F(sum(x>>i&1 for x in a),len(a)),F(sum(y>>i&1 for y in b),len(b))) for i in range(n))
    z=Counter(x|y for x in a for y in b)
    total=entropy_linear(z)
    if sigma==0:
        disjoint=total.copy()
        add(disjoint,ha,-1);add(disjoint,hb,-1)
        assert not normalize(disjoint)
    add(total,ha,F(1,u)-1);add(total,hb,F(1,u)-1)
    # u h(1/u) = u ln(u) - (u-1) ln(u-1).
    total[u]+=u*sigma
    total[u-1]-=(u-1)*sigma
    total[2]+=sigma
    assert positive(total),(a,b,sigma)
    return sigma==0


def rank_check(a,b,n):
    pa=[F(sum(x>>i&1 for x in a),len(a)) for i in range(n)]
    pb=[F(sum(x>>i&1 for x in b),len(b)) for i in range(n)]
    if max(x+y for x,y in zip(pa,pb))>1:
        return 0
    assert sum(map(min,pa,pb))<=2*sum((1-x)*(1-y) for x,y in zip(pa,pb))
    return 1


def main():
    checked=balanced=disjoint=0
    for n in range(1,4):
        fs=list(all_small(n))
        for i,a in enumerate(fs):
            for b in fs[i:]:
                balanced+=rank_check(a,b,n)
                for u in (2,4):
                    disjoint+=entropy_sum_test(a,b,n,u)
                    checked+=1
    rng=Random(20261130)
    for _ in range(800):
        n=rng.randrange(4,11)
        a,b=[join_closure(rng.sample(range(1<<n),rng.randrange(1,8))) for _ in range(2)]
        balanced+=rank_check(a,b,n)
        disjoint+=entropy_sum_test(a,b,n,rng.randrange(2,10))
        checked+=1
    print('certified entropy inequalities',checked,'zero-overlap equality checks among them',disjoint,'balanced pairs checked for deficit bound',balanced)
    print('PASS')


if __name__=='__main__':
    main()
