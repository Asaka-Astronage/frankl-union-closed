"""Exact finite-distribution terms on a public record with every predecessor copied.

Compute the full-receipt pool jointly with both counts and the union prefix.
Subset CDF powers implement conditionally independent ORs without drawing samples.
"""
from itertools import product
from functools import lru_cache
from intercept import np,h,LN2,constants,xlogy
from scipy.optimize import differential_evolution


def entropy(t):
    return -np.sum(xlogy(t,t))


@lru_cache(maxsize=None)
def geometry(d):
    n=2**(d+1)
    bits=(np.arange(n)[:,None]>>np.arange(d+1))%2
    counts=(bits[:,None,:]+bits[None,:,:])@(3**np.arange(d+1))
    # Rows encode a count vector, columns the first full word.
    index=counts*n+np.arange(n)[:,None]
    incl=(np.arange(n)[:,None] & np.arange(n))==np.arange(n)[:,None]
    mobius=incl*(-1.)**(bits.sum(axis=1)[None,:]-bits.sum(axis=1)[:,None])
    return index.ravel(),incl.astype(float),mobius


def coefficients(probs,qs,js,free_receivers=False):
    n=len(qs)
    d=n.bit_length()-1
    qs=np.asarray(qs)
    x=np.r_[probs*qs,probs*(1-qs)]
    index,zeta,mobius=geometry(d)
    shape=(3**(d+1),2*n)
    tab=np.bincount(index,weights=np.outer(x,x).ravel(),minlength=np.prod(shape)).reshape(shape)
    pk=tab.sum(axis=1)
    arm=tab/np.where(pk>0,pk,1)[:,None]
    cdf=np.clip(arm@zeta,0,1)
    m=probs@qs
    e=probs@h(qs)
    psi=probs@(h(.91*qs)/.91-h(qs)+qs*np.log(.91))/m
    # CE of the base union bit at the union prefix, with its receiving cost.
    pre=np.arange(n)[:,None]|np.arange(n)[None,:]
    y=qs[:,None]*qs[None,:]
    base=np.sum(np.outer(probs,probs)*(-xlogy(y,qs[pre])-xlogy(1-y,1-qs[pre])))-e
    if free_receivers:
        coarse=np.bincount(pre.ravel(),weights=np.outer(probs,probs).ravel(),minlength=n)
        omit=np.bincount(pre.ravel(),weights=(np.outer(probs,probs)*y).ravel(),minlength=n)
        base=coarse@h(np.divide(omit,coarse,out=np.zeros_like(omit),where=coarse>0))-e
    # Shared prefix is the full prefix on this public record.
    common=probs@(-xlogy(qs**2,qs)-xlogy(1-qs**2,1-qs))-e
    kprob=pk.reshape(3,-1)
    ik=entropy(kprob.sum(axis=1))+entropy(kprob.sum(axis=0))-entropy(kprob)
    ret=[]
    for j in js:
        word=np.maximum((cdf**j)@mobius,0)*pk[:,None]
        assert abs(word.sum()-1)<2e-12
        joint=word.reshape(3,-1,2,n)
        # I(K_i,U_i ; U_pre | K_pre).
        info=(entropy(joint.sum(axis=3))+entropy(joint.sum(axis=(0,2)))
              -entropy(joint.sum(axis=(0,2,3)))-entropy(joint))
        w=word.sum(axis=0).reshape(2,n)
        cepool=-np.sum(xlogy(w[0],qs)+xlogy(w[1],1-qs))
        if free_receivers:
            cepool=entropy(w)-entropy(w.sum(axis=0))
        A=h(2.**-j)/LN2
        ret.append(cepool-e+info-A*(2*(h(m)-e)-ik))
    return float(base),float(common),np.array(ret),float(e),float(psi),float(m)


def run(free=False):
    js=[2,3,4,8]
    rng=np.random.default_rng(261201098)
    for p,w,T in [(.3888,[.03,.97,0,0],9.55),(.391,[0,0,1,0],4.1),
                  (.395,[1,0,0,0],1.1),(.400,[1,0,0,0],.3)]:
        s,g,a,nu,A=constants(p,js)
        w=np.array(w)
        theta=(.5-s*s)/(s*(1-s))-(.014 if p==.3888 else 0)
        B=T+w@nu
        def score(row):
            base,common,ret,e,psi,m=row
            return B*base+T*g*(1-theta)*common+w@ret
        for atoms in (2,3,4,8):
            n=2**((atoms-1).bit_length())
            best=(np.inf,None)
            def decode(z):
                probs=np.exp(np.r_[z[:atoms-1],0])
                probs/=sum(probs)
                vals=np.array(z[atoms-1:])
                # Uniform shift of the logits enforces the desired mean exactly.
                from scipy.special import expit
                from scipy.optimize import brentq
                m=s+(1-s)*z[-1]
                vals=vals[:-1]
                bias=brentq(lambda b:probs@expit(vals+b)-m,-56,56)
                qs=np.resize(expit(vals+bias),n)
                # Three forecasts on all four corners of a two-bit predecessor.
                if atoms<n:
                    probs=np.r_[probs[0]/2,probs[1:],probs[0]/2]
                return probs,qs
            def test(z):
                nonlocal best
                pr,q=decode(z)
                row=coefficients(pr,q,js,free)
                e,psi=row[3:5]
                if e<=.295 or (e<=.350 and psi>.158):return 1+(max(.295-e,0))
                val=score(row)
                if val<best[0]:
                    best=val,(pr.tolist(),q.tolist(),row)
                return val
            bounds=[(-5,5)]*(atoms-1)+[(-6,6)]*atoms+[(0,.72)]
            for _ in range(65):
                test([rng.uniform(lo,hi) for lo,hi in bounds])
            if atoms<=4:
                differential_evolution(test,bounds,seed=72+atoms,popsize=4,maxiter=13,polish=False)
            print("p, requested atoms, best exact record",p,atoms,best,flush=True)


if __name__=="__main__":
    import sys
    run("--nuisance" in sys.argv)
