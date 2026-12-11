"""Independent interval formulae for the early and outer weak leaves. All logs in nats."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import json
from dint import I,D,h

s=I('.61120')
T=I('9.55')
gamma=2*s-1
L=T*gamma
theta=(I('.5')-s.sq())/(s*(1-s))-I('.014')
r=1-theta
arms=[(I('.25'),I('.03')),(I('.125'),I('.97'))]
a=sum(z*w for z,w in arms)
A=sum(w*h(z)/h(I('.5')) for z,w in arms)
nu=(1-(1-a)*(1+gamma))/gamma
B=T+nu
hist=B-A
delta=h(s.sq())-h(s)
f0=sum(w*h(s.sq()+2*z*s*(1-s)) for z,w in arms)-h(s)
def rank(m):return h(theta*m+r*m.sq())-theta*h(m)-r*h(m.sq())
def h1(x):return ((1-x)/x).log()
k=h1(s.sq())-h1(theta*s+r*s.sq())
def a0(x):
    return I((h(I(x.hi))/I(x.hi)).lo,(h(I(x.lo))/I(x.lo)).hi)
def a1(x):return (1-x).log()/x.sq()
def a2(x):return (-2*(1-x).log()/x-1/(1-x))/x.sq()
def divergence(x,y):
    ans=(1-x)*((1-x)/(1-y)).log()
    if x.hi:ans+=x*(x/y).log()
    return ans
def minimum(x,y):return I(min(x.lo,y.lo),min(x.hi,y.hi))
def positive(x):return I(max(0,x.lo),max(0,x.hi))
def load(name):
    d=json.loads(Path('logs/weak-'+name+'.json').read_text())
    return {key:I(I(F(lo,2**104)).lo,I(F(hi,2**104)).hi) for key,(lo,hi) in ((key,v) for key,v in d.items() if key!='score')}
def halve(x):
    mid=(x.lo+x.hi)/2
    return I(x.lo,mid),I(mid,x.hi)
def weak(b,fn,goal=0):
    pending=[b]
    count=0
    least=1
    while pending:
        v=pending.pop()
        t=fn(*v)
        if t.lo>goal:
            count+=1
            least=min(t.lo,least)
            continue
        i=max(range(len(v)),key=lambda i:v[i].hi-v[i].lo)
        assert v[i].hi-v[i].lo>D('1e-14'),(v,t)
        for child in halve(v[i]):pending.append(v[:i]+[child]+v[i+1:])
    return count,least
def early(q,m,use,form=None):
    ll=-(1-q).log()
    den=ll+(1-q.sq()).log()/q
    density=m/q
    sq=density.sq()
    def out(x,y,z):return z*(x+y)+(1-2*z)*x*y
    pooled=sum(w*(sq*h(out(q,q,z))+2*density*(1-density)*h(z*q)) for z,w in arms)
    e=density*h(q)
    u=sq*h(q.sq())
    t=h(m)-e
    base=B*(u-e-delta)+L*(rank(m)-rank(s))+(1-2*A)*t-f0-h(m)+pooled+A*(h(m.sq())-u)+I('.01746')*t+(1-density)*I('.045')+I('.000072')
    if form is not None:base=form(q,m)
    p0,p1=[sum(w*divergence(z*y,out(q,y,z)) for z,w in arms)/den for y in (I(0),I(1))]
    post=positive(m*(1-m)-t/2)
    cur=sum(w*q.sq()*(1-z).sq().sq()/(1-z*q).sq()/den for z,w in arms)
    edge=I('.09')
    residual=1-edge/q-edge/ll*(a0(edge)-a0(q))
    diff=a0(q*edge)-a0(q.sq())+(1-q.sq()).log()/(q*ll)*(a0(edge)-a0(q))
    coef=hist*(m+q/ll*post)-2*((1-m)*p0+m*p1)+cur*post-I('.5')*positive(residual/diff)
    defect=positive(m*(a0(q*m)-a0(q.sq())))
    def debit(c):return min(D(0),c.lo)*I(defect.hi)
    plain=base+debit(coef)
    if not use:return plain
    rho=(1-m)/(1+m)
    t0=1-2*m/(1+density)
    t1=(1-q)/(1+q)
    b=q.sq()
    z=(2+(q-m)/(m*(1-q))).log()/b
    slope=z*(rho-t1)
    quad=divergence(t1,t0)/b.sq()
    lin=slope-2*b*quad
    rem=hist-A*(2*(1-b)*quad+slope+z*rho/m)/2
    if rem.lo<=0:return plain
    c1,c2,c3,c4=z*A,(quad-lin)*A,quad*A,(z*A).sq()/(8*rem)
    v=m*(q-m)
    cur=2*c1/(1+m)+c2+c4/m.sq()
    if cur.lo<=0:return plain
    lin=2*c1*(m+m.sq()-2*m*q)/(1+m)-2*c2*m*q-2*c4*v/m.sq()+4*c3*m*q.sq()*q
    up=positive(minimum(t/2-v,m*(1-q)-I('.088906')*(1-I('.088906'))))
    loss=max(0,(2*(cur*up-lin)/(1-q)).hi,((cur*v+lin)/I('.48')).hi)
    oriented=base+A*((1-sq)*divergence(t0,rho)+sq*(1-b)*divergence(t1,rho))-c4*(q-m).sq()+debit(coef-I(loss))
    return I(max(plain.lo,oriented.lo),max(plain.hi,oriented.hi))
def outer(row,tail):
    d=load(('tail' if tail else 'outer')+str(row))
    q,m,k0,t,tm,price,fac,eta,const=[d[z] for z in ('q','mass','k','tau','tau_minus','independent','factor','reciprocal','base')]
    hinge=I('.5')*theta/(r*L)
    # Rebuild the physical coefficients of S29(1) from the exact clock.
    # m is the deliberately rounded comparison point, tau the free dual witness.
    budget=I('.00136' if row>=9 else '.001')
    xi=sum(w*((m.sq()+2*z*m*(1-m)).log()/m.sq().log()) for z,w in arms)
    debt=(1+gamma)*delta-gamma*(rank(m)-rank(s))+((2*A-1)*h(m)+nu*delta+f0-sum(w*h(m.sq()+2*z*m*(1-m)) for z,w in arms)+h(m)-(A-xi)*h(m.sq())-budget)/T
    exacts=[k-I('.014'),(t.sq()-hinge*I('.09')/m.sq()).root(),(B-A+xi)/T,(1+gamma-(2*A-1-nu)/T)/m]
    # Directed intervals of independent algorithms need not be nested.
    for saved,fresh in zip([k0,tm,price,fac],exacts):assert saved.lo<=fresh.hi and fresh.lo<=saved.hi
    k0,tm,price,fac=exacts
    exact_const=gamma*(k0-t.sq())-debt/m.sq()-eta
    assert exact_const.lo<=const.hi and const.lo<=exact_const.hi
    const=exact_const
    def site(x):
        df=a0(x.sq())-k0
        def arm(tau):
            cap=x*df/m+m*tau.sq()/x
            gap=x.sq()*df-(m*tau).sq()
            if gap.hi<=0:return cap
            free=2*tau*positive(df).root()
            if gap.lo>=0:return free
            return I(min(cap.lo,free.lo),max(cap.hi,free.hi))
        return price*a0(x.sq())+gamma*minimum(arm(t),arm(tm)+hinge/m)-fac*a0(x)+eta*m/x
    def compact(x,y):
        ax,ay=a0(x),a0(y)
        if ax.lo<=ay.hi:w=I(0,1)
        else:
            v=positive(a0(q)-ay)/(ax-ay)
            w=I(min(1,v.lo),min(1,v.hi))
        gram=positive(2*a0(x*y)-a0(x.sq())-a0(y.sq()))
        fx,fy=site(x),site(y)
        def mixed(w):return w*fx+(1-w)*fy+price*w*(1-w)*gram+const
        return minimum(mixed(I(w.lo)),mixed(I(w.hi)))
    def zero(y):
        cut=I(F(1,512))
        fy=site(y)
        return fy+positive(a0(q)-a0(y))*((gamma*tm.sq()+eta)*m/(cut*(1-cut.log()))-(fac+positive(fy))/(a0(cut)-a0(y)))+const
    return weak([d['y']],zero) if tail else weak([d['x'],d['y']],compact)
if __name__=='__main__':
    for name,use,floor in [('check',True,'0.000000006269'),('verify_early',False,'0.000555851730')]:
        d=load(name)
        print(name,d,weak([d['q'],d['m']],lambda q,m:early(q,m,use),D(floor)),flush=True)
    for row in range(5,11):
        for tail in [False,True]:print('outer',row,'tail',tail,outer(row,tail),flush=True)
