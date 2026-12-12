"""Check exceptional classes, weight support, filters, and low-total-size gate families."""
from examples import *
from verify import proof
def main():
    exceptions=[]
    for line in open('census.jsonl'):
        r=json.loads(line)
        if r['n']!=5 or r['F']<1<<31:continue
        G=Game(bits(r['F']),False)
        if all(G.match(1<<i)==None for i in range(5)):
            gen=[G.R[i] for i in G.atoms]
            assert len(gen)==5 and all(a.bit_count()==2 for a in gen)
            assert G.count(G.atoms)==[2]*5 and set(close(gen))==set(G.R)|{0}
            exceptions.append((r['F'],r['mass'],r['V'],gen))
        if r['V']=='16/31':
            assert G.m==31 and next(iter(set(range(32))-set(G.R))).bit_count()<=1
    print('no pure half at five bits',exceptions)
    assert sum(x[1] for x in exceptions)==24
    with open('colex.jsonl','w') as o:
        for n in range(6,13):
            half=1<<(n-1)
            for extra in [1,half//4,half//3+1]:
                # Complement of the initial segment in the mixed order.
                R=list(range(half))+list(range(2*half-extra,2*half))
                G=Game(R,check=False)
                w=[int(d==max(G.d)) for d in G.d]
                v,T=G.worst(w)
                if v==Q(max(G.d),G.m):
                    s=v,w,T,[(Q(1),G.all)],[(v,v)]
                else:
                    s=G.solve()
                assert s[0]>=Q(1,2)
                r=dict(n=n,m=G.m,rows=R,uniform=str(Q(max(G.d),G.m)),**cert(G,s),scores=rule_scores(G))
                proof(r,Game(R,False))
                print('mixed complement',n,len(R),r['uniform'],r['V'],r['scores']['uniform'][0],flush=True)
                print(json.dumps(r,separators=(',',':')),file=o)
if __name__=='__main__':main()
