"""Exact finite-sum model reductions. Decimal evaluation is numerical, not interval.
A uniform family has a free cube above the visible top. A second model keeps
a prescribed product high law, explicitly giving up uniformity on full atoms.
"""
from decimal import Decimal as D, getcontext
from math import comb
getcontext().prec=72
one=D(1)
zero=D(0)
ln2=D(2).ln()
def xl(x):
    if x < 0 and x > D('-1e-60'): return zero
    assert x>=0,x
    return -x*x.ln() if x else zero
def h(x): return xl(x)+xl(1-x)
def prices(cap='.389105',menu='four'):
    p=D(cap)
    g=1-2*p
    if menu=='four':
        T=D('4.58066')
        t=D('.540733')
        weights={4:one}
    else:
        T=D('9.55')
        t=(D('.5')-(1-p)**2)/(p*(1-p))-D('.014')
        weights={2:D('.03'),3:D('.97')}
    a=sum(w/D(2)**j for j,w in weights.items())
    return T-1+(1+g)*a/g,T*g,t,weights

def isotonic_ranks(atoms):
    # Per-atom masses including the visible-top probability, multiplicities.
    blocks=[]
    for val,size in atoms:
        assert val>=0
        blocks.append((val*size,size))
        while len(blocks)>1 and blocks[-2][0]*blocks[-1][1]>blocks[-1][0]*blocks[-2][1]:
            u,n=blocks.pop()
            v,m=blocks.pop()
            blocks.append((u+v,n+m))
    return blocks

def entropy_table(d,atoms,u):
    # Atoms store unnormalized mass per subset in each layer.
    masses=[x*n for x,n in atoms]
    z=sum(masses)
    assert z>0
    mean=sum(k*r for k,r in enumerate(masses))
    H=sum(xl(x)*n for x,n in atoms)-xl(z)
    blocks=isotonic_ranks(atoms)
    up=sum(xl(w/n)*n for w,n in blocks)-xl(z)
    ce=-mean*u.ln()-(d*z-mean)*(1-u).ln()
    assert H<=up+D('1e-58') and up<=ce+D('1e-58')
    return z,H,up,ce,mean

def law(d,terms,extra=zero):
    # extra is a mass shift at rank zero. terms are (mass, product bias).
    ans=[]
    for k in range(d+1):
        x=sum(b*v**k*(1-v)**(d-k) for b,v in terms)
        if k==0: x+=extra
        if x<0 and x>D('-1e-60'): x=zero
        ans.append((x,comb(d,k)))
    return ans

def endpoints(s,y,extra1,extra0):
    # Product on s split positions plus endpoint masses. y=(product mass,bias)
    m,u=y
    v0=m*(1-u)**s
    v1=m*u**s
    return (m*s*h(u)+xl(m)-xl(v0)-xl(v1)+xl(v0+extra0)+xl(v1+extra1))

def count_pool(s,j,z,u,d):
    # At s>0 high splits and no zero count, the two extreme orientations
    # admit top, receiving relative weight z. Empty receipt likelihood for
    # an extreme is (1-u)^d. Others always give an empty receipt.
    a=one/2**j
    n=2**s
    C=n-2+2*z
    l=z*(1-u)**d
    C0=n-2+2*l
    orient=xl(z/C)*2+(n-2)*xl(1/C)
    if abs(l-1)<D('1e-62'):
        # Null receipt uniform, non-null receipt restricts to the endpoints.
        probnull=D(n)/C
        pool=endpoints(s,(probnull,1-a),(1-probnull)*(1-a),(1-probnull)*a)
        top0=probnull*(1-a)**s
    else:
        assert s<=12
        # Inclusion-exclusion on the s visible splits, conditional on null.
        probs=[]
        for k in range(s):
            mass=sum((-1)**(k-i)*comb(k,i)*((2**i-1+l)/C0)**j for i in range(k+1))
            probs.append(mass*C0/C)
        top0=C0/C-sum(comb(s,k)*v for k,v in enumerate(probs))
        probs[0]+=(1-C0/C)*a
        probs.append(top0+(1-C0/C)*(1-a))
        pool=sum(comb(s,k)*xl(b) for k,b in enumerate(probs))
    return top0,pool-h(a)/ln2*orient

def panel(r,d,model='uniform',cap='.389105',menu='four',t='0',detail=False):
    assert r>0 and d>0
    t=D(t)
    assert t>=0
    B,L,theta,weights=prices(cap,menu)
    if model=='uniform':
        x=D('.5')
        z=(1+t.exp())**d
    else:
        assert model=='projection' and not t
        x=D('.125')
        z=one
    u=t.exp()/(1+t.exp())
    base=x**r
    norm=1+base*(z-1)
    pi=base*z/norm
    peak=(x+base*(z-1))/norm
    e=pi*d*h(u)
    # Given other visibles, only the all-ones context changes a high bit.
    eh=(1-x**(r-1))/norm*h(x)+x**(r-1)*(1-x+x*z)/norm*h(x*z/(1-x+x*z))
    assert eh>D('.35') and pi*ln2<D('.295')
    # base and common, by number of copied high positions
    def ordinary(tcopy,common):
        gg=z2=zero
        for l in range(r+1):
            if not tcopy and l: continue
            w=comb(r,l)*((tcopy**l) if l else one)*(1-tcopy)**(r-l)
            y=x**(r-l)
            factor=w*x**l/(norm*(1+(z-1)*y))
            gg+=factor*((2*x-x*x)**(r-l)+2*(z-1)*y+(z-1)**2*y*y)
            z2+=factor*z*z*y*y
        z1=2*(pi-z2)
        z0=gg-z1-z2
        v=1-(2 if common else 1)*(1-u)**2
        return law(d,[(z1,u),(z2,v)],z0)
    q={'Z':(B,ordinary(zero,False)),'W':(L,ordinary(theta,True))}
    held=zero
    for j,w in weights.items():
        a=one/2**j
        top_null=other=kj=zero
        for s in range(1,r+1):
            C=2**s-2+2*z
            mass=comb(r,s)*x**(2*r-s)*(1-x)**s*C/norm**2
            top0,k=count_pool(s,j,z,u,d)
            top_null+=mass*top0
            other+=mass*2*z/C*(1-a)
            kj+=mass*k
        # Both top: independent bit receipts, iid returns given each bit.
        v=(2*u-u*u)*(1-((1-u)/(2-u))**j)
        q['Y'+str(j)]=(w,law(d,[(other,u),(pi*pi,v)],top_null-other*(1-u)**d))
        held+=w*kj
    rows={name:entropy_table(d,atoms,u) for name,(b,atoms) in q.items()}
    values=[sum(b*(e-rows[name][i]) for name,(b,_) in q.items())-held for i in (1,2,3)]
    free,up,net=values
    # Native log mass = |v| logit x + top*(ln z+d ln(1-u)) + |E|t + const
    stock=vis=R=zero
    for name,(b,_) in q.items():
        ztop,_,_,_,mean=rows[name]
        if name=='Z': delta=peak*(1-peak)
        elif name=='W':
            # per site, conditioning on l of the other r-1 sites
            delta=zero
            for l in range(r):
                w=comb(r-1,l)*theta**l*(1-theta)**(r-l)
                y=x**(r-l)
                a0=1+(z-1)*y
                xx=(x+(z-1)*y)/a0
                delta+=w*((1-x**l)*x*(1-x)+x**l*a0*xx*(1-xx))/norm
        else: delta=(1-D(2)**(1-int(name[1:])))*peak*(1-peak)
        vshift=r*delta*(x/(1-x)).ln()+(ztop-pi)*z.ln()
        vis-=b*vshift
        stock+=b*(vshift+(ztop-pi)*d*(1-u).ln()+(mean-pi*d*u)*t)
        R+=b*((ztop-pi)*d*(2*(1-u)).ln()+(mean-pi*d*u)*t)
    vis-=held
    assert abs(vis+stock-net)<D('1e-55')
    assert net<=up+D('1e-55') and up<=free+D('1e-55') and up<0
    if model=='uniform':
        assert peak>=D('.5')
        assert abs(net-R+held+sum(b*(rows[name][0]-pi)*d*ln2 for name,(b,_) in q.items()))<D('1e-55')
    else: assert peak<D(cap) and stock<0
    if detail:
        print('arm top H Hup CE E|E|')
        for name,row in rows.items():
            print(name,*[fmt(a) for a in row])
        print('S literal_stock R(relative_to_fair_conditional) Xstar body',
              *[fmt(a) for a in (vis,stock,R,-vis,-net)])
    print(model if model=='projection' else 'uniform_OFF_CAP',menu,cap,r,d,t,*[fmt(a) for a in (peak,peak-D('.5'),pi*u,eh,e,held,free,up,net,up-net)])
    return dict(S=vis,stock=stock,body=-net,net=net,up=up,R=R,held=held,rows=rows,pi=pi,arms=q)

def fmt(x):return f'{x:.11f}' if abs(x)>D('1e-10') else f'{x:.5E}' if abs(x)>D('1e-55') else '0'

if __name__=='__main__':
    print('model menu p r d tilt max_high max_high-minus-half p_E min_survivor_H H_E K U_free U_mon S+literal_stock difference')
    for menu in ('four','printed'):
        for r,d in [(1,1),(1,2),(1,3),(1,5),(2,2),(4,1),(4,3),(5,2),(5,8)]:
            panel(r,d,'projection',menu=menu,detail=(menu=='four' and (r,d) in ((1,2),(4,3))))
        for r,d in [(30,1),(34,2),(38,3),(45,5),(56,8),(72,16)]:
            b=panel(r,d,menu=menu,detail=(r==34 and menu=='four'))
            assert D('-.005')<=b['net']<=0
            f=panel(r,d,menu=menu,t='.2')
            print('changes S,stock,R,allocated,body',
                  *[fmt(f[k]-b[k]) for k in ('S','stock','R','net','body')])
    for p in ('.38880','.390','.395'):
        panel(4,3,'projection',cap=p,menu='four')
        panel(34,2,cap=p,menu='four')
    print('rare fair extension, d+7 old, no tag, OFF CAP')
    for d in (4,16,64,128,512):
        a=panel(d+7,d,detail=d in (16,512))
        print('per d baseline Umon possible saving',*[fmt(v/d) for v in (a['net'],a['up'],a['up']-a['net'])])
    eps=one/129
    B,L,t,w=prices()
    lim0=-(B*eps*(1-eps)+sum(v*(1-2*one/2**j)*eps*(1-eps) for j,v in w.items()))*ln2
    lim=lim0+eps**2*(B*(ln2-h(D('.75')))+sum(v*(ln2-h(D('.75')*(1-one/3**j))) for j,v in w.items()))
    print('infinite d per d baseline, Umon, saving, prior hinge lower',*[fmt(x) for x in (lim0,lim,lim-lim0,B*D('.025')*eps*eps)])
    assert lim<0 and abs(lim-a['up']/512)<D('.00001')
