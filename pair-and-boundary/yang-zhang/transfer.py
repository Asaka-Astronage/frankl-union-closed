"""Directed mean-transfer/coverage checks independent of the archived witnesses."""
from directed import *
def run():
    stack=[(s.lo,Dec('.640'),Dec('.629'),Dec('.800'))];rows=0;floor=Dec('Infinity')
    qlo_global=Dec('.629')
    while stack:
        ml,mh,ql,qh=stack.pop()
        if ml>qh:continue
        m=I(ml,mh);q=I(ql,qh)
        val=S2(Jet(q),Jet(m,1))
        lower=(val.d-2*val.v/m)/(m*m)
        if lower.lo>Dec('5.90174328'):
            rows+=1;floor=min(floor,lower.lo);continue
        assert max(mh-ml,qh-ql)>Dec('1e-10')
        if (mh-ml)*5>qh-ql:
            mid=(ml+mh)/2
            stack.extend([(ml,mid,ql,qh),(mid,mh,ql,qh)])
        else:
            mid=(ql+qh)/2
            stack.extend([(ml,mh,ql,mid),(ml,mh,mid,qh)])
    print('B.21(c) derivative: accepted boxes, lower endpoint',rows,floor)
    # B.11 and B.12 normalize a common part, then add the count correction.
    # At p=0 the minimizing split is interior. Use an arbitrary feasible trial
    # for an UPPER bound on phi(0), since the derivative uses -2*phi(0).
    from scipy.optimize import brentq
    from scalar import slope
    beta=B+L-(2*A-1)
    trial=I(str(brentq(lambda v:slope(0,v)-float(lam.lo),.1,.9)))
    phi0=sum(wj*h(a*trial) for wj,a in w)-A*h(trial)-lam*trial
    def ck(m):
        mm=Jet(m,1)
        R=hj(mm*theta+mm*mm*r)-hj(mm)*theta-hj(mm*mm)*r
        Rs=h(s*theta+s*s*r)-h(s)*theta-h(s*s)*r
        C=(R-Rs)*L+2*mm*(1-mm)*(lam-A*ln2)+(-(B+L)*d0-fs+delta)
        return m*C.d-2*C.v+beta*m*h('.870')/I('.870')
    for label,base,target in [('B.11',poly(I(0)),'3.518436969582'),('B.12',phi0,'3.518256969615')]:
        def bound(left,right):return ck(I(left,right))-2*base
        print(label,'derivative bound: leaves, lower endpoint, weakest box',subdivide('.61119999999999999999999999999','.640',bound,target))
    assert (I('.640')*h('.864')/I('.864')).hi<Dec('.295')
if __name__=='__main__':run()
