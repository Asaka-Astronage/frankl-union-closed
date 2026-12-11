"""Exact per-record columns on finite, union-supported marker laws with shared input forecasts."""
from collections import defaultdict
import itertools
from games import np,h,LN2,optimize,brentq,single_lp
from finite import H,index,mass,law_tables
from paired_common import joint_common
def common_site(px,t,order,known):
    n=len(order);X=index(n)[0];target=n-1;at=order.index(target)
    tab,pm=joint_common(px,2,t);ref=np.broadcast_to(px,tab.shape).copy()
    before=sum(1<<i for i in order[:at]);block=X[(X&before)==known]
    rank=0;seen=0
    for i in order:
        for u in np.unique(X&seen):
            rows=X[(X&seen)==u]
            for a in (0,1):
                rr=rows[(rows>>i&1)==a]
                for b in (0,1):
                    cc=X[(X>>i&1)==b];z=tab[np.ix_(rr,cc)].sum();tot=tab[np.ix_(rows,cc)].sum()
                    prior=t[i] if a else 1-t[i]
                    prob=z/tot if tot else prior
                    ref[np.ix_(rr,cc)]*=prob
                    if i==target and u==known and z:rank+=z*np.log(prob/prior)
        seen|=1<<i
    def inc(path,new,rr):
        def div(code):
            p=mass(tab[rr],code[rr]);q=mass(ref[rr],code[rr]);use=p>0
            return np.sum(p[use]*np.log(p[use]/q[use]))
        return div(new)-div(path)
    path=np.zeros_like(tab,int);score=rank
    for i in order:
        cp=(X>>i&1)[:,None];new=3*path+cp*(1+(X>>i&1))
        if i==target:score+=inc(path,new,block)
        path=new
    for i in reversed(order):
        cp=(X>>i&1)[:,None];new=2*path+(1-cp)*(X>>i&1)
        if i==target:score+=inc(path,new,block)
        path=new
    for c in block:
        if c>>target&1:continue
        pre=c|sum(1<<i for i in order[at+1:] if not c>>i&1)
        w=tab[c]/pm[c];d=pre|1<<target
        score+=pm[c]*(H(mass(w,X&d))-H(mass(w,X&pre))-H(mass(px,X&d))+H(mass(px,X&pre)))
    return score/pm[block].sum()
class Record:
    def __init__(self,m,rates):
        words=[0] if len(rates)==1 else [0,1] if len(rates)==2 else [0,1,3]
        n=max(words).bit_length()+1;i=n-1
        q=np.array(rates)
        def tilt(u):
            val=np.exp(u*(q-np.mean(q)));return val/val.sum()
        b=tilt(0) if len(q)==1 else tilt(brentq(lambda u:tilt(u)@q-m,-100,100))
        f=[];w=[]
        for k,x in enumerate(words):
            for y in (0,1):
                f.append(x|(y<<i)|(1<<(n+k)))
                w.append(b[k]*(1-q[k] if y else q[k]))
        X,K,count,kp,xp=index(n);w=np.array(w);x=np.array(f)&(len(X)-1)
        px=np.bincount(x,weights=w,minlength=len(X));self.p=px;self.n=n
        self.marg=np.array([px[(X>>l&1)==0].sum() for l in range(n)])
        self.values={}
        js=[2,3,4,6];self.js=js;self.kinds=['full','high','disjoint','symmetric','symmetricZ','unordered']
        for kind in ['ordinary','base']+self.kinds:
            for j in (js if kind!='base' else [2]):
                if kind=='base':
                    t=np.bincount((count[x[:,None],x]*len(X)+(x[:,None]|x)).ravel(),weights=(w[:,None]*w).ravel(),minlength=len(K)*len(X)).reshape(len(K),len(X))
                    tables=[t]*len(X)
                else:
                    tables=law_tables(f,w,n,'full' if kind=='ordinary' else kind,j)
                    if kind=='ordinary':tables=[tables[0]]*len(X)
                for c,t in enumerate(tables):
                    wo=t.sum(axis=0)
                    for pre in [0,(1<<i)-1]:
                        u=1<<i;d=u|pre
                        def ent(a,b):return H(mass(t,kp[a][:,None]*len(X)+xp[b]))
                        prob=mass(px,xp[d])[xp[d]];prior=mass(px,xp[pre])[xp[pre]]
                        ce=-wo@np.log(np.divide(prob,prior,out=np.ones_like(prob),where=prob>0))
                        e=H(mass(px,xp[d]))-H(mass(px,xp[pre]))
                        o=2*(H(mass(px,xp[u]))-e)-(ent(u,0)-ent(d,0)+ent(pre,0))
                        receipt=ce-ent(pre,d)+ent(pre,pre)+ent(d,u)-ent(pre,u)-ent(d,d)+ent(pre,d)
                        A=h(2.**-j)/LN2
                        price=0 if kind=='base' else A if kind=='ordinary' or not c&u else 1
                        score=ent(pre,u)-ent(pre,0)+receipt-e-price*o
                        self.values[kind,j,c,pre]=score
    def rows(self,t,adaptive):
        n=self.n;i=n-1
        probs=np.clip(t+.7*(self.marg-self.marg[i]),.001,.999) if adaptive else np.full(n,t)
        X=index(n)[0]
        pm=np.prod(np.where(X[:,None]>>np.arange(n)&1,probs,1-probs),axis=1)
        for copied in (True,False):
            order=tuple(range(n)) if copied else (i,)+tuple(range(i))
            key=(1<<i)-1 if copied else 0
            selected=X[(X&key)==key]
            def score(k,j):
                return sum(pm[c]*self.values[k,j,c,(1<<i)-1 if copied or not c>>i&1 else 0] for c in selected)/pm[selected].sum()
            # The finite label tags may be deterministic input functions outside V.
            yield score('base',2),common_site(self.p,probs,order,key),[score('ordinary',j) for j in self.js],{k:[score(k,j) for j in self.js] for k in self.kinds}
def main():
    for p in (.389105,.391,.395,.4):
        m=1-p;g=2*m-1
        rec=[Record(m,z) for z in [[m],[.02,.685],[.02,.8499],[.03,.47,.82],[.35,.67,.85]]]
        for adaptive in (False,True):
            best=defaultdict(lambda:(-np.inf,None));fixed=defaultdict(lambda:(-np.inf,None))
            for t in np.linspace(.02,.98,25):
                data=[row for r in rec for row in r.rows(t,adaptive)]
                b,c,ordinary,hyb=zip(*data);a=2.**-np.array(rec[0].js);nu=np.tile(2*m*a/g-1,2)
                for k in rec[0].kinds:
                    tab=np.c_[ordinary,[z[k] for z in hyb]]
                    val=optimize(tab,np.array(b),np.array(c),nu,g)[0]
                    best[k]=max(best[k],(val,t))
                    # A second, bounded comparison at the paper's fixed T. All coefficients remain actual finite read costs.
                    T=9.55;bt=np.array(b);com=np.array(c)
                    coeff=tab+bt[:,None]*nu
                    lp=single_lp(np.r_[np.zeros(len(nu)),-1],A_ub=np.vstack((np.c_[-coeff,np.ones(len(bt))],np.r_[-nu,0])),
                                 b_ub=np.r_[T*(bt+g*com),T],A_eq=[np.r_[np.ones(len(nu)),0]],b_eq=[1],
                                 bounds=[(0,None)]*len(nu)+[(None,None)])
                    assert lp.success
                    fixed[k]=max(fixed[k],(-lp.fun,t))
            print(p,'adaptive',adaptive,dict(best),'fixed T',dict(fixed),flush=True)
if __name__=='__main__':main()
