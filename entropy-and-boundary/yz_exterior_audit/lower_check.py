"""Independent B.45 derivative test on contact, explicit tail, and original weakest compact leaf."""
from scalar_checks import *
M=B-A
hinge=I('.50')*theta/(r*L)
def DD(p):
    if p.lo < p.hi:return I(DD(I(p.lo)).lo,DD(I(p.hi)).hi)
    if p.lo==0:return I(0)
    if p.hi==1:
        return I(DD(I(p.lo)).lo if p.lo<1 else 1,1)
    return 1+(1-p)*(1-p).log()/p
def Dprime(p):return -a1(p)-1/p
def Dsecond(p):return -a2(p)+1/p.sq()
def vcount(p,t):return sum(w*h(p+aj*t) for aj,w in arms)-A*(1-p)*h(t/(1-p))
def calslope(p,t):return sum(w*aj*h1(p+aj*t) for aj,w in arms)-A*h1(t/(1-p))
class Cal:
    def __init__(self,q):
        self.q=q
        self.p=p=q.sq()
        td=2*s*q/(s+q)
        te=2*q*(1-q)
        ell=calslope(I(0),td)
        g0=(vcount(p,te)-vcount(I(0),td)-ell*(te-td))/p
        G1=(sum(w*h1(p+aj*te) for aj,w in arms)-A*(1-te/(1-p)).log()+(1/q-2)*(calslope(p,te)-ell)-g0)/p
        self.c=I('.25')+I('6.5')*(q-I('.629'))
        self.lin=G1+2*self.c*p
        self.tau=(a0(p)-k).root()
        self.tm=((s*self.tau).sq()-I('.09')*hinge).root()
        self.rho=2*q*((M+L)*a1(p)+G1)/a1(q)
        self.w=1/s-1/q
    def H(self,p):return M*DD(p)-self.lin*p+self.c*p.sq()
    def H1(self,p):return M*Dprime(p)-self.lin+2*self.c*p
    def H2(self,p):return M*Dsecond(p)+2*self.c
    def compact(self,x):
        q,p,rho,w=self.q,self.p,self.rho,self.w
        z=(a0(x)-a0(q))/a1(q)
        R=1/x-1/q+z/p
        if R.lo<=0:return I(-100)
        sq=x.sq()
        F=h(sq)-k*sq
        def common(t):
            linear=2*t*positive(a0(sq)-k).root()/s
            upper=(F+t.sq())/(s*x)
            if sq.lo>0 and h1(I(sq.lo)).hi<k.lo and F.hi<t.sq().lo:return upper
            return linear if a0(sq).lo>=k.hi else minimum(linear,upper)
        term=minimum(common(s*self.tau),common(self.tm)+hinge/s)
        U=2*M*(q/x).log()-2*(self.H(q*x)-self.H(p))+L*(term-2*self.tau.sq())-rho*(a0(x)-a0(q))
        V=self.H(sq)-2*self.H(q*x)+self.H(p)-2*z*(x*self.H1(q*x)-q*self.H1(p))+z.sq()*(self.H1(p)+p*self.H2(p))
        # Verified baseline S2(s,q)/s^2 > .000030894641/s^2 and eps*w<.000003.
        return I('.000075')+U-w*V/R+I('.000010')*R
    def curvature(self,x):
        p,q=self.p,self.q
        sq=x.sq()
        root=(a0(sq)-k).root()
        if (sq*(a0(sq)-k)-(s*self.tau).sq()).lo<=0 or (hinge-2*(s*self.tau-self.tm)*root).lo<=0:return None
        ap=2*x*a1(sq);app=2*a1(sq)+4*sq*a2(sq)
        common=self.tau*(app/root-ap.sq()/(2*root.sq()*root))
        U2=2*p*(M*a2(q*x)-2*self.c)+L*common-self.rho*a2(x)
        z2=a2(x)/a1(q)
        R2=2/(x*x*x)+z2/p
        if R2.lo<=0:return None
        # Norm of the kth feature's second derivative. Tail by the geometric second moment.
        coeff=M/2-self.lin
        assert coeff.lo>0
        V2=coeff*z2.sq()
        xp=I(1);qp=q
        for n in range(2,24):
            b=M/(n*(n+1))+(self.c if n==2 else 0)
            V2+=b*(n*(n-1)*xp-z2*n*qp).sq()
            xp*=x;qp*=q
        t=sq
        V2+=2*M*24**2*xp.sq()*(1+t)/((1-t).sq()*(1-t))+2*M*z2.sq()*qp.sq()/(1-p)
        return U2,R2,V2
def verify_contact():
    # Taylor integration needs extrema over the WHOLE segment from q to x.
    pending=[I(D('.629')+D('.071')*j/128,D('.629')+D('.071')*(j+1)/128) for j in range(128)];cv=D('Infinity');num=0
    while pending:
        q=pending.pop();cal=Cal(q)
        lo=q.lo-D('.012');hi=q.hi+D('.012')
        part=[I(lo+(hi-lo)*j/32,lo+(hi-lo)*(j+1)/32) for j in range(32)]
        tab=[cal.curvature(x) for x in part]
        vals=[cal.rho.lo,22-cal.rho.hi,(2*M-cal.rho).lo+6,(2*M*q.log()).lo+9,10-(2*L*cal.tau.sq()).hi,14-cal.H(I(1)).hi,50-(cal.H1(cal.p)+cal.p*cal.H2(cal.p)).hi,1-cal.w.hi,D('.000003')-(I('.000010')*cal.w).hi]
        if all(tab):
            bound=(I(min(v[0].lo for v in tab))-cal.w*I(max(v[2].hi for v in tab))/I(min(v[1].lo for v in tab))).lo
            if min(vals)>0 and bound>D('.14910'):
                cv=min(cv,bound);num+=1;continue
        assert q.hi-q.lo>D('.00000001'), (q,vals,bound)
        pending.extend(halve(q))
    x=I(F(1,2**28))
    tt=-x.log()
    tail=I('.000010')/(2*x)-6*tt-41-120*x*(1+tt).sq()
    assert tt.lo>1 and (I('.000010')/(2*x)).lo>6 and tail.lo>1000
    print('contact q tiles',num,'curvature >=',cv,'B.45 >= .000075; tail >=',tail.lo,flush=True)
if __name__=='__main__':
    d=load('compact')
    print('weak compact',d,weak([d['x'],d['q']],lambda x,q:Cal(q).compact(x),D('.000000047323')),flush=True)
    verify_contact()
