"""Exact first layers of the largest-contained-member partition."""
from collections import Counter
from functools import cache
from pathlib import Path
import json
import math
from structural import rows
from sparse import lower

def histogram(n,gens,limit=5):
    cube=(1<<(1<<n))-1
    cover=[0]*n
    for g in gens:
        if not g:continue
        up=cube
        for i in range(n):
            if g>>i&1:up&=~lower(n)[i]
        for i in range(n):
            if g>>i&1:cover[i]|=up
    counts=[cube]+[0]*limit
    for i in range(n):
        root=cube&~(cover[i]|lower(n)[i])
        counts=[(x&~root)|((counts[k-1]&root) if k else 0) for k,x in enumerate(counts)]
    return [x.bit_count() for x in counts]

def run():
    st=Counter();minimum={};examples={}
    def assess(n,gens,ws,label):
        for j in (1,2,3):
            slack=sum(ws[:j+3])-(1<<(j+1))*(ws[1]-j*ws[0])
            key=f'{label}/{j}'
            st[key]+=1
            if key not in minimum or slack<minimum[key]:
                minimum[key]=slack;examples[key]=[n,list(gens),ws]
    for n in range(2,7):
        for mask,slack,order in json.loads(Path(f'census{n}.json').read_text())['rows']:
            if not mask&1:continue
            f=list(rows(mask))
            w=histogram(n,f)
            assert w[0]==len(f)
            for pad in range(6):
                assess(n+pad,f,w,'small_orbits_padded')
                w=[x+(w[k-1] if k else 0) for k,x in enumerate(w)]
    d=json.loads(Path('sparse.json').read_text())
    for key,data in d['stats'].items():
        w=data['best']
        if not w['empty']:continue
        n=int(key.split('/')[0]);s=histogram(n,w['generators'])
        assert s[0]==w['N'] and s[1]==n*w['N']-w['C']
        assess(n,w['generators'],s,'search_witnesses')
    Path('layers.json').write_text(json.dumps(dict(counts=st,minima=minimum,witness=examples),indent=1)+'\n')
if __name__=='__main__':run()
