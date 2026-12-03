"""Verify the biased witness inequality and cube-cover counts on labelled families."""
from collections import Counter
from functools import cache, reduce
from itertools import combinations, combinations_with_replacement, product
from math import log2
from operator import or_
from pathlib import Path
import sys

OLD = Path(__file__).resolve().parent.parent / "../fiber-entropy/finite-probes"
sys.path.insert(0, str(OLD))
from check_f1 import six, rows
from check_small_shapes import shapes, column_systems


def h2(p):
    return -sum(t*log2(t) for t in (p, 1-p) if t)


@cache
def cubes(arm):
    """Generate from the bottom and its d atoms; private bits certify injectivity."""
    result = {}
    for idx, base in enumerate(arm):
        atoms = [(j,x) for j,x in enumerate(arm) if x != base and x & base == base]
        for d in range(len(arm).bit_length()):
            for chosen in combinations(atoms,d):
                generators = [x & ~base for _,x in chosen]
                private = [g & ~reduce(or_, (w for k,w in enumerate(generators) if k!=i),0)
                           for i,g in enumerate(generators)]
                if not all(private):
                    continue
                words = [base]
                for g in generators:
                    words += [x | g for x in words]
                if not set(words).issubset(arm):
                    continue
                indices = sum(1<<arm.index(x) for x in words)
                assert indices not in result
                result[indices] = tuple(words), tuple(private)
    return result


@cache
def cover_profile(arm):
    """Largest covered row count for 0,1,... cubes, retaining all overlaps."""
    masks = sorted(cubes(arm), key=int.bit_count, reverse=True)
    maximal = []
    for mask in masks:
        if not any(mask & other == mask for other in maximal):
            maximal.append(mask)
    best = {0}
    record = [0]
    while record[-1] < len(arm):
        best = {covered | m for covered in best for m in maximal}
        record.append(max(map(int.bit_count,best)))
    return tuple(record)


def probability_sets(n):
    family = tuple(range(1<<n))
    cases = []
    for words,private in cubes(family).values():
        options = [[1<<i for i in range(n) if v & (1<<i)] for v in private]
        for pivots in product(*options):
            for inside in range(1,1<<len(words)):
                sample = [x for k,x in enumerate(words) if inside & (1<<k)]
                missing = tuple(sum(not x & (1<<i) for x in sample) for i in range(n))
                cases.append((words,len(pivots),tuple(p.bit_length()-1 for p in pivots),
                              missing,len(sample)))
    return cases


@cache
def joins(words,others):
    return len({x|y for x in words for y in others})


def biased_cubes(n):
    laws = probability_sets(n)
    counts = Counter()
    for (a,d,pa,ma,sa),(b,e,pb,mb,sb) in product(laws,repeat=2):
        support = joins(a,b)
        den = sa*sb
        num = sa*sum(mb[i] for i in pa) + sb*sum(ma[i] for i in pb)
        deficit = d+e-log2(den)
        counts['pairs'] += 1
        if num > den*(support.bit_length()-1) and support**den < 2**num:
            counts['unpenalised fails'] += 1
        # Fixed threshold and the strongest in a small mesh, including the
        # exact unpenalised integer check when both laws are uniform on cubes.
        if den == 1<<(d+e):
            assert 2**num <= support**den
        for eta, cost in PARAMETERS:
            assert num/den <= log2(support)+eta*(d+e)+cost*deficit+1e-10
    print('all actual cubes, private-pivot choices, nonempty assigned subsets',n,
          'individual laws',len(laws),dict(counts),flush=True)


PARAMETERS = [(eta,1/(1-h2(.5+eta))) for eta in (.05,.125,.25,.375,.49)]


def check_pair(a,b,n,counts,weight=1):
    a,b = tuple(sorted(a)),tuple(sorted(b))
    size = len(a)
    assert len(b)==size
    jm = {x|y for x,y in product(a,b)}
    j = len(jm)
    surplus = max([0]+[sum(bool(x & (1<<i)) for x in a+b)-size for i in range(n)])
    eps = surplus/size
    # Enumerate ALL distinct partner outputs and their disjoint triple boxes.
    na = {x:[c for c in a if not x&c] for x in a}
    nb = {y:[c for c in b if not y&c] for y in b}
    used = set()
    for x,y in product(a,b):
        for v,w in product({x|d for d in nb[y]},{c|y for c in na[x]}):
            z = x|y
            assert (z&v,z&w)==(x,y)
            assert (z,v,w) not in used
            used.add((z,v,w))
    leaves = sum(map(bool,na.values()))*sum(map(bool,nb.values()))
    assert leaves <= len(used) <= j**3
    profiles = [cover_profile(f) for f in (a,b)]
    ca,cb = (len(p)-1 for p in profiles)
    counts['pairs'] += weight
    counts['boxes larger than single-partner count'] += weight*(len(used)>leaves)
    counts['distinct triples'] += weight*len(used)
    counts['j<a'] += weight*(j<size)
    counts['max of two minimum cover numbers'] = max(
        counts['max of two minimum cover numbers'], ca,cb)
    counts['cover number >1 on both arms'] += weight*(min(ca,cb)>1)
    for i,k in product(range(1,ca+1),range(1,cb+1)):
        ra,rb = profiles[0][i]/size,profiles[1][k]/size
        penalty = ra*log2(i/ra)+rb*log2(k/rb)
        for eta,cost in PARAMETERS:
            coeff = 1-eps-2*eta
            if coeff > 0:
                assert ((ra+rb)*log2(size)*coeff-2*cost*penalty
                        <= log2(size*j)+1e-10)
        counts['partial cover optima'] += weight


def one_arm(n):
    counts = Counter()
    for mask in range(1,1<<(1<<n)):
        arm = tuple(rows(mask))
        m = len(arm)
        if m<2 or any(x|y not in arm for x,y in combinations(arm,2)):
            continue
        freq = max(sum(bool(x&(1<<i)) for x in arm)/m for i in range(n))
        counts['families'] += 1
        counts['strict subhalf maximum'] += freq < .5
        for t,number in enumerate(cover_profile(arm)[1:],1):
            rho = number/m
            for eta,cost in PARAMETERS:
                coef = 2*(1-freq-eta)
                if coef>=0:
                    assert coef*rho*log2(m)-2*cost*rho*log2(t/rho)<=log2(m)+1e-10
            counts['optimal partial covers'] += 1
    print('one-arm inequality, fixed labelled ground',n,dict(counts),flush=True)


def catalogue():
    counts = Counter()
    for m in range(2,9):
        for left,right in combinations_with_replacement(shapes(m),2):
            if not(left[3] <= right[2] and right[3] <= left[2]):
                continue
            for cols in column_systems(m,left,right):
                arms = [tuple(sum(1<<k for k,c in enumerate(cols) if not c[s]>>x&1)
                              for x in range(m)) for s in (0,1)]
                check_pair(*arms,len(cols),counts)
    assert counts['pairs']==3660
    print('balanced reduced catalogue through seven data points',dict(counts),flush=True)


def physical():
    counts = Counter()
    for mask,weight,m in six():
        f = rows(mask)
        if len(f)!=2*m or any(sum(bool(x&(1<<i)) for x in f)!=m for i in range(6)):
            continue
        counts['families'] += weight
        for i,k in combinations(range(6),2):
            u,v=1<<i,1<<k
            a,b=[tuple(x^bit for x in f if x&(u|v)==bit) for bit in (u,v)]
            if not a:
                counts['twins'] += weight
                continue
            diagonal = [x for x in f if not x & (u|v)]
            for arm in (a,b):
                for x in arm:
                    partners = [row for row in arm if not row&x]
                    if not partners:
                        continue
                    centre = 0
                    for row in partners:
                        centre |= row
                    for s in diagonal:
                        if not s&x:
                            assert s & ~centre == 0 and (centre|s) in arm
                            counts['00 rows disjoint from a leaf'] += weight
            check_pair(a,b,6,counts,weight)
    assert counts['families']==203 and counts['pairs']==2265
    print('six-point physical families, orbit multiplicities',dict(counts),flush=True)


if __name__=='__main__':
    for n in range(1,4):
        biased_cubes(n)
        arms=[]
        for mask in range(1,1<<(1<<n)):
            fam = tuple(rows(mask))
            if len(fam)>=2 and all(x|y in fam for x,y in combinations(fam,2)):
                arms.append(fam)
        counts=Counter()
        for a,b in product(arms,repeat=2):
            if len(a)==len(b):
                check_pair(a,b,n,counts)
        print('all labelled equal-sized closed arms',n,dict(counts),flush=True)
    for n in range(1,5):
        one_arm(n)
    catalogue()
    physical()
