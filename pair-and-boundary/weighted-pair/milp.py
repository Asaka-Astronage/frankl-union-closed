"""Exact integer model, bounded-time HiGHS feasibility attempts."""
import itertools
import json
from pathlib import Path
import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix
from hunt import assess, ROOT

results=[]
for n, mode in [(7,'all'),(7,'leader'),(8,'all')]:
    m=1<<n
    rr=[]; cc=[]; vv=[]; lo=[]; hi=[]
    def add(idx,val,lb,ub):
        rr.extend([len(lo)]*len(idx)); cc.extend(idx); vv.extend(val); lo.append(lb); hi.append(ub)
    def dense(a,lb,ub):
        i=np.flatnonzero(a)
        add(i,a[i],lb,ub)
    d=np.array([[(a>>i)&1 for a in range(m)] for i in range(n)])
    for a,b in itertools.combinations(range(1,m-1),2):
        c=a|b
        if c!=a and c!=b: add([a,b,c],[1,1,-1],-np.inf,1)
    for i in range(n-1): dense(d[i]-d[i+1],0,np.inf)
    dense(1-d[0],2,np.inf)
    for i in range(n):
        for a in range(1,m):
            if not (a>>i&1) and a.bit_count()<=2:
                v=d[0]-d[i]
                v[a]-=1
                dense(v,0,np.inf)
    for i,j in itertools.combinations(range(n),2):
        if mode=='leader' and i!=0: continue
        dense(1-4*(1-d[i])*(1-d[j])-2*(d[i]-d[j]),-np.inf,-1)
    lb=np.zeros(m); lb[0]=lb[-1]=1
    A=coo_matrix((vv,(rr,cc)),shape=(len(lo),m)).tocsc()
    r=milp(np.zeros(m),integrality=np.ones(m),bounds=Bounds(lb,np.ones(m)),constraints=LinearConstraint(A,lo,hi), options=dict(time_limit=30))
    record=dict(n=n,mode=mode,status=int(r.status),message=r.message,constraints=len(lo))
    if r.x is not None:
        rows={i for i,a in enumerate(r.x) if a>.5}
        assert all((a|b) in rows for a,b in itertools.combinations(rows,2))
        record.update(rows=sorted(rows),scores=assess(rows,n))
    results.append(record)
    print(record,flush=True)
    (ROOT/'milp.json').write_text(json.dumps(results,indent=1)+'\n')
