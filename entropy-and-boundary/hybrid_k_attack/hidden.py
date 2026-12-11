"""Fixed-order, hidden-mask game on the reference complete-disclosure cores."""
from games import h,np,LN2,minimize_scalar,optimize
from hybrid_game import adversaries,bracket_q
from games import ideal_pool,costs
from scipy.special import entr
def run(p,unit,baseline=False):
    m=1-p;g=2*m-1
    _,base,o,e,P=adversaries(p);a=2.**-np.arange(2,13);A=h(a)/LN2;nu=np.tile(2*m*a/g-1,2)
    d=h(m*m)-h(m);sp=2*m*(1-m)
    ordinary=(1-2*a)*base[:,None]+(2*a-A)*o[:,None]+sp*(h(a)-2*a*LN2)
    qs=np.linspace(m,bracket_q(m)-1e-7,101);b=m/qs;v=b*b;ex=b*h(qs);ux=v*h(qs*qs);tx=2*m*qs/(m+qs)
    ox=2*(h(m)-ex)-2*h(m)+sp*LN2+ux+v*(1-qs*qs)*h(2*qs/(1+qs))+(1-v)*h(tx)
    F=np.stack([ideal_pool(m,q,a) for q in qs])
    F[:,0]+=[costs(m,q,60,True)[1] for q in qs]
    def score(t):
        r=1-t
        tab=np.einsum('k,ikxy->ixy',np.array([t**k*r**(4-k) for k in range(5)]),P)
        com=entr(np.maximum(tab,0)).sum(axis=(1,2))-entr(tab.sum(axis=1)).sum(axis=1)-e
        hybrid=r*(1-(1 if unit else A))*o[:,None]+np.zeros_like(a)
        pool=np.c_[np.vstack((ordinary,h(m*m+sp*a)-h(m))),
                   np.vstack((hybrid,h(t*m+r*(m*m+sp*a))-h(m)))]
        if baseline:
            return optimize(pool,np.r_[base,d],np.r_[com,h(t*m+r*m*m)-h(m)],nu,g)
        eff=t/2+r*a;price=t+r*(1 if unit else A)
        liveh=h(qs[:,None]**2+2*eff*qs[:,None]*(1-qs[:,None]))
        hz=v[:,None]*liveh+(1-v[:,None])*h(tx[:,None]*eff)-ex[:,None]-ox[:,None]*price
        alpha=eff[0]
        info=(1-tx*alpha)*h((.5*(1-tx)+alpha*tx)/(1-alpha*tx))-(1-tx)*LN2-tx*(1-alpha)*h(alpha/(1-alpha))
        hz[:,0]+=(1-v)*info
        go=F+v[:,None]*((1-2*a)*h(qs*qs)[:,None]+2*a*h(qs)[:,None]-h(qs[:,None]**2+2*a*qs[:,None]*(1-qs[:,None]))+
                          (2*qs*(1-qs))[:,None]*(h(a)-2*a*LN2))
        gh=hz+v[:,None]*(h(qs)[:,None]-liveh)
        vm=t*(m+(b-m)**2/(1-m))+r*v
        pc=vm*h((t*m+r*m*m)/vm)-ex
        locked=np.broadcast_to((1-price)*ox[:,None],F.shape)
        pool=np.vstack((pool,np.c_[F,hz],np.c_[go,gh],np.c_[F,locked]))
        return optimize(pool,np.r_[base,d,ux-ex,ux-ex,ux-ex],np.r_[com,h(t*m+r*m*m)-h(m),pc,pc,pc],nu,g)
    ts=np.linspace(.000001,.999999,25);vs=[score(t)[0] for t in ts]
    i=int(np.argmax(vs));res=minimize_scalar(lambda t:-score(t)[0],bounds=(ts[max(0,i-1)],ts[min(24,i+1)]),method='bounded')
    val,t=max((vs[i],ts[i]),(-res.fun,res.x))
    print(p,unit,'net theta',val,t,'primal',score(t)[1])
if __name__=='__main__':
    for p in (.389105,.391,.395,.4):
        for u in (False,True):run(p,u,baseline="--baseline" in __import__("sys").argv)
