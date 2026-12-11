"""B.24, rounded objective (B.46) over the upper branch of (B.44)."""
import numpy as np
from final_row import v,varray,V,mixI,hh,xp
from directed import I,Dec,s,h,hp,ln,root,M,B,L,A,k,theta,r,w,delta,d0,fs
def run():
    N=72;sc=2**104
    nums=[(i*i*sc)//(2*N*N) for i in range(N+1)]
    nums=nums+[sc-i for i in nums[-2::-1]]
    xs=[I(z)/sc if z not in (0,sc) else I(z//sc) for z in nums];n=len(xs)
    hs=[hh(x) for x in xs];eps=Dec(0)
    for j,x in enumerate(xs[:-1]):
        slope=(hs[j+1]-hs[j])/(xs[j+1]-x)
        eps=max(eps,(ln(1+xp(-slope))-hs[j]+slope*x).hi)
    print('N=72 maximum entropy loss',eps,flush=True)
    beta=B+L-(2*A-1);dh=I('.50')*theta/(r*L)
    m=s;threshold=1/(1+xp(k))
    gr=varray(xs);ent=varray(hs);mu=v(m)
    # Precompute pD(p) over the grid, including the endpoint p=1.
    ps=[];hpairs=[];pDs=[]
    for i in range(n):
        for j in range(n):
            p=I(0) if min(i,j)==0 else I(1) if i==j==n-1 else xs[i]*xs[j]
            ps.append(p);hpairs.append(hh(p))
            pDs.append(p+(1-p)*ln(1-p) if p.hi<1 else p)
    def matrix(a):
        y=varray(a);return V(y.l.reshape(n,n),y.u.reshape(n,n))
    pp,hhp,pD=map(matrix,(ps,hpairs,pDs))
    split=sum(gr.u<mu.l);assert gr.l[split]>mu.u
    # All two-node and three-node index tuples with outers bracketing m.
    ii,jj=np.meshgrid(np.arange(split),np.arange(split,n),indexing='ij')
    ou=ii.ravel();ov=jj.ravel()
    row,mid=np.nonzero((np.arange(n)[None,:]>ou[:,None])&(np.arange(n)[None,:]<ov[:,None]))
    lo=ou[row];hi=ov[row]
    width=gr[ov]-gr[ou]
    w0=(gr[ov]-mu)/width;w1=(mu-gr[ou])/width
    e0=w0*ent[ou]+w1*ent[ov]
    a=(gr[hi]-gr[mid])/width[row];b=(gr[mid]-gr[lo])/width[row]
    H=ent[mid]-a*ent[lo]-b*ent[hi]
    assert np.min(H.l)>0
    total=0;worst=1.;worst_tile=None
    for tile in range(200):
        ql=I(Dec('.700')+Dec(tile)/2000);qh=I(ql.lo+Dec('.0005'));q=I((ql.lo+qh.lo)/2)
        p0=q*q;te=2*q*(1-q);t0=2*m*q/(m+q);v0=te/(1-p0)
        ell=sum(wj*a0*hp(a0*t0) for wj,a0 in w)-A*hp(t0)
        phi0=sum(wj*hh(a0*t0) for wj,a0 in w)-A*hh(t0)-ell*t0
        phiq=sum(wj*hh(p0+a0*te) for wj,a0 in w)-A*(1-p0)*hh(v0)-ell*te
        bder=1/q-2
        phip=sum(wj*hp(p0+a0*te)*(1+a0*bder) for wj,a0 in w)+A*(hh(v0)-hp(v0)*(bder+v0))-ell*bder
        G0=(phiq-phi0)/p0;G1=(phip-G0)/p0
        lam=I('.505')+I('2.25')*(q-I('.700'))
        D0=1+(1-p0)*ln(1-p0)/p0;Dp=(-p0-ln(1-p0))/(p0*p0)
        energy=v(M)*hhp+pp*(v(G0)+v(G1)*(pp-v(p0)))-v(lam)*(pD-pp*(v(D0)+v(Dp)*(pp-v(p0))))
        tau=root(hh(p0)/p0-k);tp=m*tau;tm=root(tp*tp-I('.09')*dh)
        def arm(x,t):
            if x.lo==x.hi==0:return I(0)
            p=x*x;F=hh(p)-k*p
            if p.lo>threshold.hi and F.hi<(t*t).lo:return F+t*t
            return 2*t*root(F)
        common=[I(min(arm(x,tp).lo,(arm(x,tm)+dh*x).lo)) for x in xs]
        site=varray([L*c-beta*e for c,e in zip(common,hs)])
        # Direct expanded equivalent of B.46: P_H=phi(0)+p*G_H.
        const=(-(B+L)*d0-fs+delta+2*m*(1-m)*(ell-A*ln(2))+phi0
               +L*(k*m*m-tp*tp)-beta*I(eps)-I('.001'))
        elo=v(m*h(qh)/qh-I(eps));ehi=v(m*h(ql)/ql)
        def values(ids,ws,ok):
            for wt in ws:ok=ok&wt.possible()
            if not np.any(ok):return float('inf'),0
            inds=[idx[ok] for idx in ids];probs=[wt[ok].clipped() for wt in ws]
            val=v(const)
            for t,(ids_t,pt) in enumerate(zip(inds,probs)):
                val=val+site[ids_t]*pt+energy[ids_t,ids_t]*pt*pt
                for j in range(t):
                    val=val+2*energy[ids_t,inds[j]]*pt*probs[j]
            return float(val.l.min()),val.l.size
        local,count=values((ou,ov),(w0,w1),e0.meets(elo,ehi))
        for eb in (elo,ehi):
            # Validity requires outer entropy <= eb. The middle can only raise it.
            mask=e0[row].l<=eb.u
            jj=row[mask];ww=(eb-e0[jj])/H[mask]
            val,num=values((lo[mask],mid[mask],hi[mask]),(w0[jj]-ww*a[mask],ww,w1[jj]-ww*b[mask]),ww.possible())
            local=min(local,val);count+=num
        total+=count
        if local<worst:worst,worst_tile=local,tile
        if tile%20==19:print('through tile',tile,'candidates',total,'lowest',worst,flush=True)
    print('total',total,'lower endpoint',worst,'tile',worst_tile)
    assert worst>.0003275323
if __name__=='__main__':run()
