"""Independent explicit-set rescoring of saved witnesses; count the targeted cells."""
import csv
import itertools
import json
import math
from collections import Counter
from pathlib import Path
from structural import bound, children, cost, phi, rows, slice_i
from graph_census import structural_eq

def independent(n,gs,empty=True):
    f={0}
    for g in gs:f.update([x|g for x in f])
    if not empty:f.remove(0)
    # An outside head is unique. Lower endpoint statistics are independently measured
    # by packing the sorted rows as a presence array, with no shifts of family masks.
    present=bytearray(1<<n)
    for x in f:present[x]=1
    incid=sum(x.bit_count() for x in f)
    edges=sum(sum(present[x^(1<<i)] for i in range(n) if x>>i&1) for x in f)
    return len(f),incid+edges

def residual(n,f,i):
    l,h=slice_i(f,i)
    both=l&h
    return sum(n-1-x.bit_count()-sum((x|(1<<k)) in h for k in range(n-1) if not x>>k&1) for x in both)-2*len(both)

def main():
    d=json.loads(Path('sparse.json').read_text())
    p=json.loads(Path('perturb.json').read_text())
    search={}
    kinds=Counter();outside=0; witness_jobs={}
    for key,v in d['stats'].items():
        n,j,kind=key.split('/');n=int(n);j=int(j)
        if j in (1,2,3):
            c=search.setdefault(f'{n}/{j}',Counter())
            for field in ['trials','interior','full_support','equal','violations','plain_bad']:
                c[field]+=v[field]
            if kind=='anneal':c['anneal']+=v['trials']
            kinds[kind]+=v['trials']
        else:outside+=v['trials']
        b=v['best'];witness_jobs[(n,tuple(b['generators']),b['empty'])]=(b['N'],b['C'])
    for key,v in p.items():
        n,j=map(int,key.split('/'))
        for b in (v['best'],v['best_all_directions']):
            if b:witness_jobs[n,tuple(b[3]),True]=(b[1],b[2])
    for (n,gs,empty),expected in witness_jobs.items():
        assert independent(n,gs,empty)==expected
    for n,h in d['equality_78']:assert structural_eq(n,int(h,16))
    exact=[]
    for n in range(2,7):
        c=Counter()
        for m,s,_ in json.loads(Path(f'census{n}.json').read_text())['rows']:
            if s:continue
            assert structural_eq(n,m)
            f=frozenset(rows(m))
            if 2*len(f)<1<<n:c['sparse']+=1
            if n-len(f).bit_length()-1==1:
                c['j1']+=1;c['Karpas_pivot_certified']+=min(residual(n,f,i) for i in range(n))<=0
        exact.append(c)
    sf=Counter()
    for r in csv.DictReader(Path('glue7.tsv').open(),delimiter='\t'):
        for k in r:
            if k!='N':sf[k]+=int(r[k])
    tsum=Counter()
    for v in p.values():tsum.update(v['stats'])
    total=Counter()
    for v in search.values():total.update(v)
    probe={}
    triangle={0,3,5,6,7}
    f={0}
    for m in range(1,4):
        f={x*8+y for x in f for y in triangle}
        qsel=[(0,),(0,1)]+([(0,3)] if m>1 else [])
        vals=[]
        C=cost(f,3*m)
        for q in qsel:
            g=children(f,q)
            vals.append(C-sum(cost(a,3*m-len(q))-bound(len(a))-phi(a) for a in g)-bound(len(f)))
        probe[m]=dict(N=len(f),C=C,split_certificates=vals)
    res=dict(search=search,totals=total,kinds=kinds,outside_trials=outside,perturb=tsum,checked_distinct_witness_specs=len(witness_jobs),glue7=sf,eq_pivots=exact,triangle=probe)
    Path('audit.json').write_text(json.dumps(res,indent=1)+'\n')
    print(total,tsum,sf)
if __name__=='__main__':main()
