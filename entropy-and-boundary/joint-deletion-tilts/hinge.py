"""Repeated tilt tests after filtering. No positive physical candidate is used."""
from decimal import Decimal as D
from math import comb
from contextlib import redirect_stdout
import io
from panels import panel,prices,ln2,h

def hinge(a,d,menu='four',kind='LR'):
    # Mean shift per large block as number of iid blocks tends to infinity.
    B,L,theta,w=prices(menu=menu)
    ys=[D('.75')]+[D('.75')*(1-D(1)/3**j) for j in w]
    slopes=[((y/(1-y)).ln(),(2*(1-y)).ln()) for y in ys]
    if kind=='LR':
        f=[max(D(0),max(t*k+d*b-D(d).ln() for t,b in slopes)) for k in range(d+1)]
    elif kind=='rank':
        f=[D('.2')*max(0,k-D('.625')*d) for k in range(d+1)]
    else:
        raise ValueError(kind)
    assert f[0]==0 and all(x<=y for x,y in zip(f,f[1:]))
    M=sum(comb(d,k)*x.exp() for k,x in enumerate(f))/2**d
    if kind=='LR': assert M<=1+len(ys)+D('1e-60')
    g=M.ln()
    start=(1+a['pi']*(M-1)).ln()+D('.00000001')
    points=[start]
    arms=[]
    for name,(b,atoms) in a['arms'].items():
        mu=sum(x*n*f[k] for k,(x,n) in enumerate(atoms))
        nu=a['rows'][name][0]*g
        points.extend([mu,nu])
        arms.append((b,mu,nu))
    def gain(c):
        return sum(b*(max(0,mu-c)-max(0,nu-c)) for b,mu,nu in arms)
    ans,c=max((gain(c),c) for c in points if c>=start)
    assert 0<=ans<=a['up']-a['net']+D('1e-52')
    return ans,c

def calc(r,d,menu='four'):
    with redirect_stdout(io.StringIO()):
        a=panel(r,d,menu=menu)
    assert a['up']<0
    for kind in ('LR','rank'):
        ans,c=hinge(a,d,menu,kind)
        print(menu,r,d,kind,*[f'{v:.12f}' for v in (c,ans,a['net']+ans,a['up'],ans/d)])
        if r>=30 and d<=3: assert ans<D('1e-54')

if __name__=='__main__':
    print('OFF-CAP ONLY. No surviving physical panel was found. Positive gain is NOT the gate.')
    print('menu r d f b0 gain absolute ceiling gain/d')
    for menu in ('four','printed'):
        for r,d in ((30,1),(34,2),(38,3),(23,16),(71,64),(135,128),(519,512)):
            calc(r,d,menu)
        B,L,t,w=prices(menu=menu)
        eps=D(1)/129
        rate=eps**2*(B*(ln2-h(D('.75')))+sum(b*(ln2-h(D('.75')*(1-D(1)/3**j))) for j,b in w.items()))
        rank=eps**2*D('.2')*(B*D('.125')+sum(b*(D('.75')*(1-D(1)/3**j)-D('.625')) for j,b in w.items()))
        baseline=-(B+sum(b*(1-2*D(1)/2**j) for j,b in w.items()))*eps*(1-eps)*ln2
        assert 0<rank<rate<-baseline
        print('d->infty, rank, LR optimum, baseline, best absolute per d',
              *[f'{x:.14f}' for x in (rank,rate,baseline,baseline+rate)])
