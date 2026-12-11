"""Finite common-fibre tests and global-cap ledger census. Natural logarithms."""
import csv
import gzip
import math
import sys
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'hybrid_k_attack'))
from finite import families

s = F(6112, 10000)
theta = (F(1, 2)-s*s)/(s-s*s)-F(14, 1000)
t = float(theta)


def entropy(x):
    return -x*math.log(x)-(1-x)*math.log1p(-x) if 0 < x < 1 else 0.


def masks(v):
    a = v
    while True:
        yield a
        if not a:
            break
        a = (a-1) & v


@lru_cache(None)
def gate_bounds(rates):
    # Feasible gates lower-bound P+. Independently best diagonals upper-bound it.
    total = sum(c for _, c in rates)
    law = [(float(x), c / total) for x, c in rates]
    def score(diag):
        g = [(x, p, p*math.sqrt(entropy(diag(x)))) for x, p in law]
        best = 0.
        for u, _ in [(0, 0), *law]:
            a = sum(x*p for x,p,_ in g if x >= u)
            low = sum(v for x,_,v in g if x < u)
            hi = sum(v for x,_,v in g if x >= u)
            best = max(best, hi*hi + (low*low/(1-a) if a < 1 else 0))
        return best
    upper = score(lambda x: min(x, max(.5, x*x)))
    trials = {.5, *[x for x,_ in law if .5 <= x <= math.sqrt(.5)]}
    lower = max([score(lambda x: x*x)] +
                [score(lambda x: x*x+(.5-z*z)*min(x/z,(1-x)/(1-z))**2) for z in trials])
    return lower, upper


def case(f, v, order):
    counts = Counter(x & v for x in f)
    fibres = {}
    for c in masks(v):
        groups = defaultdict(list)
        for x in f:
            groups[x & c].append(x)
        prob = t**c.bit_count()*(1-t)**(v^c).bit_count()
        for b, sub in groups.items():
            fibres[c,b] = (prob*len(sub)/len(f), sub)
    common = [0.]*3
    for weight, sub in fibres.values():
        p = {x: n/len(sub) for x,n in Counter(x & v for x in sub).items()}
        out = p
        for j in range(3):
            new = defaultdict(float)
            for x,a in out.items():
                for y,b in p.items():
                    new[x|y] += a*b
            out = new
            common[j] += weight*sum(z*math.log(counts[word]) for word,z in out.items())
    lower = upper = 0.
    prior = v
    for bit in order:
        den = Counter(x & prior for x in f)
        omitted = Counter(x & prior for x in f if not x & bit)
        q = {y:F(omitted[y],n) for y,n in den.items()}
        for weight,sub in fibres.values():
            sig = tuple(sorted(Counter(q[x & prior] for x in sub).items()))
            lo,hi = gate_bounds(sig)
            lower += weight*lo
            upper += weight*hi
        prior |= bit
    return [(x-upper,x-lower) for x in common]


def census(n):
    # Every labeled panel/order is represented by relabeling V to the low bits
    # and exterior sites in read order. Orbit multiplicities restore the totals.
    catalog = dict(families(n))
    eligible = set()
    hist = Counter()
    for code,f in catalog.items():
        if len(f)<2: continue
        m = max(sum(bool(x & (1<<i)) for x in f) for i in range(n))
        if 2*m <= len(f):
            eligible.add(code)
            incidence = {tuple((x>>i)&1 for x in f) for i in range(n)}
            dim = sum(any(col) for col in incidence)
            assert len(f)==2**dim
        for cap in (F(1,2),F(45,100),F(2,5)):
            hist[cap] += m <= cap*len(f)
    print(n,'families',len(catalog),'nontrivial cap counts',dict(hist))
    totals = defaultdict(Counter)
    extrema = {}
    for nv in range(1,n+1):
        v = (1<<nv)-1
        orders = list(permutations(range(nv)))
        seen = set()
        multiplicity = math.perm(n,n-nv)
        for code,f in catalog.items():
            if code in seen: continue
            orbit = {sum(1<<((x & ~v) | sum(((x>>i)&1)<<j for i,j in enumerate(perm))) for x in f) for perm in orders}
            seen.update(orbit)
            values = case(f,v,[1<<i for i in range(nv,n)])
            count = multiplicity*len(orbit)
            for k,(lo,hi) in enumerate(values,2):
                for group in ['all'] + (['half'] if code in eligible else []):
                    key = group,k
                    label = 'failure' if hi < -1e-10 else 'positive' if lo > 1e-10 else 'zero_at_precision' if max(abs(lo),abs(hi))<1e-10 else 'unresolved'
                    totals[key][label] += count
                    if key not in extrema or hi < extrema[key][0]:
                        extrema[key] = hi,lo,code,v
    for key,val in sorted(totals.items()):
        print(n,key,dict(val),'minimum upper, corresponding lower/code/V',extrema[key])
    ledgers = [(ROOT/'adaptive_cut_partial'/f'cube{n}.csv.gz','X')]
    hybrid = ROOT/'hybrid_k_attack'/('families.csv' if n==3 else 'all4.csv')
    ledgers += [(hybrid,'Xmask'),(hybrid,'Xunit')]
    for path,column in ledgers:
        groups = defaultdict(list)
        with (gzip.open if path.suffix=='.gz' else open)(path,'rt') as stream:
            for row in csv.DictReader(stream):
                code=int(row['family'])
                if code not in eligible or row.get('law','uniform')!='uniform': continue
                if 'mode' in row and (row['mode']!='public' or row['protocol']!='full'):continue
                groups[row['protocol']].append((float(row[column]),code,int(row['V'])))
        for key,values in groups.items():
            print(n,'half',key,column,len(values),'negative',sum(x[0]<-1e-10 for x in values),'min max',min(values),max(values))
    assert totals['all',2]['failure']==0
    assert sum(totals['all',2].values())==len(catalog)*sum(math.perm(n,k) for k in range(n))


def lift_test():
    # First exterior tag has conditional omission 1/c_x in its own high cell.
    # Subsequent tags given all earlier tags absent from the omitted-tag list
    # have reciprocal remaining fibre size. Work with 100-bit physical words.
    tags=(1<<96)-1
    f=[]; j=0
    for x,c in enumerate((41,21,21,17)):
        f.append((tags<<2)|x)
        for _ in range(c-1):
            f.append(((tags^(1<<j))<<2)|x)
            j+=1
    assert len(set(f))==100 and all((x|y) in set(f) for x in f for y in f)
    for v in (1,2,3):
        order=[1<<i for i in range(98) if not v>>i&1]
        print('lift',v,'ascending exterior order (lower,upper) for k=2,3,4',case(f,v,order))
    print('143',case([0,1,2,3,7],4,[1,2]))


if __name__=='__main__':
    print('theta',theta,float(theta))
    for n in (3,4):
        census(n)
    lift_test()
