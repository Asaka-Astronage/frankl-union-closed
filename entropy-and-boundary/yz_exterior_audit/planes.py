"""Independent B.2 dual integrands, built term by term from the three tangents."""
from pathlib import Path
import json
from fractions import Fraction as F
from functools import lru_cache
from dint import I,D,h
C=Path('upstream/anc/computation')
s,M,a,T,price,line=map(F,['.61120','.61230','.12875','9.55','.1259','.1898'])
gamma=2*s-1
sigma=a*(1-gamma)/gamma
div=T+sigma-a/price
step=10**8
def low(x):return F(x*step//1,step)
def high(x):return -low(-x)
rho=low((T*gamma-a*line/price)/div)
tau=low(2*(T+sigma+a)*F('.09')/div)
dg=low(a*line/price/div)
dd=high(a/price/div)
dj=low(2*a/div)
U=F('.925')
menus=[]
for ep,cap,n in [('.020','.9342',8),('.005','.9350',8),('.034','.9330',3),('.055','.9328',1)]:
    ep,cap=F(ep),F(cap)
    z=cap**3
    b=sum((1-(1-2*z)**(2*k))/(2*k*(2*k-1)) for k in range(1,n+1))/z
    dn=sum(F(2,2*k-1) for k in range(1,n+1))
    menus.append((ep,low(F('.97')*b/div/(1-s*s)**2),high(F('.97')*dn/(4*div))))
bands=list(zip(map(F,'.50 .55 .59 .62 .66 .69 .708'.split()),map(F,'.2 .32 .43 .5 .75 .9 1'.split())))
@lru_cache(maxsize=80000)
def features(l,r,derive=False):
    x=I(l,r)
    hh=h(x)
    g=h(x.sq()).root()
    end=((1-x)*hh).root()
    def ratio(t):
        if t==0:return I(1)
        y=I(t)
        return (2*y*h(y)-h(y.sq())).root()/y
    f=x*I(ratio(r).lo,ratio(l).hi)
    scale=I('.91')
    def chi(t):
        y=I(t)
        return h(scale*y)/scale-h(y)+y*scale.log()
    if derive:
        dh=((1-x)/x).log()
        return [I(0),I(1),dh,(hh+x*(x/(1+x)).log())/f,
                x*((1-x.sq())/x.sq()).log()/g,((1-x)*dh-hh)/(2*end),
                ((1-scale*x)/(1-x)).log()]
    return [I(1),x,hh,f,g,end,I(chi(l).lo,chi(r).hi)]
def prove(row,rect,feature,goal):
    l,r,ql,qr=rect
    lm=row['moments']+([] if feature else [0])
    gates,ends=row['gates'],row['endpoints']
    marks=row['marks'] if feature else [[0,*v] for v in row['marks']]
    we=sum(w for _,w in ends)
    assert all(v>=0 for v in lm) and all(0<=t<=1 and min(b,c,w)>=0 for t,b,c,w in gates)
    assert all(0<=j<=1 and w>=0 for j,w in ends) and we<=1
    assert all(0<=p<=1 and w>=0 and 0<=i<len(menus) for i,p,w in marks)
    assert sum(w for *_,w in marks)<=1 and sum(w for *_,w in gates)<=rho+we*dg
    bound=[-s,M,-F('.09'),F('.350' if feature else '.295'),-l,r,-ql,qr,0]
    def coefficients(x):
        # Coordinates are 1,x,h,f,g,j (including band weight),chi.
        c=[(1+we*dd)*l*r-tau*s-sum(v*z for v,z in zip(lm,bound)),
           tau+lm[1]-lm[0]+F('.158')*lm[8],lm[3]-lm[2],lm[5]-lm[4]-(1+we*dd)*(l+r),0,0,-lm[8]]
        if F('.02')<x<=U:c[1]+=lm[7]-lm[6]
        for t,b,d,w in gates:
            c[0]-=w*(b*b+d*d)
            c[4]+=2*w*(b if x>=t else d)
            if x>=t:c[1]+=w*d*d
        for j,w in ends:
            c[0]-=dj*w*j*j
            c[5]+=2*dj*w*j*max((v for th,v in bands if x>=th),default=0)
        for i,p,w in marks:
            eps,k,debt=menus[i]
            left=max(0,ql-eps) if eps>F('.02') else ql
            right=min(M,qr+F('.02')) if eps<F('.02') else (min(M,qr) if feature and eps>F('.02') else qr)
            cubic=k*left**3
            c[0]-=2*w*cubic*p**3
            if x<=eps:
                tang=3*w*cubic*p*p
                c[0]+=tang
                c[1]-=tang+w*debt*right
        return [I(v) for v in c]
    def dot(c,f):return sum(w*z for w,z in zip(c,f) if w.lo or w.hi)
    cuts=sorted({F(0),F(1),U,F('.02'),*(p for p,_ in bands),*(v[0] for v in gates),*(menus[i][0] for i,_,_ in marks)})
    accepted=[]
    for p in cuts:
        t=I(p)
        accepted.append(dot(coefficients(p),features(t.lo,t.hi)).lo)
    for a0,b0 in zip(cuts,cuts[1:]):
        c=coefficients((a0+b0)/2)
        stack=[(I(a0).lo,I(b0).hi)]
        while stack:
            a0,b0=stack.pop()
            val=dot(c,features(a0,b0)).lo
            mid=(a0+b0)/2
            if val<=goal and 0<a0<b0<1:
                try:
                    d=dot(c,features(a0,b0,True))
                    val=max(val,(dot(c,features(mid,mid))+d*(I(a0,b0)-I(mid))).lo)
                    if d.lo>=0:val=max(val,dot(c,features(a0,a0)).lo)
                    if d.hi<=0:val=max(val,dot(c,features(b0,b0)).lo)
                except AssertionError:pass
            if val>goal:accepted.append(val)
            else:
                assert b0-a0>D('1e-20'),(a0,b0,val)
                stack.extend([(a0,mid),(mid,b0)])
    assert min(accepted)>goal
    return min(accepted),len(accepted)
for filename,feat,target in [('sub53_four_state_exterior_038880_mixed.json',False,'.000004059358'),('sub53_mixed_adaptive_038880_original_feature.json',True,'.000012375161')]:
    data=json.loads((C/filename).read_text(),parse_float=F)
    assert not data['failures'] and (not feat or (F(data['feature'])==F('.158') and F(data['roof'])==F('.350') and not data['fixed']))
    rects=[row['box'] if feat else [row[k] for k in ('fl','fr','ql','qr')] for row in data['rows']]
    def slabs(i):
        cuts=sorted({0,M,*(v for rect in rects for v in rect[i:i+2] if 0<v<M)})
        return list(zip(cuts,cuts[1:]))
    for l,r in slabs(0):
        for q,t in slabs(2):assert any(a<=l<=r<=b and c<=q<=t<=d for a,b,c,d in rects)
    checks=[prove(row,rect,feat,(I(target)/I(div)).hi) for row,rect in zip(data['rows'],rects)]
    lower=min(v for v,n in checks)
    print(filename,len(rects),'cells',sum(n for v,n in checks),'least normalized',lower,'site >=',(I(lower)*I(div)).lo,flush=True)
