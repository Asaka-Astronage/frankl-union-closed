"""Size-biased conditional Jensen curvature of the low-profile kernel on the full (x,y,m) domain."""
from low_profile import *
from functools import lru_cache
rows=json.loads(Path('replay_run/computation/sub54_centered_fit_38840_raw_low.json').read_text())
@lru_cache(None)
def ell(x):
    if x==0:return I(1)
    if x==1:return I(0)
    z=I(x);return -(1-z)*(1-z).log()/z
def powers(x,n):
    a=[I(1)]
    for _ in range(n):a.append(a[-1]*x)
    return a
def excess(x,y,m):
    # Negative entropy term: positive geometric coefficients can be truncated from below.
    X=powers(x,11);Y=powers(y,11)
    el=I(ell(x.hi).lo,ell(x.lo).hi)
    val=-hist*y*(1-y)*sum(X[j]*sum(Y[:j+1])/((j+1)*(j+2)) for j in range(12))*sum(a*b for a,b in zip(X,Y))
    add=-adapt*y*(y-m).sq()/m.sq()
    for j in range(2,len(f)):
        gj=g[j] if j<len(g) else I(0);prev=g[j-1] if j<=len(g) else I(0)
        coef=(f[j]+(1-rho-y)*gj)*Y[j]+((1+rho)*y-1)*prev*Y[j-1]
        if j==2:coef-=2*m*add
        if j==3:coef+=add
        val+=(j-1)*coef*X[j-2]*(1-j*el)
    return val
def run():
    floor=(s*a0(I('.629'))).lo;LIM=D('.629');md=I(s.lo,LIM);least=1;count=0;last=D(0)
    for l,r,h0,b0,c0 in rows:
        x=I(l,r);b=I(b0);c=I(c0)
        assert last==x.lo and D(h0)==0 and c.lo>=0;last=x.hi
        price=I((b*(md-I('.616'))).hi)
        pending=[(x,I(D(i)/32,D(i+1)/32),md) for i in range(32)]
        while pending:
            x1,y,m=pending.pop()
            v=(b*(y-I('.616'))-price-c*(h(y)-I(floor))-excess(x1,y,m)).lo
            if v>D('.00002415547'):
                least=min(least,v);count+=1;continue
            cells=[x1,y,m]
            axis=max(range(3),key=lambda k:(cells[k].hi-cells[k].lo)*(2 if k==2 else 1))
            assert cells[axis].hi-cells[axis].lo>D('1e-13')
            for child in halve(cells[axis]):
                vv=cells.copy();vv[axis]=child;pending.append(vv)
    assert last==1
    print('operand entropy-coordinate curvature',len(rows),'entire slices',count,'closed leaves, defect slack',least)
if __name__=='__main__':run()
