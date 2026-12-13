"""Notes 49-50. Run python3 -IB six.py with clang++ supporting C++20.
Use --direct for an additional 64-row union check at every search node.
All acceptance tests use integers. No external Python modules.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
from hashlib import sha256
from itertools import combinations_with_replacement
from math import comb
import subprocess
from itertools import combinations
from collections import Counter
from math import prod
import sys
def get(code):
    masks=[j for j in range(1,63) if code>>j&1]
    ss=[frozenset(x for x in masks if x>>i&1) for i in range(6)]
    H={frozenset()}
    for s in ss:H|={t|s for t in H}
    return ss,H
def weighted(H,q,l):
    a=min(q.values())
    groups=[frozenset(y for y in q if q[y]<=n) for n in sorted(set(q.values()))]
    for x in q:
        if q[x]!=a:continue
        R=[t for t in H if x in t]
        b=len(R)
        num=1
        den=a**(l*b)
        last=b**b
        for pts in groups:
            c=max(q[y] for y in pts)
            current=prod(t**t for t in Counter(s&pts for s in R).values())
            num*=last**(l-c)
            den*=current**(l-c)
            last=current
            if num>=den:return True
    return False
def test(S,H):
    m=len(S);l=len(H)
    q={x:sum(x not in row for row in H) for x in frozenset.union(*S)}
    if (l-min(q.values()))**(l-max(q.values()))>=min(q.values())**l:return 'image'
    if weighted(H,q,l):return 'weighted'
    def low(s):
        return min((q[i] for i in s),default=l)
    best=[low(s) for s in S]
    edges={}
    for i,j in combinations(range(m),2):
        if X:=S[i]&S[j]:
            x=low(X)
            e=2*l-low(S[i]-S[j])-low(S[j]-S[i])
            if (x*x)**l<=(best[i]*best[j])**l<<e:
                edges[i,j]=(x*x,e)
    for k in range(m,0,-1):
        for j in combinations(range(m),k):
            v=sum(1<<i for i in j)
            d=max((x&v).bit_count() for x in q)
            p=prod(best[i] for i in j)
            t=l**(k-d)
            if p<=t:return 'single'
            for a,b in combinations(j,2):
                if (a,b) in edges:
                    u,e=edges[a,b]
                    if (u*(p//best[a]//best[b]))**l <= t**l<<e:
                        return 'pair'
    return 'unresolved'

# Multi-pair check from Note 47.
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
    return None


# Conditional union images on disjoint blocks, Note 49.

def cover(S,H):
    q={x:sum(x not in row for row in H) for x in frozenset.union(*S)}
    l=len(H);B={frozenset():(1,1,())}
    for T in sorted(H,key=lambda t:(len(t),sorted(t))):
        if not T:continue
        A=max(q[x] for x in T)
        for x in sorted(T):
            b=sum(x in r and r<=T for r in H)
            num=l**l*b**(l-A)
            den=q[x]**l
            for a,(u,v,parts) in list(B.items()):
                if a&T:continue
                p,r=u*num,v*den
                if p>=r*l**l:return parts+((T,x,b,A),)
                s,t,_=B.get(a|T,(0,1,()))
                if p*t>r*s:B[a|T]=p,r,parts+((T,x,b,A),)

def connected(r,d):
    """Count labelled connected choices independently, by component of vertex 0."""
    a=[2**sum(comb(n,i) for i in range(r,d+1)) for n in range(7)]
    b=[0]
    for n in range(1,7):
        b.append(a[n]-sum(comb(n-1,t-1)*b[t]*a[n-t] for t in range(1,n)))
    return b[6]

def cutoffs():
    for d in range(2,6):
        for r in range(1,d+1):
            v,t=1<<(6-d),1<<(6-r)
            z=max([t]+[l for l in range(t+1,65) if (l-v)**(l-t)<v**l])+1
            for l in range(z,65):assert (l-v)**(l-t)>=v**l
            yield z

def main():
    if not __debug__:raise RuntimeError('assertions required')
    direct='--direct' in sys.argv
    print('mode', 'additional row checks' if direct else 'union of masks')
    with TemporaryDirectory() as tmp:
        def run(name,inp=b'',args=()):
            exe=Path(tmp)/name
            src=Path(__file__).resolve().with_name(name+'.cpp')
            subprocess.run(['clang++','-std=c++20','-O3','-fsanitize=undefined',
                            '-fno-sanitize-recover=all',str(src),'-o',str(exe)],check=True)
            return subprocess.run([str(exe),*args],input=inp,capture_output=True,check=True)
        ant=run('maximal')
        print(ant.stderr.decode().strip())
        print('maxima SHA256',sha256(ant.stdout).hexdigest())
        counts=Counter()
        weighted_total=Counter()
        for row in ant.stdout.decode().splitlines():
            a,b,w,d=row.split()
            a,b,w,d=int(a,16),int(b,16),int(w),int(d)
            assert 720%w==0 and not a&b
            M=[i for i in range(1,63) if a>>i&1]
            assert d==max(i.bit_count() for i in M)
            assert b==sum(1<<i for i in range(1,63) if any((i&j)==i and i!=j for j in M))
            counts[d]+=1
            weighted_total[d]+=w
        assert sum(counts.values())==15941 and sum(weighted_total.values())==7743727
        cuts=list(cutoffs())
        print('thresholds d=2..5, r=1..d',cuts)
        inp=(' '.join(map(str,cuts))+'\n').encode()+ant.stdout
        z=run('six',inp,['--direct'] if direct else [])
    print('postfilter SHA256',sha256(z.stdout).hexdigest())
    kinds=Counter()
    totals=Counter()
    last=[]
    for row in z.stdout.decode().splitlines():
        a,b,d,w=row.split()
        d,w=int(d),int(w)
        S,H=get(int(a,16))
        assert len(H)==int(b)
        tag=test(S,H)
        if tag=='unresolved':
            if finish(S,H):
                tag='multipair'
            else:
                val=cover(S,H)
                assert val,(a,b)
                tag='local'
                last.append((a,b,d,w,[(sorted(t),x,k,u) for t,x,k,u in val]))
        kinds[d,tag]+=1
        totals[d,tag]+=w
    lines=z.stderr.decode().splitlines()
    assert len(lines)==4
    for d,row in enumerate(lines,2):
        fields={p.split('=')[0]:int(p.split('=')[1]) for p in row.split()}
        assert fields['D']==d
        target=connected(1 if d==2 else 3,d)-(connected(3,d-1) if d>=4 else 0)
        assert fields['total']==target==sum(fields[t] for t in ('cutoff','reducible','image','single','open'))
        assert fields['open']==sum(count for (j,k),count in totals.items() if j==d)
        print(row)
        for j,k in sorted(kinds):
            if j==d:print(' ',k,'tests',kinds[j,k],'labelled',totals[j,k])
    print('local certificates (code, l, D, weight, blocks [T, x, b, A])')
    for row in last:print(*row)
    print('All assertions passed. No cases left in the two specified ranges.')
if __name__=='__main__':main()
