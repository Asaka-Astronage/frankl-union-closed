"""Coupled mean-cut LP with nonnegative common masses, optional receipt floor."""
from games import np,h,ideal_pool,costs,LN2,single_lp,brentq,minimize_scalar
from functools import lru_cache

def columns(p,ks,receiver,charge,ng=33,density=21,nested=False,decouple=False,bank_mode=False):
    m=1-p;g=2*m-1
    js=np.arange(2,11);a=2.**-js;nu=2*m*a/g-1
    qs=np.unique(np.r_[np.linspace(m,brentq(lambda q:m*h(q)/q-.295,m,.99)-1e-7,density),.65,.67,.6845,.70,.75,.8,.8499])
    qs=qs[(qs>=m)&(m*h(qs)/qs>.295)]
    b=m/qs;e=b*h(qs);u=b*b*h(qs**2);base=u-e;d0=base[0]
    F=np.stack([ideal_pool(m,q,a) for q in qs])
    if receiver:F[:,0]+=[costs(m,q,60,True)[1] for q in qs]
    if nested:
        triples=np.array([(i,c,q) for q in range(len(qs)) for c in range(q+1) for i in range(c+1)])
        i,c,q=triples.T
        lab=[('nested',qs[l],qs[k],qs[j]) for l,k,j in triples]
        def read(t):return t*base[i]+(1-t)*base[q],t*F[i]+(1-t)*F[q]
    else:
        q=np.arange(len(qs))
        lab=[('unexposed',s) for s in qs]+[('copied',s) for s in qs]
        def read(t):return np.r_[t*d0+(1-t)*base,base],np.vstack((t*F[0]+(1-t)*F,F))
    if bank_mode:
        from disclosure import Disclosed
        bank=Disclosed(m,ks)
        lab += [(z,key) for z in ("unexposed-disclosed","copied-disclosed") for key in bank.labels]
    def common(k,t):
        r=1-t
        if nested:
            y=m*qs[c]**(k-1)
            return h(t*m+r*y)-t*h(m)-r*h(y)+r*(y/qs[q]**k*h(qs[q]**k)-e[q])
        y=m**k
        un=h(t*m+r*y)-t*h(m)-r*h(y)+r*(b**k*h(qs**k)-e)
        cp=r*m*(1-qs**(k-1))*np.log(qs/(1-qs))
        if bank_mode and k>2:
            un=h(t*m+r*y)-t*h(m)-r*e
        return np.r_[un,cp,bank.common(k,t)] if bank_mode else np.r_[un,cp]
    def value(t,detail=False):
        bs,pool=read(t)
        if bank_mode:
            bbank,pbank=bank.read(t,a);bs=np.r_[bs,bbank];pool=np.vstack((pool,pbank))
        cuts=np.unique(np.r_[np.linspace(0,1,ng),t]) if ng else [t]
        pairs=[(k,c) for k in ks for c in cuts]
        com=np.stack([common(k,c) for k,c in pairs],axis=1)
        tab=np.c_[pool+bs[:,None]*nu,bs[:,None]+g*com]
        floor=(js-1)*(1+2*a) if charge else 0
        con=np.vstack((np.c_[-tab,np.ones(len(tab))],np.r_[floor-nu,-np.ones(len(pairs)),0]))
        eq=[np.r_[np.ones(len(js)),np.zeros(len(pairs)+1)]]
        if ng and not decouple:eq.append(np.r_[np.zeros(len(js)),[c-t for k,c in pairs],0])
        lp=single_lp(np.r_[np.zeros(tab.shape[1]),-1],A_ub=con,b_ub=np.zeros(len(con)),A_eq=eq,b_eq=[1]+[0]*(len(eq)-1),
                     bounds=[(0,None)]*tab.shape[1]+[(None,None)])
        if lp.status==3:return (np.inf,None) if detail else np.inf
        assert lp.success,lp.message
        x=lp.x[:-1]
        if detail:return (-lp.fun,dict(t=t,B=nu@x[:len(js)]+x[len(js):].sum(),w=[(int(k),v) for k,v in zip(js,x) if v>1e-8],
                                      T=[(k,c,v) for (k,c),v in zip(pairs,x[len(js):]) if v>1e-8],
                                      active=[(lab[i],-v) for i,v in enumerate(lp.ineqlin.marginals[:-1]) if v<-1e-7]))
        return -lp.fun
    return value

def optimum(p,ks,receiver,charge,ng=33,density=21,nested=False,decouple=False,bank_mode=False):
    fun=columns(p,ks,receiver,charge,ng,density,nested,decouple,bank_mode)
    ts=np.linspace(0,1,15);vs=[fun(t) for t in ts];i=int(np.argmax(vs))
    if vs[i]==np.inf:return np.inf,None
    op=minimize_scalar(lambda t:-fun(t),bounds=(ts[max(0,i-1)],ts[min(14,i+1)]),method='bounded')
    _,t=max((vs[i],ts[i]),(-op.fun,op.x))
    return fun(t,True)

if __name__=='__main__':
    for nested,rec,charge,ks,ng in [
        (True,False,False,(2,3,4,5,6),0),(True,False,True,(2,3,4,5,6),0),
        (False,True,False,(2,),33),(False,True,True,(2,),33),
        (False,True,False,(3,),0),(False,True,False,(4,),0),
        (False,True,False,(2,3,4,5,6,8,12),17),(False,True,True,(2,3,4,5,6,8,12),17)]:
        density=5 if nested else 31
        def go(p):return optimum(p,ks,rec,charge,ng,density,nested)
        root=brentq(lambda p:go(p)[0],.3888,.397,xtol=2e-9)
        print('nested',nested,'receivers',rec,'floor',charge,'k',ks,'grid',ng,'crossing',root,go(root),flush=True)
        for p in (.389105,.391,.395,.4):
            print(p,go(p),flush=True)
