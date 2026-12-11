"""Independent checks for feedback, equal information rates and monotone weights."""
from fractions import Fraction
from math import lcm
from probe import Law, fixtures, entropy, families, scalar_union, words_for
import numpy as np
from scipy.optimize import brentq, linprog
from scipy.special import ndtr, ndtri, softmax
from scipy.stats import qmc


def feedback(law, i, j, d, strength, seed):
    same = law.x[i] == law.x[j]
    diff = ~same
    u,v = law.p[[i,j]]
    r = v/(u+v)
    t = 0. if d >= u*v/(u+v)-1e-13 else brentq(
        lambda t: (u+v)*(scalar_union(r,t)-r)-d, 0, 1e4)
    pts = qmc.Sobol(law.n, scramble=True, seed=seed).random_base2(12)
    z = ndtri(pts)
    joint = np.zeros((len(law.p),len(law.p)))
    for src, weight in enumerate(law.p):
        x = law.x[src]
        y = np.sqrt(strength)*x[same]+z[:,same]
        go = np.all((y >= np.sqrt(strength)/2)==law.x[i,same],axis=1)
        score = (np.sqrt(strength)*y-strength/2) @ law.x[:,same].T
        rates = np.full((len(y),diff.sum()),strength)
        rates[go] = 0.
        rates[go,0] = t
        increment = rates*(x[diff]-.5)+np.sqrt(rates)*z[:,diff]
        posterior = softmax(np.log(law.p)+score+increment @ law.x[:,diff].T,axis=1)
        joint += weight*(posterior.T @ posterior) / len(z)
    return law.score(law.union(joint))


def info_rates(law):
    var = np.diag(law.cov)
    live = var > 1e-14
    if not any(live):
        return 0.
    a = law.cov[live][:,live]**2 / var[live,None]
    # Relative uniform error for a target rate of 1 in twice-the-rate units.
    k=len(a)
    constraints=np.vstack((np.column_stack((a,-np.ones(k))),np.column_stack((-a,-np.ones(k)))))
    sol=linprog(np.r_[np.zeros(k),1.], A_ub=constraints,b_ub=np.r_[np.ones(k),-np.ones(k)],bounds=(0,None))
    assert sol.success
    return sol.fun


def adaptive_checks():
    for name,l in fixtures():
        gain,i,j,d,_=l.best_cover()
        print("equal-rate residual",name,info_rates(l))
        if i is None or len(l.p)>10:
            continue
        for strength in (8.,64.,160.):
            err = min(1-1/len(l.p),3*l.n*ndtr(-np.sqrt(strength)/2))
            bound=entropy([err,1-err])+err*np.log(len(l.p)-1)
            print("feedback",name,strength,"ideal",gain,"two numerical gains",
                  *(feedback(l,i,j,d,strength,seed) for seed in (31,70)),
                  "analytic absolute gain error bound",bound)
    # Test initial feasibility on all uniform three-bit laws as well.
    for code, words in families(3):
        l=Law(words,n=3)
        r=info_rates(l)
        if r>1e-7:
            print("uniform equal-rate obstruction",code,words,r,l.cov.tolist())
            break


def small_monotone():
    for n in (3,4):
        count=0
        largest=0
        for code,words in families(n):
            if len(words)<2:
                continue
            law=Law(words,n=n)
            up={0}
            for a in words:
                principal=sum(1<<j for j,b in enumerate(words) if a|b==b)
                up.update([v|principal for v in up])
            # Every monotone probability mass is a mixture of uniform upper sets.
            rows=[]
            for u in up-{0}:
                idx=[j for j in range(len(words)) if u>>j&1]
                rows.append(2*law.x[idx].sum(axis=0).astype(int)-len(idx))
            rows=np.asarray(rows)
            if np.any(rows.min(axis=0)>=0):
                coeff=np.eye(n,dtype=int)[np.argmax(rows.min(axis=0))]
            else:
                sol=linprog(np.zeros(n),A_ub=-rows,b_ub=np.zeros(len(rows)),
                            A_eq=np.ones((1,n)),b_eq=[1.],bounds=(0,None))
                assert sol.success,(code,words)
                fractions=[Fraction(x).limit_denominator(10000) for x in sol.x]
                den=lcm(*(v.denominator for v in fractions))
                coeff=np.array([int(v*den) for v in fractions])
            assert min(coeff)>=0 and sum(coeff)>0 and np.min(rows @ coeff)>=0
            largest=max(largest,sum(coeff))
            count+=1
        print("exact half certificates on all nonsingleton supports",n,count,
              "largest total integer coordinate weight",largest)


def extra():
    for code,n in [(129,3),(36352,4)]:
        l=Law(words_for(code,n),n=n)
        a,b=np.unravel_index(np.argmin(l.cov) if code==36352 else np.argmax(l.cov-np.eye(n)),l.cov.shape)
        print("covariance",code,l.words,a,b,l.cov[a,b])
    # A positive full-cube contamination destroys the literal twin relation.
    l=Law([0,3,7],[.7,.075,.225])
    for e in (0.,.001,.000001):
        if e:
            p=np.full(8,e/8)
            p[l.words]+=(1-e)*l.p
            k=Law(range(8),p)
        else:
            k=l
        _,c=np.unique(k.x.T,axis=0,return_counts=True)
        coef=0.
        for i,a in enumerate(k.words):
            for j,b in enumerate(k.words):
                if a|b==b and (a^b).bit_count()==1:
                    coef+=np.sqrt(k.p[i]*k.p[j])*np.log(k.p[i]/k.p[j])
        print("raw physical unit-distance tail coefficient; multiplicities",e,coef,c)
    for p in ((3-np.sqrt(5))/2,.389105,.4):
        q=2*p-p*p
        print("iid bit",p,q,"entropy, t=0 cov, trace-square differences",
              entropy([q,1-q])-entropy([p,1-p]), q*(1-q)-p*(1-p),
              (q*(1-q))**2-(p*(1-p))**2)


if __name__=="__main__":
    adaptive_checks()
    extra()
    small_monotone()
