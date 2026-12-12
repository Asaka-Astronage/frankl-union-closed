from game import *
import csv,json,sys
from collections import Counter,defaultdict

def checks(G):
    R=G.R
    if 0 not in R: return
    # Verify all singleton, pair toggles at once.
    for a in R:
        if 0<a and a.bit_count()<=2:
            assert G.match(a)!=None
    for a in map(lambda i:1<<i,bits(R[-1])):
        if sum(a&x>0 for x in R)*2>=len(R) and G.match(a)!=None:return
    if G.h<=4 or len(G.d)<=7:
        assert any(G.match((1<<i)+(1<<j))!=None for i,j in combinations(bits(R[-1]),2))
def rule_scores(G,steps=8):
    out={}
    for k,w in G.candidates(steps):
        z,U=G.worst(w)
        out[k]=[str(z),G.witness(U),len(U)]
    return out

def main():
    census={(int(r['n']),int(r['id'])):r for r in csv.DictReader(open('../frankl_claim_s_flow/flow_census.csv')) if r['id'].isdigit()}
    print('ambient n, records include inactive labels and {0}, minima exclude {0}')
    src=[tuple(map(int,r.split())) for r in open('orbits.txt')]
    with open('census.jsonl','w') as o, open('spectrum.csv','w') as f:
        print('n,V,labelled,fully_active',file=f)
        for n in range(1,6):
            freq=Counter();full=Counter();stats=Counter();fails=Counter()
            minima={};first={};pure=Counter();seen=set()
            for m,F,N in src:
                if m!=n:continue
                stats['total']+=N;stats['classes']+=1
                if F==1:
                    assert N==1
                    if n<=4:assert census[n,F]['full']=='0'
                    continue
                G=Game(bits(F));checks(G)
                s=G.solve(); v,w,U,law,tr=s
                assert v>=Q(1,2)
                freq[v]+=N
                if n<=4:
                    assert v==Q(census[n,F]['full'])
                    assert Q(max(G.d),G.m)==Q(census[n,F]['uniform'])
                stats['uniform_gap']+=N*(v<Q(max(G.d),G.m))
                stats['max_iterations']=max(stats['max_iterations'],len(tr))
                if G.R[-1]==(1<<n)-1:
                    full[v]+=N
                    if v==Q(1,2):
                        # equality rows must be exactly the unions of the disjoint column classes
                        col=set(tuple((r>>i)&1 for r in G.R) for i in range(n))
                        assert G.m==1<<len(col) and all(2*d==G.m for d in G.d)
                    if any(G.match(1<<i)!=None for i in range(n)):stats['active_pure_half']+=N
                scores=rule_scores(G)
                for k,(z,T,e) in scores.items():
                    z=Q(z);minima[k]=min(minima.get(k,z),z)
                    if z<Q(1,2):
                        fails[k]+=N
                        first[k]=min(first.get(k,(999,)),(G.m,F,z,T,e))
                print(json.dumps(dict(n=n,F=F,mass=N,**cert(G,s),scores=scores),separators=(',',':')),file=o)
            if n<=4:assert sum(m==n for m,k in census)==stats['total']
            for v in sorted(freq):print(n,v,freq[v],full[v],file=f,sep=',')
            print(n,dict(stats),'active',sum(full.values()),'min,next',[(str(z),freq[z],full[z]) for z in sorted(freq)[:2]])
            print('min', {k:str(v) for k,v in minima.items()},'fails',dict(fails),'first',first,flush=True)
if __name__=='__main__':main()
