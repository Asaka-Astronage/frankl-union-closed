"""Named additional stress tests; factor the 4120-point product analytically."""
from collections import Counter
from fractions import Fraction as Q
import itertools as it
import json
import math
import runpy

import numpy as np
import hunt


def product():
    h=1
    D=(1<<15)-2
    full=(1<<515)-1
    E=full^(D|h)
    f={h|sum(c) for c in it.product(*[(1<<(2*j+1),1<<(2*j+2),3<<(2*j+1)) for j in range(7)])}
    for z in [E]+[E^(1<<i) for i in range(15,515)]:
        f.update([D|z,h|D|z])
    rows=sorted(f)
    m=len(rows)
    assert m==3189
    d=[sum(a>>i&1 for a in rows) for i in range(515)]
    e=[sum(bool(a>>i&1) and (a^(1<<i)) in f for a in rows) for i in range(515)]
    # One block: types of a forbidden set of up to three points.
    local=[]
    for k in range(4):
        for marker,double,single in it.product(range(2),range(2),range(4)):
            ecount=k-marker-2*double-single
            if ecount<0: continue
            t=marker|sum(3<<(1+2*i) for i in range(double))
            t|=sum(1<<(1+2*i) for i in range(double,double+single))
            t|=((1<<ecount)-1)<<15
            ways=math.comb(7,double)*math.comb(7-double,single)*(2**single)*math.comb(500,ecount)
            avoid=[a for a in rows if a&t==0]
            union=0
            for a in avoid: union|=a
            deg=tuple(d[i] for i in range(515) if t>>i&1)
            local.append((k,ways,len(avoid),(full^union).bit_count(),deg))
    for k in range(4): assert sum(w for i,w,*_ in local if i==k)==math.comb(515,k)
    # Product triples: disjoint blocks, add forced-absence counts, propagate an empty fibre.
    dp={(0,0):1}
    for _ in range(8):
        nxt=Counter()
        for (k,z),w0 in dp.items():
            for j,w,a,l,_ in local:
                if k+j<=3:
                    v=-1 if z==-1 or a==0 else z+l
                    nxt[k+j,v]+=w0*w
        dp=nxt
    total=math.comb(4120,3)
    assert sum(w for (k,z),w in dp.items() if k==3)==total
    mean=Q(sum(w*(4120 if z==-1 else z) for (k,z),w in dp.items() if k==3),total)
    # Within one factor and across two factors exhaust all pair orbits.
    pairs=[(Q(a,m),*map(lambda v:Q(v,m),deg)) for k,_,a,_,deg in local if k==2]
    types=[Q(d[i],m) for i in (0,1,15)]
    pairs.extend(((1-x)*(1-y),x,y) for x,y in it.product(types,repeat=2))
    p=max(types)
    N=m**8
    c=8*(sum(d)+sum(e))*m**7
    k=N.bit_length()-1
    r={
        'C1':Q(4**8,N),'P2':max(Q(1,4)-a for a,x,y in pairs),
        'C2':max(min(Q(1,4)-a,(1-x)*(1-y)-a) for a,x,y in pairs),
        'weighted':max(Q(1,4)-a-abs(x-y)/2 for a,x,y in pairs),
        'C3':3+max(0,4120-16*min(a.bit_count() for a in f))+4120*max(0,2*p-1)-mean,
        'S1':(c,N),'sharp':Q(c-((k+2)*N-(1<<(k+1))),N),
        'C4':max(((d[i]+e[i],m-d[i],d[i]) for i in (0,1,15)),key=lambda x:hunt.value('C4',x)),
        'C5':Q(2*(629**8-502**8),N)-Q(1,2),
    }
    after=[]
    for i in (0,1,15):
        image={a&~(1<<i) for a in rows}
        # Retain every type of coordinate, including mate of a deleted group point.
        after.append(max(p,max(Q(sum(a>>j&1 for a in image),len(image)) for j in (0,1,2,3,15,16) if j!=i)))
    r['C6']=p-min(after)
    return dict(n=4120,N=N,margins={k:hunt.encode(v) for k,v in r.items()})


def main():
    large=runpy.run_path(str(hunt.ROOT/'research-notes-2026-11-29/stages_example.py'))['instance']()
    cases={'archive44':large}
    for name,labels,words in [
        ('GF7_9','acdefg','ad cef cdef acdef acdg adfg acdfg acdefg'),
        ('GF6star15','abcdefg','ac ce abc ace cef abce acef bdfg abcef abdfg bdefg abcdfg abdefg bcdefg abcdefg')]:
        cases[name]={sum(1<<labels.index(c) for c in w) for w in words.split()}
        if name=='GF7_9': cases[name].add(0)
    out={}
    for key,f in cases.items():
        stats,j=hunt.measure(f)
        assert hunt.closure(j,0 in f)==f
        out[key]=dict(n=max(f).bit_length(),N=len(f),margins={k:hunt.encode(v) for k,v in stats.items()})
    out['Huang4120']=product()
    verified=0
    for name,f in hunt.zoo():
        assert hunt.closure(hunt.basis(f),0 in f)==set(f)
        verified+=1
    out['named_closures_rebuilt']=verified+len(cases)
    (hunt.OUT/'large_zoo.json').write_text(json.dumps(out,indent=1)+'\n')

if __name__=='__main__': main()
