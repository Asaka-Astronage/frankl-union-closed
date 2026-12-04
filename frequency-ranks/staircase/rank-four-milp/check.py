"""Fourth frequency on eight points. Check a saved table or rerun a MILP degree."""
import argparse
import csv
from fractions import Fraction
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).resolve().parent
FAMILY = [0,1,2,3,4,5,6,7,13,15,22,23,31,67,71,79,87,95,127,255]

def check_table():
    fam = set(FAMILY)
    assert len(fam)==20 and all(a|b in fam for a in fam for b in fam)
    columns = [frozenset(a for a in fam if a>>i&1) for i in range(8)]
    assert all(columns) and len(set(columns))==8
    assert sorted(map(len,columns),reverse=True)[3]==7
    with (HERE/'solver-table.csv').open() as stream:
        rows = list(csv.DictReader(stream))
    assert [int(r['degree_cap']) for r in rows] == list(range(1,90))
    for r in rows:
        d = int(r['degree_cap'])
        if r['query']=='maximum_size':
            assert int(r['status'])==0 and Fraction(d,int(r['size']))>=Fraction(7,20)
        elif r['query']=='feasible':
            assert int(r['status'])==2 and r['size']==''
        else:
            assert r['query']=='strict_improvement' and int(r['status'])==2
            assert int(r['size'])==20*d//7+1
    assert Fraction(90,256)>Fraction(7,20)
    print('20 distinct sets, 8 distinct nonempty columns, union-closed, fourth degree 7')
    print('all 89 degree rows present and consistent with the reported solver bound')

def rerun(d,seconds):
    import numpy as np
    from scipy.optimize import Bounds, LinearConstraint, milp
    from scipy.sparse import coo_matrix
    rows,cols,values,lower,upper = [],[],[],[],[]
    def constraint(items,lo,hi):
        for col,value in items:
            rows.append(len(lower)); cols.append(col); values.append(value)
        lower.append(lo); upper.append(hi)
    for i in range(8):
        constraint(((s,1) for s in range(256) if s>>i&1),1,d if i>=3 else np.inf)
    for i,j in combinations(range(8),2):
        constraint(((s,1) for s in range(256) if (s>>i ^ s>>j)&1),1,np.inf)
    for a,b in combinations(range(256),2):
        u = a|b
        if u!=a and u!=b:
            constraint([(a,1),(b,1),(u,-1)],-np.inf,1)
    constraint(((s,1) for s in range(256)),20*d//7+1,np.inf)
    matrix = coo_matrix((values,(rows,cols)),shape=(len(lower),256)).tocsr()
    result = milp(np.zeros(256),integrality=np.ones(256),bounds=Bounds(0,1),
                  constraints=LinearConstraint(matrix,lower,upper),options={'time_limit':seconds})
    print(f'd={d} min_size={20*d//7+1} status={result.status} {result.message}')
    return result.status

if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('degrees',type=int,nargs='*')
    parser.add_argument('--seconds',default=600,type=int)
    args = parser.parse_args()
    check_table()
    for d in args.degrees:
        if not 1<=d<=89:
            parser.error('degrees must be between 1 and 89')
        if rerun(d,args.seconds)!=2:
            raise SystemExit(1)
