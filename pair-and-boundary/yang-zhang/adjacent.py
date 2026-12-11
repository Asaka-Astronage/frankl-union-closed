"""Independent directed test of the 22 B.25 comparison means, using N=105."""
import numpy as np
from final_row import V,v,varray,mixI,xp,hh
from directed import I,Dec,h,ln,root,poly,s,B,L,r,theta,d0,fs,k,delta,M,A,lam
from scipy.optimize import brentq
from math import log
sc=2**104
rows="""0.800 0.816 .071 .447 .00828120
.816 .830 .093 .430 .00683652
.830 .838 .127 .433 .00106965
.838 .840 .145 .443 .00229022
.840 .841 .151 .446 .00159873
.841 .842 .160 .450 .00127258
.842 .843 .171 .450 .00065628
.843 .8438 .178 .452 .00037803
.8438 .844 .184 .453 .00024148
.85635 .8565 .254 .467 .00143527
.8565 .85665 .252 .467 .00443638
.85665 .857 .252 .467 .00742099
.857 .858 .249 .469 .01277543
.858 .8595 .242 .470 .03420782
.8595 .861 .230 .469 .06840667
.861 .864 .225 .466 .09948914
.843 .846 .181 .455 -.004640
.846 .850 .207 .463 -.009552
.850 .85248 .238 .467 -.012157
.85248 .8556 .256 .467 -.017458
.8556 .8562 .255 .466 -.017731
.8562 .857 .252 .466 -.004809"""
def grid_data(N):
    ns=[(j*j*sc)//(2*N*N) for j in range(N+1)]
    ns+= [sc-i for i in ns[-2::-1]]
    grid=[I(z)/sc if z not in (0,sc) else I(z//sc) for z in ns]
    hs=[hh(x) for x in grid];eps=Dec(0)
    for i in range(len(grid)-1):
        x,y=grid[i:i+2]
        slope=(hs[i+1]-hs[i])/(y-x)
        eps=max(eps,(ln(1+xp(-slope))-hs[i]+slope*x).hi)
    n=len(grid);ener=[None]*(n*n)
    for i in range(n):
        for j in range(i+1):
            p=I(0) if j==0 else I(1) if j==i==n-1 else grid[i]*grid[j]
            ener[i*n+j]=ener[j*n+i]=M*hh(p)+poly(p)
    e=varray(ener)
    return grid,hs,I(eps),V(e.l.reshape(n,n),e.u.reshape(n,n))
def run(grid,hs,eps,energy,row):
    qlo,qhi,b,tp,b0=map(I,row.split())
    dh=I('.50')*theta/(r*L);kb=k-b;tm=root(tp*tp-I('.09')*dh)
    m=I(max(int(s.lo*sc),int((I('.295')*qlo/h(qlo)*sc).lo)))/sc
    def der(z):
        y=s*s+z;t=theta*s+r*y
        return b-k-ln((1-t)/t)+ln((1-y)/y)
    z=I(str(brentq(lambda v:float(der(I(str(v))).lo),0,.23)))
    ds=b*z-(mixI(s,s*s+z)-mixI(s,s*s))/r-k*z+der(z)*(I(0,(s*(1-s)).hi)-z)
    beta=B+L-(2*A-1)
    const=-(B+L)*d0+L*(mixI(m,m*m)-mixI(s,s*s))-fs+delta+2*m*(1-m)*(lam-A*ln(2))+L*(kb*m*m-tp*tp-ds)-beta*eps
    site=[]
    for x,e in zip(grid,hs):
        p=x*x; F=hh(p)-kb*p
        def arm(t):
            # Certified descending branch, or universal lower root where real.
            if p.lo>(1/(1+xp(kb))).hi and F.hi<=(t*t).lo:return F+t*t
            if x.lo==x.hi==0:return I(0)
            assert F.lo>0
            return 2*t*root(F)
        cp=min(arm(tp).lo,(arm(tm)+dh*x).lo)
        site.append(L*(I(cp))-beta*e)
    site=varray(site);x=varray(grid);ent=varray(hs);const=v(const)
    elo=v(m*h(qhi)/qhi-eps);ehi=v(m*h(qlo)/qlo);mu=v(m)
    n=len(grid);split=sum(x.u<mu.l);assert x.l[split]>mu.u
    worst=float('inf');count=0
    def visit(indices,weights,ok):
        nonlocal worst,count
        for wt in weights:ok=ok&wt.possible()
        if not np.any(ok):return
        ids=[np.broadcast_to(i,np.shape(ok))[ok] for i in indices]
        ws=[V(np.broadcast_to(w.l,np.shape(ok))[ok],np.broadcast_to(w.u,np.shape(ok))[ok]).clipped() for w in weights]
        val=const
        for j,(i,w) in enumerate(zip(ids,ws)):
            val+=site[i]*w+energy[i,i]*w*w
            for t in range(j):val+=2*energy[i,ids[t]]*w*ws[t]
        worst=min(worst,float(np.min(val.l)));count+=val.l.size
    # Vectorize over all right endpoints for a given left and middle node.
    for i in range(split):
        rs=np.arange(split,n)
        outer=(x[rs]-mu)/(x[rs]-x[i]);other=1-outer
        e0=outer*ent[i]+other*ent[rs]
        visit([i,rs],[outer,other],e0.meets(elo,ehi))
        for j in range(i+1,n-1):
            valid=rs>j
            valid&=e0.l<=ehi.u
            if not np.any(valid):continue
            right=rs[valid]
            a=(x[right]-x[j])/(x[right]-x[i]);bb=1-a
            H=ent[j]-a*ent[i]-bb*ent[right]
            for e in [elo,ehi]:
                wt=(e-e0[valid])/H
                visit([i,j,right],[outer[valid]-wt*a,wt,other[valid]-wt*bb],wt.possible())
    print(row, 'vertices',count,'independent lower endpoint',worst,'published b0',float(b0.lo),'pass',worst>float(b0.hi),flush=True)
    return worst>float(b0.hi)
if __name__=='__main__':
    data=grid_data(105)
    success=[run(*data,row) for row in rows.splitlines()]
    print('rows exceeding published b0',sum(success),'of',len(success))
