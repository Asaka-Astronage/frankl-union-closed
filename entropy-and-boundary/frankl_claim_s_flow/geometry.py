"""Exact degree-order tests and Hasse-edge orbit averages for the symmetric fixtures."""
import csv
import gzip
import json
import math
import itertools
from fractions import Fraction as F
import numpy as np
from scipy.optimize import linprog
from flow_study import Geometry,rat,recover_vertex

def ordered(g,ties):
    menus=[]
    for deg in sorted(set(g.deg)-{0},reverse=True):
        hi=list(np.flatnonzero(g.deg>deg))
        equal=list(np.flatnonzero(g.deg==deg))
        choices=[tuple(equal)] if ties else itertools.chain.from_iterable(itertools.combinations(equal,k) for k in range(1,len(equal)+1))
        menus.extend(hi+list(part) for part in choices)
    if not menus:return F(0)
    scale=math.lcm(*(len(M) for M in menus))
    coord=np.column_stack([g.bits[:,M].sum(1)*(scale//len(M)) for M in menus])
    A=np.column_stack([coord,scale*g.D])
    m=A.shape[1]
    con=np.column_stack([-A,np.full(g.m,scale)])
    eq=np.r_[np.ones(len(menus)),np.zeros(m-len(menus)+1)]
    res=linprog(np.r_[np.zeros(m),-1],A_ub=con,b_ub=np.zeros(g.m),A_eq=[eq],b_eq=[1])
    assert res.success
    x=[rat(v) for v in res.x[:-1]]; p=[rat(-scale*v) for v in res.ineqlin.marginals]; c=rat(res.x[-1])
    assert min(x+p)>=0 and sum(x[:len(menus)])==sum(p)==1
    assert all(sum(int(row[i])*x[i] for i in np.flatnonzero(row))>=scale*c for row in A)
    assert all(sum(int(col[i])*p[i] for i in np.flatnonzero(col))<= (scale*c if j<len(menus) else 0) for j,col in enumerate(A.T))
    return c

def orbits(g,cert):
    n=g.n
    group=[[ (offset+sign*i)%n for i in range(n)] for offset in range(n) for sign in [-1,1]]
    def perm(x,pi):return sum(1<<pi[i] for i in range(n) if x>>i&1)
    prices={(a,b):F(q) for a,b,q in cert['edges']}
    known=set()
    for i,j in g.edges:
        edge=(g.rows[i],g.rows[j])
        if edge in known:continue
        O={(perm(edge[0],pi),perm(edge[1],pi)) for pi in group}
        known|=O
        yield [*min(O),len(O),str(sum((prices.get(e,0) for e in O),F(0))/len(O))]
def main():
    with gzip.open('flow_optima.jsonl.gz','rt') as f,open('ordered.csv','w',newline='') as dest:
        out=csv.writer(dest);out.writerow(['n','id','full','ties_equal','strict_order'])
        for line in f:
            cert=json.loads(line);g=Geometry(cert['rows'],cert['n'])
            tie=ordered(g,True); partial=ordered(g,False)
            assert tie<=partial<=F(cert['c'])
            out.writerow([g.n,cert['id'],cert['c'],tie,partial])
            if cert['id'] in ['cycle5_uniform','cycle6_uniform','M3_uniform']:
                print(cert['id'],'uniform w, [A,B,multiplicity,price per cover]',list(orbits(g,cert)))
if __name__=='__main__':main()
