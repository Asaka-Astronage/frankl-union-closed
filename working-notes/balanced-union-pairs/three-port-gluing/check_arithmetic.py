"""Finite checks of complementary counts, primitive unit relations, and realizations."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import gcd
from pathlib import Path
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent.parent/'../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six

ODD=(1,2,4,7)


def check(c):
    m=sum(c)//2
    assert all(sum(v for u,v in enumerate(c) if u>>i&1)==m for i in range(3))
    d=c[7]-c[0]
    assert all(c[u]-c[7-u]==d for u in ODD)
    h=c[3]+c[7]
    a=c[1]+c[5]
    assert a+h==m and a==c[2]+c[6] and h==c[0]+c[4]
    if d and a>4*h:
        x=max((1,5),key=lambda u:c[u])
        X,Y=c[x],c[7-x]
        assert X*2>=a and Y>0 and abs(X-Y)==abs(d)<=h
        # Orient larger first and compare with the diagonal complementary pair.
        U,V=sorted((X,Y),reverse=True)
        W,Z=sorted((c[7],c[0]),reverse=True)
        signed=[U,-V,-W]+([Z] if Z else [])
        assert sum(signed)==0
        assert all(sum(part)!=0 for n in range(1,len(signed))
                   for part in combinations(signed,n))
    return h,a


def family_census(n):
    counts=Counter()
    for mask,weight,_ in (six() if n==6 else census(n)):
        f=rows(mask)
        if max(f)!=(1<<n)-1:continue
        fair=[i for i in range(n) if sum(r>>i&1 for r in f)*2==len(f)]
        if n==6 and len(fair)!=n: continue
        counts['families']+=weight
        for bits in combinations(fair,3):
            c=[0]*8
            for r in f:
                c[sum(((r>>i)&1)<<j for j,i in enumerate(bits))]+=1
            check(c)
            counts['fair triples']+=weight
            counts['skew triples']+=weight*(c[0]!=c[7])
            counts['all fair, skew triples']+=weight*(len(fair)==n and c[0]!=c[7])
    print('physical census',n,dict(counts),flush=True)


def smooth_tables(primes,bound):
    smooth={1}
    for p in primes:
        for x in tuple(smooth):
            while x<=bound//p:
                x*=p
                smooth.add(x)
    smooth.add(0)
    pairs=defaultdict(list)
    for v,u in combinations(sorted(smooth),2):pairs[u-v].append((v,u))
    counts=Counter()
    best=Fraction(10)
    example=None
    for pairs_d in pairs.values():
        for slots in product(pairs_d,repeat=4):
            for direction in (1,-1):
                c=[0]*8
                for s,pair in zip(ODD,slots):
                    c[7-s],c[s]=pair[::direction]
                if not c[7]:continue
                support=[i for i in range(8) if c[i]]
                if any(not c[x|y] for x in support for y in support):continue
                h,a=check(c)
                counts['with union-closed support']+=1
                if not a:continue
                if primes==(2,):
                    assert 3*h>=2*a
                    if min(c):assert h==a
                if h*best.denominator<a*best.numerator:
                    best,example=Fraction(h,a),c
    print('arithmetic cap',primes,bound,'numbers including zero',len(smooth),dict(counts),
          'minimum h/a',best,'example',example,flush=True)


def realize_counts(c):
    # Private groups are disjoint. Only the group belonging to u varies in its cell.
    widths=[(x-1).bit_length() if x else 0 for x in c]
    top=(1<<sum(widths))-1
    result=[]
    offset=0
    for u,(v,w) in enumerate(zip(c,widths)):
        # Missing masks 0..v-1 form a downset, hence are intersection-closed.
        result.extend(u|((top^(j<<offset))<<3) for j in range(v))
        offset+=w
    return result


def examples():
    for M in (2,16,128,1024):
        c=[0]*8
        for u,e in zip(ODD,(M,M,1,1)):
            c[u]=e+1
            c[7-u]=e
        h,a=check(c)
        f=realize_counts(c)
        assert len(set(f))==len(f)
        assert [sum(r%8==u for r in f) for u in range(8)]==c
        fset=set(f)
        if M<=128:assert all(x|y in fset for x in f for y in f)
        ds=[sum(r>>i&1 for r in f) for i in range(max(f).bit_length())]
        print('growing private example',M,'h,a',h,a,'max degree/rows',max(ds),len(f),
              'largest arm reduced ratio',Fraction(M+1,M))


def realize_bounded_profile():
    target=(1,512,512,1,27,486,486,27)
    varying=[[] for _ in target]
    bits=0
    for u,c in enumerate(target):
        for p in (2,3):
            width=(p-1).bit_length()
            while c%p==0:
                varying[u].append((bits,p))
                bits+=width
                c//=p
        assert c==1
    full=(1<<bits)-1
    f=set()
    for u,groups in enumerate(varying):
        for choices in product(*(range(p) for _,p in groups)):
            missing=sum(x<<offset for x,(offset,_) in zip(choices,groups))
            f.add(u|((full^missing)<<3))
    assert tuple(sum(r%8==u for r in f) for u in range(8))==target
    assert all(x|y in f for x in f for y in f)
    assert check(target)==(28,998)
    ds=[sum(r>>i&1 for r in f) for i in range(bits+3)]
    print('bounded-width smooth profile',len(f),'rows, private bits',bits,
          'tag degrees',ds[:3],'private degree range',min(ds[3:]),max(ds[3:]))


if __name__=='__main__':
    for n in (3,4,5,6):family_census(n)
    smooth_tables((2,),2**20)
    smooth_tables((2,3),4096)
    examples()
    realize_bounded_profile()
