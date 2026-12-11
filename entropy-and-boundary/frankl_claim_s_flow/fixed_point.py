"""A finite best-response iteration using coordinate-degree levels and integer cover flows."""
import csv
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_flow, breadth_first_order
from flow_study import Geometry

def iterate(g):
    menu=sorted({int(d) for d in g.deg if d},reverse=True)
    if not menu: return F(0),0,[],[],0
    coord={d:np.flatnonzero(g.deg>=d) for d in menu}
    counts={d:g.bits[:,coords].sum(axis=1).astype(int) for d,coords in coord.items()}
    allrows=tuple(range(g.m))
    @lru_cache(None)
    def score(d,U):
        return F(sum(int(counts[d][i]) for i in U),len(U)*len(coord[d]))
    cuts=[allrows]
    best=(F(-1),None,None,None)
    history=[]
    while True:
        ceiling,d=max((min(score(d,U) for U in cuts),d) for d in menu)
        if ceiling<=best[0]: return (*best,len(history))
        c=ceiling
        tight=next(U for U in cuts if score(d,U)==c)
        while True:
            den=c.denominator*len(coord[d])
            net=c.numerator*len(coord[d])-c.denominator*counts[d]
            total=int(sum(net[net>0]))
            G=np.zeros((g.m+2,g.m+2),dtype='int64')
            source,sink=g.m,g.m+1
            G[source,:g.m]=np.maximum(net,0)
            G[:g.m,sink]=np.maximum(-net,0)
            for i,j in g.edges:G[i,j]=total+1
            graph=csr_matrix(G)
            flow=maximum_flow(graph,source,sink)
            if flow.flow_value==total:
                assert score(d,tight)==c
                ar=flow.flow.toarray()
                prices=[(g.rows[i],g.rows[j],F(int(ar[i,j]),den)) for i,j in g.edges if ar[i,j]]
                bal=[F(int(a),len(coord[d])) for a in counts[d]]
                for i,j in g.edges:
                    bal[i]+=F(int(ar[i,j]),den)
                    bal[j]-=F(int(ar[i,j]),den)
                assert min(bal)>=c
                if c>best[0]: best=(c,d,prices,[g.rows[i] for i in tight])
                if tight not in cuts:cuts.append(tight)
                history.append((d,c)); break
            residual=graph-flow.flow
            reach=breadth_first_order(residual,source,return_predecessors=False)
            tight=tuple(sorted(int(i) for i in reach if i<g.m))
            assert tight and all(j in tight for i,j in g.edges if i in tight)
            new=score(d,tight); assert new<c
            c=new
            if tight not in cuts:cuts.append(tight)
def main():
    with open('flow_census.csv') as f, gzip.open('flow_optima.jsonl.gz','rt') as z, gzip.open('prefix_certificates.jsonl.gz','wt') as dest:
        most=0; seen=0
        for row,line in zip(csv.DictReader(f),z,strict=True):
            cert=json.loads(line); g=Geometry(cert['rows'],cert['n'])
            c,d,prices,U,rounds=iterate(g)
            assert F(row['prefix'])==c and row['id']==cert['id']
            seen+=1; most=max(most,rounds)
            dest.write(json.dumps(dict(n=g.n,id=row['id'],c=str(c),degree=d,tight=U,
                                       flow=[[a,b,str(v)] for a,b,v in prices],rounds=rounds))+'\n')
    print('Integer fixed-point replay checked',seen,'supports. Maximum master iterations',most)
if __name__=='__main__': main()
