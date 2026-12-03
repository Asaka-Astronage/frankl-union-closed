"""Optimal Boolean cover inside each word fibre, independently verified against its mixed support."""
from functools import cache
from itertools import combinations, product
from math import log2
from pathlib import Path
import sys
from check_information import Counter, avg_or, bits, closed_families, dimension, e, groups, marginal, or_trace, submasks, trace
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"semilattice-covers"))
from check_covers import cubes


@cache
def cover(f):
    masks=cubes(f)
    maximal=[m for m in masks if not any(m!=q and m&q==m for q in masks)]
    full=(1<<len(f))-1
    for k in range(1,len(f)+1):
        for chosen in combinations(maximal,k):
            taken=0; parts=[]
            for m in chosen:
                new=m&~taken; taken|=m
                if new:
                    pts=masks[m][0]
                    parts.append((len(pts).bit_length()-1,new.bit_count(),tuple(pts)))
            if taken==full:
                return k,tuple(parts)
    raise AssertionError("singletons cover")


@cache
def decomposition(f,p):
    names=rank=deficit=label=0.
    pieces=[]
    for g in groups(f,p):
        count,parts=cover(g)
        names+=len(g)/len(f)*log2(count)
        for d,n,pts in parts:
            w=n/len(f)
            rank+=w*d
            label+=w*log2(len(g)/n)
            deficit+=w*(d-log2(n))
            pieces.append((w,pts))
    assert deficit<=label+1e-9 and label<=names+1e-9
    assert abs(rank-deficit-(log2(len(f))-trace(f,p)-label))<1e-9
    return names,rank,deficit,tuple(pieces)


@cache
def mixed_size(a,b):
    return log2(len({x|y for x,y in product(a,b)}))


@cache
def cube_capacity(a,b,p):
    return sum(w*u*mixed_size(c,d) for w,c in decomposition(a,p)[3] for u,d in decomposition(b,p)[3])


def run(n):
    full=(1<<n)-1; fam=list(closed_families(n)); out=Counter()
    for a,b in product(fam,repeat=2):
        if len(a)!=len(b) or len(a)<2:
            continue
        out["pairs"]+=1
        L=log2(len(a)); j=mixed_size(a,b)
        eps=max([0.]+[marginal(a,i)+marginal(b,i)-1 for i in bits(full)])
        for p in submasks(full):
            (na,ra,da,_),(nb,rb,db,_)=(decomposition(f,p) for f in (a,b))
            Q=(na+nb)/2
            output=avg_or(a,b,lambda c,d:or_trace(c,d,p))
            room=(L+j)/2-output
            spend=avg_or(a,b,lambda c,d:cube_capacity(c,d,p))
            assert spend<=room+1e-9
            K=(trace(a,p)+trace(b,p))/2
            d_mean=sum(sum(len(g)*dimension(g,full^p) for g in groups(f,p))/len(f) for f in (a,b))/2
            assert (L-j)/2<=K-output+eps*(L-K)+16*max(0,(L-K)*d_mean)**.5+1e-9
            out["mixed support smaller than an arm"]+=j<L-1e-9
            out['word projections']+=1
            out['nontrivial fibre covering cost']+=Q>1e-9
            out['both sides all fibres single Boolean cubes']+=Q<1e-9
            out['private output entropy and positive cube capacity']+=min(output,spend)>1e-9
            if da+db<1e-9:
                assert spend+1e-9>=(1-eps)*(ra+rb)/2
            for th in (1/128,1/8,1/4):
                v=1-eps-2*th
                if v<0:
                    continue
                c=1-e(.5+th)
                assert spend+1e-9>=v*(ra+rb)/2-(da+db)/c
                assert (L-j)/2<=K-output+(eps+2*th)*(L-K)+2*Q/c+1e-9
                mix_factor=1-(1-eps)*(1+5**.5)/4
                assert (L-j)/2<=mix_factor*K+(eps+2*th)*(L-K)+2*Q/c+1e-9
                out["finite bounds"]+=1
    print("fibre cover",n,dict(out),flush=True)


if __name__=="__main__":
    for n in (1,2,3):
        run(n)


def chain_control(q,blocks):
    width=q-1
    full=(1<<(width*blocks))-1
    prefixes=[(1<<i)-1 for i in range(q)]
    arm=tuple(sum(x<<(width*j) for j,x in enumerate(word)) for word in product(prefixes,repeat=blocks))
    other=tuple(full^x for x in arm)
    image={x|y for x,y in product(arm,other)}
    assert len(image)==(1+q*(q-1)//2)**blocks
    assert all(sum(bool(x&i) for x in (*arm,*other))==len(arm) for i in bits(full))
    count=0
    for p in submasks(full):
        for g in groups(arm,p):
            lengths=[len({(x>>(j*width))&((1<<width)-1) for x in g}) for j in range(blocks)]
            d=sum(l>1 for l in lengths)
            assert dimension(g,full^p)==d
            assert max(m.bit_count() for m in cubes(g))==1<<d
            assert log2(len(g))<=d*log2(q)+1e-9
            count+=1
    print("chain",q,blocks,"coordinates",width*blocks,"a",len(arm),"mixed",len(image),"fibres",count,flush=True)


if __name__=="__main__":
    for q in range(2,9):
        chain_control(q,1)
    chain_control(4,2)
    q=16
    a=tuple((1<<i)-1 for i in range(q)); b=tuple(((1<<(q-1))-1)^x for x in a)
    assert len({x|y for x,y in product(a,b)})==121
    print("16-row factor: mixed size 121; log2(a)/block = 4")
