"""Upper relaxation using an exactly evaluated limiting marked-prefix record."""
from intercept import np,h,LN2,constants,linprog,brentq
from scipy.optimize import minimize_scalar
from marker import law_terms


def rows(s,qs,aj):
    b=s/qs
    e=b*h(qs)
    base=b*b*h(qs**2)-e
    cm=b*qs*(1-qs)*np.log(qs/(1-qs))
    live=b[:,None]**2+2*aj*b[:,None]*(1-b[:,None])
    omit=s*s+2*aj*s*(1-s)
    pool=live*h(omit/live)-e[:,None]
    return base,cm,pool


def best(p,loose=False):
    arities=list(range(2,21))+[np.inf]
    s,g,a,nu,A=constants(p,arities)
    qs=np.r_[np.linspace(s,.849,80),.74,.78,.8,.82,.84]
    qs=qs[s*h(qs)/qs>.295]
    base,cm,pool=rows(s,qs,a)
    def at(theta):
        D=(LN2 if loose else h(theta*s+(1-theta)*s*s))-h(s)
        com=np.r_[D,(1 if loose else 1-theta)*cm]
        ub=np.r_[h(s*s)-h(s),base]
        ret=np.vstack((h(s*s+2*a*s*(1-s))-h(s),pool))
        table=np.c_[ret+nu*ub[:,None],ub+g*com]
        n=len(a)
        con=np.vstack((np.c_[-table,np.ones(len(table))],np.r_[-nu,-1,0]))
        res=linprog(np.r_[np.zeros(n+1),-1],A_ub=con,b_ub=np.zeros(len(con)),
                    A_eq=[np.r_[np.ones(n),0,0]],b_eq=[1],
                    bounds=[(0,None)]*(n+1)+[(None,None)],method="highs")
        return -res.fun
    if loose:return at(0)
    opt=minimize_scalar(lambda t:-at(t),bounds=(0,1),method="bounded")
    return max(at(0),at(1),-opt.fun)


if __name__=="__main__":
    s=.6;js=[2,3,4,5];a=np.exp2(-np.array(js,dtype=float))
    for q in (.68,.8,.85):
        v=law_terms(s,q,js)
        b,c,p=rows(s,np.array([q]),a)
        assert np.max(abs(v[2]-p[0]))<1e-13
    for loose in (False,True):
        root=brentq(lambda p:best(p,loose),.4,.414)
        print("marker + intercept crossing, relaxed cut",loose,root)
