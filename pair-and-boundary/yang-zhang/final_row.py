"""Independent interval vertex exhaustion of Appendix B.12 grid-63 row 18."""
import numpy as np
from decimal import Decimal as D
from directed import I,Dec,h,ln,root,poly,power,A,lam,s,B,L,r,theta,d0,fs,k,delta,M,wide,box
from scalar import mix
from scipy.optimize import brentq
from math import log
DN=lambda x: np.nextafter(x,-np.inf)
UP=lambda x: np.nextafter(x,np.inf)

class V:
    """Binary64 outward intervals, scalar or array."""
    def __init__(self,l,u):self.l,self.u=l,u
    def __getitem__(a,i):return V(a.l[i],a.u[i])
    def __add__(a,b):
        b=v(b);return V(DN(a.l+b.l),UP(a.u+b.u))
    __radd__=__add__
    def __neg__(a):return V(-a.u,-a.l)
    def __sub__(a,b):return a+-v(b)
    def __rsub__(a,b):return v(b)+-a
    def __mul__(a,b):
        b=v(b);aa=a.l*b.l;ab=a.l*b.u;ba=a.u*b.l;bb=a.u*b.u
        return V(DN(np.minimum(np.minimum(aa,ab),np.minimum(ba,bb))),UP(np.maximum(np.maximum(aa,ab),np.maximum(ba,bb))))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=v(b);assert np.all(b.l>0)
        return a*V(DN(1/b.u),UP(1/b.l))
    def possible(a):return (a.u>=0)&(a.l<=1)
    def meets(a,b,c):return (a.u>=b.l)&(a.l<=c.u)
    def clipped(a):return V(np.maximum(a.l,0),np.minimum(a.u,1))
def v(z):
    if isinstance(z,V):return z
    if isinstance(z,I):return V(DN(float(z.lo)),UP(float(z.hi)))
    return V(z,z)
def varray(values):
    return V(np.array([v(x).l for x in values]),np.array([v(x).u for x in values]))
def hh(z):return h(I(max(Dec(0),z.lo),min(Dec(1),z.hi)))
def xp(z):return wide(z.lo.exp(),z.hi.exp())
def mixI(m,y):return hh(theta*m+r*y)-theta*hh(m)-r*hh(y)
FIT=(".844",".848",".8525",".85557",".85635")
FEATURE=("0",".112",".125",".140",".149",".154",".158")
CONTACTS=[
    (".119",".411"),(".125",".405"),(".133",".400"),(".133",".398"),
    (".143",".428"),(".140",".417"),(".142",".410"),(".142",".410"),
    (".208",".439"),(".207",".430"),(".205",".422"),(".205",".422"),
    (".297",".435"),(".287",".424"),(".285",".419"),(".285",".419"),
    (".304",".426"),(".304",".420"),(".303",".414"),None,
    (".309",".435"),(".314",".418")]
# Grid, fit bounds, feature bounds, b, t+, forecast, exact envelope and moment slope.
SPECIAL={
 '75':(75,'.85557','.85635','.149','.154','.305','.414',('.55','.9','.84','.6'),False,'0'),
 '92a-low':(92,'.8525','.85560','.154','.158','.280','.445',None,False,'.95'),
 '92b-low':(92,'.85560','.85585','.154','.158','.280','.445',None,False,'.95'),
 '92a-high':(92,'.8525','.85560','.154','.158','.300','.427',('.4','1.2','.82','1'),True,'-.15'),
 '92b-high':(92,'.85560','.85585','.154','.158','.300','.427',('.4','1.2','.82','1'),True,'-.15'),
 '61':(61,'.85585','.85635','.154','.158','.310','.416',('.4','1.2','.82','1'),False,'0')}
def setup(row):
    # Exact dyadics, including reflection, converted to enclosures.
    sc=2**104
    from count_grid import Forecast,spectral
    if row in SPECIAL:
        N,ql,qh,fl,fh,b,t,params,exact,ms=SPECIAL[row]
    else:
        N=63;ql,qh=FIT[row%4:row%4+2];fl,fh=FEATURE[row//4:row//4+2]
        b,t=CONTACTS[row];params=None;exact=False;ms='0'
    correction=Forecast(params) if params else None
    ns=[(j*j*sc)//(2*N**2) for j in range(N+1)]
    ns=ns+[sc-n for n in ns[-2::-1]]
    grid=[I(i)/sc if 0<i<sc else I(i//sc) for i in ns]
    qlo,qhi=map(I,(ql,qh))
    slo=I(int(D('.61120')*sc))/sc
    m=I(max(int(D('.61120')*sc),int((I('.295')*qlo/h(qlo)*sc).lo)))/sc
    bb,tp=map(I,(b,t));kb=k-bb;dh=I('.50')*theta/(r*L)
    beta=B+L-(2*A-1)
    elo=m*hh(qhi)/qhi;ehi=m*hh(qlo)/qlo
    flo=m*I(fl);fhi=m*I(fh)
    ent=[hh(x) for x in grid];ft=[hh(x*I('.91'))/I('.91')-e+x*ln('.91') for x,e in zip(grid,ent)]
    epsh=[];epsf=[];loss=[]
    for i,(x,y) in enumerate(zip(grid,grid[1:])):
        slope=(ent[i+1]-ent[i])/(y-x)
        gap=ln(1+xp(-slope))-ent[i]+slope*x
        epsh.append(gap.hi)
        epsf.append((gap*I('.09')*y/(1-I('.91')*y)).hi)
        factor=beta-2*M*slo*(1-y)/(1-slo*y)
        loss.append((I(max(D(0),(gap*factor).hi))+(correction.extra_loss(x,y) if correction else 0)).hi)
    elo-=I(max(epsh));fhi+=I(max(epsf))
    # Upper bound the maximum of a concave scalar by its tangent at any trial.
    mid=I(str(brentq(lambda z:float(bb.lo-k.lo)-log((1-float((theta*s+r*(s*s+I(str(z)))).lo))/float((theta*s+r*(s*s+I(str(z)))).lo))+log((1-(float(s.lo)**2+z))/(float(s.lo)**2+z)),0,.2)))
    y=s*s+mid
    rank=(mixI(s,y)-mixI(s,s*s))/r+k*mid
    der=bb-k-ln((1-(theta*s+r*y))/(theta*s+r*y))+ln((1-y)/y)
    ds=bb*mid-rank+der*(I(0,(s*(1-s)).hi)-mid)
    const=-(B+L)*d0+L*(mixI(m,m*m)-mixI(s,s*s))-fs+delta+2*m*(1-m)*(lam-A*ln(2))+L*(kb*m*m-ds)
    print('row mean',m,'entropy loss',max(epsh),'feature loss',max(epsf),flush=True)
    n=len(grid)
    E=[None]*(n*n);F=[None]*(n*n)
    for i,x in enumerate(grid):
        for j in range(i+1):
            # Treat endpoints exactly before evaluating p*D(p).
            p=I(0) if i==0 or j==0 else I(1) if i==j==n-1 else x*grid[j]
            val=hh(p)
            E[i*n+j]=E[j*n+i]=M*val+(correction.entry(x,grid[j],p,exact) if correction else poly(p))
            F[i*n+j]=F[j*n+i]=val-kb*p
    energy=varray(E);energy=V(energy.l.reshape(n,n),energy.u.reshape(n,n))
    # Find two minorants independently. All final pair constraints are checked.
    diags=[F[i*n+i] for i in range(n)]
    needed=np.zeros((n,n))
    for i in range(n):
        for j in range(i):
            bound=(diags[i]+diags[j]-2*F[i*n+j]).hi
            if bound>0:needed[i,j]=needed[j,i]=v(root(I(bound))).u
    def radii(level):
        t=float(level.lo)
        rr=np.array([abs(np.sqrt(max(0,float(diags[i].lo)))-t) if
                     float(grid[i].lo)**2<1/(1+np.exp(float(kb.lo))) or float(diags[i].lo)>t*t else 0. for i in range(n)])
        # Start feasible, then decrease coordinates in increasing grid order.
        rr+=max(0,np.max(needed-rr[:,None]-rr[None,:]))/2+1e-13
        for i in range(n):rr[i]=max(0.,np.max(needed[i]-rr))+1e-14
        assert np.all(DN(rr[:,None]+rr[None,:])>=needed)
        return [I(Dec.from_float(x)) for x in rr]
    rp=radii(tp);rm=radii(root(tp*tp-I('.09')*dh))
    site=[]
    for i,x in enumerate(grid):
        a=diags[i]-rp[i]*rp[i];b=diags[i]-rm[i]*rm[i]+dh*(x-I('.09'))
        fee=max(loss[max(0,i-1)],loss[min(i,n-2)])
        site.append(L*I(min(a.lo,b.lo),min(a.hi,b.hi))-beta*ent[i]-I(fee)+I(ms)*(x*x-I('.516')))
    site=varray(site);const=v(const)
    if correction:
        energy,lin,ct=spectral(energy,grid,m)
        site=site+lin;const=const+ct
    return varray(grid),varray(ent),varray(ft),v(m),v(elo),v(ehi),v(flo),v(fhi),energy,site,const

def run(row=18):
    print('comparison',row,flush=True)
    x,h,f,m,elo,ehi,flo,fhi,energy,site,c=setup(row)
    split=np.count_nonzero(x.u<m.l)
    assert x.l[split]>m.u
    count=[0]*5;worst=np.inf;winner=None
    def visit(sites,ws,keep):
        nonlocal worst,winner
        for wt in ws:keep=keep & wt.possible()
        if not np.any(keep):return
        ids=[np.broadcast_to(idx,np.shape(keep))[keep] for idx in sites]
        ps=[V(np.broadcast_to(wt.l,np.shape(keep))[keep],np.broadcast_to(wt.u,np.shape(keep))[keep]).clipped() for wt in ws]
        val=c
        for i,(idx,wt) in enumerate(zip(ids,ps)):
            val=val+site[idx]*wt+energy[idx,idx]*wt*wt
            for j in range(i):
                val=val+2*energy[idx,ids[j]]*wt*ps[j]
        count[len(ids)]+=val.l.size
        ix=np.argmin(val.l)
        if val.l[ix]<worst:
            worst=val.l[ix];winner=([int(u[ix]) for u in ids],[float(w.l[ix]) for w in ps])
    # For each pair of outermost nodes test all choices of active boundaries.
    for i in range(split):
        for j in range(split,len(x.l)):
            width=x[j]-x[i];wi=(x[j]-m)/width;wj=(m-x[i])/width
            e0=wi*h[i]+wj*h[j];f0=wi*f[i]+wj*f[j]
            if e0.l>ehi.u or f0.u<flo.l:continue
            visit([i,j],[wi,wj],e0.meets(elo,ehi)&f0.meets(flo,fhi))
            nodes=np.arange(i+1,j)
            if not nodes.size:continue
            a=(x[j]-x[nodes])/width;b=(x[nodes]-x[i])/width
            H=h[nodes]-(a*h[i]+b*h[j]);F=a*f[i]+b*f[j]-f[nodes]
            assert np.all(H.l>0) and np.all(F.l>0)
            rat=F/H
            for e in (elo,ehi):
                wt=(e-e0)/H
                visit([i,nodes,j],[wi-wt*a,wt,wj-wt*b],(f0-wt*F).meets(flo,fhi))
            for z in (flo,fhi):
                wt=(f0-z)/F
                visit([i,nodes,j],[wi-wt*a,wt,wj-wt*b],(e0+wt*H).meets(elo,ehi))
            aa,bb=np.triu_indices(len(nodes),1)
            for e in (elo,ehi):
                E=e-e0
                if E.u<0:continue
                for z in (flo,fhi):
                    Fstar=f0-z
                    if Fstar.u<0:continue
                    valid=((rat[aa]*E).l<=Fstar.u)&((rat[bb]*E).u>=Fstar.l)
                    p,q=aa[valid],bb[valid]
                    if not p.size:continue
                    den=rat[q]-rat[p]
                    wp=(rat[q]*E-Fstar)/(den*H[p]);wq=(Fstar-rat[p]*E)/(den*H[q])
                    visit([i,nodes[p],nodes[q],j],[wi-a[p]*wp-a[q]*wq,wp,wq,wj-b[p]*wp-b[q]*wq],np.ones(len(p),dtype=bool))
    print('possibly feasible vertices by support',count[2:],'total',sum(count))
    print('lower endpoint',repr(float(worst)),'witness node indices, lower weights',winner)
    assert worst>.00043998
if __name__=='__main__':
    import sys
    sys.modules.setdefault('final_row',sys.modules[__name__])
    rows=[i for i,z in enumerate(CONTACTS) if z is not None] if '--grid63' in sys.argv else [18]
    if '--special' in sys.argv:rows=list(SPECIAL)
    for row in rows:run(row)
