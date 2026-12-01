"""Discover a short certificate. The verification in verify.py uses only integers and fractions."""
from math import floor, log, exp
import json
import numpy as np
from explore_zero import H, optimize, i, j, z
scale=100000
def proposal(m,r):
    p=(1-r)*4*(m+4)/(11*m)
    ell=floor(scale*H(2*p-p*p)/H(p))/scale
    L=ell/(1+r);u=2*r/(1+r)
    _,x=optimize(m+4,(m+4)*4/11,r)
    iw=np.rint(np.exp(x[1:5])*scale).astype(int)
    ig=np.rint(x[5:].reshape(4,3)*scale).astype(int)
    g=ig/scale;w=iw/scale
    a=L*np.log(np.arange(1,5))+w/np.arange(1,5)-u*np.log(w)
    # Evaluate every allowed output; the proof requires no monotonicity.
    c=max((a[f]+a[s])/2-1-(1-u)*log(w[k])+g[f]@g[s] for f,s,low in zip(i,j,z) for k in range(low,4))
    K=c+(H(r*r)-ell*H(r))/(1-r*r)+.00003
    if K>=(L-1)*log(m):return None
    if L>=1:end=None
    else:end=int(exp(min(12, K/(L-1))))
    return dict(lo=m,hi=end,r=round(100*r),ell=round(ell*scale),w=iw.tolist(),g=ig.tolist())

if __name__=='__main__':
    tests=[];m=60
    while True:
        candidates=[c for u in range(1,44) if (c:=proposal(m,u/100)) is not None]
        if not candidates:raise RuntimeError(m)
        c=max(candidates,key=lambda v:float('inf') if v['hi'] is None else v['hi'])
        tests.append(c);print(c['lo'],c['hi'],c['r'],flush=True)
        if c['hi'] is None:break
        m=c['hi']+1
    with open('candidate_certificate.json','w') as f:json.dump(tests,f,separators=(',',':'))
