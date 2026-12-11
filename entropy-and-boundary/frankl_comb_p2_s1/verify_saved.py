"""Reconstruct reported witnesses with literal unions; verify the large split obstruction by two-block enumeration."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import ast,json
from audit_graph import B,close,cost
def read(name):
    return json.loads(Path(name).read_text())
def verify_pair(w,n):
    f=close(w['generators'])
    columns=[{a for a in f if a>>i&1} for i in range(n)]
    assert len(f)==w['N'] and all(columns)
    assert not set.intersection(*(set(i for i in range(n) if a>>i&1) for a in f if a))
    def score(i,j):
        u=len(f-columns[i]-columns[j])
        return len(f)-4*u-2*abs(len(columns[i])-len(columns[j]))
    assert max(score(i,j) for i,j in combinations(range(n),2))==w['S']==score(*w['pair'])
    return len({frozenset(c) for c in columns})
def verify_power():
    data=read('powers.json')
    block=close(data['gens']);m=len(block);k=data['k']
    assert (m,k)==(23,5) and not any(r.bit_count()==1 for r in block)
    assert data['C']==k*cost(block,5)*m**(k-1)
    deficits=[]
    for key,expected in data['orbit_margins'].items():
        specs=ast.literal_eval(key)
        coords=[i+5*j for j,part in enumerate(specs) for i in part]
        mask=sum(1<<i for i in coords)
        local=block if len(specs)==1 else {x | (y<<5) for x in block for y in block}
        other_size=m**(k-len(specs))
        fibres={tag:{x&~mask for x in local if x&mask==tag} for tag in {x&mask for x in local}}
        estimate=0
        for tag,g in fibres.items():
            common=next(iter(g))
            for v in g:common&=v
            size=len(g)*other_size
            estimate+=B(size)+(tag.bit_count()+common.bit_count())*size
            if common not in g:
                singles=sum((v^common).bit_count()==1 for v in g)
                estimate+=B(size+1)-B(size)-singles
            for i in coords:
                if tag>>i&1:
                    estimate+=other_size*len(g & fibres.get(tag^(1<<i),set()))
        delta=estimate-B(m**k)
        assert delta==expected
        deficits.append(delta)
    assert max(deficits)==data['two']
    return len(deficits)
def main():
    out=Counter()
    for name in ['pairs.json','distinct.json']:
        for dim,rec in read(name).items():
            n=int(dim)
            for key in ['best','best_N_ge_35']:
                if rec.get(key):
                    distinct=verify_pair(rec[key],n)
                    if name=='distinct.json':assert distinct==n
                    out['p2_saved']+=1
    for name in ['sparse.json','sparse_core.json']:
        for dim,rec in read(name).items():
            n=int(dim)
            for w in rec['minima'].values():
                f=close(w['generators'])
                heads={a|(1<<i) for a in f for i in range(n)}-f
                assert len(f)==w['N'] and len(heads)==w['e']
                assert cost(f,n)-B(len(f))==w['slack']==len(f)+(1<<(n-2))-len(heads)
                if name=='sparse_core.json':
                    assert all(sum(g>>i&1 for g in w['generators'])>=2 for i in range(n))
                out['s1_saved']+=1
    out['power_orbits']=verify_power()
    coeff=Counter()
    f=close([3,6,13])
    for x in range(16):
        covered=0
        for a in f:
            if a&x==a:covered|=a
        coeff[(x^covered).bit_count()]+=1
    assert coeff=={0:6,1:6,2:4}
    pri=Path('../../pair-and-boundary/integer-boundary')
    from orders import canonical
    independently_generated={tuple(map(int,s.split())) for s in Path('orders8.txt').read_text().splitlines()}
    original={canonical(tuple(map(int,s.split()))) for s in (pri/'posets8.txt').read_text().splitlines()}
    assert independently_generated==original
    out['original_orders_matched']=len(original)
    print(json.dumps(out,indent=1))
if __name__=='__main__':main()
