"""Exact fixed-rule tests on the 112-billion-row separating Petersen lift."""
from examples import *

K=300
G=Game(close(petersen()[0]))
classes=[0]*K+[i for i in range(1,15) for _ in range(2)]
holes=[(i,) for i in range(K+28)]+[(K+2*i,K+2*((i+1)%14)+1) for i in range(14)]
total=G.m**4+4*len(holes)
def logical(w):
    a=[0]*15
    for i,x in zip(classes,w):a[i]+=x
    return a
def certify(w):
    a=logical(w);z,U=G.worst(a);m=len(U);B=set(U)
    counts=G.count(U)
    forced={h for h in holes if any(not any(G.R[j]>>classes[i]&1 for i in h) for j in U)}
    size=m**4+4*len(forced)
    d=[counts[c]*m**3+4*len(forced)-sum(i in h for h in forced) for i,c in enumerate(classes)]
    V=Q(sum(i*x for i,x in zip(d,w)),size*sum(w))
    assert all(1-Q(sum(w[i] for i in h),4*sum(w))>V for h in holes)
    gain=4*(V-z)
    print(m,G.witness(U)[:8],len(forced),float(z),float(gain),float(V),flush=True)
    score=[Q(sum(a[i] for i in bits(x)),sum(a)) for x in G.R]
    def verify(Bonus,mask=0):
        # Force every old vertex in the cut to hit mask if a new row is excluded.
        costs=[z-x+b for x,b in zip(score,Bonus)]
        raw=integral([abs(x) for x in costs])
        C=[p if x>=0 else -p for x,p in zip(costs,raw)]
        if mask:
            forbid=-sum(map(abs,C))-1
            C=[v if mask&x else forbid for v,x in zip(C,G.R)]
        T=cut(C,G.E)
        assert all(not mask or G.R[j]&mask for j in T)
        return sum(costs[j] for j in T)
    assert verify([gain if i not in B else Q(0) for i in G.all])<=0
    for H in {sum(1<<classes[i] for i in h) for h in forced}:
        v=verify([gain]*G.m,H)
        if v>=0:print('mask',H,'excess',float(v))
        assert v<0
    return V,d,size
if __name__=='__main__':
    print('separating',total)
    assert total==112386529449
    assert all((16*(379*579**3+4*len(holes)-i))//total==10 for i in (1,2))
    a=[1]*len(classes)
    for j in range(9):
        v,d,m=certify(a)
        print('MWU',j,'value',v,'size',m)
        a=primitive([x*(m+y) for x,y in zip(a,d)])
    assert all(len([x for x in G.gen if G.R[x]&1<<i])==2 for i in range(15))
    print('uniform,atom,join,tilt all match step zero')
