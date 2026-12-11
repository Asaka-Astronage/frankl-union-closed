"""Pinned two-row lower slice {0,B}; solve projected problems at small support."""
import itertools
import json
import numpy as np
from scipy.optimize import Bounds,LinearConstraint,milp
from scipy.sparse import coo_matrix
from hunt import ROOT, assess
out=[]
for m,k in [(6,3),(6,4),(7,3),(7,4),(8,3)]:
    b=(1<<k)-1
    size=1<<m
    rr=[];cc=[];vv=[];lo=[];hi=[]
    def add(a,v,l,u):
        rr.extend([len(lo)]*len(a));cc.extend(a);vv.extend(v);lo.append(l);hi.append(u)
    def dense(v,l,u):
        idx=np.flatnonzero(v)
        add(idx,v[idx],l,u)
    d=np.array([[(a>>i)&1 for a in range(size)] for i in range(m)])
    for a,c in itertools.combinations(range(1,size-1),2):
        join=a|c
        if join!=a and join!=c: add([a,c,join],[1,1,-1],-np.inf,1)
    for i in range(m):
        dense(2*d[i]-1,-np.inf, -1 if i<k else 5)
        if i+1<m and i!=k-1: dense(d[i]-d[i+1],0,np.inf)
    lb=np.zeros(size); lb[[0,b,size-1]]=1
    mat=coo_matrix((vv,(rr,cc)),shape=(len(lo),size)).tocsc()
    r=milp(np.zeros(size),integrality=np.ones(size),bounds=Bounds(lb,np.ones(size)),constraints=LinearConstraint(mat,lo,hi),options=dict(time_limit=25))
    result=dict(m=m,k=k,status=int(r.status),message=r.message)
    if r.x is not None:
        h={i for i,a in enumerate(r.x) if a>.5}
        assert all(a|c in h for a,c in itertools.combinations(h,2))
        f={0,b}|{size|a for a in h}
        result.update(upper=sorted(h),scores=assess(f,m+1))
    out.append(result)
    print(result,flush=True)
    (ROOT/'slice_milp.json').write_text(json.dumps(out,indent=1)+'\n')
