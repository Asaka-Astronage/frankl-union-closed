# Independent check of 26A: all posets on n<=7 points (natural labelings: relation i<j only if i<j as ints)
# up-sets counted directly; exact integer test (sum 2^d)^2 >= n^2 2^m, equality iff antichain.
import sys, itertools
from fractions import Fraction
def run(n):
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    np_=len(pairs)
    cnt=0; bad=0; eq=0; worst=None
    # DFS building transitive relations: up[i] = bitmask of elements strictly above i
    # enumerate all subsets of pairs, check transitivity
    for bits in range(1<<np_):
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
        if not ok: continue
        cnt+=1
        d=[0]*n; m=0
        for S in range(1<<n):
            good=True; t=S
            while t:
                i=(t&-t).bit_length()-1; t&=t-1
                if up[i]&~S: good=False;break
            if good:
                m+=1
                t=S
                while t:
                    i=(t&-t).bit_length()-1; t&=t-1
                    d[i]+=1
        s=sum(1<<x for x in d)
        lhs=s*s; rhs=n*n*(1<<m)
        if lhs<rhs: bad+=1; print("COUNTEREXAMPLE",n,up,d,m)
        elif lhs==rhs:
            eq+=1
            if bits!=0: print("non-antichain equality",n,up,d,m)
        else:
            # ratio margin
            r=Fraction(lhs,rhs)
            if worst is None or r<worst[0]: worst=(r,d[:],m,up[:])
    print(f"n={n} posets(natural labelings)={cnt} bad={bad} equality={eq} min ratio (sum2^d)^2/(n^2 2^m) among strict={float(worst[0]) if worst else None} at d={worst[1] if worst else None} m={worst[2] if worst else None}",flush=True)
for n in range(1,int(sys.argv[1])+1): run(n)
