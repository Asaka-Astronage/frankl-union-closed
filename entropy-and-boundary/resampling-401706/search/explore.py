"""Reduced numerical relaxations only. For the exact witness use obstruction.py."""
from dual import *
from scipy.optimize import differential_evolution
X=np.arange(.601,.7051,.0005)
def single(q):
    # inclusive tiny necessary weight budget. Two point upper alone.
    def objective(params,printout=False):
        k,j,s,d,r=params
        Z=envelope(q,X,k,X*X)+s*envelope(q,X,j,X*X+r*inc(X,d))
        t=2*q*(k+.75)-(1+k)-s*(1+j)
        if printout:print('one pivot constant',q,params,'min tiny/large',t,Z.min(),X[Z.argmin()],flush=True)
        return -min(t,Z.min())
    res=differential_evolution(objective,[(.75,.79),(.75,1),(0,.029),(.5,.72),(0,.6)],seed=85,tol=1e-6,popsize=7,maxiter=75)
    objective(res.x,True)
    return -res.fun
def library(q,kind):
    # unit output budget for each column, max margin per budget
    names=[];cols=[]
    def add(name,t,Z,cost):names.append(name);cols.append(np.r_[t,Z]/cost)
    for k in np.arange(.75,.790001,.0005):
        add(('I',round(float(k),5)),2*q*(k+.75)-1-k,envelope(q,X,k,X*X),1+k)
        if kind=='align' and k>=.75:
            add(('asym',round(float(k),5)),2*q*(k+.625)-1-k,envelope(q,X,k,X*X,.5),1+k)
    for k in np.arange(.75,1.000001,.005):
        k=float(k)
        # A pivot at x chosen after seeing the binary law can produce any diagonal increment.
        R=np.linspace(0,.72,121)[:,None]
        Z=envelope(q,X,k,X*X+R*X*(1-X)).max(0)
        add(('PSD',round(k,5)),-1-k,Z,1+k)
    if kind in ('pure','align'):
        add(('union',),-1,q*np.log(2)/(X*h(X))-1,1)
    cols=np.array(cols)
    res=linprog(np.r_[np.zeros(len(cols)),-1],np.c_[-cols.T,np.ones(len(X)+1)],np.zeros(len(X)+1),A_eq=[np.r_[np.ones(len(cols)),0]],b_eq=[1],bounds=[(0,None)]*len(cols)+[(None,None)],options={'dual_feasibility_tolerance':1e-10,'primal_feasibility_tolerance':1e-10})
    print(kind,q,'margin',-res.fun,'support',[(names[i],round(float(z),7)) for i,z in enumerate(res.x[:-1]) if z>1e-6],'dual',[(round(float(z),5),round(float(m),6)) for z,m in zip(np.r_[0,X],-res.ineqlin.marginals) if m>1e-6],flush=True)
    return -res.fun
if __name__=='__main__':
 for q0 in [q,.59826,.59822,.5982]:
    single(q0);library(q0,'free')
 library(q,'pure')
 for q0 in [q,.5982,.5981,.598,.5979]:library(q0,'align')
