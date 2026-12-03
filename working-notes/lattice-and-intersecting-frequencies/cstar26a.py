# sup over posets (n<=N) of critical base c*: smallest c>1 with mean c^(d_x-m/2) >= 1 (valid set is [c*,inf) by power-mean)
import sys, math
def posets(n):
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    for bits in range(1<<len(pairs)):
        up=[0]*n
        for idx,(i,j) in enumerate(pairs):
            if bits>>idx&1: up[i]|=1<<j
        ok=True
        for i in range(n):
            u=up[i]; t=u
            while t:
                j=(t&-t).bit_length()-1; t&=t-1
                if up[j]&~u: ok=False;break
            if not ok:break
        if ok: yield up
def degs(up,n):
    d=[0]*n; m=0
    for S in range(1<<n):
        t=S; good=True
        while t:
            i=(t&-t).bit_length()-1; t&=t-1
            if up[i]&~S: good=False;break
        if good:
            m+=1
            for i in range(n):
                if S>>i&1: d[i]+=1
    return d,m
def cstar(d,m):
    n=len(d); e=[x-m/2 for x in d]
    g=lambda c: sum(c**x for x in e)/n
    if all(abs(x)<1e-12 for x in e): return 1.0
    if sum(e)>=0: return 1.0   # derivative at c=1 nonneg and convex in log c => holds for all c>=1
    lo,hi=1.0,4.0
    for _ in range(60):
        mid=(lo+hi)/2
        if g(mid)>=1: hi=mid
        else: lo=mid
    return hi
for n in range(2,int(sys.argv[1])+1):
    best=(0,None)
    for up in posets(n):
        d,m=degs(up,n); c=cstar(d,m)
        if c>best[0]: best=(c,sorted(d),m)
    print(n,best,flush=True)
