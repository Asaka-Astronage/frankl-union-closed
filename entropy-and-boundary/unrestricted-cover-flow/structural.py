"""Finite verification of the matching, signed-incidence and sparse-weight arguments."""
from examples import *
from collections import Counter

def compressed(R):
    reps={}
    for j in bits(max(R)):
        reps.setdefault(tuple(x>>j&1 for x in R),j)
    return sorted({sum((x>>j&1)<<i for i,j in enumerate(reps.values())) for x in R}|{0})
def test_pair(R):
    g=Game(compressed(R))
    if not (g.h<=4 or g.n<=7 or g.m<=22):return
    if any(x and x.bit_count()<=2 for x in g.R):
        b=next(x for x in g.R if x and x.bit_count()<=2)
        assert g.match(b)!=None
        return 'small'
    C=[reduce(or_,[x for x in g.R if not x>>i&1],0) for i in range(g.n)]
    A=[i for i in range(g.n) if all(C[j]>>i&1 for j in range(g.n) if i!=j)]
    assert A and len(set(C))==g.n
    if len(A)<=2:
        assert g.match(sum(1<<i for i in A))!=None
        return 'hitting'
    if g.h<=4 or g.n<=7:
        assert any(g.match((1<<x)+(1<<y))!=None for x,y in combinations(range(g.n),2))
        return 'pair'
    S=set(g.R)-set(C)-{g.R[-1],0}
    x=max(A,key=lambda i:sum(r>>i&1 for r in S))
    y=max(set(A)-{x},key=lambda i:sum(r>>i&1 for r in S if not r>>x&1))
    assert g.match((1<<x)+(1<<y))!=None
    return 'size'
def graph(gen):
    # Collapse identical occurrence patterns, including private columns.
    R=close(gen);n=R[-1].bit_length();m=len(gen)
    cols={}
    for i in range(n):
        e=tuple(v for v,g in enumerate(gen) if g>>i&1)
        assert 1<=len(e)<=2
        cols.setdefault(e,i)
    adj=[[e for e in cols if v in e] for v in range(m)]
    i=min(range(m),key=lambda i:len(adj[i]))
    G=Game(R)
    if len(adj[i])<=2:
        assert G.match(gen[i])!=None if gen[i].bit_count()<=2 else G.match(sum(1<<cols[e] for e in adj[i]))!=None
        return 0
    W=[Q(0)]*n
    for v in range(m):
        for e in adj[v]:W[cols[e]]+=Q(1,m*len(adj[v]))
    bal={x:sum(W[i] for i in bits(x))-Q(1,2) for x in R}
    for v in range(m):
        seen=set()
        for x in R:
            y=x|gen[v]
            if x==y:continue
            if all(all(x>>cols[e]&1 for e in adj[u])==all(y>>cols[e]&1 for e in adj[u]) for u in range(m) if v!=u):
                assert y not in seen
                seen.add(y)
                bal[x]+=Q(1,2*m);bal[y]-=Q(1,2*m)
    assert min(bal.values())>=0
    assert G.worst(W)[0]>=Q(1,2)
    return 1
def size():
    for n in range(8,22):
        for R in range(21-n):
            for a in range(R+1):
                if n*a<3*R:continue
                for b in range(R-a+1):
                    if (n-1)*b<3*(R-a):continue
                    r=R-a-b
                    assert r<n-1 and min(a,b,r)<4
    print('no surviving size triples M<=22')
def dense():
    for n in range(4,11):
        g=Game([x for x in range(1<<n) if x.bit_count()!=1])
        assert g.worst([1]*n)[0]==Q(2**(n-1)-1,2**n-n)>Q(2**(n-2),2**(n-1)-1)
    for n in range(3,8):
        # Boolean ideals of arbitrary naturally labelled posets (including repeated presentations).
        pairs=list(combinations(range(n),2))
        for code in range(0,1<<len(pairs),max(1,(1<<len(pairs))//128)):
            R=[x for x in range(1<<n) if all(not (x>>j&1) or x>>i&1 for k,(i,j) in enumerate(pairs) if code>>k&1)]
            G=Game(R)
            assert G.worst([int(t==max(G.d)) for t in G.d])[0]==Q(max(G.d),G.m)
    print('dense optimal support, ideals passed')
def sparse():
    for k in [1,2,3,4,10,24]:
        s=2*k;r=s+2;p=s*r+s
        while any(p%i==0 for i in range(2,int(p**.5)+1)):p+=1
        assert all(p%i for i in range(2,p))
        assert p-s+1-(s-1)*r>=r
        assert 2**r>s and Q(2**s-1,2**r-s)<Q(1,2)
        print('k,p,upper',k,p,Q(2**s-1,2**r-s))
    G=Game(close(petersen()[0]))
    assert all(G.match(1<<i)==None for i in range(15))
    assert G.worst([1]+[0]*14)[0]==Q(7,23)
    print('Petersen pure cuts',G.worst([1]+[0]*14)[0],'pair matches',sum(G.match(1<<i|1<<j)!=None for i,j in combinations(range(15),2)))
def main():
    c=Counter()
    for l in open('orbits.txt'):
        n,F,N=map(int,l.split())
        if F!=1:c[test_pair(list(bits(F)))]+=N
    for filename in ['stress.jsonl','named.jsonl']:
        for l in open(filename):
            r=json.loads(l)
            if r['m']<150 and r['n']<30:c[test_pair(r['rows'])]+=1
    print('matching checks',c)
    size();dense();sparse()
    rng=random.Random(1544)
    hit=Counter()
    for n in range(4,9):
        for _ in range(40):
            E=[e for e in combinations(range(n),2) if rng.random()<.64]+[(v,) for v in range(n) if rng.random()<.4]
            g=[sum(1<<j for j,e in enumerate(E) if i in e) for i in range(n)]
            hit[graph([x for x in g if x])]+=1
    assert graph(petersen()[0])
    print('graph tests (0 small, 1 general)',hit)
if __name__=='__main__':main()
