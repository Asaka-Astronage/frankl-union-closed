"""Exact fixed-support frequency LPs and diagonal ranges on attainable uniform-output faces."""
import json
from fractions import Fraction as F
from pathlib import Path

import numpy as np
from scipy.linalg import qr
from scipy.optimize import linprog
from scipy.sparse import vstack

from experiments import cases
from solve_coupling import Transport, OPTIONS

def rational(x):
    return F(float(x)).limit_denominator(10**8)

def frequency(w):
    n=len(w)
    d=max(w).bit_length()
    bit=np.array([[float(a>>j&1) for a in w] for j in range(d)])
    covers=[(i,j) for i,a in enumerate(w) for j,b in enumerate(w) if a!=b and a|b==b
            and not any(c not in (a,b) and a|c==c and b|c==b for c in w)]
    mat=np.zeros((d+len(covers),n+1))
    mat[:d,:n]=bit
    mat[:d,n]=-1
    for k,(i,j) in enumerate(covers,d): mat[k,i]=1;mat[k,j]=-1
    res=linprog(np.r_[np.zeros(n),1.],A_eq=[[*np.ones(n),0.]],b_eq=[1.],A_ub=mat,
                b_ub=np.zeros(len(mat)),options=OPTIONS)
    assert res.success
    p=list(map(rational,res.x[:-1]))
    f=rational(res.fun)
    dual=list(map(rational,-res.ineqlin.marginals))
    weights=dual[:d]
    assert min(p)>=0 and sum(p)==1 and all(p[i]<=p[j] for i,j in covers)
    assert max(sum(v for a,v in zip(w,p) if a>>j&1) for j in range(d))==f
    assert min(dual)>=0 and sum(weights)==1
    price=[sum(v for j,v in enumerate(weights) if a>>j&1) for a in w]
    for (i,j),v in zip(covers,dual[d:]):price[i]+=v;price[j]-=v
    assert min(price)>=f
    return dict(words=w,frequency=str(f),p=list(map(str,p)),weights=list(map(str,weights)),
                order_prices=[[i,j,str(v)] for (i,j),v in zip(covers,dual[d:]) if v],gap='0')

def exact_basis(A,b,sol):
    """Recover the basic plan over rationals for a prescribed rational right-hand side."""
    # A feasible near-rank-deficient LP basis may contain exact zero edges.
    active=np.flatnonzero(sol>1e-13)
    cols=A[:,active].toarray()
    _,_,pivot=qr(cols.T,pivoting=True,mode='economic')
    d=len(active)
    system=[[rational(v) for v in cols[i]]+[b[i]] for i in pivot[:d]]
    for j in range(d):
        k=next(i for i in range(j,d) if system[i][j])
        system[j],system[k]=system[k],system[j]
        scale=system[j][j]
        system[j]=[v/scale for v in system[j]]
        for i in range(d):
            t=system[i][j]
            if i!=j and t:system[i]=[a-t*x for a,x in zip(system[i],system[j])]
    x=[row[-1] for row in system]
    assert min(x)>=0
    assert all(sum(rational(v)*z for v,z in zip(row,x) if v)==rhs for row,rhs in zip(cols,b))
    return active,x

def face(t,sign):
    n=len(t.p)
    eq=vstack([t.rows,t.outputs]).tocsr()
    c=sign*(t.edges[0]==t.edges[1]).astype(float)
    b=t.exact+[F(1,n)]*n
    lp=linprog(c,A_eq=eq,b_eq=np.array(list(map(float,b))),options=OPTIONS)
    assert lp.success
    active,x=exact_basis(eq,b,lp.x)
    val=sum(rational(c[i])*v for i,v in zip(active,x))
    y=list(map(rational,lp.eqlin.marginals))
    for l,(i,j) in enumerate(zip(*t.edges)):
        assert (y[i]+y[j])/2 +y[n+t.join[i,j]]<=rational(c[l])
    assert sum(a*v for a,v in zip(b,y))==val
    return dict(diag=str(val*sign),P_unordered=[[int(t.edges[0][i]),int(t.edges[1][i]),str(v)]
                                               for i,v in zip(active,x)],dual=list(map(str,y)),gap='0')

def main():
    frequencies={}
    faces={}
    seen=set()
    for name,w,weights,nd in cases():
        key=tuple(w)
        if key not in seen:
            frequencies[name]=frequency(w); seen.add(key)
        if name in ('cycle5_0.4','cycle5_0.45','cube4_0.4','cube4_0.45','projection_0.38'):
            t=Transport(w,weights)
            faces[name]=dict(words=w,p=list(map(str,t.exact)),minimum=face(t,1),maximum=face(t,-1))
    Path('stationary_frequencies.json').write_text(json.dumps(frequencies,indent=1))
    Path('optimal_faces.json').write_text(json.dumps(faces,indent=1))
    for name,r in frequencies.items():print('stationary',name,r['frequency'])
    for name,r in faces.items():print('optimal diagonal',name,r['minimum']['diag'],r['maximum']['diag'])
if __name__=='__main__': main()
