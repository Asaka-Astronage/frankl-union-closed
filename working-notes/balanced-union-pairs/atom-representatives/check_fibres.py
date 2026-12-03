"""Enumerate tagged families, actual lifts, and all shattered choices of 00 coordinates."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import log2
from pathlib import Path
import sys

sys.dont_write_bytecode = True
WORK = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(WORK / "projection-fibres"))
from check_projection import closed_families, rows, six
sys.path.insert(0, str(WORK / "../fiber-entropy/finite-probes"))
from check_f1 import census

EPS = 1e-9


def entropy(counts):
    mass = sum(counts)
    return sum(n * log2(mass / n) for n in counts if n) / mass


def submasks(mask):
    s = mask
    while True:
        yield s
        if s == 0:
            return
        s = (s - 1) & mask


def cells(family, x, y):
    tags = x | y
    return tuple(tuple(s & ~tags for s in family if s & tags == p)
                 for p in (0, x, y, tags))


def union_all(items):
    z = 0
    for item in items:
        z |= item
    return z


def marginal(f, bit):
    return sum(bool(x & bit) for x in f) / len(f)


def stats(f, e, p):
    table = defaultdict(Counter)
    for x in f:
        table[x & e][x & p] += 1
    k = p.bit_count()
    fcost = dcost = lcost = 0.
    for cnt in table.values():
        weight = sum(cnt.values()) / len(f)
        assert all((s | bit) in cnt for s in cnt for bit in bits(p))
        fcost += weight * (k - log2(len(cnt)))
        dcost += weight * (log2(len(cnt)) - entropy(cnt.values()))
        lcost += weight * (log2(sum(cnt.values())) - entropy(cnt.values()))
    assert -EPS <= dcost <= lcost + EPS
    he = entropy([sum(c.values()) for c in table.values()])
    assert abs(he - (log2(len(f))-k+fcost+dcost-lcost)) < EPS
    return table, he, fcost, dcost, lcost


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


def atom_charges(arm, d, e, p, out, weight):
    """Use the smallest Boolean 00 row switching a given single bit on."""
    if len(d) != 1 << p.bit_count():
        return
    atom = {s & p:s for s in d}
    hidden = union_all(d) & ~p
    groups=defaultdict(list)
    for row in arm:
        groups[row&e,row&p].append(row)
    for (s,u),group in groups.items():
        prefix=0
        old=0.
        charges={}
        for bit in bits(hidden):
            prefix |= bit
            value=entropy(Counter(row&prefix for row in group).values())
            charges[bit]=value-old
            old=value
        assert abs(old-log2(len(group)))<EPS
        for j in bits(p&~u):
            z=atom[j]
            target=groups[s,u|j]
            actual={row|z for row in group}
            assert actual <= set(target)
            charge=sum(c for bit,c in charges.items() if bit&z)
            assert log2(len(group))-log2(len(target)) <= charge+EPS
            out['one-atom tests']+=weight
            out['one-atom strict loss']+=weight*(len(group)>len(target))


def count_images(axes, target, k, eproj=-1):
    """Repeated axes are allowed. Check each Harris product using integers."""
    volume = 1 << k
    projected_target = Counter()
    for s, cnt in target.items():
        projected_target[s & eproj] += sum(cnt.values())
    masses = Counter()
    sum_f = 0.
    for axis in axes:
        total = sum(sum(c.values()) for c in axis.values())
        sum_f += sum(sum(c.values()) * log2(volume / len(c)) for c in axis.values()) / total
    for tup in product(*(a.items() for a in axes)):
        outer = union_all(t[0] for t in tup) & eproj
        common = set(tup[0][1])
        sizes = mass = 1
        for _, c in tup:
            common.intersection_update(c)
            sizes *= len(c)
            mass *= sum(c.values())
        assert len(common) * volume ** (len(tup) - 1) >= sizes
        assert len(common) <= projected_target[outer]
        if eproj == -1:
            assert common <= target[outer].keys()
        masses[outer] += mass
    H = entropy(masses.values())
    assert H <= log2(sum(projected_target.values())) - k + sum_f + EPS
    return H


def binary_entropy(p):
    if p <= 0 or p >= 1:
        return 0.
    return -p * log2(p) - (1-p)*log2(1-p)


def is_cube(family):
    if 0 not in family:
        return False
    blocks = {tuple(x for x in family if x & b) for b in bits(union_all(family))}
    return len(family) == 1 << len(blocks)


def examine(family, n, weight, out, repeated=True):
    u = (1 << n) - 1
    if u not in family or len(family) % 2:
        return
    fair = sum(i for i in bits(u) if marginal(family,i) == 0.5)
    for x,y in combinations(bits(fair),2):
        d,a,b,h = cells(family,x,y)
        if not a:
            continue
        assert len(a) == len(b) and len(d) == len(h) and d
        w = union_all(d)
        e = u & ~(w | x | y)
        out['pairs'] += weight
        if fair == u:
            out['fully fair pairs'] += weight
        for p in submasks(w):
            volume = 1 << p.bit_count()
            if len({s & p for s in d}) != volume:
                continue
            out['shattered sets'] += weight
            if not ((e | p) & ~fair):
                out['retained points fair'] += weight
                if len(h) < len(a):
                    out['retained fair, h<a'] += weight
            if volume == len(d):
                out['bijective choices'] += weight
                if fair == u and any(z & p == 0 for z in h):
                    assert is_cube(family) and len(a) == len(h)
                    out['rigidity instances'] += weight
            if repeated:
                for arm in (a,b):
                    atom_charges(arm,d,e,p,out,weight)
            ta,ha,fa,da,la = stats(a,e,p)
            tb,hb,fb,db,lb = stats(b,e,p)
            th,*_ = stats(h,e,p)
            out['nonzero hidden'] += weight * (la+lb > EPS)
            out['nonuniform private'] += weight * (da+db > EPS)
            out['positive density costs'] += weight * (fa+fb > EPS)
            hz = count_images([ta,tb], th, p.bit_count())
            out['positive mixed exterior entropy'] += weight * (hz > EPS)
            for arm, other, tab, he, fcost, dcost in ((a,b,ta,ha,fa,da),(b,a,tb,hb,fb,db)):
                size = sum((s&p).bit_count() for s in arm)/len(arm)
                for v in (1.,1/8,1/96):
                    q = 2**(-1-v)
                    penalty = -0.5*log2(4*q*(1-q))
                    rhs = dcost + p.bit_count()*penalty + (size-p.bit_count()/2)*log2((1-q)/q)
                    assert v*fcost <= rhs+EPS
                if repeated:
                    for t,r in ((1/8,2),(1/8,5)):
                        low = sum(i for i in bits(e) if marginal(arm,i) <= t)
                        # Group equal exterior traces before the power to keep the test small.
                        projection = defaultdict(Counter)
                        for s,c in tab.items():
                            projection[s&low].update(c)
                        hrs = count_images([projection]*r, projection, p.bit_count())
                        kap = binary_entropy((1-t)**r)/binary_entropy(t)
                        hlow = entropy(Counter(s&low for s in arm).values())
                        assert kap*hlow <= hrs+EPS
                        assert hrs <= log2(len(arm))-p.bit_count()+r*fcost+EPS
                        high=e^low
                        delta=min((1-marginal(other,i) for i in bits(high)),default=1.)
                        hhigh=entropy(Counter(s&high for s in arm).values())
                        assert delta*hhigh <= hz+EPS
                        assert delta*(he-hlow) <= hz+EPS


def run():
    for n in (2,3,4,5,6):
        out = Counter()
        if n <= 4:
            families = ((f,1) for f in closed_families(n))
        elif n == 5:
            families = ((rows(mask),w) for mask,w,_ in census(n))
        else:
            families = ((rows(mask),w) for mask,w,_ in six()
                        if all(2*sum(bool(s & i) for s in rows(mask)) == mask.bit_count()
                               for i in bits(63)))
        for f,w in families:
            examine(f,n,w,out,repeated=(n<=4 or n==6))
        print(n, dict(out), flush=True)


if __name__ == '__main__':
    run()
