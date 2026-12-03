from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import prod
from random import Random

def families(d):
    for code in range(1, 1 << (1 << d)):
        f = [x for x in range(1<<d) if code>>x & 1]
        if all(code>>(x|y) & 1 for x in f for y in f):
            yield f

def upward(f, mask):
    return {s for s in range(mask+1) if s & mask == s and any(x & s == x for x in f)}

def rising(points, mask):
    orig = {x:x for x in points}
    for j in range(mask.bit_length()):
        bit = 1<<j
        if bit & mask:
            image = set(orig.values())
            orig = {x: (s if s|bit in image else s|bit) for x,s in orig.items()}
    return orig

def weighted(counts, mask):
    d = mask.bit_count()
    psi = rising(counts, mask)
    g = len(psi)
    assert len(set(psi.values())) == len(upward(psi.values(),mask)) == g
    domain = upward(counts,mask)
    intervals = set()
    for x,y in psi.items():
        interval = {s for s in domain if x&s == x and s&y == s}
        assert len(interval) == 1 << ((x^y).bit_count()) and intervals.isdisjoint(interval)
        intervals.update(interval)
    n = sum(counts.values())
    gap = d*n - sum(x.bit_count()*w for x,w in counts.items())
    for t in (1,2):
        z = sum(2**(t*(d-y.bit_count())) for y in psi.values())
        # (2) with the unrelaxed Gibbs estimate for ET.
        assert (len(domain)**(t*n) * z**n * prod(w**((t+1)*w) for w in counts.values())
                >= 2**(t*gap) * n**((t+1)*n))
    for p in (1,2,3,4):
        assert sum((2**p-1)**(d-y.bit_count()) for y in psi.values()) <= g**p

weight_count = 0
pairs = 0
for d in range(4):
    mask = (1<<d)-1
    fs = list(families(d))
    for a in fs:
        for w in range(mask+1):
            weighted(Counter(x&w for x in a), w)
            weight_count += 1
    items = [(a,upward(a,mask),Fraction(sum(x.bit_count() for x in a),len(a))) for a in fs]
    for a, ua, ea in items:
        for b,ub,eb in items:
            size = len(ua & ub)
            assert (size << d) >= len(ua)*len(ub)
            # log size >= (log(ab))/2 + d-E|X|-E|Y|.
            v = 2*(d-ea-eb)
            p,q = v.numerator,v.denominator
            assert size**(2*q)*2**max(0,-p) >= (len(a)*len(b))**q*2**max(0,p)
            pairs += 1
print('d<=3 ordered pairs', pairs, 'projected distributions', weight_count)

top_test = exact_up = 0
def four_cell(f, d):
    global top_test, exact_up
    deg = [sum(x>>i & 1 for x in f) for i in range(d)]
    if min(deg)==0:
        return
    full = (1<<d)-1
    for i,j in combinations(range(d),2):
        if min(deg[i],deg[j]) < max((z for k,z in enumerate(deg) if k not in (i,j)),default=0):
            continue
        mask = full ^ (1<<i | 1<<j)
        cells = [[],[],[],[]]
        for x in f:
            cells[((x>>i)&1)+2*((x>>j)&1)].append(x&mask)
        a,b,h = map(len,cells[1:]); w = min(a,b)
        if w == 0: continue
        hull = len(upward(cells[3],mask))
        assert hull**(2*(w+h)) >= (a*b)**w
        top_test += 1
        if all(2*z==len(f) for z in deg) and hull==h:
            assert h**(2*b+h) >= b**(2*b)
            exact_up += 1
for d in (2,3,4):
    for f in families(d):
        four_cell(f, d)

rng = Random(11877)
for _ in range(450):
    d = rng.randint(4,7); mask = (1<<d)-1
    f = {rng.randrange(1<<d) for _ in range(rng.randint(3,16))}
    while True:
        ff = f | {x|y for x in f for y in f}
        if f == ff: break
        f = ff
    four_cell(f,d)
    w = rng.randrange(1<<d)
    weighted(Counter(x&w for x in f),w)
print('top-two instances (all full support d<=4 and 450 random generated families)',top_test)
print('all-fair upclosed 11 instances among them',exact_up)
print('random additional weighted projection tests',450)

# Check (1) itself. For I>0 use directed rational enclosures. The strict
# slack check uses an upper bound on its right side and a lower on its left.
from functools import lru_cache
from math import isqrt
@lru_cache(None)
def ln_bounds(n):
    if n == 1: return Fraction(0),Fraction(0)
    def core(x):
        z = (x-1)/(x+1)
        total = sum((2*z**(2*k+1)/(2*k+1) for k in range(30)),Fraction(0))
        return total,total+2*z**61/(61*(1-z*z))
    k = n.bit_length()-1
    l,u = core(Fraction(n,2**k))
    l2,u2 = core(Fraction(2))
    return l+k*l2,u+k*u2
@lru_cache(None)
def bits(n):
    if n & (n-1) == 0: return (Fraction(n.bit_length()-1),)*2
    l,u = ln_bounds(n)
    l2,u2 = ln_bounds(2)
    return l/u2,u/l2

def check_loss(f,d):
    checks = 0
    for i,j in combinations(range(d),2):
        tag = (1<<i)|(1<<j)
        cells = [[x for x in f if x&tag == s] for s in (0,1<<i,1<<j,tag)]
        h,b,b2,h2 = map(len,cells)
        assert (h,b) == (h2,b2)
        if not b: continue
        free = (1<<d)-1 ^ tag
        w = free
        while True:
            one = Counter(x&w for x in cells[1])
            two = Counter(x&w for x in cells[2])
            J = len(upward([x&w for x in cells[3]],w))
            if len(one) == len(two) == b:
                assert J**(b+h) >= b**b
            else:
                ilow = sum(a*bits(a)[0] for a in [*one.values(),*two.values()])/(2*b)
                rad = 2*ln_bounds(2)[0]*bits(b)[0]*ilow
                precision = 2**50
                sq = Fraction(isqrt(rad.numerator*precision**2//rad.denominator),precision)
                assert (b+h)*bits(J)[0] >= b*(bits(b)[1] - 2*ilow - sq)
            checks += 1
            if w==0: break
            w = (w-1)&free
    return checks

proj = 0
for d in (2,3,4):
    for f in families(d):
        if all(2*sum(x>>i&1 for x in f) == len(f) for i in range(d)):
            proj += check_loss(f,d)
# Disjoint Boolean blocks, including repeated columns and large nonzero losses.
for blocks in ((3,12,48),(1,2,12,48),(1,2,4,8,16,32)):
    f = [sum(blocks[i] for i in range(len(blocks)) if m>>i&1) for m in range(1<<len(blocks))]
    proj += check_loss(f,6)
print('all-fair tag/projection triples, rational intervals or exact powers',proj)
