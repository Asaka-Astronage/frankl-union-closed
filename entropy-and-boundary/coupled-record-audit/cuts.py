"""Two cuts on one panel. Restricted adversary of the E2 finite model, pure j=4.
Decision prices are shared. Lower bound for this table ONLY, and no claim on exterior.
"""
from records import *
from scipy.optimize import differential_evolution
import sys
def prepare(p,grid=71,endpoint=1e-7):
    m=1-p;g=2*m-1
    q=np.linspace(m,min(.858,brentq(lambda q:m*h(q)/q-.295,m,.99))-endpoint,grid)
    b,f,e,_=np.array([row(m,x,4) for x in q]).T
    d=h(m*m)-h(m);H=h(m*m+m*p/8)-h(m)
    c=m*(1-q)*np.log(q/(1-q))
    def worst(x,details=False):
        T,t,dist,prob=x
        lo=t-dist*(1-prob); hi=t+dist*prob
        B=T-1+m/(8*g);L=T*g
        def scores(t):
            J=h(t*m+(1-t)*m*m)-t*h(m)-(1-t)*h(m*m)
            hidden=t*(B*d+H)+(1-t)*((B+L)*b+f)+L*J
            copy=B*b+f+L*(1-t)*c
            return min(min(hidden),min(copy)),min(copy),hidden[0],q[hidden.argmin()]
        # for non-overlapping records: low late entropy must be >= high early entropy
        # so a necessary choice is low homogeneous OR high copied (including q=m).
        x,y=scores(lo),scores(hi)
        free=prob*x[0]+(1-prob)*y[0]
        separated=min(prob*x[2]+(1-prob)*y[0],prob*x[0]+(1-prob)*y[1])
        value=(free+dist*separated)/(1+dist)
        if details: print('p n T lo hi prob free separated net',p,grid,T,lo,hi,prob,free,separated,value,'rows',x,y)
        return value
    return worst
if __name__=='__main__':
    for p in [.38910084,.389102,.389105,.38911]:
        f=prepare(p)
        for b in [[(4.2,5.),(.50,.59),(0,0),(.5,.5)],[(4.2,5.),(.50,.59),(0,.075),(.01,.995)]]:
            x=differential_evolution(lambda x:-f(x),b,seed=456,tol=1e-6).x
            f(x,True)
            prepare(p,20001,0)(x,True)
