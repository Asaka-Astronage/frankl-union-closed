"""Local search in the four nested union-closed layers obtained by compressing two heads."""
from fractions import Fraction
from pathlib import Path
from random import Random
import json
from search import inspect, seeds

def from_rows(rows):
    return tuple(frozenset((x>>2) for x in rows if (x&3)&~h==0)|{0} for h in range(4))

def to_rows(layers):
    return frozenset(h+(x<<2) for h,layer in enumerate(layers) for x in layer)

def score(layers,b):
    d=[0]*b
    for layer in layers:
        for x in layer:
            while x:
                bit=x&-x;d[bit.bit_length()-1]+=1;x-=bit
    return max(d),sum(map(len,layers))

def valid(layers,b):
    cols={frozenset(x for x in layers[3] if x>>i & 1) for i in range(b)}
    return len(cols)==b and frozenset() not in cols

def modify(F,rng,b):
    h=rng.randrange(4)
    if rng.randrange(2):
        s=rng.randrange(1,1<<b)
        if s in F[h]:return F
        return tuple(layer|{x|s for x in layer} if h&~u==0 else layer for u,layer in enumerate(F))
    if len(F[h])==1:return F
    s=rng.choice(sorted(F[h]-{0}))
    if s==(1<<b)-1:return F
    drop_ideal=rng.randrange(9)==0
    ans=[]
    for u,layer in enumerate(F):
        if u&~h or s not in layer:ans.append(layer);continue
        proper=[x for x in layer if x!=s and (x|s)==s]
        if drop_ideal:ans.append(layer-({s}|set(proper))|{0});continue
        v=0
        for x in proper:v|=x
        if v==s:return F
        ans.append(layer-{s})
    return tuple(ans)

def run(n,old):
    b=n-2;rng=Random(59000+n)
    starts=[from_rows(rows) for rows in seeds(n,3)]
    # All nested powerset layers where each low bit is available in specified head patterns.
    patterns=[{3},{1,3},{2,3},{1,2,3},{0,1,2,3}]
    for cut in range(b+1):
        req=[patterns[1]]*cut+[patterns[2]]*(b-cut)
        starts.append(tuple(frozenset(x for x in range(1<<b) if all(h in req[i] for i in range(b) if x>>i&1)) for h in range(4)))
    best=from_rows(old);vbest=Fraction(*score(best,b))
    for step in range(50000):
        if step%250==0:
            if rng.random()<.6:F=best
            else:F=rng.choice(starts)
            v=Fraction(*score(F,b))
        G=modify(F,rng,b)
        if G==F or not valid(G,b):continue
        w=Fraction(*score(G,b))
        if w<=v or (w-v<(Fraction(1,12) if step%250<125 else Fraction(1,30)) and rng.random()<.12):
            F,v=G,w
            if v<vbest:best,vbest=F,v
    rows=to_rows(best);degrees=inspect(rows,n)
    return dict(n=n,k=3,M=len(rows),d=degrees[2],degrees=degrees,rows=sorted(rows),f=str(Fraction(degrees[2],len(rows))))

if __name__=='__main__':
    path=Path(__file__).with_name('witnesses.json')
    data=json.loads(path.read_text())
    for idx,row in enumerate(data):
        if row['n']>=7 and row['k']==3:
            refined=run(row['n'],row['rows'])
            if Fraction(refined['f'])<Fraction(row['f']):data[idx]=refined
            print(row['n'],row['f'],data[idx]['f'],flush=True)
    if data != json.loads(path.read_text()):
        Path(__file__).with_name('refined_witnesses.json').write_text(json.dumps(data,indent=2))
