"""Exact distance-threshold counts in Cartesian powers, grouping identical outputs."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import accumulate
from math import comb
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import families

def types(family, bit, stride, layers):
    left = [a for a in family if bit is None or not a>>bit&1]
    right = [b for b in family if bit is None or b>>bit&1]
    rows = Counter()
    for a in left:
        for b in right:
            rows[a|b] += 1 << (stride * (a^b).bit_count())
    grouped = Counter()
    for z, polynomial in rows.items():
        sizes = z.bit_count() if layers=="size" else 0
        sides = (sum(a&z==a for a in left)*sum(b&z==b for b in right)
                 if layers=="log" else 1)
        grouped[sizes,sides,polynomial] += 1
    return grouped, len(left)

def products(entries, copies):
    """Count output type multisets by their multinomial multiplicities."""
    (size, sides, poly), count = entries[0]
    if len(entries)==1:
        yield size*copies, sides**copies, poly**copies, count**copies
        return
    for i in range(copies+1):
        for k, d, p, v in products(entries[1:], copies-i):
            yield k+size*i, d*sides**i, p*poly**i, v*count**i*comb(copies,i)
        if copies==0: return

def evaluate(family, n, m, bit, layers):
    # Kronecker substitution. Each coefficient of any product counts at most |F|^(2m) pairs.
    stride=(len(family)**(2*m)).bit_length()
    stride=((stride+7)//8)*8
    mix,g0=types(family,bit,stride,layers)
    full,_=types(family,None,stride,layers)
    degree=m*n
    width=stride//8
    sums=defaultdict(lambda:[[0]*(2*degree+2) for i in range(2)])
    for k,d,p,ways in products(list(full.items()),m-1):
        for (size,sides,poly),v in mix.items():
            coeff=(p*poly).to_bytes(width*(degree+1),'little')
            cs=list(accumulate(int.from_bytes(coeff[i:i+width],'little') for i in range(0,len(coeff),width)))
            total=cs[-1]
            m1,m2=sums[size+k if layers=='size' else (sides*d).bit_length()-1]
            w=ways*v
            for j,r in enumerate(cs):
                # <= j and >= j+1, including the full row as <= degree.
                l=r*w; m1[j]+=l; m2[j]+=r*l
                r=total-r; l=r*w; idx=degree+1+j
                m1[idx]+=l; m2[idx]+=r*l
    H=[0]*(2*degree+2)
    for m1,m2 in sums.values():
        for j,(a,b) in enumerate(zip(m1,m2)):
            if b: H[j] += -(-a*a//b)
    j=max(range(len(H)),key=H.__getitem__)
    cond=('le',j) if j<=degree else ('ge',j-degree)
    den=g0*len(family)**(m-1)
    print(layers,n,m,bit,'all',H[degree],'max',H[j],'G0',den,'threshold',cond,
          'ratio',float(Fraction(H[j],den)),flush=True)
    return H[j],den,cond

if __name__=='__main__':
    cases = [('pentagon',3,0,'size'),('pentagon',7,0,'size'),
             ('z11_343',4,0,'size'),('z11_343',5,0,'size'),
             ('z11_343',4,0,'log'),('eight27',5,0,'log'),('pentagon',48,0,'log')]
    for key,m,x,layer in cases:
        F,n=getattr(families,key)()
        high,g0,cond=evaluate(F,n,m,x,layer)
        if (key,m,layer)==('pentagon',3,'size'): assert (high,g0)==(1440,1536)
        if (key,m,layer)==('z11_343',4,'size'): assert (high,g0,cond)==(3926880804,4317835949,('ge',30))
        if (key,m,layer)==('z11_343',4,'log'): assert high==7189999845
        if (key,m,layer)==('eight27',5,'log'): assert high==7358316
        if m==48: assert cond==('ge',67) and high<g0
