"""Exact local certificates for the integer shadow bound."""
import itertools as it
import json
import random
from hunt import OUT, basis, closure, compact, exhaustive, generators, zoo


def budget(N):
    return N*(N.bit_length()+1)-(1<<N.bit_length()) if N else 0


def best_split(rows):
    n=max(rows).bit_length()
    N=len(rows)
    best=None
    for i in range(n):
        b=1<<i
        lo={a for a in rows if not a&b}
        hi={a^b for a in rows if a&b}
        both=lo&hi
        left=lo-hi
        right=hi-lo
        cross=sum(any((a^(1<<j)) in left for j in range(n) if a&(1<<j)) for a in right)
        ordinary=len(hi)+len(both)-budget(N)+budget(len(lo))+budget(len(hi))
        projection=len(hi)+len(both)-cross-budget(N)+budget(len(both))+budget(N-len(both))
        margin=max(ordinary,projection)
        if best is None or margin>best[0]:
            best=(margin,i,ordinary,projection)
    return best


def main():
    rng=random.Random(44038)
    results={}
    def run(name, seq):
        count=bad=0
        worst=small=None
        for f in seq:
            if not f or max(f)==0: continue
            count+=1
            m,i,o,p=best_split(f)
            if m<0:
                bad+=1
                if worst is None or m<worst['m'] or small is None or len(f)<small['N']:
                    w=dict(m=m,i=i,ordinary=o,projection=p,N=len(f),gens=basis(f),empty=0 in f)
                    if worst is None or m<worst['m']: worst=w
                    if small is None or len(f)<small['N']: small=w
        results[name]=dict(count=count,bad=bad,small=small,worst=worst)
    run('through4',(compact(f) for n in range(5) for f in exhaustive(n)))
    run('zoo',(f for _,f in zoo()))
    run('random',(closure(generators(rng,n,k%7)+[(1<<n)-1],rng.getrandbits(1))
                  for n in range(5,15) for k in range(400)))
    (OUT/'split.json').write_text(json.dumps(results,indent=1)+'\n')
    print({k:(v['bad'],v['count']) for k,v in results.items()})

if __name__=='__main__': main()
