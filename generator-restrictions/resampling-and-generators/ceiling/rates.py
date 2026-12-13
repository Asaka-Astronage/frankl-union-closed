"""Note 42. Rational bookkeeping and optional diagnostic for the public table.
No assumption about the validity of the underlying entropy inequality is tested.
"""
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import sys

def check(cond):
    if not cond:
        raise ArithmeticError("check failed")

c, s, k0, k1, eps = map(Q, ("0.40166","0.022","0.764","0.85","0.000005"))
q = 1-c
D = (1+k0)+s*(1+k1)
A = D-(1+s)/2
delta = eps/A
r = 1-delta
old, new = c*(D+eps)/D, c/r
check(0 < delta < c and old < new < Q(1,2))
check(D+eps == D+A*delta)
check((1-(delta+delta**2)/2)*(1+s)+(1-delta**2)*(k0+s*k1) == r*(D+eps))
print("D",D,"A",A,"delta",delta)
print("source",old,format(float(old),".16f"))
print("with tags",new,format(float(new),".16f"))
print("gain in percentage points",format(float((new-old)*100),".12f"))
means = [11*(c-delta)/r, 11*c/r]
for bit, mean in zip((1,0), means):
    check(4 < mean < 5 and r*mean/11+bit*delta==c)
print("ordinary tag means", *means)
# For an ordinary arm, either tag is a subset of size four or five.
# Enumerate the possible sizes of the two unions for each number of fixed arms.
def possible_sizes(count, group):
    if count == 0:
        return range(4,11)
    if group == 1:
        return [11]
    return [0] if count==2 else [4,5]
for count in range(3):
    for a in possible_sizes(count,1):
        for b in possible_sizes(count,2):
            check(int(a==11)+int(b==0)==count)
    check(Q(count,2)**2==Q(count,4)+Q(int(count==2),2))
print("PASS constant and tag checks")

def diagnostic(path):
    data=Path(path).read_bytes()
    check(sha256(data).hexdigest()=="f54baf1222a616656fc5529d70a16731f463694f5723c368a92aca28dc4a56bb")
    it=iter(map(int,data.split()))
    def take(n):
        return [next(it) for _ in range(n)]
    def counted():
        return take(next(it))
    def vals(n,scale=10**10):
        return [Q(v,scale) for v in take(n)]
    def base(e,coef):
        return sum(a*b for a,b in zip(coef,(1,2*q,q*q,2*e,2*q*e,e*e)))
    margins=[]
    grid, sigma, knots=counted(),counted(),counted()
    for _ in range(next(it)):
        lo,hi,lam=vals(3,10**8)
        coef=vals(6)
        a,b,d,f=vals(4)
        take(len(knots)+2*len(grid))
        for e in (Q(1,4000),Q("0.366")):
            for t in (lo,hi):
                total=base(e,coef)+2*t*(a+b*q+d*e)+f*t*t
                margins.append((total/e-D,e))
    for _ in range(next(it)):
        grid=counted()
        rho=next(it)
        for _ in range(next(it)):
            lo,hi=vals(2,1000)
            take(2*len(grid))
            knots=counted()
            coef=vals(6)
            take(3*len(knots))
            for e in (lo,hi):
                margins.append((base(e,coef)/e-D,e))
        take(7*len(grid)*(len(grid)-1))
    check(next(it,None) is None and len(margins)==160)
    extra,at=min(margins)
    tiny=2*q*(k0+Q(3,4))-D-Q(25,4000)
    print("diagnostic only, mean endpoints",len(margins),"minimum",extra,"at",at)
    print("small-entropy expression",tiny)
    check(min(extra,tiny)>Q("0.00000876"))
    print("PASS endpoints only; no new full certificate claimed")

if len(sys.argv)>1:
    diagnostic(sys.argv[1])
