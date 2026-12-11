"""Independent row reconstruction, scoring, height cases, and local proof fixtures."""
import itertools as it
import json
from collections import Counter
from fractions import Fraction
from pathlib import Path
import numpy as np

DIR=Path(__file__).resolve().parent


def rebuild(n,gs,expected):
    if expected<5000:
        # Breadth-first reachability in the join graph.
        rows={0};edge=[0]
        while edge:
            nxt={a|b for a in edge for b in gs}-rows
            rows.update(nxt);edge=nxt
        return np.array(sorted(rows),dtype=np.int64)
    # For each candidate row, collect every generator it contains.
    a=np.arange(1<<n,dtype=np.int64)
    made=np.zeros_like(a)
    for g in gs:
        made[(a&g)==g]|=g
    return a[a==made]


def count(n,rows):
    N=len(rows)
    ds=[int(np.count_nonzero(rows&(1<<i))) for i in range(n)]
    assert min(ds)>0 and max(ds)<N-1
    leaders=[i for i in range(n) if ds[i]==max(ds)]
    assert all(int(a).bit_count()>=3 for i in leaders for a in rows[(rows!=0)&((rows&(1<<i))==0)])
    scores=[]
    for i,j in it.combinations(range(n),2):
        u=int(np.count_nonzero((rows&((1<<i)|(1<<j)))==0))
        v= N-ds[i]-u; w=N-ds[j]-u; z=N-u-v-w
        if ds[i]<ds[j]: v,w=w,v
        s=z-w+3*(v-u)
        assert s==N-4*u-2*abs(ds[i]-ds[j])
        scores.append((s,N-4*u,(i in leaders or j in leaders),i,j))
    return dict(N=N,S=max(t[0] for t in scores),leader=max(t[0] for t in scores if t[2]),plain=max(t[1] for t in scores)),scores


def height():
    # Remaining small cases with bottom and top, k <= 5 coatoms and k+a <= 7.
    checked=0
    for k in range(1,6):
        for a in range(8-k):
            for masks in it.combinations(range(1,1<<k),a):
                # At most one private atom, hence no repeated incidence.
                if sum(s.bit_count()==1 for s in masks)>1: continue
                if any((s&t).bit_count()>1 for s,t in it.combinations(masks,2)): continue
                cs=[{0,1+i}|{1+k+j for j,s in enumerate(masks) if s>>i&1} for i in range(k)]
                private=[{0,1+k+j} for j,s in enumerate(masks) if s.bit_count()==1]
                # Minimal nonempty rows are all lower atoms and coatoms without a lower atom.
                if a+sum(len(c)==2 for c in cs)<2: continue
                N=2+k+a
                assert any(4*len(i&j)+2*abs(len(i)-len(j))<=N for i,j in it.combinations(cs+private,2))
                checked+=1
    return checked


def fixtures():
    x=64;b=7
    gs=[b,x,72,80,96,113,106,92]
    # X+aux singletons and X+{i}+the two complementary auxiliaries.
    rows=rebuild(7,gs,27)
    z,scores=count(7,rows)
    assert len(rows)==27
    assert {p[0] for p in scores if p[4]==6 and p[3]<3}=={-1}
    # Clone point 0 to label 7.
    clone=np.array([int(a)|(128 if int(a)&1 else 0) for a in rows])
    z4,s4=count(8,clone)
    assert all(s<0 for s,_,_,i,j in s4 if 6 in (i,j) and ({i,j}-{6})<={0,1,2,7})
    # A singleton may certify a reversed orientation only.
    return dict(triple=dict(generators=gs,**z),quadruple=z4)


def main():
    cache={};totals={};nd={n:Counter() for n in range(7,21)}
    for file in ('algebra','anneal','wang','focused'):
        r=json.loads((DIR/(file+'.json')).read_text())
        t=Counter()
        for k,c in r['counts'].items():
            t.update(c); nd[int(k.split('/')[1])].update(c)
        totals[file]=dict(t)
        for k,w in r['witness'].items():
            n=int(k.split('/')[1])
            ident=(n,tuple(sorted(w['gens'])))
            if ident not in cache:
                rows=rebuild(n,ident[1],w['N'])
                cache[ident]=count(n,rows)[0]
            assert all(w[a]==v for a,v in cache[ident].items()),(k,w,cache[ident])
    out=dict(groups=totals,by_dimension=nd,unique_witnesses_checked=len(cache),small_height_configurations=height(),fixtures=fixtures())
    (DIR/'audit.json').write_text(json.dumps(out,indent=1)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='by_dimension'},indent=1))
if __name__=='__main__': main()
