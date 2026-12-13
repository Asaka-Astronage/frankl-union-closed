"""Small independent exact checks of the moment and submodularity identities.
Uses only integer/rational finite sums; no calls to quadratic.py or the R code.
These are stress tests, not assumed inputs to the proof.
"""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict

def test(b):
    if not b: raise ArithmeticError('identity failed')

n=5
universe=list(range(32))
z=Q(2,5)
q=1-z
def score(row):
    return Q(row.bit_count(),5)
def y(row):
    return score(row)-z

# Check EVERY quadruple of ordered arms with the same union on five bits.
pairs=defaultdict(list)
for x,xp in product(universe,repeat=2):
    pairs[x|xp].append((x,xp))
count=0
# Multiply the linear and quadratic test by 5: u=6, k=5.
s=[i.bit_count()-2 for i in universe]
f=[6*i-i*i for i in s]
for g,listpairs in pairs.items():
    for (x,xp),(b,bp) in product(listpairs,repeat=2):
        for h in (b,bp):
            test(f[x|h]+f[xp|h]>=f[g]+f[h])
        test(f[x|b]+f[x|bp]+f[xp|b]+f[xp|bp]>=2*f[g]+f[b]+f[bp])
        count+=1
test(count==100000)
print('all shared-union arm quadruples on 5 bits',count)

# Three asymmetric or variable-size laws. They need not be union-closed.
dist=[{a:Q(1,10) for a in universe if a.bit_count()==2},
      {a:[0,Q(1,50),Q(2,25),Q(1,100)][a.bit_count()] for a in universe if 1<=a.bit_count()<=3},
      {3:Q(2,5),12:Q(1,5),20:Q(1,5),24:Q(1,5)}]
for nu in dist:
    test(sum(nu.values())==1)
    test(all(sum(p for a,p in nu.items() if a>>i&1)==z for i in range(n)))
    V=sum(p*y(x)**2 for x,p in nu.items())
    defects=[z-sum(p for x,p in nu.items() if x>>i&1 and x>>j&1)
             for i,j in product(range(n),repeat=2)]
    ed=sum(defects)/25
    ed2=sum(v*v for v in defects)/25
    mean=sum(px*py*y(x|xp) for x,px in nu.items() for xp,py in nu.items())
    moment=sum(px*py*y(x|xp)**2 for x,px in nu.items() for xp,py in nu.items())
    test(ed==z*q-V and mean==z*q)
    test(moment==2*q*V+ed2)
    test(moment<=z*q/3+z*(z-Q(1,3))/2+Q(87,100)*V)
    pi={x:p/(1-score(x)) for x,p in nu.items()}
    Z=sum(pi.values())
    pi={x:p/Z for x,p in pi.items()}
    t=sum(p*y(x) for x,p in pi.items())
    test(sum(p*y(x)**2 for x,p in pi.items())==q*t)
    test(all(pi[x]*(q-y(x))/(q-t)==p for x,p in nu.items()))
    for mask in range(32):
        # Make the hidden lower label depend on the visible row.
        r0=sum(p for x,p in pi.items() if not (x&mask))
        r=sum(p for x,p in nu.items() if not (x&mask))
        test((r0-r)**2<=r0*(1-r0)*t/(q-t))
    print('input rows',len(nu),'V',V,'independent union centered second moment',moment,'tilt shift',t)
print('All finite identities passed.')
