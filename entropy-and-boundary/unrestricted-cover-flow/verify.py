"""Read certificates back, expanding all filter antichains and checking the two sides."""
from examples import *
from entropy import round_entropy
from itertools import permutations
from collections import Counter
def read(G,T):
    U=tuple(i for i,r in enumerate(G.R) if any(x&r==x for x in T))
    assert U and T==G.witness(U)
    return U
def proof(r,G):
    v=Q(r['V']);w=r['w'];assert G.worst(w)==(v,read(G,r['T']))
    t=[Q(0)]*G.n
    assert sum(Q(x) for x,H in r['law'])==1
    for x,H in r['law']:
        assert Q(x)>0
        p=G.pay(read(G,H))
        assert sum(a*b for a,b in zip(w,p))==v*sum(w)
        t=[a+Q(x)*b for a,b in zip(t,p)]
    assert max(t)==v
    if 'uniform' in r:assert Q(max(G.d),G.m)==Q(r['uniform'])
    for k,w in G.candidates():
        a,T,d=r['scores'][k]
        U=read(G,T)
        assert G.worst(w)==(Q(a),U) and len(U)==d
def small():
    data={(int(r['n']),int(r['id'])):r for r in csv.DictReader(open('../frankl_claim_s_flow/flow_census.csv')) if r['id'].isdigit()}
    for n in range(1,5):assert data.pop((n,1))['full']=='0'
    cnt=Counter()
    for s in open('census.jsonl'):
        r=json.loads(s);n=r['n']
        G=Game(bits(r['F']),False)
        if n<=4:
            orbit=set()
            for p in permutations(range(n)):
                F=sum(1<<sum(1<<p[i] for i in bits(x)) for x in G.R)
                orbit.add(F)
            assert len(orbit)==r['mass']
            for F in orbit:
                a=data.pop((n,F))
                assert Q(a['full'])==Q(r['V']) and Q(a['uniform'])==Q(max(G.d),G.m)
        proof(r,G);cnt[n]+=r['mass']
    assert not data
    print('verified nontrivial by ambient ground',cnt)
def falsifiers():
    # Exhaust every upper set, not just the minimum-mean one.
    for name,R in [('uniform',[0,1,7]),('join',[0,1,15]),('atom',[0,15,16,17,31]),('tilt',prefix()),('mwu8',[0,1,2,3,254,255]),('entropy',[0,2,3])]:
        G=Game(R);m=len(R)
        w=dict(G.candidates()).get(name) or round_entropy(G,[Q(1,m)]*m)
        z,U=G.worst(w)
        assert z<Q(1,2)
        A=[]
        succ=[set() for _ in R]
        for i,j in G.E:succ[i].add(j)
        def visit(i,T):
            if i<0:
                if T:
                    val=sum(a*b for a,b in zip(G.count(T),w))
                    if 2*val<len(T)*sum(w):
                        A.append((len(T),Q(val,len(T)*sum(w)),tuple(sorted(T))))
                return
            visit(i-1,T)
            if succ[i]<=T:visit(i-1,T|{i})
        visit(m-1,set())
        assert min((a,d,t) for d,a,t in A)==(z,len(U),U)
        print(name,'weights',primitive(w),'worst',z,len(U),G.witness(U),'fewest below half',min(A)[:2],G.witness(min(A)[2]))
if __name__=='__main__':
    falsifiers();small()
    for path in ['named.jsonl','stress.jsonl']:
        for j,l in enumerate(open(path)):r=json.loads(l);proof(r,Game(r['rows'],False))
        print(path,j+1,'verified')
