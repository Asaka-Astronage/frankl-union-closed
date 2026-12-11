"""Stress the fine/coarse distinction and the simplex boundaries."""
from math import log,sqrt
from itertools import combinations_with_replacement,product
from scipy.optimize import brentq
from scalar import A,abar,M,h,kernel,slope

def partitions(n):
    """Restricted-growth words enumerate each set partition once."""
    def extend(labels):
        if len(labels)==n:
            yield labels
        else:
            for i in range(max(labels,default=-1)+2):
                yield from extend(labels+(i,))
    yield from extend(())
def optimizer(p,ell):
    if p==1:return 1.,0.
    edge=2*sqrt(p)/(1+sqrt(p))
    if edge and slope(p,edge)>=ell:v=edge
    else:v=brentq(lambda x:slope(p,x)-ell,max(edge,1e-15),1-1e-15)
    t=(1-p)*v
    return v,kernel(p,t)-ell*t
def count_reserve():
    worst=1e9;loss_cases=0;total=0
    for atoms,ps in [((0,.68,1),(.10,.87,.03)),((0,.85,1),(.259,.721,.020)),
                     ((0,.5,1),(.383,.002,.615)),((0,.62,1),(.2,.5,.3)),
                     ((.21,.61,.95),(.11,.64,.25)),((0,1),(.386,.614)),
                     ((.6112,), (1,))]:
        pairs=[(atoms[i]*atoms[j],atoms[i]+atoms[j]-2*atoms[i]*atoms[j],
                ps[i]*ps[j]*(1 if i==j else 2)) for i,j in combinations_with_replacement(range(len(ps)),2)]
        for ell in (.58,.745,.8):
            # The conditioning cell is any nonempty subset of fine outcomes.
            cells={}
            for mask in range(1,1<<len(pairs)):
                rows=[row for i,row in enumerate(pairs) if mask>>i&1]
                mass=sum(w for p,t,w in rows)
                p=sum(w*pp for pp,t,w in rows)/mass;t=sum(w*tt for pp,tt,w in rows)/mass
                v,phi=optimizer(p,ell)
                g=mass*h(p)-sum(w*h(pp) for pp,tt,w in rows)
                W=kernel(p,t)-ell*t if p<1 else 0.
                O=mass*(1-p)*(t/(1-p)-v)**2 if p<1 else 0.
                slack=(M-8.14)*g+mass*W-sum(w*optimizer(pp,ell)[1] for pp,tt,w in rows)-2*(A-abar)*O
                cells[mask]=slack,t+1e-13<2*sqrt(p)*(1-sqrt(p))
            for part in partitions(len(pairs)):
                used=[sum(1<<i for i,label in enumerate(part) if label==c) for c in set(part)]
                worst=min(worst,sum(cells[z][0] for z in used));total+=1
                loss_cases+=any(cells[z][1] for z in used)
    print('8.20: partitions/calibrations',total,'with coarse pair below fine edge',loss_cases,'minimum slack',worst)
    assert worst>-1e-13

def orientation():
    def compositions(n,k):
        if k==1:yield (n,);return
        for i in range(n+1):
            for rest in compositions(n-i,k-1):yield (i,)+rest
    for k in (4,8):
        coef=k*h(1/k)/log(k);worst=1.;cases=0
        for denom in range(1,11):
            for raw in compositions(denom,k):
                ps=[i/denom for i in raw]
                D=log(k)+sum(p*log(p) for p in ps if p)
                left=k*h(1/k)-sum(h(x) for x in ps)
                worst=min(worst,coef*D-left);cases+=1
        print('8.1: arity channels',k,'simplex grid points with repetitions',cases,'minimum slack',worst)
        assert worst>-1e-14
if __name__=='__main__':count_reserve();orientation()
