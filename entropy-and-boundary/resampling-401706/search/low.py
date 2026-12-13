from model import *
import warnings,sys
from scipy.optimize import OptimizeWarning
warnings.filterwarnings("ignore",category=OptimizeWarning)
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
from scipy.sparse import coo_matrix,vstack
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
if __name__=='__main__':
 low=read()[0]
 for i in range(23):
    val,*_,err=lowfit(low,i,s=float(sys.argv[1]),d=float(sys.argv[2]),d1=float(sys.argv[3]))
    print(i,low[-1][i][0],val,err,flush=True)
