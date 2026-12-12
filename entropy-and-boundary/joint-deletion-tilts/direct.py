"""Independent direct channel enumeration and finite inclusion-poset floor tests."""
from itertools import product,combinations
from math import fsum,log,exp,isclose
from collections import defaultdict
from contextlib import redirect_stdout
from fractions import Fraction as F
import io
import panels

def entropy(values):
    return -fsum(x*log(x) for x in values if x>0)
def h(x):return entropy((x,1-x))

def lowers(A):
    for k in range(1,len(A)+1):
        for L in combinations(A,k):
            if all(x in L for y in L for x in A if x&y==x):
                yield L

def project(q):
    # Minimum-average lower sets of the remaining induced poset. Exact on rationals.
    A=set(q)
    out={}
    while A:
        avg,n,L=min((sum(q[x] for x in L)/len(L),-len(L),L) for L in lowers(A))
        for x in L:out[x]=avg
        A.difference_update(L)
    return out

def check_posets():
    count=0
    for mask in range(1,1<<8):
        A={x for x in range(8) if (mask>>x)&1}
        if not all(x|y in A for x,y in product(A,repeat=2)):continue
        for i in range(5):
            weights={x:((x+2)**(i+1)+3*i*x+5*i)%11 for x in A}
            weights[max(A)]+=1
            q={x:F(v,sum(weights.values())) for x,v in weights.items()}
            r=project(q)
            assert sum(r.values())==1
            assert all(r[x]<=r[y] for x,y in product(A,repeat=2) if x&y==x)
            assert all(sum(q[x]-r[x] for x in L)>=0 for L in lowers(A))
            assert all(sum(q[x]-r[x] for x in A if r[x]==v)==0 for v in set(r.values()))
            count+=1
    assert count==605
    print('exact rational inclusion-poset checks',count)

def marg(p,fn):
    ans=defaultdict(float)
    for x,u in p.items():ans[fn(x)]+=u
    return ans
def orlaw(p,r):
    ans=defaultdict(float)
    for x,u in p.items():
        for y,v in r.items():ans[x|y]+=u*v
    return ans
def direct(r,d,model,t='0',menu='four'):
    with redirect_stdout(io.StringIO()):
        target=panels.panel(r,d,model,t=t,menu=menu)
    V=(1<<r)-1
    E=((1<<d)-1)<<r
    support=list(range(V))+[V+(x<<r) for x in range(1<<d)]
    assert all(x|y in support for x,y in product(support,repeat=2))
    if model=='uniform':
        w={x:exp(float(t)*(x&E).bit_count()) for x in support}
    else:
        w={x:(1/8)**(x&V).bit_count()*(7/8)**(r-(x&V).bit_count())/(2**d if x&V==V else 1) for x in support}
    p={x:a/fsum(w.values()) for x,a in w.items()}
    pv=marg(p,lambda x:x&V)
    peak=max(sum(a for x,a in p.items() if (x>>i)&1) for i in range(r+d))
    assert (peak>=.5)==(model=='uniform')
    # All exterior incidences dominated by each high incidence. Actual reverse reads.
    remain=V|E
    for i in range(r,r+d):
        assert all(x&V==V for x in p if x&(1<<i))
        proj=marg(p,lambda x:x&remain)
        remain^=1<<i
        assert entropy(proj.values())-entropy(marg(p,lambda x:x&remain).values())<.295
    for i in range(r):
        assert entropy(pv.values())-entropy(marg(pv,lambda x:x&(V^(1<<i))).values())>.35
    B,L,tcopy,w=panels.prices(menu=menu)
    theta=float(tcopy)
    outs={'Z':(float(B),orlaw(p,p))}
    # Common high trace and shared independent signs per exterior site.
    W=defaultdict(float)
    u=exp(float(t))/(1+exp(float(t)))
    for mask in range(V+1):
        prob=theta**mask.bit_count()*(1-theta)**(r-mask.bit_count())
        pc=marg(pv,lambda x:x&mask)
        for x,y in product(pv,repeat=2):
            if (x^y)&mask:continue
            m=prob*pv[x]*pv[y]/pc[x&mask]
            z=x|y
            if x!=V and y!=V:
                W[z]+=m
                continue
            px=1-u if x==V else 1
            py=1-u if y==V else 1
            ap=min(px,1-px)
            aq=min(py,1-py)
            om=((px-ap)*(py-aq)+(px+ap)*(py+aq))/2
            for k in range(1<<d):
                W[z|(k<<r)]+=m*om**(d-k.bit_count())*(1-om)**k.bit_count()
    outs['W']=(float(L),W)
    counts=defaultdict(float)
    cells=defaultdict(lambda:defaultdict(float))
    for x,y in product(support,repeat=2):
        lab=(x&y&V,(x|y)&V)
        counts[lab]+=p[x]*p[y]
        cells[lab,(x|y)&E][x]+=p[x]*p[y]
    def tc(q,func):
        return fsum(entropy(marg(q,lambda x:func(x,i)).values()) for i in range(r))-entropy(q.values())
    bit=lambda x,i:(x>>i)&1
    A=2*tc(pv,bit)-tc(counts,lambda pair,i:bit(pair[0],i)+bit(pair[1],i))
    K=0
    for j,b in w.items():
        q=defaultdict(float)
        given=defaultdict(lambda:defaultdict(float))
        for (c,z),group in cells.items():
            mass=fsum(group.values())
            one={x:a/mass for x,a in group.items()}
            pool=one
            for _ in range(j-1):pool=orlaw(pool,one)
            for x,a in pool.items():
                q[x]+=mass*a
                given[c][x&V]+=mass*a/counts[c]
        K+=float(b)*(h(2**-j)/log(2)*A-fsum(counts[c]*tc(prob,bit) for c,prob in given.items()))
        outs['Y'+str(j)]=(float(b),q)
    errors=[K-float(target['held'])]
    e=entropy(p.values())-entropy(pv.values())
    up=-K
    S=-K
    stock=0
    for name,(b,q) in outs.items():
        assert abs(fsum(q.values())-1)<1e-12
        qv=marg(q,lambda x:x&V)
        z=qv[V]
        cond={x>>r:q.get(x,0)/z for x in p if x&V==V}
        H=entropy(q.values())-entropy(qv.values())
        floor=z*entropy(project(cond).values())
        CE=-fsum(m*log(p[x]/pv[x&V]) for x,m in q.items())
        k=fsum(m*(x&E).bit_count() for x,m in q.items())
        errors.extend(v-float(a) for v,a in zip((z,H,floor,CE,k),target['rows'][name]))
        up+=b*(e-floor)
        S-=b*fsum((q.get(x,0)-m)*log(pv[x&V]) for x,m in p.items())
        stock+=b*fsum((q.get(x,0)-m)*log(p[x]) for x,m in p.items())
    errors.extend([S-float(target['S']),stock-float(target['stock']),S+stock+float(target['body']),up-float(target['up'])])
    err=max(map(abs,errors))
    print(model,menu,r,d,t,'peak',peak,'K',K,'Umon',up,'max |error|',err)
    assert err<2e-12
    if model=='uniform' and r==3 and d==1 and t=='0':
        q=outs['Z'][1]
        y=q[V|E]/(q[V]+q[V|E])
        print('off-cap reversal, native .5, union',y)
        assert isclose(y,17/44)
if __name__=='__main__':
    check_posets()
    for menu in ('four','printed'):
        for r,d in [(3,1),(3,2),(4,3)]:
            direct(r,d,'uniform',menu=menu)
            direct(r,d,'uniform','.2',menu)
            direct(r,d,'projection',menu=menu)
    for r,x in [(2,F(1,8)),(3,F(1,4))]:
        pi=x**r
        g=(2*x-x*x)**r
        y=(pi-pi*pi/4)/g
        print('capped projection r, x, pi, Gtop, y(top), Hup_Z',r,x,pi,g,y,float(g)*h(float(max(y,F(1,2)))))
