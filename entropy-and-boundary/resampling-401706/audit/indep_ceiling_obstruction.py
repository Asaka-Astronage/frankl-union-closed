"""Rational enclosures for the frozen witness and the separate projected ceiling."""
from decimal import Decimal, getcontext
from fractions import Fraction as F
from functools import cache
from math import factorial,isqrt
from pathlib import Path
getcontext().prec=80

def need(ok,label='enclosure'):
    if not ok:
        raise ArithmeticError(label)

def pretty(x):
    return format(Decimal(x.numerator)/x.denominator,'.18g')

# All arithmetic except elementary functions is exact Fraction arithmetic.
class Range:
    def __init__(self,a,b=None):
        self.a=F(a)
        self.b=self.a if b is None else F(b)
        need(self.a<=self.b)
    def __add__(self,y):
        y=interval(y)
        return Range(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self):return Range(-self.b,-self.a)
    def __sub__(self,y):return self+(-interval(y))
    def __rsub__(self,y):return -self+y
    def __mul__(self,y):
        y=interval(y)
        ends=[self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b]
        return Range(min(ends),max(ends))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=interval(y)
        need(y.a*y.b>0,'divide by zero')
        return self*Range(1/y.b,1/y.a)
    def __rtruediv__(self,y):return interval(y)/self
    def __pow__(self,n):
        need(n==2)
        a,b=self.a**2,self.b**2
        return Range(0 if self.a<=0<=self.b else min(a,b),max(a,b))

def interval(y):
    return y if isinstance(y,Range) else Range(y)

scale=10**90
need(2*scale<2**305 and 3*scale<factorial(76))
@cache
def series(m):
    # log(m) = sum z^n/n for z=1-1/m in [0,1/2].
    # Downward power error <3 scaled units, division adds <1 per term.
    need(1<=m<=2)
    z=scale*(m.numerator-m.denominator)//m.numerator
    power=scale
    total=0
    for n in range(1,306):
        power=power*z//scale
        total+=power//n
    return Range(F(total,scale),F(total+1221,scale))
@cache
def logpoint(x):
    need(x>0)
    e=x.numerator.bit_length()-x.denominator.bit_length()
    if x<F(2)**e:e-=1
    return series(x/F(2)**e)+e*series(F(2))

def log(x):
    x=interval(x)
    return Range(logpoint(x.a).a,logpoint(x.b).b)
def exp2(y):
    x=y*log(2)
    need(0<=x.a<=x.b<=1)
    # Evaluate positive terms with integer floor/ceiling at every recurrence.
    lo=hi=u=v=scale
    for j in range(1,76):
        u=u*x.a.numerator//(x.a.denominator*j)
        v=-((-v*x.b.numerator)//(x.b.denominator*j))
        lo+=u
        hi+=v
    return Range(F(lo,scale),F(hi+1,scale))
def root(z):
    z=interval(z)
    def lower(x):return isqrt(x.numerator*scale**2//x.denominator)
    return Range(F(lower(z.a),scale),F(lower(z.b)+1,scale))
def h(x):
    if not isinstance(x,Range) and x in (0,1):return Range(0)
    return -(x*log(x)+(1-x)*log(1-x))

def positive(label,x):
    x=interval(x)
    need(x.a>0,label)
    print(label,'lower ~',pretty(x.a))

Q=F('.5982945')
prices=(F('.764'),F('.85'))
D=F('1.81025')
eps=F(26550632383127709,10400000000000000000000)
d=F('.62')
L=log(2)

def grid_data():
    raw=list(map(int,(Path(__file__).resolve().parent.parent/'cert.txt').read_bytes().split()))
    offset=2+2*raw[0]
    for _ in range(raw[offset-1]):
        offset+=4*raw[offset]+14
    offset+=1
    for _ in range(raw[offset-1]):
        n,rho,planes=raw[offset:offset+3]
        offset+=3
        grid=[F(z,10**9) for z in raw[offset:offset+n]]
        offset+=n
        start=offset
        offset+=planes*(8+5*n)
        for ix in range(start,offset,8+5*n):
            if raw[ix:ix+2]==[585,590]:
                numbers=[F(z,10**12) for z in raw[ix+2:ix+8+5*n]]
                arrays=[numbers[i:i+n] for i in range(6,len(numbers),n)]
                return (grid,F(rho,1000),numbers[:6],arrays,raw[offset:offset+7*n*(n-1)])
        offset+=7*n*(n-1)
    raise ValueError('plane')

def frozen():
    X,Y,E=F('.657'),F('.663'),F('.585')
    grid,rho,co,(W,plus,minus,u,v),cells=grid_data()
    need(rho==F('.225'))
    # Split the size-biased law to obtain the required entropy per mean.
    hx,hy=h(X),h(Y)
    delta=hx/X-hy/Y
    need(delta.a>0)
    mx=Q/X*((E/Q-hy/Y)/delta)
    my=(Q-X*mx)/Y
    masses=[1-mx-my,mx,my]
    det=X*Y*delta
    need(all((z*det).a>F('0.000001') for z in masses))
    need((X*mx+Y*my).a<=Q<=(X*mx+Y*my).b and (hx*mx+hy*my).a<=E<=(hx*mx+hy*my).b)
    print('frozen masses (rounded)',*[pretty(z.a) for z in masses])
    atoms=[F(0),X,Y]
    need(all(minus[grid.index(a)]==0 for a in atoms))
    def poly(x,y,a,b):
        return sum(t*w for t,w in zip(co,(1,x+y,x*y,a+b,x*b+y*a,a*b)))
    need(poly(Q,Q,E,E)==(D+eps)*E)
    def score(i,j,arm,z):
        x,y=grid[i],grid[j]
        a,b=h(x),h(y)
        profile=lambda w:min(w*(1-d),d*(1-w))
        g=x*y+arm*rho*profile(x)*profile(y)/(d*(1-d))
        pi=[g,x-g,y-g,1-x-y+g]
        need(min(pi)>=0 and sum(pi)==1)
        J=2*prices[arm]*sum(w*(log(t)-log(w)) for w,t in zip(pi,z) if w)
        link=u[i]+u[j]+v[i]*v[j]
        shift=lambda i,y,b: W[i]*(y-Q)+(plus[i]-minus[i])*b-E*plus[i]+F('.59')*minus[i]
        floor=poly(x,y,a,b)+shift(i,y,b)+shift(j,x,a)
        return J-link if arm else J+link/40-floor
    # Search all incident cells at each atom. Verify the published IDs also work.
    observed=[]
    for arm,ids in enumerate([[0,2485,2626,2850,2920,2924],[0,2485,2627,2850,2921,2925]]):
        for picked,(x,y) in zip(ids,[(x,y) for x in atoms for y in atoms if y<=x],strict=True):
            i0,j0=grid.index(x),grid.index(y)
            valid={}
            for i in (i0-1,i0):
                for j in (j0-1,j0):
                    if not 0<=j<=i<len(grid)-1:continue
                    pos=i*(i+1)//2+j
                    start=arm*len(cells)//2+7*pos
                    z=[F(t,2**40) for t in cells[start:start+4]]
                    scores={(a,b):score(a,b,arm,z) for a in (i,i+1) for b in (j,j+1)}
                    ref=scores.pop((i0,j0))
                    gap=min(s.a-ref.b for s in scores.values())
                    if gap>F('1e-9'):valid[pos]=gap
            need(picked in valid,'frozen corner')
            observed.append(valid[picked])
    print('frozen mean exact, contacts',len(observed),'least separation ~',pretty(min(observed)))

def fixed_cap():
    x=F('.6474')
    p=Q/x
    e=p*h(x)
    need(F('.59')<e.a<=e.b<F('.61'))
    acc=Range(0)
    for k,rate,t,up,w in zip(prices,[0,F('.225')],[F('.017042'),F('.01581')],
                            [F('2.47752656'),F('2.26023157')],[1,F('.025')]):
        need(up**k.numerator>2**k.denominator)
        g=x*x+rate*(1-x)**2*d/(1-d)
        a=p*p*g
        v=(1-p)**2
        u=p*p-a
        Y=up+2*t+t*t
        need(a*Y>p*p+v)
        radius=root(Y-1)
        bA=u*radius/(u+v)
        bO=v*radius/(t*(u+v))
        acc+=w*(2*k*(p*p*h(g)+u*log(bA)+v*log(bO))+p*(1-p)*L/2)
    positive('fixed C2 room',D+F('.0000862')-acc/e)
    need((1-Q)/(1-F('.0000862')/F('1.29775'))==F(4170506501,10381310400))

xstar=F('.64365873431')
qstar=F('.5982112373')
w=F('.00796013319176')
cuts=[F('.0144473973393'),F('.0118143846458')]
def dual():
    x=xstar
    p=qstar/x
    H=h(x)
    e=p*H
    M=L/(2*H)
    need((4*H/(7*x)).a>F('.366') and H.b<F('.674'))
    def budget(y,ind):
        return (1+w)*(1+y)-2*ind*w*qstar*(1+3*y/4)
    P=p*p
    v=(1-p)**2
    W=P+v
    ends=(F(1),F(4,3))
    def mixed(y):return (1-p)*y*M
    for index,(t,y) in enumerate(zip(cuts,[F('1.30615134922'),F('1.02279538925')])):
        c=1-2*t-t*t
        need(F('.9')<c<1 and 1<y<F(4,3))
        X=exp2(y)
        R=root(X-c)
        if index==0:
            g=x*x
            a=P*g
            u=P-a
            def independent(Y,z):
                s=root(Y-z)/(u+v)
                return 2*P*h(g)+a*log(z)+2*u*log(u*s)+2*v*log(v*s/t)
            Y1=3-c
            need(a*Y1<W and (a*(X+1-c)).a>W)
            positive('I free z at 1',budget(F(1),1)-mixed(1)-independent(Y1,a*Y1/W)/e)
            val=independent(X+1-c,1)
            slope=L*X*(u+v)/(R**2)
        else:
            need((exp2(F(4,3))-c).b<F('2.25'))
            need(max(k*k-2*c*k-c for k in [1,F('1.5')])<0)
            val=2*(W*log((1+R)/W)+P*log(P)+v*log(v/t))
            slope=W*L*X/(R+R**2)
        for z in ends:
            positive(('I' if index==0 else 'P')+' dual '+str(z),
                     budget(z,1-index)-mixed(z)-(val+slope*(z-y))/e)
    for y in ends:
        need((budget(y,1)-y*M).a>0)
        positive('diagonal '+str(y),(budget(y,1)-mixed(y))/p+F('.021')*y-(1+y)*L/H)
        slope=(budget(y,0)-M*y)/qstar+F('.042')*y/(x-qstar)+2*w*(1+3*y/4)
        positive('slope '+str(y),(1+y/2)/(1-qstar)-slope)
    need(1-qstar==F('.4017887627'))
def feasible():
    q=F('.5982112375')
    right=F('.81')
    need((q*h(right)/right).b<F('.366') and q<d<xstar<right)
    columns=[]
    cost=F(0)
    for k,t,weight,rho in zip([F('.765608059585'),F('.977712659355')],cuts,
                              [1,F('.024118511659')],[0,F('.394758272642')]):
        need(F('.75')<=k<=1 and 0<=rho<=1)
        X=exp2(1/k)
        den=root(X-1+2*t+t*t)
        A=(X-1+t)/den
        O=(1+t)/den
        need(X.a>=2 and 0<O.a<=O.b<=1 and A.a>0)
        columns.append((k,weight,rho,log(A),log(O)))
        cost+=weight*(1+k)
    eps0=F('1e-11')
    tiny=2*q*(columns[0][0]+F('.75'))-cost
    need(tiny>eps0)
    print('tiny reserve',tiny)
    def hp(x):return log(1-x)-log(x)
    def evaluate(z,is_left,curvature=False):
        # Divide the expression in CEILING by q throughout.
        z=interval(z)
        value=(z-q)*L*sum(row[1] for row in columns)/2-cost*z*h(z)
        deriv=L*sum(row[1] for row in columns)/2-cost*(h(z)+z*hp(z))
        second=cost*(1/(1-z)-2*hp(z))
        psd=[]
        for k,weight,rate,logA,logO in columns:
            alpha=rate*((1-d)/d if is_left else d/(1-d))
            shift=z if is_left else z-1
            g=z**2+alpha*shift**2
            gp=2*(z+alpha*shift)
            a=h(g)+(1-g)*logA
            b=hp(g)-logA
            psd.append((2*k*(a+logO)-L/2).a)
            factor=2*k*weight
            if curvature:
                second+=factor*(q*(2*(1+alpha)*b-gp**2/(g*(1-g)))+2*logO/q)
            else:
                value+=factor*(q*a+(z-q)**2*logO/q)
                deriv+=factor*(q*b*gp+2*(z-q)*logO/q)
        return value*q,deriv*q,second*q,min(psd)
    for a,b,count,side in [(q,d,32,True),(d,right,256,False)]:
        strength,gram=[],[]
        for j in range(count):
            segment=Range(a+(b-a)*j/count,a+(b-a)*(j+1)/count)
            _,_,sec,gram_margin=evaluate(segment,side,True)
            strength.append(-sec.b if side else sec.a)
            gram.append(gram_margin)
        need(min(strength)>0 and min(gram)>0,'curvature')
        print('boxes',count,'|f second| min ~',pretty(min(strength)),'PSD min ~',pretty(min(gram)))
    values=[evaluate(a,True)[0] for a in (q,d)]
    val,grad,_,_=evaluate(xstar,False)
    values.extend(val+(x-xstar)*grad for x in (d,right))
    for j,v in enumerate(values):
        positive('lower test '+str(j),v)
    # eps0 * q x h(x) <= eps0. Give an explicit epsilon for the whole domain.
    need(min(v.a for v in values)>eps0)
    need((1-q)/(1-eps0/(cost-sum(z[1] for z in columns)/2))>F('.4017887625'))
    print('CEILING_AUDIT_PASS projected only [0.4017887625,0.4017887627] epsilon',eps0)

if __name__=='__main__':
    frozen()
    fixed_cap()
    dual()
    feasible()
