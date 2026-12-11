"""One live marker and iid nuisance bits separate the banks of receiving forecasts."""
from intercept import np,h,LN2,constants
from exact_records import geometry,entropy


def law_terms(s,q,js):
    # Omission is q when the marker is absent and zero otherwise.
    b=s/q;e=b*h(q)
    pr=np.array([b,1-b])
    rates=np.array([q,0.])
    x=np.r_[pr*rates,pr*(1-rates)]
    inds,zeta,mobius=geometry(1)
    pkx=np.bincount(inds,weights=np.outer(x,x).ravel(),minlength=36).reshape(9,4)
    pk=pkx.sum(axis=1)
    cdf=np.clip((pkx/np.where(pk>0,pk,1)[:,None])@zeta,0,1)
    kc=pk.reshape(3,3)
    ik=entropy(kc.sum(axis=0))+entropy(kc.sum(axis=1))-entropy(kc)
    base=b*b*h(q*q)-e
    cm=b*(q-q*q)*np.log(q/(1-q))
    ret=[]
    for j in js:
        joint=(np.maximum((cdf**j)@mobius,0)*pk[:,None]).reshape(3,3,2,2)
        bits=joint.sum(axis=(0,1))
        eu=entropy(bits)-entropy(bits.sum(axis=0))
        info=entropy(joint.sum(axis=3))+entropy(joint.sum(axis=(0,2)))-entropy(joint.sum(axis=(0,2,3)))-entropy(joint)
        ret.append(eu-e+info-h(2.**-j)/LN2*(2*(h(s)-e)-ik))
    return base,cm,np.array(ret)


if __name__=="__main__":
    for p in (.391,.395,.4,.41,.41305):
        s,g,a,nu,A=constants(p,[2,3,4,5])
        for q in (.68,.80,.85):
            print("p, live, B coefficient, L*r coefficient and pool coefficients",p,q,*law_terms(s,q,[2,3,4,5]))
