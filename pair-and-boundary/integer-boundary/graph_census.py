"""All closures of loops and edges at n=7,8, up to possibly repeated labelings."""
from collections import Counter
from functools import cache
from itertools import combinations,combinations_with_replacement
import json
from pathlib import Path
from sparse import lower, score
from structural import bound

def canonical(adj):
    def refine(cells):
        while True:
            out=[]
            masks=[sum(1<<u for u in c) for c in cells]
            for c in cells:
                parts={}
                for v in c:
                    sig=tuple((adj[v]&mask).bit_count() for mask in masks)
                    parts.setdefault(sig,[]).append(v)
                out.extend(parts[key] for key in sorted(parts))
            if len(cells)==len(out):return out
            cells=out
    def visit(cells):
        cells=refine(cells)
        for j,c in enumerate(cells):
            if len(c)==1:continue
            reps=[]
            for v in c:
                if all((adj[v]^adj[w])&~((1<<v)|(1<<w)) for w in reps):reps.append(v)
            if len(reps)==1:continue
            return min(visit(cells[:j]+[[v],[w for w in c if w!=v]]+cells[j+1:]) for v in reps)
        order=[v for c in cells for v in c]
        return tuple(sum(((adj[v]>>u)&1)<<i for i,u in enumerate(order)) for v in order)
    return visit([list(range(len(adj)))]) if adj else ()

def graphs():
    levels=[[()]]
    for n in range(8):
        fam=set()
        for a in levels[-1]:
            for m in range(1<<n):
                fam.add(canonical(tuple(v+(((m>>i)&1)<<n) for i,v in enumerate(a))+(m,)))
        assert len(fam)==[1,2,4,11,34,156,1044,12346][n]
        levels.append(sorted(fam))
    return levels

@cache
def extend(n,g,f):
    im=f
    while g:
        b=g&-g
        i=b.bit_length()-1
        lo=im&lower(n)[i]
        im=(im^lo)|(lo<<b)
        g^=b
    return f|im

def structural_eq(n,f):
    if not f&1:return False
    # In the projected family remove unused coordinates, collapse true twins.
    columns=[f&~m for m in lower(n)]
    keep=[]
    for i,c in enumerate(columns):
        if not c:continue
        if c in [columns[k] for k in keep]:continue
        keep.append(i)
    if len(keep)==n: g=f
    else:
        g=0
        rest=f
        while rest:
            b=rest&-rest
            x=b.bit_length()-1
            y=sum(((x>>i)&1)<<j for j,i in enumerate(keep))
            g|=1<<y
            rest-=b
    for j,i in enumerate(keep):
        multiplicity=columns.count(columns[i])
        if multiplicity>2:return False
        if multiplicity==2:
            high=g&~lower(len(keep))[j]
            if (high>>(1<<j))&~g:return False
    # Dense cores also include twins at density exactly 1/2. Collapsing
    # them preserves cost when they occur in the constructive class.
    missing=[i for i in range(len(keep)) if not g & (1<<(1<<i))]
    return all(g & (1<<((1<<i)|(1<<j))) for i,j in combinations(missing,2))

def main():
    levels=graphs()
    out={}
    for n in [7,8]:
        cnt=Counter()
        ex={}
        for s in range(n+1):
            q=n-s
            for adj in levels[q]:
                f=1
                for i in range(q):
                    for j in range(i):
                        if adj[i]>>j&1:f=extend(n,(1<<i)|(1<<j),f)
                # Product with the singletons, followed by all cross edges.
                for i in range(q,n):f=extend(n,1<<i,f)
                def dfs(g,t,low):
                    if t==s:
                        N,C=score(n,g)
                        gap=C-bound(N)
                        cnt['templates']+=1
                        if gap<0:cnt['bad']+=1
                        if gap==0:
                            cnt['equal']+=1
                            full=bool(g & (1<<((1<<n)-1)))
                            cnt['full_equal']+=full
                            cnt['full_sparse_equal']+=full and 2*N<1<<n
                            if not structural_eq(n,g):
                                cnt['unexplained']+=1
                                ex.setdefault('unexplained',hex(g))
                        # Removing the empty row subtracts precisely s edges.
                        if N>1:
                            hgap=C-s-bound(N-1)
                            cnt['without_empty']+=1
                            cnt['without_empty_bad']+=hgap<0
                            cnt['without_empty_equal']+=hgap==0
                        return
                    for m in range(low,1<<q):
                        h=g
                        for i in range(q):
                            if m>>i&1:h=extend(n,(1<<i)|(1<<(q+t)),h)
                        dfs(h,t+1,m)
                dfs(f,0,0)
                extend.cache_clear()
        out[n]=dict(counts=cnt,examples=ex)
        print(n,cnt,flush=True)
        Path('graph_census.json').write_text(json.dumps(out,indent=2)+'\n')
if __name__=='__main__':main()
