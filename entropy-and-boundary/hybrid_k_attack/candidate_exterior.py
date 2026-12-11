"""Use the actual optimized coefficients in small-family signed fibre ledgers."""
import itertools,random
from collections import defaultdict
import numpy as np
from finite import families,transform,law_tables,Ledger,index,mass,H,unions
from games import h,LN2
SCENARIOS=[
    ('mask.400',.4,.9210789919564641,.6835393721741071,2,[(2,.21078107148145855)],[(14,.7892189285185415)]),
    ('maskRails.400',.4,.9217268987544885,.6884644558091576,2,[(2,.2096281520258724)],[(14,.7903718479741276)]),
    ('common3.391',.391,.6497080117262739,3.143369882,3,[(3,1)],[]),
    ('common12.391',.391,.7577098017015869,1.9569105382403895,12,[(2,.49734909564779217),(3,.5026509043522078)],[])]
def check(f,w,n,scenario):
    name,p,t,T,k,ordinary,hybrid=scenario
    X,K,_,_,_=index(n);v=X[-1];px=np.bincount(np.array(f)&v,weights=w,minlength=v+1)
    ch=Ledger(n,px);g=1-2*p;B=T+sum(z*(2*(1-p)*2**-j/g-1) for j,z in ordinary+hybrid)
    def fibre(q):
        use=px>0
        return (q[use]-px[use])@np.log(px[use])
    def direct(q):
        use=px>0
        return -q[use]@np.log(px[use])-H(px)
    cw=law_tables(f,w,n,'common',k)
    weights=np.array([t**int(c).bit_count()*(1-t)**(n-int(c).bit_count()) for c in X])
    wout=np.einsum('c,ckw->w',weights,cw)
    G=unions(px,2)
    ext=B*fibre(G)+g*T*fibre(wout)
    bal=abs(ext+B*direct(G)+g*T*direct(wout))
    for hybrid_mode,menu in [(False,ordinary),(True,hybrid)]:
        for j,z in menu:
            tabs=law_tables(f,w,n,'full',j);aj=h(2.**-j)/LN2
            cond=np.zeros(2)
            for c in X if hybrid_mode else [0]:
                early=[i for i in range(n) if c>>i&1];late=[i for i in range(n) if not c>>i&1]
                orders=[a+b for a in itertools.permutations(early) for b in itertools.permutations(late)] if hybrid_mode else [tuple(range(n))]
                for order in orders:
                    val=ch.evaluate(tabs[c],order,[1]*len(early)+[0]*len(late))
                    # evaluate() uses A_3 in the site's balance. Transfer both sides to actual A_j.
                    correction=(aj-h(.125)/LN2)*val[7]
                    cond += (weights[c] if hybrid_mode else 1)/len(orders)*np.array([val[2]+correction,val[5]])
            ext+=z*cond[0];bal+=z*cond[1]
    assert abs(bal)<1e-14
    return ext,abs(bal)
def main():
    rng=random.Random(4320);out=defaultdict(list);cap=defaultdict(int);cache={}
    for d in (3,4):
        fams=list(families(d))
        for name,p,*_ in SCENARIOS:
            cap[d,name]=sum(len(f)>1 and max(sum(x>>i&1 for x in f)/len(f) for i in range(d))<=p for _,f in fams)
        if d==4:fams=rng.sample(fams,12)
        for code,f in fams:
            for V in range(1,1<<d):
                n=V.bit_count();rel=transform(f,V,d)
                for law in (['uniform','tilted'] if code%13==0 or d==4 else ['uniform']):
                    w=np.ones(len(f)) if law=='uniform' else np.array([1+(7*x+3)%11 for x in f],float)
                    w/=w.sum()
                    for sc in SCENARIOS:
                        key=n,tuple(sorted(zip(rel,w))),sc[0]
                        if key not in cache:cache[key]=check(rel,w,n,sc)
                        out[d,law,sc[0]].append((*cache[key],code,V))
    for lab,data in sorted(out.items()):
        print(*lab,len(data),'min ext, (code,V)',min(data)[0],min(data)[2:],'neg cases',sum(r[0]<-1e-12 for r in data),
              'residual bound',max(r[1] for r in data),'nontrivial globally capped uniform families in entire cube',cap[lab[0],lab[2]],flush=True)
if __name__=='__main__':main()
