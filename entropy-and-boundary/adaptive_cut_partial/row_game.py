"""Pointwise experiments on the two unexposed limiting records of Track 2."""
import sys
from pathlib import Path
TRACK = Path(__file__).resolve().parent.parent / "hybrid_k_attack"
sys.path.insert(0, str(TRACK))
from games import np, h, ideal_pool, optimize, minimize_scalar, brentq

def data(p, qs, arities):
    m = 1-p
    a = 2.**(-np.asarray(arities))
    q = np.asarray(qs)
    b = m/q
    z = 2*m*q/(m+q)
    bu = b*b*h(q*q)-b*h(q)
    F = np.array([ideal_pool(m, v, a) for v in q])
    p2 = (1-b*b)*((1-z/4)*h((.5-z/4)/(1-z/4))-.75*z*h(1/3)-(1-z)*np.log(2))
    F += p2[:, None]*(a==.25)
    f0 = h(m*m+2*a*m*(1-m))-h(m)
    d0 = h(m*m)-h(m)
    def rows(t):
        r = 1-t
        J = h(t*m+r*m*m)-t*h(m)-r*h(m*m)
        return t*f0+r*F, t*d0+r*bu, J+r*bu
    return rows, 2*m*a/(2*m-1)-1, 2*m-1

def fit(p, qs):
    rows, nu, g = data(p, qs, list(range(2,41)))
    def value(t):
        return optimize(*rows(t),nu,g)
    grid = np.linspace(0,1,51)
    vv=[value(t)[0] for t in grid]
    i = np.argmax(vv)
    if np.isinf(vv[i]):
        return ('unbounded',grid[i])
    t = minimize_scalar(lambda t:-value(t)[0],bounds=(grid[max(0,i-1)],grid[min(50,i+1)]),method='bounded').x
    t=max((vv[i],grid[i]),(value(t)[0],t))[1]
    v,x,_=value(t)
    return v,t,x[-2],[(j+2,w) for j,w in enumerate(x[:-2]) if w>1e-7]

if __name__=='__main__':
    for p in [.389105,.391,.395,.4]:
        m=1-p
        hi=brentq(lambda q:m*h(q)/q-.295,m,.95)-1e-7
        for qs in [(.6845,.85),(.6845,hi),(.6845,), (hi,)]:
            print(p,qs,fit(p,qs),flush=True)

def menu(p,qs,ts,arities=(2,3,4,5,6,8,12,20)):
    m=1-p
    qs=np.array(qs)
    ts=np.asarray(ts)
    ret,nu,g=data(p,qs,arities)
    pool0,base0,_=ret(0)
    pool1,base1,_=ret(1)
    pool,base,common=[],[],[]
    for i,(q,t) in enumerate(zip(qs,ts)):
        a,b,c=ret(t)
        pool.append(a[i]);base.append(b[i]);common.append(c[i])
        pool.append(pool0[i]);base.append(base0[i])
        common.append((1-t)*m*(1-q)*np.log(q/(1-q)))
    return np.array(pool),np.array(base),np.array(common),nu,g

def labeled(p):
    from scipy.optimize import differential_evolution
    m=1-p
    qs=[m,.6845,min(.85545,brentq(lambda q:m*h(q)/q-.295,m,.95)-1e-7)]
    # At q=m the fully informative marker degenerates to a product. Only
    # the actual homogeneous row is required here.
    def solve(ts):
        pool,base,cm,nu,g=menu(p,qs,ts)
        keep=[0,2,3,4,5]
        return optimize(pool[keep],base[keep],cm[keep],nu,g)
    def objective(ts):
        return -min(.1,solve(ts)[0])
    res=differential_evolution(objective,[(.001,.999)]*3,popsize=6,seed=88,tol=.0001,maxiter=85)
    return qs,res.x,solve(res.x)[:2]
