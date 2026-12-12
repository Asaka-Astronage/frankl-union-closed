from game import *
from census import rule_scores,checks
import random,csv,json
def petersen():
    V=[set(s) for s in combinations(range(5),2)]
    E=[(i,j) for i,j in combinations(range(10),2) if not V[i]&V[j]]
    return [sum(1<<t for t,e in enumerate(E) if v in e) for v in range(10)],[(1<<i)|(1<<j) for i,j in E]
def product(F,G):
    d=max(F).bit_length()
    return sorted(x|(y<<d) for y in G for x in F)
def prefix(k=8):
    tag=((1<<k)-1)<<5
    return sorted([3|i<<2 for i in range(8)]+[tag|t|i<<2 for i in [3,5,6,7] for t in range(4)])
def plane(p):
    V=[(1,i,j) for i in range(p) for j in range(p)]+[(0,1,i) for i in range(p)]+[(0,0,1)]
    return [sum(1<<i for i,y in enumerate(V) if sum(a*b for a,b in zip(x,y))%p==0) for x in V]
def poonen(k):
    a=(1<<k)-1;b=((1<<(2*k))-1)<<k
    return sorted([a]+[s|b for s in range(a+1)]+[(b^(1<<(k+i)))|t for i in range(2*k) for t in (0,1<<(i//2),a)])
def families():
    # Explicit labelled test inputs in the read-only companion fixture.
    named=json.load(open('../frankl_claim_s_flow/named_optima.json'))
    for k,r in named.items():yield k,r['rows']
    for k in [8,24]:
        yield 'prefix'+str(k),prefix(k)
        yield 'prefix0_'+str(k),[0]+prefix(k)
    for k in (3,4):yield 'Poonen'+str(k),[0]+poonen(k)
    yield 'S1_84',list(map(int,json.load(open('inputs/named_routed.json'))['S1_84']['law']))
    for n in [5,6,9]:
        yield 'cycle'+str(n),close([(1<<i)|(1<<((i+1)%n)) for i in range(n)])
    for p in (2,3):
        X=plane(p)
        yield 'PG'+str(p),close(X)
        yield 'PGcomp'+str(p),close([(1<<len(X))-1-a for a in X])
    V=[(i,j) for i in range(3) for j in range(3)]
    yield 'STS9',close([sum(1<<i for i in s) for s in combinations(range(9),3) if all(sum(V[i][j] for i in s)%3==0 for j in [0,1])])
    stars,edges=petersen()
    yield 'Kneser52',close(edges)
    yield 'Petersen',close(stars)
    yield 'clone120',[(x>>1)|(((1<<120)-1)<<14 if x&1 else 0) for x in close(stars)]
    yield 'D5xD4',product([0,31]+[31^1<<i for i in range(5)],[0,15]+[15^1<<i for i in range(4)])
    yield 'root4xroot3',product([0]+list(range(1,32,2)),[0]+list(range(1,16,2)))
    yield 'M3x235',product([0,3,5,6,7],[0,1,3,5,6,7])
    for n in range(5,13):
        yield 'cube'+str(n),list(range(1<<n))
        yield 'nonsingle'+str(n),[x for x in range(1<<n) if x.bit_count()!=1]
        yield 'puncture'+str(n),list(range(2,1<<n))+[0]
        yield 'top'+str(n),list(range(1<<(n-1)))+[(1<<n)-1]
        yield 'chain'+str(n),[(1<<i)-1 for i in range(n+1)]
        yield 'thin'+str(n),list(range(1<<(n//2)))+[(1<<n)-1]
        yield 'stair'+str(n),list(range(1<<(n//2)))+[(1<<i)-1 for i in range(n//2+1,n+1)]
        # full cube with a pair of upper gates
        if n<=10:yield 'twinGates'+str(n),close([1<<i for i in range(n-2)]+[(1<<(n-1))-1,(1<<n)-2])
def known(nm,G):
    # Equalities from the counting/flow proofs. Also verify the actual lower side by separation.
    n=G.n
    if nm.startswith(('cube','nonsingle','puncture','top','thin','chain','stair','twinGates','clone')):
        if nm.startswith('clone'):w=[120]*14+[1]*120
        else:w=[int(d==max(G.d)) for d in G.d]
        v=Q(max(G.d),G.m)
        a,U=G.worst(w)
        assert a==v,(nm,a,v)
        return v,w,U,[(Q(1),G.all)],[(v,a)]
    return G.solve()
def audit(nm,R,knownopt=None):
    G=Game(R,check=len(R)<1500)
    s=known(nm,G) if knownopt else G.solve()
    v=s[0]
    if G.m<300 and G.n<=16:checks(G)
    assert v>=Q(1,2)
    scores=rule_scores(G)
    return dict(id=nm,n=G.n,m=G.m,uniform=str(Q(max(G.d),G.m)),**cert(G,s),scores=scores)
def named_run():
    target={r['id']:Q(r['full']) for r in csv.DictReader(open('../frankl_claim_s_flow/flow_census.csv')) if not r['id'].isdigit()}
    with open('named.jsonl','w') as o:
        for nm,R in families():
            r=audit(nm,R,True)
            if nm in target:assert Q(r['V'])==target.pop(nm)
            print(nm,r['n'],r['m'],r['uniform'],r['V'],*[s[0] for s in r['scores'].values()],flush=True)
            print(json.dumps(dict(r,rows=sorted(R)),separators=(',',':')),file=o,flush=True)
    assert not target
def stress():
    rng=random.Random(154)
    tests={}
    for n in range(5,13):
        for j in range(50):
            while True:
                d=rng.randrange(2,min(6,n))
                g=[sum(1<<i for i in rng.sample(range(n),rng.randrange(1,d+1) if j%2 else d)) for _ in range(rng.randrange(3,12))]
                R=close(g)
                if R[-1]==(1<<n)-1 and len(R)<=210:break
            tests['rnd'+str(n)+'_'+str(j)]=R
    for j,r in enumerate(csv.DictReader(open('inputs/search.csv'))):
        R=close(json.loads(r['generators']))
        assert len(R)==int(r['rows'])
        tests['door'+str(j)]=R
    print('replays',len(tests),flush=True)
    cache={}
    with open('stress.jsonl','w') as o:
        for k,R in tests.items():
            key=tuple(R)
            if key not in cache:
                try:cache[key]=audit(k,R)
                except BaseException:
                    print('exception',k,R,flush=True);raise
            r=dict(cache[key],id=k,rows=R)
            print(json.dumps(r,separators=(',',':')),file=o)
    print('distinct',len(cache))
    for n in range(5,17):
        L=[r for r in cache.values() if r['n']==n]
        print(n,len(L),min((Q(r['V']),r['id']) for r in L),{k:sum(Q(r['scores'][k][0])<Q(1,2) for r in L) for k in L[0]['scores']})
if __name__=='__main__':
    import sys
    if sys.argv[1:] == ['stress']:stress()
    else:named_run()
