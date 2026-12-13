"""Sparse LP and cell-price routines shared by the search utilities."""
from opt import *
from scipy.sparse import coo_matrix,vstack
from concurrent.futures import ProcessPoolExecutor
from functools import lru_cache
import warnings
from scipy.optimize import OptimizeWarning
warnings.filterwarnings('ignore',category=OptimizeWarning)

def matrices(b,arm,mode):
    c,k,d=params(b,arm,mode)
    return c,np.load('N%d%d%s.npy'%(b,arm,mode),mmap_mode='r'),k,d

def prep(b,mode='orig',mode1='orig'):
    G,rho,planes,cells=read()[1][b]
    i,j=indices(G);x=G[i].mean(0);y=G[j].mean(0)
    c0,M0,k0,d0=matrices(b,0,mode);c1,M1,k1,d1=matrices(b,1,mode1)
    z0=score(G,c0,k0);z1=score(G,c1,k1,kernel(G,rho))
    return G,x,y,planes,z0,z1,M0,M1

def gett(a,b,q):
    return minimize_scalar(lambda t:abs(q/t*h(t)-(a+b)*.5),bounds=[q,1],method='bounded').x

def loadset(b,modes=('orig','orig'),rho=None):
    G,x,y,planes,z0,z1,M0,M1=prep(b,*modes)
    if rho is not None:
        c1,k,d=params(b,1,modes[1])
        z1=score(G,c1,k,kernel(G,rho))
    return G,planes,[z0,z1],[M0,M1]

def allocate(M,d,cycles=2):
    p=d.copy()
    # weighted symmetric cover
    for l in range(cycles):
        for i in range(0,len(d),256):
            end=i+256
            if not i:r=np.empty_like(p)
            r[i:end]=np.max(M[i:end]-p,axis=1)
        p=.5*(r+p)
    return p

def fix(M,d,weight):
    cost=np.maximum(d,.5*np.diag(M))
    w=weight
    # distribute positive deficits in proportion to priority
    for i in range(0,len(d),128):
        if i==0:jmp=np.zeros_like(cost)
        idx=slice(i,i+128)
        jmp[idx]=np.maximum(0,np.max((M[idx]-cost-cost[idx,None])/(w[idx,None]+w),axis=1)*w[idx])
    return allocate(M,cost+jmp,2)

def direct(data,idx,p,s=.022,q=.59830,a=None,b=None,show=False,v0=None,tol=1.0e-7,adj=True):
    G,planes,Z,M=data
    A,B=[lower(G,z-d) for z,d in zip(Z,p)]
    a0,b0,(u,v),*_=planes[idx]
    if a is None:a=a0
    if b is None:b=b0
    if v0 is not None:v=v0.copy()
    if adj:
        t=gett(a,b,q0)
        vt=np.sqrt(np.maximum(0,B[0,0]+np.diag(B)-2*B[0]))
        v=v+np.clip((.08-abs(G-t))/.05,0,1)*(vt-v)
    n=len(G);k=7+4*n
    def make(cols,vals,nrows):
        return coo_matrix((np.stack([np.broadcast_to(y,nrows) for y in vals],axis=0).ravel(),(np.tile(np.arange(nrows),len(cols)),np.stack([np.broadcast_to(x,nrows) for x in cols],axis=0).ravel())),shape=(nrows,k)).tocsr()
    i,j=np.tril_indices(n);X=G[i];Y=G[j];U=h(X);V=h(Y);m=len(i)
    T=make([0,1,2,3,4,5,6+i,6+j,6+n+i,6+n+j,6+2*n+i,6+2*n+j,6+3*n+i,6+3*n+j],[1,X+Y,X*Y,U+V,X*V+Y*U,U*V,Y-q,X-q,V-a,U-a,b-V,b-U,-1,-1],m)
    C=make([6+3*n+i,6+3*n+j],[1,1],m)
    t=np.arange(n);D=make([3,4,5,6+n+t,6+2*n+t],[1,G,h(G),1,-1],n)
    E=np.array([a,b]);F=make([0,1,2,3,4,5,k-1],[-1,-2*q,-q*q,-2*E,-2*q*E,-E*E,E],2)
    bounds=[(-10,10)]*5+[(-10,0)]+[(-6,6)]*n+[(0,6)]*(2*n)+[(-2,2)]*n+[(1.5,2)]
    AA=vstack([D,F,T,C],format='csr');L=np.r_[np.full(n,1.528-tol),[0.,0.],A[i,j]+s*v[i]*v[j]-tol,s*(B[i,j]-v[i]*v[j])-tol]
    for method,presolve in [('highs-ds',True),('highs-ds',False),('highs-ipm',True)]:
        res=linprog(np.r_[np.zeros(k-1),-1.],AA,L,bounds=bounds,method=method,options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9,'threads':1,'presolve':presolve})
        if res.success and max(AA@res.x-L)<tol/2:break
    if not res.success:raise ValueError(res.message)
    if show:
        mass=-res.ineqlin.marginals[n+2:n+2+m]
        print('dual',[(float(G[i[t]]),float(G[j[t]]),round(float(mass[t]),5)) for t in np.argsort(-mass)[:6]],flush=True)
    return res.x[-1]-1.764-1.85*s,res.x,v,max(AA@res.x-L)

def charges(data,idx,change,slope=0,offset=1,small=0,adjust=0):
    G,planes,Z,M=data
    a,b,(u,v),*_=P=planes[idx]
    Q,C=evalplane(G,P)
    i,j=indices(G);x=G[i].mean(0);y=G[j].mean(0)
    d0,d1=(Z[0]+(S*C-Q)[i,j]).min(0),(Z[1]-C[i,j]).min(0)
    t=gett(a,b,q0)
    w=np.exp(np.minimum(np.hypot(np.minimum(x,abs(x-t)),np.minimum(y,abs(y-t)))*slope,13))
    w[x<.1]*=offset
    d0-=change*np.clip((.03-x)/.015,0,1)
    if small:d0-=np.maximum(0,small-(abs(x-t)+abs(y-t))*.001)
    if adjust:d1+=np.minimum(0,.5*np.diag(M[1]))
    return [fix(N,c,w) for N,c in zip(M,[d0,d1])]

def prior(g,lam,k):
    i,j=np.tril_indices(len(g)-1)
    mid=np.sin((np.arcsin(np.sqrt(g[1:]))+np.arcsin(np.sqrt(g[:-1])))/2)**2
    x=mid[i];y=mid[j];a=x*(1-y);b=y*(1-x)
    u=(a+b)/(1-x*y);v=a/(a+b)
    def C(s):return ((1-s*s)**1.5+2*(1-s*(1-s))**1.5+(s*(2-s))**1.5)/3
    def ratio(t,c):
        p=(1-t*t)**1.5+(t*c)**3
        return (1.5*lam/k)*t/(p*np.sqrt(np.maximum(1e-25,-2*np.log(p))))
    def search(func):
        l=np.full(len(u),1e-13);r=1-l
        for _ in range(33):
            m=.5*(l+r);cond=func(m)>0
            l=np.where(cond,m,l);r=np.where(cond,r,m)
        return (l+r)*.5
    s=v
    for _ in range(3):
        c=C(s);t=search(lambda t:u-t+t*(1-t)*ratio(t,c)*(np.sqrt(1-t*t)-t*c**3))
        def ds(s):
            d=(1-s)*np.sqrt(s*(2-s))+(2*s-1)*np.sqrt(1-s*(1-s))-s*np.sqrt(1-s*s)
            r=C(s)
            return u*(v-s)-s*(1-s)*ratio(t,r)*t*t*r*r*d
        s=search(ds)
    return t,s

def small(g,lam,k,d=0):
    t,s=prior(g,lam*(1-d),k)
    t,s=np.round(np.stack([t,s])*2**40).clip(1,2**40-1)/2**40
    C=((1-s*s)**1.5+2*(1-s*(1-s))**1.5+(s*(2-s))**1.5)/3
    f=np.sqrt(np.maximum(0,-2*np.log((1-t*t)**1.5+(t*C)**3)))
    i,j=indices(g);x=g[i];y=g[j];b=x*y
    z=2*k*(h(x)+h(y)+x*(1-y)*np.log(t*s)+y*(1-x)*np.log(t*(1-s))+(1-x)*(1-y)*np.log(1-t))+(.75-.25*d-k)*h(b)+(1-b)*(1-d)*lam*(f-lam)
    return lower(g,z),(t,s)

def lowfit(low,idx,q=.5983,s=.022,d=0,d1=0,k=.764,k1=.85,start=.00025,end=.366):
    G,sig,ks,planes=low
    a,b,lam,c,w,(u,v)=planes[idx];n=len(G)
    Y0,pr0=small(G,lam,k,d);Y1,pr1=small(G,lam,k1,d1)
    i,j=np.tril_indices(n);m=len(i)
    X=G[i];Y=G[j];U=h(X);V=h(Y);R=sig[i];T=sig[j]
    size=10+2*n+1
    def make(cols,vals,nrows):
        return coo_matrix((np.stack([np.broadcast_to(y,nrows) for y in vals],axis=0).ravel(),(np.tile(np.arange(nrows),len(cols)),np.stack([np.broadcast_to(x,nrows) for x in cols],axis=0).ravel())),shape=(nrows,size)).tocsr()
    base=make([0,1,2,3,4,5,6,7,8,9,10+i,10+j,10+n+i,10+n+j],[1,X+Y,X*Y,U+V,X*V+Y*U,U*V,R+T,R*Y+T*X,R*V+T*U,R*T,Y-q,X-q,-1,-1],m)
    comp=make([10+n+i,10+n+j],[1,1],m)
    D=make([3,4,5,8],[1,G,h(G),sig],n)
    E=np.array([start,end,start,end]);z=np.array([a,a,b,b])
    F=make([0,1,2,3,4,5,6,7,8,9,size-1],[-1,-2*q,-q*q,-2*E,-2*q*E,-E*E,-2*z,-2*q*z,-2*z*E,-z*z,E],4)
    A=vstack([D,F,base,comp],format='csr')
    bounds=[(-200,200)]*10+[(-5,5)]*n+[(-1,1)]*n+[(0,2)]
    bounds[5]=bounds[9]=(-20,0);bounds[10]=bounds[9+n]=(0,0)
    L=np.r_[np.full(n,k+.75-.25*d-2e-9),np.zeros(4),Y0[i,j]+s*v[i]*v[j]-3e-9,s*(Y1[i,j]-v[i]*v[j])-2e-10]
    res=linprog(np.r_[np.zeros(size-1),-1.],A,L,bounds=bounds,method='highs-ds',options={'threads':1,'presolve':True,'primal_feasibility_tolerance':1e-10,'dual_feasibility_tolerance':1e-10})
    if not res.success:raise ValueError(res.message)
    if "--show" in sys.argv:
        for mass in np.split(-res.ineqlin.marginals[n+4:],2): print("dual",[(float(G[i[t]]),float(G[j[t]]),round(float(mass[t]),7)) for t in np.argsort(-mass)[:10]])
        print(res.ineqlin.marginals[n:n+4])
    return res.x[-1]-1-k-s*(1+k1),res.x,v,pr0,pr1,max(A@res.x-L)

def trialmesh(m=4):
 g,s,k,L=read()[0]
 if m==0:return g,s,k,L
 # enhance near 1 with log-spaced knots
 new=np.geomspace(2e-8,.05,m*38)
 G=np.unique(np.round(np.r_[g,1-new,new],9))
 S=np.interp(G,g,s)
 planes=[]
 for a,b,lam,c,w,(u,v) in L:
    planes.append((a,b,lam,c,w,np.array([np.interp(G,g,u),np.interp(G,g,v)])))
 return G,S,k,planes

@lru_cache(maxsize=1)
def data_for(b):
    return loadset(b,[['orig','mid','orig','high'][b],'orig'])

