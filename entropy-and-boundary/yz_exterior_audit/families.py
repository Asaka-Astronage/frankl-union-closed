"""Enumerate actual conditional returns. Checks use entropy of normalized finite tables.
Largest tests select panels before enumeration. Logs distinguish the cap from local tests."""
from itertools import combinations,permutations,product
from collections import Counter
from functools import reduce
from math import log,comb
import json,sys,random
import numpy as np
from scipy.special import xlogy
def h(p):
    p=np.clip(p,0,1)
    return -xlogy(p,p)-xlogy(1-p,1-p)
def code(*cols):
    v=np.asarray(cols[0],dtype=np.int64)
    for x in cols[1:]:
        v=v*(int(x.max())+1)+x
        _,v=np.unique(v,return_inverse=True)
    return v
def compress(v):return np.unique(v,return_inverse=True)[1]
def mean(p,x):return float(np.dot(p,x))
def cond(p,c,v):
    den=np.bincount(c,weights=p)
    return np.bincount(c,weights=p*v)[c]/den[c]
def H(p,*cols):
    t=np.bincount(code(*cols),weights=p)
    return -sum(xlogy(t,t))
def ch(p,x,c):return H(p,x,c)-H(p,c)
def kl(p,q):
    # q is the conditional native probability on the same atoms.
    p,q=np.clip(p,0,1),np.clip(q,0,1)
    assert not np.any(((q==0)&(p>1e-11))|((q==1)&(p<1-1e-11)))
    return xlogy(p,p/np.where(q>0,q,1))+xlogy(1-p,(1-p)/np.where(q<1,1-q,1))
stats={}
tot=Counter()
def check(name,slack,identity=False):
    slack=float(slack)
    key=('identity ' if identity else 'inequality ')+name
    value=abs(slack) if identity else slack
    if key not in stats:stats[key]=[0,value,case]
    r=stats[key];r[0]+=1
    if (value>r[1] if identity else value<r[1]):r[1:]=[value,case]
    if (value>2e-9 if identity else value < -2e-9):raise AssertionError((key,value,case))
def probs(F,M,i):
    v=F&M
    return cond(np.full(len(F),1/len(F)),v,((F&i)==0)*1.)
def chi(x):return h(.91*x)/.91-h(x)+x*log(.91)
T=9.55;s=.6112;gamma=2*s-1;L=T*gamma;a=.12875;sig=a*(1-gamma)/gamma;B=257363/27800
theta=(.5-s*s)/(s-s*s)-.014
marks=[(.020,.9342,8),(.005,.935,8),(.034,.933,3),(.055,.9328,1)]
def mark(q,m):
    v=[]
    for eps,c,n in marks:
        z=c**3
        b=sum((1-(1-2*z)**(2*k))/(2*k*(2*k-1)) for k in range(1,n+1))/z
        d=sum(2/(2*k-1) for k in range(1,n+1))
        mass=np.mean(q*((q>eps)&(q<=.925)))
        eta=2*mass*np.mean((1-q)*(q<=eps));xi=2*mass*np.mean(q*(q<=eps))
        r=(.925+eps-2*.925*eps)/(1-.925*eps)
        price=(d+b)/8*(c+(1-c)**2/3)*(.925*.075/(2*(c-.925))+r*(1-r)/(c-r))
        v.append((max(0,b*eta**3/(1-m*m)**2-d*xi)/8 if m<1 else 0.,price))
    return v
def masks(v):
    a=v
    while True:
        yield a
        if not a:break
        a=(a-1)&v
def upper_gate(q):
    # Even allowing a separate maximizing diagonal for each atom bounds the true optimum.
    g=np.sqrt(h(np.clip(.5,q*q,q)))
    levels=np.unique(q)
    return max(np.mean(g*(q>=t))**2+np.mean(g*(q<t))**2/max(1e-100,1-np.mean(q*(q>=t))) for t in [*levels,2.])
from family_extensions import site_checks
def audit(F,n,V,order):
    global case
    F=np.array(F)
    case=[F.tolist(),V,list(order)]
    N=len(F);allbits=(1<<n)-1; E=allbits^V
    ids=np.arange(N*N)
    x,y=F[ids//N],F[ids%N]
    z=x|y; native=np.full(len(ids),1/(N*N))
    K=code(x&y&V,z&V);R=code(K,z&E)
    Hxy=code(x&V,y&V)
    counts=Counter(F&V)
    lnf=np.array([log(counts.get(k,1)) for k in range(1<<n)])
    # Protected sites: lexicographically first representative of each maximal incidence.
    inc=[frozenset(np.nonzero(F&(1<<i))[0]) for i in range(n)]
    priority=[i for i in range(n) if V>>i&1]+list(order)
    rep={inc[i]:i for i in reversed(priority)}
    P=sum(1<<i for i in range(n) if inc[i] and rep[inc[i]]==i and not any(inc[i]<t for t in inc))
    ispath=(V&P)==V and tuple(sorted(order,key=lambda i:not bool(P&(1<<i))))==order
    CW=0.;pg=[]
    for mask in masks(V):
        pm=theta**mask.bit_count()*(1-theta)**(V^mask).bit_count()
        for b in np.unique(F&mask):
            sub=F[(F&mask)==b];weight=pm*len(sub)/N
            CW+=weight*lnf[(sub[:,None]|sub[None,:])&V].mean()
    uall=hall=debit=Qm=nsum=domnu=domgap=domD=domB=domoh=costnu=sitepay=0.
    sdata=[];prior=V
    endpoints=[];pg_lower=[]
    for i in order:
        bit=1<<i
        q=probs(F,prior,bit);m=q.mean();e=h(q).mean();uu=h(q[:,None]*q[None,:]).mean();di=2*m*e-uu
        gate=0.
        for mask in masks(V):
            pm=theta**mask.bit_count()*(1-theta)**(V^mask).bit_count()
            for b in np.unique(F&mask):
                sub=q[(F&mask)==b]
                gate+=pm*len(sub)/N*upper_gate(sub)
        pg.append(gate)
        j0=0 if e<=.09 else 1 if e<=.295 else 2 if e<=.350 and m and chi(q).mean()/m>.158 else 3
        tot['site tier '+str(j0)]+=1
        options=mark(q,m)
        selected=(0.,0.) if m>=.61230 or j0 not in (1,2) else (options[0] if j0==1 else max(options,key=lambda t:t[0]))
        ep_lower,pg0=site_checks(q,m,e,di,j0,selected,check)
        endpoints.append(ep_lower);pg_lower.append(pg0)
        cb=code(x&prior,y&prior)
        bb=((x&bit)>0).astype(int)+2*((y&bit)>0)
        t=(bb>0).astype(int)
        nu=ch(native,bb,code(cb,t))-ch(native,bb,code(cb,R))
        check('S5 nonnegative future information',nu)
        nsum+=nu;costnu+=nu*selected[1]
        dm=2*(m-s)*e
        if ispath and not bit&P:
            available=np.isin(F&P,np.unique((F[F&bit!=0])&P)).mean()
            v=available-(1-m)
            check('B4 availability debit',v*e-di)
            check('B4 availability entropy',available*h(v/available) - e if available else -e)
            domgap+=v*e;domD+=di;domB+=2*(1-s-available)*e;domoh+=2*(1-available)*e;domnu+=nu
        sdata.append((bit,prior,q,m,e,uu,di,dm,nu,options,selected,j0))
        uall+=uu;hall+=e;debit+=di;Qm+=dm;prior|=bit
    check('common fibre minus upper bound on all gates',CW-sum(pg))
    lam=ch(native,z&E,K)-uall; iota=ch(native,z&E,K)-ch(native,z&E,Hxy)
    xi=log(N)-H(native,z)-(mean(native,-lnf[z&V]+log(N))-H(native,z&V))
    i0=ch(native,z&E,z&V)-ch(native,z&E,K)
    check('S5 future chain',nsum+iota-lam,True)
    check('Xi',xi);check('I0',i0)
    check('A=D-Q',(1+gamma)*hall-uall-debit+Qm,True)
    if ispath:
        sizes=Counter(F&P)
        cf=sum(log(sizes[v]) for v in z&P)/(N*N)
        us=sum(t[5] for t in sdata if not t[0]&P)
        om=cf-domoh
        cr=mean(native,lnf[z&V])-cf-(uall-us);cd=cf-us
        check('Omega',om);check('C_R',cr);check('C_D',cd)
        check('B3 split',cr+cd-xi-i0-lam,True)
        check('B4 C_D',cd-om+2*domgap-domD,True)
        groupP=code(x&P,y&P)
        Ablock=ch(native,z&E,z&V)-ch(native,z&E,Hxy)
        check('B4 A split',Ablock-iota-i0,True)
        gp=ch(native,z&(allbits^P),groupP)-us
        check('B4 suffix',domnu-ch(native,z&(allbits^P),code(x&P,y&P))+us,True)
    typed=all(t[3]>=s-1e-14 and t[-1]<=2 for t in sdata)
    xstar=L*CW-(T+sig)*(debit-Qm)+a*Qm+B*(lam+i0+xi)
    rhs=B*(xi+i0)+(B-2.47)*lam-.97*costnu
    local=np.array([(T+sig+a)*t[7]+L*p-(T+sig)*t[6]+.97*t[10][0] for p,t in zip(pg,sdata)])
    reserve=0.
    for j,w in [(2,.03),(3,.97)]:
        aj=2**-j;Aj=h(aj)/log(2)
        groups=[ids[R==r] for r in np.unique(R)]
        ix=np.concatenate([np.stack(np.meshgrid(*([g]*j),indexing='ij'),axis=-1).reshape(-1,j) for g in groups])
        p=np.concatenate([np.full(len(g)**j,1/(N*N*len(g)**(j-1))) for g in groups])
        xx,yy=x[ix],y[ix];k=K[ix[:,0]];rr=R[ix[:,0]]
        pool=np.bitwise_or.reduce(xx,axis=1)
        def individual(mask):return code(xx[:,0]&mask,yy[:,0]&mask)
        def joint(mask):return code(*(arr[:,b]&mask for b in range(j) for arr in [xx,yy]))
        high=joint(V)
        gam=j*ch(p,individual(V),k)-ch(p,high,k)
        cf=mean(p,lnf[pool&V])
        tcx=sum(h(np.mean((F&bit)==0)) for bit in (1<<v for v in range(n) if V>>v&1))-H(native,x&V)
        tck=sum(H(native,((x>>v)&1)+((y>>v)&1)) for v in range(n) if V>>v&1)-H(native,K)
        tcu=sum(ch(p,(pool>>v)&1,k) for v in range(n) if V>>v&1)-ch(p,pool&V,k)
        Kj=Aj*(2*tcx-tck)-tcu
        check('held orientation j'+str(j),Kj+Aj/j*gam)
        # Total correlation of the unconditioned high pool, including each count-history increment.
        count_prefix=np.zeros(len(x),dtype=int);kprice=0.;hp0=0.;delta_h=0.
        for v in range(n):
            if not (1<<v)&V:continue
            bit=1<<v
            kb=((x&bit)!=0).astype(int)+((y&bit)!=0)
            pp=(F&bit!=0).mean()
            info=H(native,kb)-ch(native,kb,count_prefix)
            xi_r=(1+log(1-(1-2*aj)*pp)/log(1-pp))/2 if 0<pp<1 else 1
            kprice+=(xi_r-Aj)*info
            count_prefix=code(count_prefix,kb)
            hh=h(pp*pp+2*(1-aj)*pp*(1-pp));hp0+=hh;delta_h+=hh-h(pp)
        tcU=hp0-H(p,pool&V)
        check('S2 total correlation cap',2*Aj*tcx+kprice+Aj/j*gam-tcU)
        xstar+=w*(cf-(1-aj)*uall-aj*debit+Kj)
        jpre=zor=jor=dbit=stock=dsum=refund=0.
        for idx,(bit,prior,q,m,e,uu,di,dm,nu,options,selected,tier) in enumerate(sdata):
            C=joint(prior); own=individual(prior)
            b=(xx&bit!=0).astype(int)+2*(yy&bit!=0)
            t=(b[:,0]!=0).astype(int);ct=code(C,t);ot=code(own,t)
            rp=code(k,z[ix[:,0]]&(prior^V),t)
            before=j*ch(p,own,rp)-ch(p,C,rp)
            after=j*ch(p,individual(prior|bit),rp)-ch(p,joint(prior|bit),rp)
            pre=after-before
            jpre+=pre
            check('B1 Jpre increment',pre)
            u=cond(p,C,1-t);zdef=uu-mean(p,h(u));zor+=zdef
            orient=2*(ch(p,(pool&bit!=0).astype(int),C)-(1-aj)*mean(p,h(u)))
            jor+=orient
            pred={v:q[k] for k,v in enumerate(F&prior)}
            native_rate=np.array([pred[v] for v in pool&prior])
            dbit+=2*mean(p,kl(cond(p,C,(pool&bit)==0),native_rate))
            sj=orient/(2*aj)-di+zdef+2*pre/j
            check('B1 local S',sj);stock+=sj
            info=ch(p,b[:,0],own)-ch(p,b[:,0],C);dsum+=info
            px,py=q[ix[:,0]//N],q[ix[:,0]%N]
            good=(np.sqrt(px*(1-py))+np.sqrt(py*(1-px))+np.sqrt((1-px)*(1-py))<=1)&(px*py>=.5)
            good|=(px==0)|(py==0)|(px==1)|(py==1)
            law=[cond(p,C,b[:,0]==k0) for k0 in range(4)]
            orig=[cond(p,own,b[:,0]==k0) for k0 in range(4)]
            de=sum(xlogy(z0,z0/np.where(q0>0,q0,1)) for z0,q0 in zip(law,orig))
            rf=mean(p,good*de);refund+=2*aj*w*rf
            rx,ry=law[0]+law[2],law[0]+law[1]
            def ent_cond(a,b):
                return a*h(b/np.where(a>0,a,1))
            psi=np.minimum(h(u),h(rx))+np.minimum(h(u),h(ry))-ent_cond(rx,u)-ent_cond(ry,u)
            # R(P,Q) from KL chain d(B_l|T)=d(B_l,T)-d(T).
            dt=kl(u,orig[0])
            dcond=[]
            for post,ref in [(rx,px),(ry,py)]:
                v1=post-u; r1=ref-orig[0]
                z0=np.clip(v1,0,1);z1=np.clip(1-post,0,1)
                dcond.append(xlogy(z0,z0/np.where(r1>0,r1,1))+xlogy(z1,z1/np.where(1-ref>0,1-ref,1))-dt+xlogy(u,u/np.where(orig[0]>0,orig[0],1)))
            proximity=2*(de-dt)-sum(dcond)+kl(rx,px)+kl(ry,py)
            psi0=np.minimum(h(orig[0]),h(px))+np.minimum(h(orig[0]),h(py))-py*h(px)-px*h(py)
            # On refund cells equality J0=J2=Psi(Q). Else use observed mixture as a feasible primal witness.
            ep=np.where(good,psi0,psi+proximity+2*de)
            alt=mean(p,ep)
            check('S4 primal upper minus S13 dual',alt-endpoints[idx])
            # Each group includes its exact omitted-pool income.
            allsplit=np.all((b==1)|(b==2),axis=1)
            omit=mean(p,sum(h(u+cond(p,C,allsplit&(b[:,0]==val)))-np.minimum(h(u),h(post)) for val,post in [(2,rx),(1,ry)]))
            check('S10 literal stock',omit)
            rc=code(rr,own)
            bs=mean(p,t*np.sqrt(cond(p,rc,b[:,0]==1)*cond(p,rc,b[:,0]==2)))
            rh=mean(p,np.where(u<=.5,.25,u*(1-u)))
            pi=1-m*m;ki=(1-m)**2
            dispersion=0 if bs==0 else 2**(j-1)*bs**(2*j)/rh*sum(comb(j-1,d)/pi**(2*d-2)/(ki+2*bs)**(2*j-2*d) for d in range(1,j))
            check('S4 joint stock with primal endpoint',sj+2*info-2*rf-alt-omit-dispersion)
            reserve+=w*aj*dispersion
            if tier!=0:local[idx]+=w*aj*alt
            if j==3:
                from marked_steps import checks
                checks(q,ix,N,xx,yy,b,p,C,rr,t,u,prior,nu,omit,options,marks,check,cond,code,mean,h,kl)
                for stock_value,price in options:check('B2 single menu',aj*omit+price*nu-stock_value)
        check('prefix telescoping',zor-(j-1)*lam+gam+jpre,True)
        check('S4 information allocation',(j-1)*lam-gam-(1-1/j)*jpre-dsum)
        check('S1 fibre identity',cf-((1-aj)*uall-(1-aj)*(j-1)*lam+(1-aj)*(gam+jpre)+(jor+dbit)/2),True)
        check('B1 fibre substitution',cf-(1-aj)*uall-aj*debit+(j-1)*lam-gam-(1-2*aj/j)*jpre-aj*stock-dbit/2,True)
        s1delta=2*cf-ch(p,z[ix[:,0]]&E,code(k,high))
        mult=2*(1-aj)
        check('S1 equation 1',s1delta-(mult-1)*uall+(1+mult*(j-1))*lam-j*iota-(mult-1)*gam-mult*jpre-jor-dbit,True)
        du=log(N)-cf-H(p,pool&V)
        s2rhs=delta_h+tcx-hall+(1-aj)*(uall-(j-1)*lam+gam+jpre)+(jor+dbit)/2+du
        check('S2 equation 3',tcU-s2rhs,True)
        reserve+=refund;refund=0.
    rhs+=sum(local)+reserve
    if ispath:
        w0=.84950838;cm=6.121807717454
        stocks=sum(local)
        nurefund=sum((cm-t[10][1])*t[8] for t in sdata)
        expr=stocks+w0*(domD-sum(t[7] for t in sdata if not t[0]&P))+w0*(cr+domB+om)+(B-w0)*(xi+i0)+(B-2.47-.97*cm-w0)*lam+.97*cm*iota+.97*nurefund+reserve
        check('B3 joint reassembly',rhs-expr,True)
        nonD=sum(local[i] for i,t in enumerate(sdata) if t[0]&P)
        domMarks=sum(.97*t[10][0] for t in sdata if not t[0]&P)
        # Handle out-of-hypothesis marks explicitly so the algebra can be tested on every panel.
        jd_lp=sum(local[i]-(T+sig+a)*t[7]+(T+sig)*t[6]-.97*t[10][0] for i,t in enumerate(sdata) if not t[0]&P)
        rem=nonD+(B-w0)*xi+(B-w0-.97*cm)*i0+(B-2.47-.97*cm-w0)*lam+.97*sum((cm-t[10][1])*t[8] for t in sdata if t[0]&P)+reserve
        expr=jd_lp+(T+sig+a)*domB+(T+sig+2*a-w0)*domgap+(T+sig-w0)*(domgap-domD)+w0*(cr+om)+.97*cm*(Ablock+gp)+rem
        check('B4 joint reassembly',rhs-(expr+domMarks-.97*sum(t[10][1]*t[8] for t in sdata if not t[0]&P)),True)
    check('8.4 with endpoint and gate upper witnesses',xstar-rhs)
    if typed:check('exterior sign on locally eligible sites',xstar)
    tot['panels/orders']+=1
    tot['nonempty locally eligible exterior']+=bool(sdata) and typed
    tot['global cap and nonempty support']+=bool(np.bitwise_or.reduce(F)) and all(np.mean(F&(1<<i)!=0)<=1-s for i in range(n))
def main():
    global case
    for mask in range(1,256):
        F=tuple(i for i in range(8) if mask>>i&1)
        if any(x|y not in F for x in F for y in F):continue
        tot['3-bit families']+=1
        for V in range(8):
            for order in permutations(v for v in range(3) if not V>>v&1):audit(F,3,V,order)
    random.seed(1098)
    for n in (4,5,6):
        Fs=set()
        while len(Fs)<50:
            F={0,*random.sample(range(1,1<<n),random.randint(2,6))}
            while (new:=F|{x|y for x in F for y in F})!=F:F=new
            if len(F)>=4 and reduce(int.__or__,F)==(1<<n)-1:Fs.add(tuple(sorted(F)))
        for F in sorted(Fs):
            for _ in range(3):
                seq=random.sample(range(n),n)
                count=random.randint(1,n-1)
                V=sum(1<<i for i in seq[:count])
                groups=Counter((x&y&V,(x|y)&V,(x|y)&~V) for x in F for y in F)
                if sum(v**3 for v in groups.values())>30000:continue
                audit(F,n,V,tuple(seq[count:]))
        tot[str(n)+'-bit generated families']=len(Fs)
    # 30 low and 19 high rows, giving omission 30/49 on bit 5.
    skew=tuple(range(2,32))+tuple(32+i for i in range(13,32))
    for omit in (5,4,3,2):
        audit(skew,6,63^(1<<omit),(omit,))
    print(json.dumps(dict(counts=tot,results=stats),indent=2))
if __name__=='__main__':main()
