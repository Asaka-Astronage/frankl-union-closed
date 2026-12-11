"""One exact combinatorial encoding; HiGHS' infeasibility flag is numerical."""
import itertools as it
import json
import warnings
from pathlib import Path

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix

from hunt import measure

def solve(n,limit):
    M=1<<n
    data=[]
    row=[]
    col=[]
    ub=[]
    def put(items,rhs):
        idx=len(ub)
        for c,v in items:
            if v:
                row.append(idx)
                col.append(c)
                data.append(v)
        ub.append(rhs)
    for a,b in it.combinations(range(1,M-1),2):
        s=a|b
        if s!=a and s!=b:
            put([(a,1),(b,1),(s,-1)],1)
    for i in range(n):
        put([(a,-1) for a in range(1,M) if not a>>i&1],-1)
        if i:
            put([(a,((a>>i)&1)-((a>>(i-1))&1)) for a in range(M)],0)
    for i,j in it.combinations(range(n),2):
        def coeff(a):
            x,y=a>>i&1,a>>j&1
            return 1-4*int(not(x or y))-2*(x-y)
        put([(a,coeff(a)) for a in range(M)],-1)
    mat=coo_matrix((data,(row,col)),shape=(len(ub),M)).tocsr()
    lo=np.zeros(M)
    lo[[0,-1]]=1
    with warnings.catch_warnings():
        warnings.filterwarnings('ignore',message='Unrecognized options')
        res=milp(np.ones(M),integrality=np.ones(M),bounds=Bounds(lo,np.ones(M)),
                 constraints=LinearConstraint(mat,-np.inf,ub),
                 options={'time_limit':limit,'threads':1,'random_seed':7030})
    ans=dict(n=n,limit_seconds=limit,status=res.status,message=res.message)
    if res.x is not None:
        f={a for a,x in enumerate(res.x) if x>0.5}
        assert all(a|b in f for a in f for b in f)
        stats,J=measure(f)
        assert stats['weighted']<0
        ans.update(gens=J,N=len(f),margin=str(stats['weighted']))
    return ans

if __name__=='__main__':
    log=[]
    for n,limit in [(5,15),(6,25),(7,35),(8,35)]:
        log.append(solve(n,limit))
        print(log[-1],flush=True)
        Path(__file__).with_name('weighted_milp.json').write_text(json.dumps(log,indent=2)+'\n')
