#!/usr/bin/env python3
"""Phase 17. No Phase 16 Python code is used by the independent certificate.
Read only the adjoining JSON data. A separate diagnostic probes directed.py.
Run ./run.sh for all tests. A named stage may be requested for debugging.
"""
import sys, time, json, math, hashlib, itertools, random
from functools import lru_cache
from pathlib import Path
from decimal import Decimal as D, localcontext
from collections import Counter, defaultdict
from fractions import Fraction
from bisect import bisect_right

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
SRC = Path(__file__).resolve().parent.parent / 'frequency-38890'
def data(name):
    def reject(x):
        raise ValueError('Unexpected JSON number '+x)
    return json.loads((SRC/(name+'.json')).read_bytes(), parse_float=reject, parse_constant=reject)

# Scaled, signed integer intervals. No nearest rounding in the proof arithmetic.
S = 10**72
W = S*10**10
def logpart(a,b,n):
    # log(a/b) = 2 atanh((a-b)/(a+b)). Accumulate from below at scale W.
    u,v = a-b,a+b
    assert 0<=u and ((n==90 and 3*u<=v) or (n==16 and 512*u<=v))
    p = W*u//v
    u,v = u*u,v*v
    total=0
    for j in range(1,2*n,2):
        total+=p//j
        p=p*u//v
    # Each power error < 2 ulps by geometric summation, plus 1 per division.
    # 2*W*r^(2n+1)/((2n+1)*(1-r^2)) < 1.
    return 2*total, 2*total+6*n+1
for base,n in [(3,90),(512,16)]:
    assert 2*W*base**2 < base**(2*n+1)*(2*n+1)*(base**2-1)
TWO=logpart(2,1,90)
LOGTAB=[logpart(i,256,90) for i in range(256,512)]
@lru_cache(150000)
def logarithm(t):
    assert t>0
    if t==S:return 0,0
    k=t.bit_length()-S.bit_length()
    a,b=t<<max(0,-k),S<<max(0,k)
    if a<b:
        a*=2
        k-=1
    j=256*a//b
    l,h=LOGTAB[j-256]
    x,y=logpart(256*a,j*b,16)
    left,right=TWO if k>=0 else TWO[::-1]
    return (k*left+l+x)//(W//S), -((-(k*right+h+y))//(W//S))
@lru_cache(None)
def dec(x):
    assert type(x) in (int,str)
    if type(x)==int:return x*S
    v=Fraction(x)*S
    assert v.denominator==1
    return v.numerator
class Ball:
    __slots__=('lo','hi')
    def __init__(self,l,h=None):
        self.lo=l
        self.hi=l if h is None else h
        assert self.lo<=self.hi
    def __repr__(self):return '[%.13g,%.13g]'%(self.lo/S,self.hi/S)
    def __neg__(self):return Ball(-self.hi,-self.lo)
    def __add__(self,o):
        o=I(o)
        return Ball(self.lo+o.lo,self.hi+o.hi)
    __radd__=__add__
    def __sub__(self,o):
        o=I(o)
        return Ball(self.lo-o.hi,self.hi-o.lo)
    def __rsub__(self,o):return I(o)-self
    def __mul__(self,o):
        if type(o)==int:
            return Ball(self.lo*o,self.hi*o) if o>=0 else Ball(self.hi*o,self.lo*o)
        o=I(o)
        a,b,c,d=self.lo,self.hi,o.lo,o.hi
        if a>=0 and c>=0:return Ball(a*c//S,-((-b*d)//S))
        vals=(a*c,a*d,b*c,b*d)
        return Ball(min(vals)//S,-((-max(vals))//S))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=I(o)
        assert o.lo>0,o
        a=o.hi if self.lo>=0 else o.lo
        b=o.lo if self.hi>=0 else o.hi
        return Ball(self.lo*S//a,-((-self.hi*S)//b))
    def __rtruediv__(self,o):return I(o)/self
    def __pow__(self,k):
        assert type(k)==int and k>=0
        if k==0:return I(1)
        if k==1:return self
        l,r=self.lo**k,self.hi**k
        den=S**(k-1)
        low=0 if k%2==0 and self.lo<=0<=self.hi else min(l,r)
        return Ball(low//den,-((-max(l,r))//den))
    def root(self):
        # only for known nonnegative quantities
        assert self.hi>=0
        a=math.isqrt(max(0,self.lo)*S)
        b=math.isqrt(self.hi*S)
        return Ball(a,b+(b*b!=self.hi*S))
    def log(self):return Ball(logarithm(self.lo)[0],logarithm(self.hi)[1])
def I(x):return x if isinstance(x,Ball) else Ball(dec(x))
def log(x):return I(x).log()
@lru_cache(140000)
def entropy_point(t):
    assert 0<=t<=S
    if t in (0,S):return I(0)
    return -Ball(t)*Ball(t).log()-Ball(S-t)*Ball(S-t).log()
def h(x):
    x=I(x)
    l,r=max(0,x.lo),min(S,x.hi)
    assert l<=r
    far,near=(l,r) if l+r<=S else (r,l)
    if 2*l<=S<=2*r:near=S//2
    return Ball(entropy_point(far).lo,entropy_point(near).hi)
def hp(x):return log(1-x)-log(x)
def chi(x):return h(I('.91')*x)/I('.91')-h(x)+x*log('.91')
def kl(x,y):return -h(x)-x*log(y)-(1-x)*log(1-y)
def req(x,threshold=0):
    assert x.lo>dec(threshold),(x,threshold)
    return x.lo
def same(x,y):assert (x-y).lo<=0<=(x-y).hi,(x,y)
def fmt(n):return '%.12g'%(n/S)
def say(*a):print('PASS',*a,flush=True)

s,a,theta,T,rho,eps,tau=map(I,'.61110 .125 .523 8.59 .016 .0000025 5.6'.split())
r=1-theta
gamma=2*s-1
A=h(a)/log(2)
L=T*gamma
B=T-1+2*s*a/gamma
Me=T+a*(1-gamma)/gamma
Mh=B-A
D0=B*(h(s*s)-h(s))+h(s*s+2*a*s*(1-s))-h(s)
Efloor,Yfloor=I('-.000276'),I('.000356')
bands=[(dec(t),I(w)) for t,w in zip('.50 .55 .59 .62 .66 .69 .708'.split(),'.20 .32 .43 .50 .75 .90 1'.split())]
menu=[(dec(t),n,I(b)) for t,n,b in [('.005',16,'.740'),('.01',8,'.724'),('.02',4,'.687'),('.04',2,'.620')]]
def split(l,u):
    m=(l+u)//2
    assert l<m<u
    return (l,m),(m,u)
def tiling(l,u,score,goal=0):
    stack=[(l,u)]
    least=10*S
    count=0
    while stack:
        x,y=stack.pop()
        v=score(Ball(x,y))
        if v>goal:
            count+=1
            least=min(least,v)
        else:
            assert y-x>10**50,(Ball(x,y),fmt(v))
            stack.extend(split(x,y))
    return count,fmt(least)
def Hn(x,n):
    return sum((1-(1-2*x)**(2*i))/(2*i*(2*i-1)) for i in range(1,n+1))
def dn(n):return sum(I(2)/(2*i-1) for i in range(1,n+1))

def scalars():
    req(I('.295')-(1-s)*log(2))
    req(I('.295')-h('.08676'))
    req(s-r*(1-s*s))
    q=I('.83')
    req(s*h(q)/q,'.330')
    req(s*h(q*q)/(q*h(q)),'1.00127')
    req(I('1.6')*(log('1.8')-log(5)/5),'.42')
    req(I('1.8').root()-I(4)/3)
    req(2-log(I(22)/3))
    req(I('.42')-I(9)/22)
    b0=8*h(a)/log(8)
    req(b0-I(8)/7)
    req(2-b0)
    same(B+1-a,Me+a)
    same(B+1+L,2*s*(Me+a))
    req(B-I('2.5')-tau,'.17755625')
    req(1+2*a-A/3)
    req(L-I('.192')*Me,'.17540719')
    say('deletion, held, receipt, low coefficient',s*h(q)/q,s*h(q*q)/(q*h(q)),b0,B-I('2.5')-tau,L-I('.192')*Me)
    t=Ball(theta.lo,dec('.523001'))
    d=(1-t)*I('.08676')*I('.91324')
    ratios=[]
    for j in range(611,914):
        m=Ball(j*S//1000,(j+1)*S//1000)
        for denom in [(1-m+d)**2*(-log(1-m)),(m-d)**2*(-log(m))]:
            ratios.append(req(2*L*t*d**2/denom,'.01653639'))
    req(I('.295')-h('.914'))
    req(s*s,'.37')
    req(hp(I('.914'))+3)
    req(3-hp(I('.37')))
    cost=2*(B+1+A)*log(2)+L*(2*log(2)+3)
    req(I('21.988')-cost)
    req(I('.0000254')-cost/2000000,'.0000144')
    say('stopped step 303 tiles x 2, min',fmt(min(ratios)),'second cut cost',cost)
    req(A-2*a)
    req(I('.544')-A)
    req(I('.57')-A*log(2)-a*log(4))
    def de(x):return (A-a)*(log(x)-log(1-x))+A*log(2)+a*log((1+(1-2*a)*x)/(2*a+(1-2*a)*x))
    u=I('.55')
    req(I('.57')-de(u))
    req(de(I('.7'))-I('.78'))
    req(I('.75')**2*2*u/(1+u)-A*(1-u)/(2*u))
    req(-(1-3*u/4)*log(1-u)-log(1+u))
    req(I('.75')*log(1-u)+(1-3*u/4)/(1-u)-1/(1+u),'.06')
    req(9*u*u+16*u-9)
    req(log(10)-3*log(2))
    req(Mh,7)
    req(Mh-I('1.5')*(A-a))
    bounds=[]
    for j in range(550,900):
        u=Ball(j*S//1000,(j+1)*S//1000)
        bounds.append(req(u*log(1-u)-I('1.5')*log(1-u*u)))
    say('count edge and displacement 350 tiles, min',fmt(min(bounds)))
    x=I('.901')
    for eta,n,b in menu:
        req(x-(I('.9')-I('.8')*Ball(eta))/(1-I('.9')*Ball(eta)))
        req(Hn(x**3,n)-b*x**3)
        # H_n decreases beyond 1/2, KL increases to the right of .901.
        def pay(q):
            u=Ball(q.hi)**3
            return (Hn(u,n)-b*u+8*tau*kl(Ball(q.lo),x)).lo
        say('mark n',n,'tiles, min',tiling(x.lo,S,pay))
    s0,w,c,ep,b,d,j,k=map(I,'.61 .192 .18 .109 .706 .1203 .331 6'.split())
    r0=I('.09')/s0
    req(s-s0)
    req(2*w*log(20)-1)
    req(2*log(20)-j*j)
    req(log(20)-r0)
    req(d**2-h(I('.999')**2)/I('.999')**2)
    x=I('.9999')
    req(b*b*w*(1+x)*(-log(1-x*x)+x*x)-2*log(2))
    def tier(q):
        t=Ball(q.hi)
        F=(((1-Ball(q.lo))/w)*((1+t)*log(1+t)+(1-t)*log(1-t))).root()
        G=h(q**2).root()
        if q.lo>=dec('.999'):return (b*G-F).lo
        return min(v.lo for v in [(1+ep)*G-F,c*(h(q)-r0*q)+G-F,(1+k)*G-j*q-k*F])
    for l,u in [('.05','.999'),('.999','.9999')]:
        say('low tier',l,u,'tiles, min',tiling(dec(l),dec(u),tier))
    y=ep/(1-b)
    req(b*(1+ep)/(1-b*b)-y)
    aa=1-1/((1+ep+b*y)**2-y*y)
    req(aa)
    req(s0-aa)
    req((1-b)*d-c*r0)
    floors=[]
    for i in range(512):
        t=Ball(i*S,(i+1)*S)*aa/512
        for z in (I(0),c*r0):
            floors.append(req((j*(s0-t)+k*t*z)/((1-t).root()+1-t)-z/(1-b),'.00618'))
    say('low tier final 512 x 2, critical mass',aa,'min',fmt(min(floors)))
    req(I('.8')*(1-I('.5')/I('.99'))*log(100),'1.01')
    edges=[x for x,_ in bands]+[dec('.99')]
    floors=[]
    for i,(x,wx) in enumerate(bands):
        for j,(y,wy) in enumerate(bands):
            # deliberately do both orderings
            stack=[((x,edges[i+1]),(y,edges[j+1]))]
            while stack:
                Xb,Yb=stack.pop()
                X,Y=Ball(*Xb),Ball(*Yb)
                p=Ball((X*Y).lo)
                if p.lo>=S//2:continue
                val=(1-wx*wy)*((1-X)*h(Y)+(1-Y)*h(X))-log(1+2*(1-2*p)*(1-p))
                if val.lo>0:floors.append(val.lo)
                elif X.hi-X.lo>=Y.hi-Y.lo:stack.extend((z,Yb) for z in split(*Xb))
                else:stack.extend((Xb,z) for z in split(*Yb))
    say('posterior rectangles both orders, nontrivial',len(floors),'min',fmt(min(floors)))

ROOT=[(dec(x),dec(y)) for x,y in [('-1.3','1.9'),('-.4','.6'),('-1.5','.3')]]
@lru_cache(None)
def grid():
    d=data('grid')
    X=[I(x) for x in d['x']]
    F=[[I(x) for x in row] for row in d['axes']]
    K=[(I(l),I(c),[I(i) for i in w],[I(i) for i in diag]) for l,c,w,diag in d['kernel']]
    assert len(X)==831 and X[0].lo>0 and X[-1].lo==S
    assert dec('.09') in [x.lo for x in X]
    assert all(x.hi<y.lo for x,y in zip(X,X[1:]))
    assert len(F)==3 and len(K)==4
    for col,(l,u) in zip(F,ROOT):
        assert len(col)==len(X) and all(l<=v.lo<=v.hi<=u for v in col)
    for (l,c,w,b),expected in zip(K,'.57 .605 .68 .78'.split()):
        assert l.lo==dec(expected) and len(w)==3 and min(i.lo for i in w)>=0
        assert len(b)==len(X) and all(-1000*S<v.lo<1000*S for v in b)
    raw=d['x']+sum(d['axes'],[])
    assert all(type(x)==str and D(x).as_tuple().exponent>=-14 for x in raw)
    for line in d['kernel']:
        assert all(dec(i)%(S//10**14)==0 for i in line[2]+line[3])
    gaps=[(X[0]*log(2)).hi,((1-X[-2])*log(2)).hi]
    for x,y in zip(X,X[1:-1]):
        gaps.append(((y-x)**2/(8*Ball(min((x*(1-x)).lo,(y*(1-y)).lo)))).hi)
    assert max(gaps)<dec('.000002107')<eps.lo
    say('grid size',len(X),'max string length, digits, max chord gap',max(map(len,raw)),max(len(D(i).as_tuple().digits) for i in raw),fmt(max(gaps)))
    return X,F,K

def phi_lower(p,ell):
    if p==S:return I(0)
    x=Ball(p)
    if p:
        v=2*x.root()/(1+x.root())
        z=x+a*(1-x)*v
        if (a*hp(z)-A*hp(v)-ell).lo>=0:
            return h(z)-(1-x)*(A*h(v)+ell*v)
    # A proposal for a global quadratic support, anywhere in (0,1).
    left,right=0.,1.
    f=p/S
    for _ in range(40):
        v=(left+right)/2
        z=f+.125*(1-f)*v
        if .125*math.log((1-z)/z)-(A.hi/S)*math.log((1-v)/v)>ell.lo/S:right=v
        else:left=v
    v=I(format((left+right)/2,'.16f'))
    assert 0<v.lo<=v.hi<S
    z=x+a*(1-x)*v
    val=h(z)-(1-x)*(A*h(v)+ell*v)
    return val-(1-x)*(a*hp(z)-A*hp(v)-ell)**2/(8*(A-a))

def kernel():
    X,F,K=grid()
    # Use new knots and integer cross-products, with no rounded chord slopes.
    U=10**14
    def pack(v):
        assert v.lo==v.hi and v.lo%(S//U)==0
        return v.lo//(S//U)
    rates=list(map(pack,X))
    axes=[list(map(pack,row)) for row in F]
    knots=[rates[0]**2*(S//U**2)]
    while knots[-1]<S//2:knots.append(min(S//2,knots[-1]*2003//2000))
    knots.extend(S-(i*i*S)//12500000 for i in range(2499,-1,-1))
    assert knots[-1]==S and all(l<r for l,r in zip(knots,knots[1:]))
    base=[Mh*h(Ball(t)) for t in knots]
    maxdigits=[0,0]
    for ell,c,w,b in K:
        req(phi_lower(0,ell)-c)
        w=list(map(pack,w))
        b=list(map(pack,b))
        y=[]
        for t,hh in zip(knots,base):
            y.append((hh+phi_lower(t,ell)-c).lo) # no chord at zero needed
        least=S
        count=0
        for i,xi in enumerate(rates):
            for j in range(i+1):
                p=xi*rates[j]
                z=p*(S//U**2)
                k=min(bisect_right(knots,z)-1,len(knots)-2)
                l,u=knots[k:k+2]
                assert l<=z<=u
                a1,a2,a3=(f[i]-f[j] for f in axes)
                maxdigits[0]=max(maxdigits[0],p)
                maxdigits[1]=max(maxdigits[1],abs(a1),abs(a2),abs(a3))
                # chord = numerator / ((u-l)*S), RHS scaled by U^3.
                numerator=(u-z)*y[k]+(z-l)*y[k+1]
                rhs=(b[i]+b[j])*U**2+w[0]*a1*a1+w[1]*a2*a2+w[2]*a3*a3
                den=(u-l)*z
                gap=(2*numerator*U**3-rhs*den)*S//(den*U**3)
                assert gap>0,(i,j,ell,fmt(gap))
                least=min(least,gap)
                count+=1
        assert count==345696
        say('kernel',fmt(ell.lo),'knots',len(knots),'pairs',count,'min',fmt(least))
    lengths=[len(str(v)) for v in maxdigits]
    assert lengths[0]<=29 and lengths[1]<=15
    say('exact grid products and axis differences, maximum scaled digits',lengths)

def weights(ints):
    assert sum(ints)>0 and all(type(i)==int and i>=0 for i in ints)
    return [I(i)/sum(ints) for i in ints]
def linear(coeff,v):
    assert len(coeff)==len(v)
    return sum((w*x for w,x in zip(coeff,v) if w.hi),I(0))
def leaves(tree,box,local):
    if tree[0]=='Z':
        assert not local and len(tree)==2 and len(box)==2
        yield from leaves(tree[1],box+[(-2*S,2*S)],False)
    elif type(tree[0])==int:
        j=tree[0]
        assert 0<=j<len(box) and len(tree)==(3 if local else 4)
        l,u=box[j]
        mid=(l+u)//2 if local else dec(tree[1])
        assert l<mid<u
        for cut,child in zip([(l,mid),(mid,u)],tree[-2:]):
            yield from leaves(child,box[:j]+[cut]+box[j+1:],local)
    else:
        assert type(tree[0])==list and len(tree)==(3 if local else 2)
        yield tree,box

@lru_cache(None)
def channel(ys,ts):
    y,t=I(ys),I(ts)
    assert 0<y.lo<s.lo and t.lo>0
    z=theta*s+r*y
    k=hp(y)-hp(z)
    alpha=theta*(hp(z)-hp(s))
    delta=theta/(2*r*L)
    req(k)
    req(h('.37')-k*I('.37')-t*t)
    req(t*t-I('.09')*delta)
    v=(t*t-I('.09')*delta).root()
    ct=h(z)-theta*h(s)-r*h(y)-alpha*s+r*k*y
    values=[]
    for x in grid()[0]:
        F=h(x*x)-k*x*x
        def arm(q):
            if x.lo*x.lo*2>S*S and (F-q*q).hi<0:return F+q*q
            assert F.lo>=0
            return 2*q*F.root()
        lower=min(arm(t).lo,(arm(v)+delta*x).lo)
        values.append(L*Ball(lower)/x)
    return L*(ct/r-t*t),L*alpha/r,values

def local():
    X,axes,K=grid()
    U=[h(x)/x for x in X]
    feats=[chi(x)/x-I('.103')-eps/s for x in X]
    mass=[s/x-1 for x in X]
    floors=[]
    for name,want in [('10',70),('11',73),('00',91),('01',79)]:
        early,flag=map(int,name)
        H=Efloor if early else Yfloor
        beta=B+1-2*A+(rho if early else L)
        ce=I('.295' if flag else '.33')-eps
        n=0
        margin=S
        deriv=-100*S
        for (dual,kw,cw),box in leaves(data('tree'+name),ROOT,True):
            n+=1
            assert len(dual)==8+flag and all(type(i)==int and i>=0 for i in dual)
            assert len(kw)==4 and bool(cw)==(not early)
            lm=[I(i)/10**12 for i in dual]
            u,v=lm[:2]
            fe=lm[2] if flag else I(0)
            mix=weights(kw)
            slope=2*(linear(mix,[row[0] for row in K])-A*log(2))
            C=linear(mix,[row[1] for row in K])-H-beta*eps+v*ce
            P=slope
            if early:
                C+=I('.045')-D0
                v0=[-I('.5') if x.lo<=dec('.09') else -I('.045')/x for x in X]
            else:
                C+=theta*D0/r
                w=weights([amt for y,t,amt in cw])
                rows=[channel(y,t) for y,t,_ in cw]
                C+=linear(w,[c for c,b,f in rows])
                P+=linear(w,[b for c,b,f in rows])
                v0=[linear(w,col) for col in zip(*(f for c,b,f in rows))]
            top=max((2*C).hi,(2*C/s).hi)+P.hi
            if early:top+=(rho*(2*log(2)/s-hp(I('.914')))-(beta+v)*(I('.295')-eps)).hi
            else:top+=max((f-(beta+v-4)*h0).hi for f,h0 in zip(v0,U))-(4*(I('.295')-eps)).lo
            assert top<0,(name,n,top)
            deriv=max(deriv,top)
            # Expand the variance terms by mixing each of their three prices once.
            prices=[linear(mix,[row[2][j] for row in K]) for j in range(3)]
            constant=C+s*P+s*s*(-slope)+(rho*h(s) if early else I(0))
            for i,x in enumerate(X):
                diag=linear(mix,[row[3][i] for row in K])
                line=constant+s*s*diag+s*(v0[i]-(beta+v)*U[i])+u*mass[i]+fe*feats[i]
                for j,((l,h0),price) in enumerate(zip(box,prices)):
                    low,high=lm[2+flag+2*j:4+flag+2*j]
                    lowgap=axes[j][i]-Ball(l)
                    highgap=Ball(h0)-axes[j][i]
                    line-=low*lowgap+high*highgap+s*s*price*lowgap*highgap
                assert line.lo>0,(name,n,i,line)
                margin=min(margin,line.lo)
        assert n==want
        say('local',name,'leaves',n,'tests',n*len(X),'min',fmt(margin),'derivative upper',fmt(deriv))
        floors.append(margin)
    floor=theta*Efloor+r*Yfloor
    req(floor,'.0000254')
    assert floor.lo==floor.hi==dec('.000025464')
    say('integrated target (strictly cleared)',floor,'different channels',channel.cache_info().currsize)

# Exterior. Cancel all x log x terms before interval evaluation.
def plog(x):
    if x.lo==x.hi==0:return I(0)
    if x.lo<=0:
        assert 0<=x.hi<=S
        return Ball(-S,0) if x.hi>S//3 else Ball((Ball(x.hi)*log(Ball(x.hi))).lo,0)
    return x*log(x)
def deficit(x,y):return plog(1-x*y)-x*plog(1-y)-y*plog(1-x)
Y1,Y2=I('.94'),I('.76')
F1,F2=deficit(Y1,Y1).root(),deficit(Y2,Y2).root()
Norm=(2-2*deficit(Y1,Y2)/(F1*F2)).root()
req(Norm)
def proj(v1,v2):return (v1/F1-v2/F2)/Norm
@lru_cache(100000)
def bracket(t):
    x=Ball(t)
    return plog(1+x)+plog(1-x)
@lru_cache(95000)
def basis(l,u):
    x=Ball(l,u)
    hh=h(x)
    gg=h(x**2).root()
    j=((1-x)*hh).root()
    f=((1-x)*Ball(max(0,bracket(l).lo),bracket(u).hi)).root()
    z=I('.055')*f+proj(deficit(x,Y1),deficit(x,Y2))
    bound=(I('1.055')*f).hi
    z=Ball(max(z.lo,-bound),min(z.hi,bound))
    R=Ball(0,(I('1.055')**2*f).hi)
    if f.lo>0:
        alt=z**2/f
        R=Ball(max(0,alt.lo),min(R.hi,alt.hi))
    return (I(1),x,hh,f,gg,j,z,R,chi(x))
@lru_cache(65000)
def derivs(l,u):
    _,x,hh,f,g,j,z,_,_=basis(l,u)
    if l<=0 or u>=S or min(f.lo,g.lo,j.lo)<=0:return None
    df=((1-x)*(log(1+x)-log(1-x))-Ball(bracket(l).lo,bracket(u).hi))/(2*f)
    def dxy(y):return y*(log(1-x)-log(1-x*y))-plog(1-y)
    dz=I('.055')*df+proj(dxy(Y1),dxy(Y2))
    dr=(z/f)*(2*dz-(z/f)*df)
    return (I(0),I(1),hp(x),df,x*hp(x*x)/g,((1-x)*hp(x)-hh)/(2*j),dz,dr,log(1-I('.91')*x)-log(1-x))
@lru_cache(None)
def crossing(b,d):
    if b>=d:return 0
    # Different dyadic partition. The root location need never be trusted.
    l,u=0,S
    for _ in range(60):
        m=(l+u)//2
        x=Ball(m)
        if (Ball(d)**2*x-2*Ball(d-b)*h(x*x).root()).lo>0:u=m
        else:l=m
    return l
def unit(n):
    assert type(n)==int and n>=0
    return I(n)/10**12

def plane(row,box,flag):
    dual,supports=row
    assert len(dual)==4+2*len(box)+flag
    mu=list(map(unit,dual))
    (fl,fr),(ql,qr)=box[:2]
    # constant part and pointwise terms from constraints and square secants
    c=[I(0) for _ in range(9)]
    def add_interval(axis,l,u,dn,up):
        c[0]+=dn*l-up*u
        c[axis]+=up-dn
    def secant(axis,l,u):
        c[0]+=Me*l*u
        c[axis]-=Me*(l+u)
    c[1]=I('.18')*(Me+a)
    c[0]=-c[1]*s
    add_interval(1,s,I(1),*mu[:2])
    add_interval(2,I('.09'),I('.330' if flag else '.295'),*mu[2:4])
    add_interval(3,Ball(fl),Ball(fr),*mu[4:6])
    secant(3,Ball(fl),Ball(fr))
    c[0]+=Ball(ql)*mu[6]-Ball(qr)*mu[7]
    if len(box)==3:
        l,u=map(Ball,box[2])
        add_interval(6,l,u,*mu[8:10])
        secant(6,l,u)
        c[7]+=Me*Ball(fl)
    if flag:
        c[8]-=mu[-1]
        c[1]+=I('.103')*mu[-1]
    spend={k:I(0) for k in 'mgj'}
    cuts={0,S,dec('.02'),dec('.9'),*(x for x,y in bands),*(e for e,n,b in menu)}
    gates=[]
    marks=[]
    for tag,*pars,w in supports:
        w=unit(w)*I('.9999999')
        spend[tag]+=w
        if tag=='g':
            _,b,d=map(unit,pars)
            t=crossing(b.lo,d.lo)
            assert 0<=t<=S
            cuts.add(t)
            c[0]-=w*(b*b+d*d)
            c[4]+=2*w*d
            gates.append((t,w*d*d,2*w*(b-d)))
        elif tag=='j':
            rv,=map(unit,pars)
            c[0]-=2*w*rv*rv
            c[5]+=4*w*rv
        else:
            assert tag=='m'
            idx,v=map(unit,pars)
            assert idx.lo==idx.hi and idx.lo%S==0 and 0<=idx.lo<4*S
            e,n,b=menu[idx.lo//S]
            cl=Ball(max(0,ql-e) if e>dec('.02') else ql)
            cr=Ball(min(S,qr+dec('.02')) if e<dec('.02') else qr)
            k=w*b*cl**3/(1-s*s)**2
            c[0]-=2*k*v**3
            marks.append((e,3*k*v*v,w*dn(n)*cr/4))
    for k,budget in zip('gjm',(L,a,I(1))):
        assert spend[k].hi<=budget.lo,(k,spend,budget)
    def coeff(x):
        z=c.copy()
        z[5]*=Ball(max((w.lo for t,w in bands if x>=t),default=0))
        if dec('.02')<x<=dec('.9'):z[1]+=mu[7]-mu[6]
        for t,extra,change in gates:
            if x>t:
                z[1]+=extra
                z[4]+=change
        for t,k,d in marks:
            if x<=t:
                z[0]+=k
                z[1]-=k+d
        return z
    return sorted(cuts),coeff

def exterior():
    goal=dec('.000001')
    for flag,want in enumerate((45,144)):
        worst=10*S
        stats=Counter()
        for row,box in leaves(data('ext'+str(flag)),[(0,S)]*2,False):
            stats['leaves']+=1
            stats['projected']+=int(len(box)==3)
            cuts,coeff=plane(row,box,flag)
            for x in cuts:
                v=linear(coeff(x),basis(x,x))
                assert v.lo>goal,(flag,box,x,v)
                worst=min(worst,v.lo)
                stats['points']+=1
            for left,right in zip(cuts,cuts[1:]):
                mid=(left+right)//2
                assert left<mid<right
                line=coeff(mid)
                todo=[(left,right)]
                while todo:
                    l,u=todo.pop()
                    m=(l+u)//2
                    v=linear(line,basis(l,u)).lo
                    method='direct'
                    if v<=goal and l>0 and u<S:
                        d=derivs(l,u)
                        if d:
                            slope=linear(line,d)
                            if slope.lo>=0 or slope.hi<=0:
                                t=l if slope.lo>=0 else u
                                v=linear(line,basis(t,t)).lo
                                method='monotone'
                            else:
                                v=(linear(line,basis(m,m))+Ball(l-m,u-m)*slope).lo
                                method='centered'
                    if v>goal:
                        worst=min(worst,v)
                        stats[method]+=1
                    else:
                        assert u-l>10**50,(flag,box,fmt(l),fmt(u),fmt(v))
                        todo.extend(split(l,u))
        assert stats['leaves']==want
        say('ext'+str(flag),dict(stats),'min',fmt(worst))

# Diagnostics below are separate from the proofs above.
def dH(x):
    if not x or x==1:return D(0)
    return -x*x.ln()-(1-x)*(1-x).ln()
def dHp(x):return ((1-x)/x).ln()
def relative(x,y):return abs(x-y)/max(D(1),abs(x),abs(y))
def difference(fun,x):
    step=D('1e-13')*x*(1-x)
    values=[fun(x+i*step) for i in (-2,-1,1,2)]
    return [(u-8*v+8*w-t)/(12*step) for u,v,w,t in zip(*values)]
def derivatives():
    with localcontext() as ctx:
        ctx.prec=145
        a1,a2=D('.94'),D('.76')
        def deficit0(x,y):return x*dH(y)+y*dH(x)-dH(x*y)
        f1,f2=(deficit0(v,v).sqrt() for v in (a1,a2))
        norm=(2-2*deficit0(a1,a2)/(f1*f2)).sqrt()
        aa,bb,cc=D('.055'),D('.91'),D(1)
        def values(x):
            hx=dH(x)
            g2=dH(x*x)
            f=(2*x*hx-g2).sqrt()
            z=aa*f+(deficit0(x,a1)/f1-deficit0(x,a2)/f2)/norm
            return cc,x,hx,f,g2.sqrt(),((1-x)*hx).sqrt(),z,z*z/f if f else D(0),dH(bb*x)/bb-hx+x*bb.ln()
        def analytic(x):
            _,_,hx,f,g,j,z,_,_=values(x)
            def comp(y):return dH(y)+y*(dHp(x)-dHp(x*y))
            df=(hx+x*(x/(1+x)).ln())/f
            dz=aa*df+(comp(a1)/f1-comp(a2)/f2)/norm
            return D(0),cc,dHp(x),df,x*dHp(x*x)/g,((1-x)*dHp(x)-hx)/(2*j),dz,2*z*dz/f-(z/f)**2*df,((1-bb*x)/(1-x)).ln()
        gridx={D(i)/2048 for i in range(1,2048)}
        gridx.update(D(i)/S for i,w in bands+[(v,0) for v,n,b in menu])
        gridx.update(D(i) for i in ('.09','.295','.33','.9','.99999','.9999','.999','.94','.76'))
        for i in range(1,19):gridx.update([D(10)**(-i),1-D(10)**(-i)])
        worst=[D(0)]*9
        for x in sorted(gridx):
            t=int(x*S)
            for i,(p,q,iv) in enumerate(zip(analytic(x),difference(values,x),derivs(t,t))):
                assert D(iv.lo)<=p*S<=D(iv.hi),(x,i,iv,p)
                worst[i]=max(worst[i],relative(p,q))
        assert max(worst)<D('1e-40'),worst
        say('nine slopes checked against 145-digit 5-point differences and independent enclosures',len(gridx),'points, max scaled error by column',[format(i,'.2E') for i in worst])
        c=aa+(-(1-a1)*(1-a1).ln()/f1+(1-a2)*(1-a2).ln()/f2)/norm
        for x,finite,signs in [(D(0),{0:0,1:1,3:1,6:c,7:c*c,8:0},{2:1,4:1,5:1}),
                               (D(1),{0:0,1:1},{2:-1,3:-1,4:-1,5:-1,6:-1,7:-1,8:1})]:
            for v,w in zip(values(x),basis(int(x*S),int(x*S))):
                assert D(w.lo)<=v*S<=D(w.hi)
            last={k:0 for k in signs}
            for j in [8,16,24,32]:
                step=(1-2*x)*D(10)**(-j)
                slopes=[(xx-yy)/step for xx,yy in zip(values(x+step),values(x))]
                for k,sign in signs.items():
                    assert slopes[k]*sign>last[k],(x,j,k,slopes[k],last[k])
                    last[k]=slopes[k]*sign
            for k,v in finite.items():assert relative(slopes[k],D(v))<D('1e-25'),(x,k,slopes[k],v)
        say('one-sided slopes at 0 and 1, finite limits or growth with correct sign')
        count=0
        worst=D(0)
        for t,m,frac in itertools.product(map(D,['.523','.523001']),map(D,['.61110','.68','.8','.9','.91324']),map(D,['0','.13','.6','1'])):
            r=1-t
            shift=r*(D('.08676')*D('.91324')*(1-frac)+frac*m*(1-m))
            ap=t*m/(m-shift)
            bp=t*(1-m)/(1-m+shift)
            aa0=(1-bp)/(ap-bp)
            bb0=r/t
            assert aa0>1+bb0
            def opt(q):
                z=aa0+bb0+q
                return 2*aa0*q/(z+(z*z-4*(1+bb0)*aa0*q).sqrt())
            def div(q):
                xi=opt(q)
                p=[r,t*q,t*(1-q)]
                b=[1-ap*xi-bp*(1-xi),ap*xi,bp*(1-xi)]
                return sum(x*(x/y).ln() for x,y in zip(p,b) if x)
            assert abs(div(m))<D('1e-135') and abs(difference(lambda y:[div(y)],m)[0])<D('1e-45')
            for q in [D(i)/40 for i in range(1,40)]+[D('1e-12'),1-D('1e-12'),m]:
                xi=opt(q)
                assert abs(xi+bb0*xi*(1-xi)/(aa0-xi)-q)<D('1e-135')
                formula=bb0*xi*(1-xi)/((aa0-xi)**2-r*aa0*(aa0-1))
                step=q*(1-q)*D('1e-16')
                vals=[div(q+i*step) for i in [-2,-1,0,1,2]]
                estimate=(-vals[0]+16*vals[1]-30*vals[2]+16*vals[3]-vals[4])/(12*step**2)
                worst=max(worst,abs(estimate*q*(1-q)/t-formula)/formula)
                assert div(q)>=t*D('.016')/D('1.908698')*(-dH(q)-q*m.ln()-(1-q)*(1-m).ln())-D('1e-128')
                count+=1
        assert worst<D('1e-50'),worst
        say('stopped F second difference',count,'points, maximum relative error',format(worst,'.3E'))

def attacks():
    import numpy as np
    from scipy.special import entr, xlogy
    from scipy.optimize import brentq
    rng=np.random.default_rng(38890)
    def H(x):
        z=np.clip(x,0.,1.)
        return entr(z)+entr(1-z)
    def Chi(x):return H(.91*x)/.91-H(x)+x*np.log(.91)
    def check(label,res,tol=3e-12):
        res=np.asarray(res)
        i=res.argmin()
        assert np.isfinite(res).all() and res.flat[i]>=-tol,(label,i,res.flat[i])
        say(label,'n',res.size,'min %.9g'%res.flat[i])
    def prob(n,k):
        return np.vstack([rng.dirichlet(np.full(k,a0),n) for a0 in [.025,.2,1.,20.,10000.]])
    def step(x):
        return np.select([x>=y/S for y,w in bands[::-1]],[w.lo/S for y,w in bands[::-1]],default=0.)
    edge=np.unique(np.r_[0.,1.,1e-15,1e-12,1e-9,.005,.01,.02,.04,.05,.09,.103,.295,.33,.5,.708,.9,.901,.999,.9999,.99999,1-1e-12,
                          np.array([y/S for y,w in bands]),np.arange(1,100)*.01])
    near=np.unique(np.clip(np.r_[edge-1e-12,edge,edge+1e-12],0,1))
    unity=np.linspace(0,1,1001)
    t=np.unique(np.r_[np.linspace(.125,1,20001),1-np.geomspace(1e-15,.5,1000)])
    law=np.vstack([np.eye(8),np.ones(8)/8,np.column_stack([t]+[(1-t)/7]*7),prob(15000,8)])
    D8=np.log(8)-entr(law).sum(axis=1)
    binary=8*H(.125)-H(law).sum(axis=1)
    check('8-point held including one-heavy curve',8*H(.125)*D8/np.log(8)-binary)
    q=np.unique(np.r_[near,unity])
    # p=0,1 has no possible displacement. Test the normalized tangent gap inside.
    p=q[(q>0)&(q<1),None]
    z=q[None,:]
    divergence=xlogy(z,z/p)+xlogy(1-z,(1-z)/(1-p))
    rem=divergence+np.log1p(-p)*(1-np.sqrt(z/p))**2
    check('count displacement (scaled), p interior incl z=0,1',rem)
    # Dense triangular mesh, including the worst possible w and both tail cases.
    x=q[:,None]
    v=(1-x)*q[None,:]
    inc=np.maximum(0,H(x+v)-H(x))
    power=np.zeros_like(q)
    d=0
    for n in range(1,17):
        power+=(1-(1-2*q)**(2*n))/(2*n*(2*n-1))
        d+=2/(2*n-1)
        if n in (2,4,8,16):
            check('eq13 n='+str(n),inc-((1-x)*power-d*x))
    # Arbitrary random observation channels, including nearly deterministic ones.
    def posterior(x,y,ch):
        Q=np.c_[x*y,x*(1-y),(1-x)*y,(1-x)*(1-y)]
        joint=Q[:,:,None]*ch
        masses=joint.sum(axis=1)
        post=joint/np.where(masses[:,None,:]>0,masses[:,None,:],1)
        v0,v1,v2,_=post.transpose(1,0,2)
        lhs=(masses*(np.minimum(H(v0),H(v0+v1))+np.minimum(H(v0),H(v0+v2)))).sum(axis=1)
        info=entr(Q).sum(axis=1)-(masses*entr(post).sum(axis=1)).sum(axis=1)
        j=lambda x:step(x)*np.sqrt((1-x)*H(x))
        return lhs+3*info-(x*H(y)+y*H(x)+2*j(x)*j(y))
    laws=prob(20000,4)
    x,y=rng.choice(near,size=(2,len(laws)))
    x[::2],y[::2]=rng.uniform(.49,1,size=(2,len(x[::2])))
    channels=np.stack([laws[rng.permutation(len(laws))] for _ in range(4)],axis=1)
    check('eq11 Bayes-plausible randomized posteriors',posterior(x,y,channels))
    pts=np.array([0,1e-12,.02,.09,.4999999999,.50,.55,.59,.62,.66,.69,.708,.8,.9,.99,.99999,1-1e-12,1.])
    x,y=np.meshgrid(pts,pts)
    ch=np.eye(4)[np.array(list(itertools.product(range(4),repeat=4)))]
    check('eq11 deterministic state channels',posterior(np.repeat(x.ravel(),256),np.repeat(y.ravel(),256),np.tile(ch,(x.size,1,1))))
    # Independent numerical check of the disjoint-extra-events argument.
    masses=prob(3000,9)
    base=masses[:,0]
    extras=masses[:,1:]
    sumh=H(base[:,None]+extras).sum(axis=1)
    check('8 orientation increments',sumh-6*H(base)-H(base+extras[:,:4].sum(axis=1))-H(base+extras[:,4:].sum(axis=1)))
    th,rr,price=.523,.477,1.908698
    delta=.5*th/(rr*price)
    params=sorted(set((float(y),float(t)) for name in ('00','01') for (_,_,cw),_ in leaves(data('tree'+name),ROOT,True) for y,t,w in cw))
    # Integrate continuous densities on disjoint bands with Gauss-Legendre quadrature.
    nodes,gw=np.polynomial.legendre.leggauss(64)
    cases=[]
    for k in (2,3):
        p=prob(1500,k)
        x=rng.choice(near,size=p.shape)
        x[::2]=rng.random(x[::2].shape)
        cases.append((x,p))
    parts=[]
    for l,u in [(0,1),(0,.09),(.89,1),(.499,.708),(.02,.9),(0,1e-9),(1-1e-7,1),(.4,.6)]:
        parts.append((l+(nodes+1)*(u-l)/2,gw/2))
    for b in [.01,.1,.48,.9,.9999]:
        parts.append((np.r_[parts[1][0][:32],parts[2][0][32:]],np.r_[gw[:32]*b,gw[32:]*(1-b)]))
    cases.append(tuple(map(np.stack,zip(*parts))))
    results=[]
    for y,t in params:
        mix=th*.6111+rr*y
        k=math.log((1-y)*mix/(y*(1-mix)))
        v=math.sqrt(t*t-.09*delta)
        F=lambda x:H(x)-k*x
        zt,zv=[math.sqrt(brentq(lambda z:F(z)-c*c,.37,1,xtol=1e-15)) for c in (t,v)]
        def margin(x,w):
            m=(x*w).sum(axis=1)
            xx=x**2
            U=np.einsum('ni,nij,nj->n',w,H(x[:,:,None]*x[:,None,:]),w)
            arm=lambda z,c:np.where(x<=z,2*c*np.sqrt(np.maximum(0,F(xx))),F(xx)+c*c)
            J=np.minimum(arm(zt,t),arm(zv,v)+delta*x)
            return U-k*m*m-delta*np.maximum(.09-m,0)+t*t-(J*w).sum(axis=1)
        for x,w in cases:results.append(margin(x,w))
        # Exact crossing locations, tiny perturbations, and the hinge mean.
        xx=np.unique(np.r_[pts,zt+np.array([-1e-12,0,1e-12]),zv+np.array([-1e-12,0,1e-12])])
        x,y0=np.meshgrid(xx,xx)
        x=x.ravel()
        y0=y0.ravel()
        for w in [np.full(len(x),.5),np.clip((.09-y0)/np.where(x==y0,1,x-y0),0,1)]:
            results.append(margin(np.c_[x,y0],np.c_[w,1-w]))
    check('eq6 2/3-atom, continuous quadrature, crossings and hinge, %d channels'%len(params),np.concatenate(results))
    # Include laws close to every switch. Two-point boundary roots and partial disclosure.
    s0=.6111
    laws=[]
    for ce in [.09,.295,.330]:
        root=brentq(lambda x:s0*H(x)/x-ce,s0,1)
        for x in root+np.array([-1e-10,-1e-13,0,1e-13,1e-10]):
            laws.append(([0,x],[1-s0/x,s0/x]))
    root=brentq(lambda mass:(mass*Chi(.78)/.78+(s0-mass)*Chi(.92)/.92)/s0-.103,0,s0)
    for m1 in root+np.array([-1e-9,-1e-12,0,1e-12,1e-9]):
        b,c=m1/.78,(s0-m1)/.92
        laws.append(([0,.78,.92],[1-b-c,b,c]))
    for x in near:
        laws.append(([0,x,1],[(1-s0)*x,min(s0,1-s0),s0-(1-s0)*x]))
    laws.extend([([1],[1]),([0,1],[1-s0,s0]),([.6111],[1])])
    # Square-root projection via the original entropy deficit formula.
    def deficit0(x,y):return x*H(y)+y*H(x)-H(x*y)
    f1,f2=[np.sqrt(deficit0(z,z)) for z in (.94,.76)]
    norm=np.sqrt(2-2*deficit0(.94,.76)/(f1*f2))
    def test_laws(x,w):
        assert np.max(abs(w.sum(axis=1)-1))<1e-12
        m=(x*w).sum(axis=1)
        e=(H(x)*w).sum(axis=1)
        psi=(Chi(x)*w).sum(axis=1)/m
        xy=x[:,:,None]*x[:,None,:]
        U=np.einsum('ni,nij,nj->n',w,H(xy),w)
        De=2*m*e-U
        f=np.sqrt(np.maximum(0,deficit0(x,x)))
        z=.055*f+(deficit0(x,.94)/f1-deficit0(x,.76)/f2)/norm
        R=z*z/np.where(f>0,f,1)
        F=(f*w).sum(axis=1)
        proj=F*F-F*(R*w).sum(axis=1)+(z*w).sum(axis=1)**2
        check('projection bound',proj-De)
        check('deficit nonnegative',De)
        check('bound on |z|',1.055*f-abs(z))
        G=np.sqrt(H(x*x))
        P=(G*w).sum(axis=1)**2
        for t in np.unique(np.r_[0,.02,.09,.5,.62,.708,.76,.8,.9,.94,.99,.999,.9999,.99999,1]):
            plus=x>t
            g1=(w*G*plus).sum(axis=1)
            g2=(w*G*~plus).sum(axis=1)
            den=1-(w*x*plus).sum(axis=1)
            gate=g1*g1+g2*g2/np.where(den>0,den,1)
            P=np.maximum(P,gate)
        check('common gate vs independent product',U-P)
        low=(m>=s0-1e-14)&(e<=.09+1e-14)
        if low.any():check('low tier .192 P',(.192*P-De)[low])
        mark=np.zeros_like(m)
        for ep,n,bb in menu:
            eta=ep/S
            A0=(w*(1-x)*(x<=eta)).sum(axis=1)
            C0=(w*x*(x>eta)*(x<=.9)).sum(axis=1)
            D0=(w*x*(x<=eta)).sum(axis=1)
            mark=np.maximum(mark,(bb.lo/S)*(A0*C0)**3/(1-s0*s0)**2-(dn(n).lo/S)*D0*C0/4)
        jj=2*((w*step(x)*np.sqrt((1-x)*H(x))).sum(axis=1))**2
        ext=(Me.lo/S+.125)*2*(m-s0)*e+price*P-(Me.lo/S)*De+.125*jj+mark
        keep=(m>=s0-1e-14)&(e>=.09-1e-14)&((e<=.295+1e-14)|((e<=.33+1e-14)&(psi>=.103-1e-14)))
        if keep.any():check('deleted site score with sampled gates',ext[keep])
        live=(m>=s0-1e-14)&(e<=.33+1e-14)
        if live.any():check('nonemptiness range', (U-e)[live])
        # Two Jensen steps tested by inversion of the entropy fit.
        left=np.zeros(len(m))
        right=np.ones(len(m))
        for i in range(58):
            mid=(left+right)/2
            take=H(mid)>mid*e/m
            left=np.where(take,mid,left)
            right=np.where(take,right,mid)
        q=(left+right)/2
        check('product fit',U-(m/q)**2*H(q*q))
        # Random coarsening of an atom law into two groups.
        mask=rng.random(w.shape)<.5
        ec=pc=0
        for c in [mask,~mask]:
            t=(w*c).sum(axis=1)
            v=(w*x*c).sum(axis=1)/np.where(t>0,t,1)
            ec+=t*H(v)
            pc+=t*Chi(v)
        check('entropy under coarsening',ec-e)
        check('feature numerator under coarsening',psi*m-pc)
    def pad(z):return list(z)+[0.]*(6-len(z))
    px,pw=[np.array(list(map(pad,z))) for z in zip(*laws)]
    w=prob(7000,6)
    x=rng.choice(near,size=w.shape)
    x[::2]=rng.random(x[::2].shape)
    x[:,-1]=1
    # Keep the marginal away from 0 even for extreme weights.
    ix=(x*w).sum(axis=1)>.05
    test_laws(np.vstack([px,x[ix]]),np.vstack([pw,w[ix]]))
    say('switch laws',len(laws),'feature boundary bx',root)
    u=np.unique(np.r_[np.linspace(.8,.99999,20001),1-np.geomspace(1e-14,.1,2000)])
    v=1-u
    J=-np.log(v)
    J2=J-np.log1p(u)
    K=np.log1p(u)-v*J
    check('R derivative after dividing by v',(-2*np.log(u)*K-v*v*J*J2/u)/v)
    check('fit envelope slack',9/22-v*J*J2)

def verify_inputs():
    manifest=(SRC/'SHA256SUMS').read_bytes()
    assert hashlib.sha256(manifest).hexdigest()=='8ed81b818036bd9dc7f0cc4f4c782bc2cfee140040115c1babe8b6d1cae30eb7'
    files={}
    for row in manifest.decode().splitlines():
        digest,name=row.split()
        if not (SRC/name).resolve().is_relative_to(SRC): raise ValueError(name)
        buf=(SRC/name).read_bytes()
        assert digest==hashlib.sha256(buf).hexdigest(),name
        if "/" not in name:
            files[name]=buf
    return files

def directed_probe():
    # Candidate code runs here as a device under test only, with its own context.
    import types
    files=verify_inputs()
    with localcontext() as ctx:
        module=types.ModuleType('device')
        exec(compile(files['directed.py'],'device/directed.py','exec'),module.__dict__)
        Q=module.I
        assert ctx.prec==50
        tiny=D('1e-1000')
        rng=random.Random(38890)
        samples=[D(z) for z in ['0','1','-1','1e-25','.5','.91','1e-60','1e-200','-1e-25','-1e-65','1e150','-1e150','1e-1000','0.'+'9'*75]]
        samples.extend(D(i) for i in data('grid')['x'][::8])
        samples.extend(D(rng.randrange(-10**52,10**52)).scaleb(-50) for _ in range(250))
        tested=0
        def contains(bound,*refs):
            nonlocal tested
            for ref in refs:
                assert bound.l<=ref<=bound.u,(bound,ref)
                tested+=1
        def truth(f,*args):
            with localcontext() as c:
                c.prec=185
                return f(*args)
        for v in samples:
            p=Q(v)
            assert p.l==p.u==v
            if v>=0:contains(p.root(),truth(D.sqrt,v))
            if v>0:
                contains(p.log(),truth(D.ln,v))
                contains(p.inv(),truth(lambda t:1/t,v))
            if 0<=v<=1:
                if v<tiny*10 or (0<v<D('1e-160')):
                    # high working precision so 1-v can be distinguished
                    with localcontext() as z:
                        z.prec=1250
                        ref=dH(v)
                else:ref=truth(dH,v)
                contains(module.hp(v),ref)
                if 0<v<1:contains(module.dh(p),truth(dHp,v))
            for w in rng.sample(samples,6):
                q=Q(w)
                contains(p+q,truth(D.__add__,v,w))
                contains(p-q,truth(D.__sub__,v,w))
                contains(p*q,truth(D.__mul__,v,w))
                if w>0:contains(p/q,truth(D.__truediv__,v,w))
                l,u=sorted([v,w])
                box=Q(l,u)
                contains(-box,l.copy_negate(),u.copy_negate())
                for k in (0,1,2,3,8):
                    out=box**k
                    for t in (l,u):contains(out,truth(lambda x:D(1) if k==0 else x**k,t))
                    if l<=0<=u and k:contains(out,0)
                if 0<=l<=u<=1 and l>=D('1e-120'):
                    contains(module.h(box),truth(dH,l),truth(dH,u))
                    if l<=D('.5')<=u:contains(module.h(box),truth(dH,D('.5')))
        for bad in [lambda:Q(.25),lambda:Q(0).inv(),lambda:Q(-1).root(),lambda:Q(0).log(),lambda:Q(1,0)]:
            try:bad()
            except AssertionError:continue
            raise AssertionError('invalid input accepted')
        say('directed.py isolated probes',tested,'enclosures + 5 rejected domains')
    # Test the integer log table against a separate high precision Decimal routine.
    with localcontext() as ctx:
        ctx.prec=130
        for z in [1,S-1,S,S+1,10**142]+[rng.randint(1,S*2**rng.randrange(100)) for _ in range(3000)]:
            lo,hi=logarithm(z)
            assert lo<=(D(z)/S).ln()*S<=hi
    say('integer logarithm cross-check',3005)

def replay():
    # Independent tests do not call these programs. Replay selected source copies
    # separately, from a temporary child of Phase 17. Never run upstream run.sh.
    import tempfile,subprocess
    files=verify_inputs()
    with tempfile.TemporaryDirectory(dir=Path(__file__).resolve().parent) as dest:
        for name,buf in files.items():
            if name.endswith(('.py','.json')):(Path(dest)/name).write_bytes(buf)
        for name in ('scalar','kernel','local','exterior','finite','attacks','ceiling'):
            proc=subprocess.run([sys.executable,'-B','-u',name+'.py'],cwd=dest,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if proc.returncode:
                print(proc.stdout)
                proc.check_returncode()
            lines=proc.stdout.splitlines()
            for l in lines:
                if l.startswith(('kernel PASS','LOCAL PASS','EXTERIOR PASS','comparison upper','partial m','3 Counter','4 Counter')):
                    print('  source',l)
            if name=='attacks':assert any('score [-0.00120084562' in l for l in lines)
            say('isolated source replay',name,len(lines),'output lines')

def finite():
    """Test the public record and the three-chain identities on actual joint laws."""
    def bits(n):return [1<<i for i in range(n.bit_length()) if n>>i&1]
    def masks(n):return [i for i in range(n+1) if i&n==i]
    def H(x):
        return 0. if x<=0 or x>=1 else -x*math.log(x)-(1-x)*math.log1p(-x)
    def entropy(weights):
        total=math.fsum(weights)
        return math.fsum((c/total)*math.log(total/c) for c in weights if c)
    def families(d):
        for k in range(1,(1<<d)+1): # inclusive of cardinality 2**d
            for f in itertools.combinations(range(1<<d),k):
                if all((x|y) in f for x,y in itertools.combinations(f,2)):yield f
    err=0.
    def equal(x,y):
        nonlocal err
        err=max(err,abs(x-y))
        assert abs(x-y)<3e-12,(x,y)
    def ge(x,y):
        assert x>=y-3e-12,(x,y)
    labels=Counter()
    for d in [3,4]:
        for f in families(d):
            labels[d]+=1
            if len(f)>1:assert any(10000*sum(bool(x&i) for x in f)>3889*len(f) for i in bits((1<<d)-1))
            if d==4:continue
            N=len(f)
            @lru_cache(None)
            def moments(j,mask):
                obs=Counter(x&mask for x in f)
                zero=Counter(x&mask for x in f if not x&j)
                q={v:zero[v]/n for v,n in obs.items()}
                e=math.fsum(n*H(q[v]) for v,n in obs.items())/N
                feat=math.fsum(n*(H(.91*q[v])/.91-H(q[v])+q[v]*math.log(.91)) for v,n in obs.items())/N
                return q,e,feat
            for j in bits(7):
                others=7^j
                for mask in masks(others):
                    _,e,c=moments(j,mask)
                    for larger in masks(others^mask):
                        _,u,v=moments(j,mask|larger)
                        ge(e,u)
                        ge(v,c)
                for b in bits(others):
                    if all(not x&j or x&b for x in f):
                        ge(sum(bool(x&b) for x in f)/N*math.log(2),moments(j,b)[1])
            for V in range(8):
                labels['panels']+=1
                E=7^V
                P=Counter(x&V for x in f)
                HP=entropy(P.values())
                HE=math.log(N)-HP
                assert all((x|y) in P for x,y in itertools.product(P,repeat=2))
                # Full laws, group first by K and union exterior, then enumerate
                # complete ordered triples in each receipt fibre.
                cells=defaultdict(list)
                K=Counter()
                G=Counter()
                Z=Counter()
                vz=Counter()
                gz=Counter()
                for x,y in itertools.product(f,repeat=2):
                    k=((x|y)&V,(x&y)&V)
                    z=(x|y)&E
                    K[k]+=1
                    cells[k,z].append((x,y))
                    G[k[0]]+=1
                    Z[x|y]+=1
                    vz[x&V,y&V,z]+=1
                    gz[k[0],z]+=1
                HK=entropy(K.values())
                Hrec=entropy(list(map(len,cells.values())))
                hz=Hrec-HK
                iota=hz-(entropy(vz.values())-2*HP)
                i0=entropy(gz.values())-entropy(G.values())-hz
                def fibre(counts):return math.fsum(w*math.log(P[v]) for v,w in counts.items())/math.fsum(counts.values())
                xi=math.log(N)-entropy(Z.values())-(math.log(N)-fibre(G)-entropy(G.values()))
                ge(xi,0)
                ge(i0,0)
                equal(fibre(G),hz+i0+xi)
                U=Counter()
                hi=Counter()
                CK=Counter()
                nums=[(Counter(),Counter(),Counter(),Counter()) for _ in bits(E)]
                scale=math.lcm(*(len(l)**2 for l in cells.values()))
                for receipt,lst in cells.items():
                    w=scale//len(lst)**2
                    k,z=receipt
                    for trip in itertools.product(lst,repeat=3):
                        labels['triples']+=1
                        word=(trip[0][0]|trip[1][0]|trip[2][0])&V
                        U[word]+=w
                        CK[k,word]+=w
                        hi[tuple((x&V,y&V) for x,y in trip)]+=w
                        mask=V
                        for j,(hist,hT,hB,rB) in zip(bits(E),nums):
                            prefix=tuple((x&mask,y&mask) for x,y in trip)
                            bit=tuple(x&j for x in trip[0])
                            hist[prefix]+=w
                            hT[prefix,z&j]+=w
                            hB[prefix,bit]+=w
                            rB[receipt,prefix[0],bit]+=w
                            mask|=j
                assert sum(U.values())==N*N*scale and set(U)<=set(P)
                Gamma=6*HP-2*HK-entropy(hi.values())
                ge(Gamma,0)
                O=HK-2*HP
                tc=HK-entropy(CK.values())
                for j in bits(V):
                    m=sum(not x&j for x in f)/N
                    equal(2*H(m),entropy([m*m,2*m*(1-m),(1-m)**2])+2*m*(1-m)*math.log(2))
                    O+=2*m*(1-m)*math.log(2)
                    tc+=2*m*(1-m)*H(.125)
                held=A.lo/S*O-tc
                ge(held,-(A.lo/S)*Gamma/3)
                sumu=sumd=sumz=sumnu=0
                mask=V
                for j,(hist,hT,hB,rB) in zip(bits(E),nums):
                    rates,e,_=moments(j,mask)
                    u=sum(H(rates[x&mask]*rates[y&mask]) for x,y in itertools.product(f,repeat=2))/N**2
                    z=u-entropy(hT.values())+entropy(hist.values())
                    d0=2*e-entropy(hB.values())+entropy(hist.values())
                    rb=Counter()
                    for (receipt,prefix,bit),w in rB.items():rb[receipt,prefix]+=w
                    nu=2*e-u-entropy(rB.values())+entropy(rb.values())
                    ge(d0,z)
                    ge(z,0)
                    ge(nu,0)
                    sumu+=u
                    sumd+=d0
                    sumz+=z
                    sumnu+=nu
                    mask|=j
                lam=hz-sumu
                equal(sumnu,lam-iota)
                ge(2*lam-Gamma,3*sumd-2*sumz)
                # Given a fixed exposure order, compute the joint law of mask
                # and W. Compare with an independently mixed rank forecast.
                t=.523
                mw=Counter()
                W0=Counter()
                for M in masks(V):
                    pm=t**M.bit_count()*(1-t)**(V^M).bit_count()
                    sub=Counter(x&M for x in f)
                    for x,y in itertools.product(f,repeat=2):
                        if (x^y)&M:continue
                        value=(x|y)&V
                        weight=pm/(N*sub[x&M])
                        mw[M,value]+=weight
                        W0[value]+=weight
                equal(sum(W0.values()),1)
                assert set(W0)<=set(P)
                def ce(law):return sum(w*math.log(N/P[z]) for z,w in law.items())/sum(law.values())
                diffs=[(k.lo/S)*(ce(law)-HP) for k,law in zip([B,L,I(1)],[G,W0,U])]
                exterior0=sum((k.lo/S)*(fibre(law)-HE) for k,law in zip([B,L,I(1)],[G,W0,U]))
                equal(sum(diffs)-held+exterior0+held,0)
                def entkey(key):
                    c=Counter()
                    for (M,Y),w in mw.items():c[key(M,Y)]+=w
                    return entropy(c.values())
                earlier=0
                for j in bits(V):
                    low=V^(earlier|j)
                    observed=entkey(lambda M,Y:(M&earlier,Y&M&earlier,Y&j))+H(t)-entkey(lambda M,Y:(M&(earlier|j),Y&M&earlier,Y&j))
                    complete=entkey(lambda M,Y:(M&earlier,Y))+H(t)-entkey(lambda M,Y:(M&(earlier|j),Y))
                    ge(complete,observed)
                    rank=0.
                    for pre in masks(earlier):
                        pm=t**pre.bit_count()*(1-t)**(earlier^pre).bit_count()
                        forecast=moments(j,pre)[0]
                        late=Counter()
                        for post in masks(low):
                            future=t**post.bit_count()*(1-t)**(low^post).bit_count()
                            cells0=moments(j,pre|post)[0]
                            for x in f:late[x&pre]+=future*cells0[x&(pre|post)]**2
                        for val,mass in Counter(x&pre for x in f).items():
                            q=forecast[val]
                            y=late[val]/mass
                            rank+=pm*mass/N*(H(t*q+(1-t)*y)-t*H(q)-(1-t)*H(y))
                            labels['records']+=1
                    equal(observed,rank)
                    earlier|=j
    assert labels[3]==121 and labels[4]==4959 and labels['panels']==968
    say('census, public record and joint return checks',dict(labels),'max equality residual',err)

def coarse():
    import numpy as np
    from scipy.special import entr,xlogy
    rng=np.random.default_rng(19607)
    def H(x):
        x=np.clip(x,0.,1.)
        return entr(x)+entr(1-x)
    prices=(.57,.605,.68,.78)
    def numeric_phi(p,ell):
        v=2*np.sqrt(p)/(1+np.sqrt(p))
        u=np.ones_like(p)
        for _ in range(55):
            vv=(u+v)/2
            q=p+.125*(1-p)*vv
            with np.errstate(divide='ignore',invalid='ignore'):
                pos=.125*np.log((1-q)/q)-(A.lo/S)*np.log((1-vv)/vv)>=ell
            v,u=np.where(pos,v,vv),np.where(pos,vv,u)
        return H(p+.125*(1-p)*v)-(1-p)*((A.lo/S)*H(v)+ell*v)
    # A single coarse atom with arbitrary correlated fine conditional pair law.
    n=16000
    w=rng.dirichlet([.2,.3,.5,.1,.2],n)
    x,y=rng.random((2,n,5))
    x[::5,0]=0
    y[::7,0]=1
    y[::2]=x[::2]
    x[1,:]=y[1,:]=1
    x[3,:]=0
    p=x*y
    b=x+y-2*p
    avg=lambda a:(w*a).sum(axis=1)
    P=np.clip(avg(p),0,1)
    B0=avg(b)
    below=B0<2*(np.sqrt(P)-P)-1e-14
    assert below.sum()>5000
    for ell in prices:
        lhs=(Mh.lo/S)*H(P)+H(P+.125*B0)-(A.lo/S)*(1-P)*H(B0/np.where(P==1,1,1-P))-ell*B0
        rhs=avg((Mh.lo/S)*H(p)+numeric_phi(p,ell))
        assert (lhs-rhs).min()>-3e-12
        say('eq5 slope',ell,'mixed cells',n,'below edge',below.sum(),'min %.8g'%min(lhs-rhs))
    # Simulate stopped forecasts with the late conditional law between q^2 and q.
    x=rng.uniform(.3,1,(n,5))
    w=rng.dirichlet(np.ones(5),n)
    m=avg(x)
    y=x*x+rng.random((n,5))*x*(1-x)
    t=.523
    def J(a,b):return H(t*a+(1-t)*b)-t*H(a)-(1-t)*H(b)
    keep=(m>=.6111)&(m<=.91324)&(m-avg(y)>=.08676*.91324)
    diff=avg(J(x,y))-J(m,avg(y))-t*.016/1.908698*(H(m)-avg(H(x)))
    assert diff[keep].min()>-3e-12
    say('conditional stopped forecasts',keep.sum(),'min',diff[keep].min())
    for eta,n,b in menu:
        native=rng.uniform(.001,.901,(30000,3))
        native[:10000,:]=.901-1e-12
        posterior=rng.beta(.7,.12,size=native.shape)
        posterior[:5000,:]=rng.uniform(.901,1,(5000,3))
        z=posterior.prod(axis=1)
        E=sum((1-(1-2*z)**(2*j))/(2*j*(2*j-1)) for j in range(1,n+1))
        cost=(xlogy(posterior,posterior/native)+xlogy(1-posterior,(1-posterior)/(1-native))).mean(axis=1)
        gap=E+8*5.6*cost-(b.lo/S)*z
        assert gap.min()>-3e-12
        say('joint KL mark n',n,'tests',len(z),'min',gap.min())

if __name__=='__main__':
    stages={fn.__name__:fn for fn in [scalars,kernel,local,exterior,derivatives,attacks,coarse,finite,directed_probe,replay]}
    names=sys.argv[1:] or list(stages)
    checked=verify_inputs()
    print('Phase 17 |',sys.version.split()[0],'|',len(checked),'pinned top-level source files | S = 10^72')
    start=time.monotonic()
    for name in names:
        print('\n----',name,'----')
        tick=time.monotonic()
        try:stages[name]()
        except Exception:
            print('FAIL',name,flush=True)
            raise
        print('elapsed %.2fs'%(time.monotonic()-tick))
    assert checked==verify_inputs()
    print('\nPASS all requested stages:',', '.join(names),'| source hashes unchanged | %.2fs'%(time.monotonic()-start))
