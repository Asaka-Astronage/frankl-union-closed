"""Outward checks for the rank coin, weighted chain deficit and two numerical constants."""
from collections import Counter
from fractions import Fraction as F
from random import Random
from entropy_intervals import entropy,log_bounds,binary
from search_block_entropy import supports

def check(f,d,rng):
    m=len(f);p=[F(sum(x>>j&1 for x in f),m) for j in range(d)]
    k=min(x.bit_count() for x in f)
    if k==d:return
    Z=Counter(x|y for x in f for y in f)
    rank=lambda x:F(x.bit_count()-k,d-k)
    u=sum(map(rank,f))/m;v=sum(rank(z)*t for z,t in Z.items())/(m*m)
    H=log_bounds(m);HZ=entropy(F(t,m*m) for t in Z.values())
    if u:
        assert H[1]-HZ[0]>=v*log_bounds(1/u)[0]-1
    good=[j for j in range(d) if p[j]<=F(1,2)];bad=[j for j in range(d) if j not in good]
    rng.shuffle(good);rng.shuffle(bad);mask=0;prev=(F(0),F(0));lower=0
    for j in good+bad:
        mask|=1<<j
        cur=entropy(F(t,m) for t in Counter(z&mask for z in f).values())
        lower+=(1-p[j])*(cur[0]-prev[1]);prev=cur
    # phi > 1618033/1000000, verified below. This weakens the analytic inequality.
    assert HZ[1]>=F(1618033,1000000)*lower
    return 1
rng=Random(601)
count=sum(check(f,d,rng) or 0 for d in range(1,5) for f,_ in supports(d))
root_lower=F(2236067977,10**9)
root_upper=F(2236067978,10**9)
assert root_lower**2 < 5 < root_upper**2
assert F(145896,10**6) < (7-3*root_upper)/2
assert (7-3*root_lower)/2 < F(145901,10**6)
assert 49>45 and 8**40>2**36*5**25*3**15
print('all nontrivial rank coins and good-before-bad entropy orders through four points:',count)
print('interval coefficient in the quadratic lower bound: 0.145896 < (7-3 sqrt(5))/2 < 0.145901')
