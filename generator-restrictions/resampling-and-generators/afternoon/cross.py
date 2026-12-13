"""Note 62. Use python3 -IB cross.py [--direct]. No other scripts required."""
from pathlib import Path
from tempfile import TemporaryDirectory
from itertools import combinations,permutations
from fractions import Fraction as Q
from collections import Counter
from math import prod
import subprocess,sys

def exact(D,U,order):
    def mass(A,t):
        return prod(k**k for k in Counter(x&t for x in A).values())
    x=Q(1)
    p=0
    for i in order:
        t=p|1<<i
        x*=Q(mass(U,p),mass(U,t))**sum(d>>i&1 for d in D)
        x/=Q(mass(D,p),mass(D,t))**sum(1-(u>>i&1) for u in U)
        p=t
    return x

def main():
    if not __debug__:raise RuntimeError('requires assertions')
    direct='--direct' in sys.argv
    inp=[]
    for i in range(1,17):
        z=i**32768
        k=z.bit_length()-1
        hi=k+int(z!=1<<k)
        assert 1<<k<=z<=1<<hi
        inp.append(f'{k} {hi}\n')
    with TemporaryDirectory() as tmp:
        out=Path(tmp)/'cross'
        subprocess.run(['clang++','-std=c++20','-O3','-fsanitize=undefined','-fno-sanitize-recover=all',
                        str(Path(__file__).resolve().with_suffix('.cpp')),'-o',out],check=True)
        r=subprocess.run([out]+(['direct'] if direct else []),
                         input=''.join(inp).encode(),capture_output=True,check=True)
    print('mode','all ordered ties' if direct else 'adverse ties')
    print(r.stderr.decode().strip())
    extra=Counter()
    for s in r.stdout.splitlines():
        x,y,*p=s.split()
        a,b=int(x,16),int(y,16)
        assert 1<=a<65536 and 1<=b<65536 and len(p)==15
        v=list(map(int,p))
        u=prod(k**z for k,z in enumerate(v,2) if z>0)
        w=prod(k**(-z) for k,z in enumerate(v,2) if z<0)
        assert u>=w,(a,b,v)
        extra['equal' if u==w else 'positive']+=1
    assert sum(extra.values())==sum(int(s.split('exact=')[-1]) for s in r.stderr.decode().splitlines())
    print('exact fallback:',dict(extra))
    D=(1,2,3,6,7,9,11,13,15)
    U=(11,15)
    assert all(x|y in D for x,y in combinations(D,2)) and all(x|y in U for x in U for y in D)
    assert [sum(d>>i&1 for d in D) for i in range(4)]==[7,6,4,4]
    bad=exact(D,U,range(4))
    assert bad<1
    print('Wrong order D first, 2^(ab*gap) =',bad)
    for p in permutations((0,1,3)):
        assert exact(D,U,p+(2,))>=1
    print('PASS. All four-coordinate instances with U frequencies in decreasing order.')
if __name__=='__main__':main()
