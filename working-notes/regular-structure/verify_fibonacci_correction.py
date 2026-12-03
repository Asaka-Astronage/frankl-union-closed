"""Exact Fibonacci-game degree correction and full high-row completion on small grounds."""
from itertools import combinations,product
from random import Random

def fib_data(m):
    f=[0,1,1]
    while len(f)<=m+2:f.append(f[-1]+f[-2])
    v=[f[m-1]]+f[1:m+1];w=[v[0]]+v[:0:-1]
    sets=[sum(1<<j for j in range(2,m+1,2))]
    for i in range(1,m+1):
        s=(1 if i%2 else 0) +sum(1<<j for j in range(1,i))+sum(1<<j for j in range(i+2,m+1,2))
        sets.append(s)
    return v,w,sets

def inverse(m,h): # Solve C^T z = -h by reversal; no floating point.
    a=[h[0]]+h[:0:-1]
    y=[1]+[(-1)**i for i in range(1,m+1)]
    x=[1]+[(-1)**(i+1) for i in range(1,m+1)]
    b=[s*t for s,t in zip(y,a)]
    u=[(b[0]-v)//2 for v in b[1:]]
    for i in range(m):u[i]-=sum(u[j] for j in range(i) if (i-j)%2)
    u=[b[0]-sum(u)]+u
    u=[s*t for s,t in zip(u,x)]
    return [u[0]]+u[:0:-1]

def packed(indices):return sum(1<<j for j in indices)
def join(f):
    out={0}
    for x in f:out|={x|y for y in out}
    return out

def lifts(m):
    v,w,S=fib_data(m)
    # One twin pair per column suffices to check the high-pattern symmetries.
    def block(j,side,role):return 1<<(6*j+3*side+role)
    def corrective(s,a):
        return sum(block(j,side,a)+((s>>j)&1)*block(j,side,(a+1)%3)
                   for j in range(m+1) for side in range(2))
    corr=[corrective(s,a) for s in S for a in range(3)]
    full=(1<<(6*(m+1)))-1
    phases=[]
    for a in range(3):
        phase=sum(block(j,0,a)+sum(block(j,1,b) for b in range(3) if b!=a) for j in range(m+1))
        phases += [phase,full^phase]
    generators=phases+corr
    all_unions=join(generators)
    high=all_unions-set(generators)-{0}
    assert all(x|y in high for x,y in combinations(generators,2))
    assert all(x|y in high for x in high for y in generators)
    assert all(x&(7<<j) for x in high|set(generators) for j in range(0,6*(m+1),3))
    dens=[]
    for j in range(m+1):
        ds={sum(2*((z>>(6*j+i))&1)-1 for z in high) for i in range(6)}
        assert len(ds)==1
        dens.append(ds.pop())
    return v,w,S,dens,len(high)

rng=Random(61803)
num=0
for m in range(4,42,2):
    v,w,S=fib_data(m);N=sum(v)
    assert all(2*sum(t for i,t in enumerate(v) if z>>i&1)==N-1 for z in S)
    assert all(2*sum(t for z,t in zip(S,w) if z>>i&1)==N-1 for i in range(m+1))
    union=join(S);assert len(union)<=32*(m+1)+1
    for _ in range(300):
        base=1001
        h=[base+2*rng.randrange(-16,17) for j in range(m+1)]
        z=inverse(m,h)
        assert all(abs(a-base*b)<=320*b and a>0 for a,b in zip(z,w))
        assert all(sum(t*(2*((s>>i)&1)-1) for s,t in zip(S,z))==-h[i] for i in range(m+1))
        num+=1
print('integer inverse, uniform degrees and positive perturbed solutions:',num,flush=True)
for m in (4,6,8,10,12,14):
    v,w,S,e,L=lifts(m)
    # A fixed small extra-hole family independent of the main high pattern.
    auxpatterns=7
    ground=20*(L+1)*auxpatterns+6*sum(v)
    for xi in (0,1,ground):
        h=[ground-1+auxpatterns*k+xi for k in e]
        z=inverse(m,h)
        assert min(z)>0
        assert all(sum(t*(2*((s>>i)&1)-1) for s,t in zip(S,z))+h[i]-xi==-xi for i in range(m+1))
    print('actual high upsets on all six phase rotations m,N,#patterns:',m,sum(v),L,flush=True)
