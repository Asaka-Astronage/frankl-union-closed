"""Public record upper tests. All ordinary prices come from the reference constructions."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'yz_squeeze_hybrid'))
sys.path.insert(0,str(Path(__file__).resolve().parent/'reference'))
from shared import h,np,LN2,single_lp
from record_game import ideal_pool
from pair_trade import costs
from scipy.optimize import brentq,minimize_scalar

def optimize(pool,base,common,nu,g,floor=None):
    tab=np.c_[pool+base[:,None]*nu,base+g*common]
    budget=nu if floor is None else nu-floor
    lp=single_lp(np.r_[np.zeros(len(nu)+1),-1],A_ub=np.vstack((np.c_[-tab,np.ones(len(tab))],np.r_[-budget,-1,0])),
                 b_ub=np.zeros(len(tab)+1),A_eq=[np.r_[np.ones(len(nu)),0,0]],b_eq=[1],
                 bounds=[(0,None)]*(len(nu)+1)+[(None,None)])
    if lp.status==3:return (np.inf,None,None)
    assert lp.success
    return -lp.fun,lp.x,lp.ineqlin.marginals[:-1]

def solve(p,price,charge=False,lock=False,details=True,disclosed=False,rails=False):
    m=1-p; g=2*m-1
    js=np.arange(2,15); a=2.**-js; A=h(a)/LN2
    nu=np.tile(2*m*a/g-1,2)
    qs=np.unique(np.r_[np.linspace(m,brentq(lambda q:m*h(q)/q-.295,m,.99)-1e-7,61),.6845,.85])
    qs=qs[m*h(qs)/qs>.295]
    b=m/qs;e=b*h(qs);u=b*b*h(qs*qs);d0=h(m*m)-h(m)
    f0=h(m*m+2*a*m*(1-m))-h(m)
    F=np.stack([ideal_pool(m,q,a) for q in qs])
    P2=np.array([costs(m,q,60,True)[1] for q in qs])
    F[:,0]+=P2
    ts=2*m*qs/(m+qs)
    O=(2*(h(m)-e)-2*h(m)+2*m*(1-m)*LN2+u+b*b*(1-qs*qs)*h(2*qs/(1+qs))+(1-b*b)*h(ts))[:,None]
    cm=m*(1-qs)*np.log(qs/(1-qs))
    el={'mask':A,'unit':1,'dpi':js,'original':A}[price]
    ec=A if price=='original' else 1
    if disclosed:
        from disclosure import Disclosed
        bank=Disclosed(m,[2])
    variants=[]
    if rails:
        for l in (0,1,2,4,60):
            rc=np.array([costs(m,q,l,True) for q in qs])
            ff=F.copy();ff[:,0]+=rc[:,1]-P2
            variants.append((l,rc[:,0],ff))
    def game(t):
        r=1-t
        wc=h(t*m+r*m*m)-t*h(m)-r*h(m*m)+r*(u-e)
        oo=np.vstack((t*f0+r*F,F,f0))
        copied=(1-t*ec-r*el)*O
        hh=np.vstack((r*(F-(el-A)*O),copied+r*(b*cm)[:,None]*(1-2*a),np.zeros_like(a)))
        base=np.r_[t*d0+r*(u-e),u-e,d0]
        common=np.r_[wc,r*cm,h(t*m+r*m*m)-h(m)]
        if lock:
            hh=np.vstack((hh,np.broadcast_to(copied,F.shape)))
            oo=np.vstack((oo,F))
            base=np.r_[base,u-e];common=np.r_[common,r*cm]
        if disclosed:
            db,df=bank.read(t,a)
            oo=np.vstack((oo,df));hh=np.vstack((hh,bank.hybrid(t,a,ec,el)))
            base=np.r_[base,db];common=np.r_[common,bank.common(2,t)]
        for _,R,ff in variants:
            oo=np.vstack((oo,ff,t*f0+r*ff))
            hh=np.vstack((hh,np.broadcast_to(copied,F.shape),np.broadcast_to(r*(1-el)*O,F.shape)))
            base=np.r_[base,u-e+R,t*d0+r*(u-e+R)]
            common=np.r_[common,r*cm,wc+r*R]
        return optimize(np.c_[oo,hh],base,common,nu,g,np.tile((js-1)*(1+2*a),2) if charge else None)
    grid=np.r_[np.linspace(.000001,.999999,35)]
    vals=[game(t)[0] for t in grid]
    i=int(np.argmax(vals))
    opt=minimize_scalar(lambda t:-game(t)[0],bounds=(grid[max(0,i-1)],grid[min(len(grid)-1,i+1)]),method='bounded')
    val,t=max((vals[i],grid[i]),(-opt.fun,opt.x))
    if not details:return val
    val,x,dual=game(t)
    labels=[('unexposed',q) for q in qs]+[('copied',q) for q in qs]+[('lock-product',m)]
    if lock:labels += [('copied-lock',q) for q in qs]
    if disclosed:labels += [(prefix,key) for prefix in ('unexposed-disclosed','copied-disclosed') for key in bank.labels]
    for l,_,_ in variants:labels += [(f"{k}-key-rails-{l}",q) for k in ("copied","unexposed") for q in qs]
    return dict(net=val,theta=t,T=x[-2],B=x[-2]+nu@x[:-2],weights=[(('ordinary','hybrid')[k//len(a)],int(js[k%len(a)]),v) for k,v in enumerate(x[:-2]) if v>1e-7],
                active=[(labels[k],-v) for k,v in enumerate(dual) if v<-1e-6])
if __name__=='__main__':
    if '--disclosed' in sys.argv or '--rails' in sys.argv:
        for price in ('mask','unit'):
            for p in (.389105,.391,.395,.4):print(p,price,solve(p,price,False,True,disclosed=True,rails="--rails" in sys.argv),flush=True)
        sys.exit()
    for locked in (False,True):
        for price,charge in (('mask',False),('unit',False),('mask',True),('unit',True),('dpi',False)):
            for p in (.389105,.391,.395,.400):
                print(p,price,'floor',charge,'lockrow',locked,solve(p,price,charge,locked),flush=True)
