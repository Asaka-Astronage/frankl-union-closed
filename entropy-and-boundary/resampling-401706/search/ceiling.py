"""Two-atom reduction for numerical pricing. No certificate depends on these optimizations."""
import numpy as np
from math import log, sqrt, exp
from scipy.optimize import minimize_scalar, minimize,brentq,linprog
def h(x):return -x*log(x)-(1-x)*log(1-x)
def one(x,k,delta=0,g=None,q=.59834,detail=False):
    # symmetric AA tilt of nonzero-label magnitudes via one signal and 1+theta ss^T multiplier
    if g is None:g=x*x
    p=q/x; e=p*h(x)
    # M charge sharp, if x^2>.5 solve singleton norm with reference adjusted
    def mixed(y):
        T=[]
        for a in [1+delta,1-delta]:
            b=a/(4*k);r=max(.5,brentq(lambda r:(1-y*y)*r**(1-b)-y*y*(1-r)**(1-b),0,1))
            T.append(1/(y*y*r**b+(1-y*y)*(1-r)**b))
        return 2*k*(.5*log(sum(T)/2)+x*log(y/x)+(1-x)*log((1-y)/(1-x)))
    M=-minimize_scalar(lambda y:-mixed(y),bounds=(.1,.99),method='bounded',options={'xatol':1e-13}).fun
    # AA norm at each p+ p-, optimize log z0, log nonzero total, effective cond mix y, second moment R
    beta=(1+delta)/(4*k);gamma=(1-delta)/(4*k)
    t=(x-g)/(1-g)
    loss=p*p*(1-g)/(p*p*(1-g)+(1-p)**2)
    def objective(X):
        u,v,y,R=X
        return -2*k*(p*p*(h(g)+g*u+(1-g)*(v+2*t*log(y/t)+(1-2*t)*log((1-2*y)/(1-2*t))))-(1-p)**2*v*loss)
    # linear cuts in squared weights
    cuts=[(1.,0.,0.)]
    if g+(x-g)**2/(1-g)<.5:cuts.append((.5**(1/k),.5**(1/k),0.))
    x0=[-.005,.17,t,t*t]; err=1
    for n in range(60):
        A,B,C=np.array(cuts).T
        def jac(X):
            u,v,y,R=X
            return -2*k*np.array([p*p*g,p*p*(1-g)-(1-p)**2*loss,p*p*(1-g)*(2*t/y-2*(1-2*t)/(1-2*y)),0.])
        def cons(X):
            u,v,y,R=X
            return np.r_[R-y*y,.5*y-R,1-A*np.exp(2*u)-(B+C*R)*np.exp(2*v)]
        def dcons(X):
            u,v,y,R=X
            return np.vstack(([0,0,-2*y,1],[0,0,.5,-1],np.array([-2*A*np.exp(2*u),-2*(B+C*R)*np.exp(2*v),A*0,-C*np.exp(2*v)]).T))
        x0=minimize(objective,x0,jac=jac,method='SLSQP',bounds=((-1,0),(0,.6),(.00001,.49999999),(0,.25)),constraints=[dict(type='ineq',fun=cons,jac=dcons)],options={'ftol':2e-13}).x
        u,v,y,R=x0
        # symmetric stationarity
        best=-1
        for z in [.001,.40,.90]:
            a=b=z
            for i in range(300):
                d=(a*b)**0 if False else a**(2*beta)*b**(2*gamma)
                f=(1-a)**(2*beta)*(1-b)**(2*gamma)
                m=(a/(1-a))**beta;w=(b/(1-b))**gamma
                H=d*exp(2*u);J=f*exp(2*v)
                norm=H+J*(1-4*R+2*R*(m+w))
                if a>.999999999 or b>.999999999:break
                a1,b1=(H+J*R*m)/norm,(H+J*R*w)/norm
                if abs(a-a1)+abs(b-b1)<1e-11:break
                a,b=a1,b1
            if norm>best:
                best=norm;cut=(d,f,f*(2*(m+w)-4));ab=a,b
        if best<1+1e-10:break
        cuts.append(cut)
    J=-objective(x0)+2*p*(1-p)*M
    if detail:return (J/e-1-k,x0,ab,M,best,n)
    return J/e-1-k
if __name__=='__main__':
 for x in [.60,.62,.64,.65,.66,.675,.69,.70,.72,.73,.74,.76,.78,.80,.83,.87,.90,.95,.98]:
    v=one(x,.764,detail=True)
    print(x,round(.59834*h(x)/x,4),round(v[0]*1e6),v[1].round(4),int(v[-1]),'gains ppm',*[round(1e6*one(x,k,d)) for k,d in [(.764,.2),(.764,.5),(.78,.5),(.8,.6),(.85,.7),(1,1)]],flush=True)
