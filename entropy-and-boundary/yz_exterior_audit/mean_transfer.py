"""B.42 differentiated in the physical mean, including both rank and marginal terms."""
from early_full import Jet,entropy,jet
from scalar_checks import D,I,h,s,theta,r,L,B,A,arms,delta,halve,rank
def score(m,q):
    q=jet(q);b=(m/q).sq();p=q.sq();td=2*m*q/(m+q);te=2*q*(1-q)
    e=m/q*entropy(q);u=b*entropy(p)
    alpha=(1-m.sq())*entropy(2*m/(1+m))-b*(1-p)*entropy(2*q/(1+q))-(1-b)*entropy(td)
    val=(u-e-delta)*(B+L)+(entropy(m)-e)*(1-2*A)+(entropy(m.sq())-u+alpha)*A
    for z,weight in arms:
        val+=(b*entropy(p+te*z)+(1-b)*entropy(td*z)-entropy(m)-h(s.sq()+2*z*s*(1-s))+h(s))*weight
    rk=entropy(m*theta+m.sq()*r)-entropy(m)*theta-entropy(m.sq())*r
    return (val+(rk-rank(s))*L+I('.00145'))/m.sq()
queue=[(I('.61120','.640'),I('.629','.800'))]
least=100;count=0
while queue:
    m,q=queue.pop()
    if m.lo>q.hi:continue
    try:v=score(Jet(m,0,1),q).m.lo
    except AssertionError:v=-100
    if v>D('5.90174328'):
        count+=1;least=min(least,v);continue
    assert max(m.hi-m.lo,q.hi-q.lo)>D('1e-10')
    if m.hi-m.lo>q.hi-q.lo:queue.extend((z,q) for z in halve(m))
    else:queue.extend((m,z) for z in halve(q))
print('closed feasible rectangles',count,'normalized slope floor',least,'net after 3.6 loss',least-D('3.6'))
