"""Finite adversarial records for a specified marginal score, with no receivers.

The count prefix reveals the event that both terminal forecasts are live.
The three nested zero/live levels have live rates a <= c <= q.
"""
from intercept import constants, h, LN2, np, linprog
from scipy.optimize import minimize_scalar, brentq


def terms(s,q,js):
    a = np.exp2(-np.asarray(js,dtype=float))
    A=h(a)/LN2
    q=np.asarray(q)[:,None]
    live2=(s/q)**2
    e=s*h(q)/q
    u=live2*h(q*q)
    split0=2*s*q/(q+s)
    t=2*q*(1-q)
    infoK=(2*h(s)-2*s*(1-s)*LN2-u
           -live2*(1-q*q)*h(2*q/(1+q))-(1-live2)*h(split0))
    pool=(live2*h(q*q+t*a)+(1-live2)*h(split0*a)-e
          -A*(2*(h(s)-e)-infoK))
    return u-e,pool


class Game:
    def __init__(self,p,js,charge=True,grid=14):
        self.s,self.g,_,self.nu,_=constants(p,js)
        s=self.s
        rates=np.unique(np.r_[s,np.linspace(s,.85,grid),.7,.77,.80,.82,.84])
        rates=rates[(rates>=s)&(s*h(rates)/rates>.295)]
        i,c,q=np.array([(i,c,q) for q in range(len(rates)) for c in range(q+1)
                        for i in range(c+1)]).T
        b,u=terms(s,rates,js)
        self.ba,self.bl=b[i],b[q]
        self.pa,self.pl=u[i],u[q]
        self.c,self.q=rates[c],rates[q]
        self.early,self.indices=rates[i],(i,c,q)
        self.floor=(np.array(js)-1)*(1+2*np.exp2(-np.asarray(js,dtype=float))) if charge else np.zeros(len(js))

    def rows(self,theta):
        s,g=self.s,self.g
        r=1-theta
        base=theta*self.ba+r*self.bl
        pool=theta*self.pa+r*self.pl
        y=s*self.c
        common=(r*(s*self.c/self.q**2*h(self.q**2)-s*h(self.q)/self.q)
                +h(theta*s+r*y)-theta*h(s)-r*h(y))
        return np.c_[pool+base*self.nu, base+g*common[:,None]]

    def value(self,theta,details=False):
        table=self.rows(theta)
        n=len(self.nu)
        A=np.c_[-table,np.ones(len(table))]
        A=np.vstack((A,np.r_[self.floor-self.nu,-1,0]))
        obj=np.r_[np.zeros(n+1),-1]
        res=linprog(obj,A_ub=A,b_ub=np.zeros(len(A)),A_eq=[np.r_[np.ones(n),0,0]],
                    b_eq=[1],bounds=[(0,None)]*(n+1)+[(None,None)],method="highs")
        if res.status==3:return np.inf
        assert res.success,res.message
        if details:
            active=np.where(res.ineqlin.marginals[:-1]<-1e-7)[0]
            return res.x,[(self.early[i],self.c[i],self.q[i],-res.ineqlin.marginals[i]) for i in active]
        return -res.fun

    def best(self):
        cuts=np.linspace(0,1,17)
        vals=[self.value(x) for x in cuts]
        i=int(np.argmax(vals))
        if vals[i]==np.inf:return vals[i],cuts[i]
        result=minimize_scalar(lambda t:-self.value(t),bounds=(cuts[max(0,i-1)],cuts[min(16,i+1)]),method="bounded")
        return max((vals[i],cuts[i]),(-result.fun,result.x))


if __name__=="__main__":
    js=list(range(2,9))
    for charge in (True,False):
        for p in (.3888,.391,.392,.395,.4):
            game=Game(p,js,charge)
            margin,theta=game.best()
            print("p, charge, rows, maximin, theta",p,charge,len(game.q),margin,theta,flush=True)
            print(" weights, T, margin; active records",game.value(theta,True),flush=True)
        root=brentq(lambda p:Game(p,js,charge).best()[0],.385,.413)
        game=Game(root,js,charge)
        value,theta=game.best()
        print("finite-game crossing",charge,root,theta,game.value(theta,True),flush=True)
