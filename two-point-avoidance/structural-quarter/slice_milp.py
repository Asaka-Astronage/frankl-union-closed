"""Fixed lower slice, variable upper slice. An incumbent would refute at
least one conjecture. HiGHS status codes are experimental observations."""
from itertools import combinations
import sys
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import coo_matrix

def model(n,L,perms,seconds):
    m=n-1
    top=(1<<m)-1
    L=set(L)
    assert 0 in L and all((s|t) in L for s in L for t in L)
    ix=list(range(top+1))
    def perm(y,p):
        return sum(((y>>i)&1)<<p[i] for i in range(m))
    for p in perms:
        assert {perm(y,p) for y in L}==L
        for y in range(top+1):
            i,j=y,perm(y,p)
            while ix[i]!=i:i=ix[i]
            while ix[j]!=j:j=ix[j]
            ix[max(i,j)]=min(i,j)
    for i in range(top+1):ix[i]=ix[ix[i]]
    indices={v:i for i,v in enumerate(sorted(set(ix)))}
    ix=[indices[v] for v in ix]
    d=len(indices)
    cons=set()
    for y in range(top+1):
        i=ix[y]
        for z in L:
            k=ix[y|z]
            if k!=i:cons.add((i,i,k))
        for z in range(y):
            j=ix[z]
            k=ix[y|z]
            if k!=i and k!=j:cons.add((min(i,j),max(i,j),k))
    rr=[];cc=[];vv=[];ub=[]
    def add(coef,b):
        for col,val in coef:
            if val:
                rr.append(len(ub));cc.append(col);vv.append(val)
        ub.append(b)
    add([(ix[top],-1)],-1)
    for i,j,k in sorted(cons):
        add([(i,1),(k,-1)]+([] if i==j else [(j,1)]),int(i!=j))
    for i in range(m):
        l=sum((s>>i)&1 for s in L)
        w=np.zeros(d,dtype=int);u=w.copy()
        for y in range(top+1):
            w[ix[y]]+=2*((y>>i)&1)-1
            u[ix[y]]-=1-((y>>i)&1)
        # W constraint and maximum pivot. If 2*l==a a tie would be fair.
        add(enumerate(w),3*(len(L)-2*l)-int(2*l==len(L)))
        add(enumerate(u),-l)
    A=coo_matrix((vv,(rr,cc)),shape=(len(ub),d)).tocsc()
    res=milp(np.zeros(d),integrality=np.ones(d),bounds=Bounds(0,1),
             constraints=LinearConstraint(A,-np.inf,ub),options=dict(time_limit=seconds))
    print(n,sorted(L),d,len(ub),res.status,res.message,flush=True)
    if res.x is not None:
        H={y for y in range(top+1) if res.x[ix[y]]>.5}
        assert top in H and all(y|z in H for y in H for z in H|L)
        for i in range(m):
            l=sum(s>>i&1 for s in L);j=sum(s>>i&1 for s in H)
            assert l+j<=len(H) and 2*(3*l+j)<=3*len(L)+len(H)-(2*l==len(L))
        print('ALERT',n,sorted(L),sorted(H),flush=True)
        sys.exit(2)

if __name__=='__main__':
    for n in (7,8,9,10,11):
        def exchange(groups):
            if not groups:return []
            pp=[]
            for G in groups:
                for i,j in zip(G,G[1:]):
                    p=list(range(n-1));p[i],p[j]=j,i;pp.append(p)
            return pp
        for L,blocks in [([0,7],[(0,1,2)]),([0,15],[(0,1,2,3)]),
                         ([0,7,15],[(0,1,2)]),([0,7,25,31],[(1,2),(3,4)]),
                         ([0,7,11,15],[(0,1),(2,3)]),([0,7,15,31],[(0,1,2)])]:
            tail=list(range(max(L).bit_length(),n-1))
            model(n,L,exchange([list(b) for b in blocks]+[tail]),5)
        if n<=8:
            for L in ([0,7],[0,15],[0,7,15],[0,7,25,31],[0,7,11,15]):
                model(n,L,[],12)
