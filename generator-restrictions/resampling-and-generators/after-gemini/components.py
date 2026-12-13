"""Note 47. Verify all connected components on at most five generators.
Use --direct to replace canonical representatives by actual row unions.
A C++20 compiler is required. No floating point and no LP solver.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations
from hashlib import sha256
from math import prod
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess, sys

def parts(m):
    # Orbit only the high masks, then use ALL choices of low masks.
    # The full mask is always excluded by the one-generator entropy test.
    n=1<<m
    high=[x for x in range(1,n-1) if x.bit_count()>=3]
    light=sum(1<<(x-1) for x in range(1,n-1) if x.bit_count()<3)
    def code(xs):return sum(1<<(x-1) for x in xs)
    images=[[sum(1<<p[i] for i in range(m) if x>>i&1)
             for x in high] for p in permutations(range(m))]
    seen=set()
    for k in range(len(high)+1):
        for group in combinations(range(len(high)),k):
            if code(high[i] for i in group) in seen:continue
            orbit={code(row[i] for i in group) for row in images}
            assert not (seen&orbit)
            seen.update(orbit)
            yield min(orbit),light,len(orbit)
    assert len(seen)==1<<len(high)

def inputs():
    # floor(2^32 * 2^(e/(2*l))) by exact integer roots
    for l in range(1,33):
        for e in range(4*l+1):
            x=1<<(64*l+e)
            lo=0
            hi=1<<35
            while hi-lo>1:
                t=(hi+lo)//2
                if t**(2*l)<=x:lo=t
                else:hi=t
            assert lo**(2*l)<=x<(lo+1)**(2*l)
            yield str(lo)
    for m in range(2,6):
        z=list(parts(m))
        print('m',m,'high-mask orbits',len(z),'representative tests',len(z)*(1<<z[0][1].bit_count()))
        yield str(len(z))
        for a,b,c in z:yield f'{a} {b} {c}'

def support(code,m):
    masks=[j for j in range(1,1<<m) if code>>(j-1)&1]
    ss=[frozenset(x for x in masks if x>>i&1) for i in range(m)]
    H={frozenset()}
    for s in ss:H|={t|s for t in H}
    return ss,H

def finish(S,H):
    m,l=len(S),len(H)
    q={x:sum(x not in row for row in H) for x in frozenset.union(*S)}
    def low(s):
        return min((q[i] for i in s),default=l)
    best=[low(s) for s in S]
    pairs=[]
    for i,j in combinations(range(m),2):
        if X:=S[i]&S[j]:
            x=low(X)
            e=2*l-low(S[i]-S[j])-low(S[j]-S[i])
            if (x*x)**l < ((best[i]*best[j])**l<<e):
                pairs.append((i,j,x*x,e))
    # Tuples are (number of paid pairs, number of singles). Reuse allowed.
    for k,h in [(2,1),(2,0),(1,3),(3,1),(3,0),(1,2),(5,0)]:
        for P in combinations_with_replacement(pairs,k):
            a=tuple(i for p in P for i in p[:2])
            den=prod(p[2] for p in P)
            e=sum(p[3] for p in P)
            for R in combinations_with_replacement(range(m),h):
                v=den*prod(best[i] for i in R)
                d=max(sum(x in S[i] for i in a+R) for x in q)
                if v**l <= (l**((2*k+h-d)*l)<<e):
                    return k,h,d
    raise ArithmeticError((S,l))

def main():
    if not __debug__:raise RuntimeError('assertions required')
    direct='--direct' in sys.argv
    print('mode','actual unions' if direct else 'canonical masks')
    text='\n'.join(inputs())+'\n'
    with TemporaryDirectory() as tmp:
        file=Path(tmp)/'scan'
        src=Path(__file__).with_suffix('.cpp')
        subprocess.run(['clang++','-O3','-std=c++20','-fsanitize=undefined',
                        '-fno-sanitize-recover=all',str(src),'-o',str(file)],check=True)
        result=subprocess.check_output([str(file)]+(['direct'] if direct else []),input=text.encode())
    print('C++ table SHA256',sha256(result).hexdigest())
    print('m, labelled choices, irreducible, connected, dense connected, singles, one pair, doubled, pending')
    stats=Counter()
    left=Counter()
    sparse=Counter()
    complete=[]
    for line in result.decode().splitlines():
        tag,*nums=line.split()
        if tag=='COUNT':
            print(' '.join(nums))
            m,total,irr,con,dense,sing,one,doubled,pending=map(int,nums)
            assert total==1<<((1<<m)-2) and con==sing+one+doubled+pending
            assert pending==left[m]
            complete.append(m)
        else:
            assert tag=='ROW'
            m,code,l,weight=map(int,nums)
            S,H=support(code,m)
            assert l==len(H)
            w=finish(S,H)
            left[m]+=weight
            stats[m,w]+=weight
            if l<(1<<(m-1)):sparse[m]+=weight
    assert complete==[2,3,4,5]
    print('final weighted checks by (generators, (pairs, singles, depth))')
    for key,v in sorted(stats.items()):print(key,v)
    print('of those below half density',dict(sparse))
    print('PASS no component unresolved; full masks and m=1 handled in the proof')

if __name__=='__main__':main()
