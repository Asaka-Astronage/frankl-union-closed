from game import *
from math import comb
import sys
sys.setrecursionlimit(8000)
d=1024;r=5;m=6;ell=d+r+2;K=4*(m*(d+1)+ell+r)
R=1<<d;N=(1<<r)+1+(r+1)*(1<<ell)
# block scores for physical weights on root, leaf, L, D, special
n=[m,m*d,ell,r,K]
def aux(w):
    b,c,x=w[2:]
    V=['bottom']+[('A',j) for j in range(r+1)]+[('B',i,j) for i in range(ell+1) for j in (r-1,r)]
    I={y:i for i,y in enumerate(V)}
    E=[(0,I[('A',0)]),(0,I[('B',0,r-1)])]
    Qs=[(0,0,0)];mass=[1]
    for j in range(r+1):
        Qs.append((ell,j,0));mass.append(comb(r,j))
        if j<r:E.append((I['A',j],I['A',j+1]))
        else:E.append((I['A',r],I['B',ell,r]))
        if j==r-1:E.append((I['A',j],I['B',ell,j]))
    for i in range(ell+1):
        for j in [r-1,r]:
            k=I['B',i,j]
            Qs.append((i,j,K));mass.append(comb(ell,i)*comb(r,j))
            if j<r:E.append((k,I['B',i,j+1]))
            if i<ell:E.append((k,I['B',i+1,j]))
    assert sum(mass)==N
    G=[i*b+j*c+k*x for i,j,k in Qs]
    u=sum(z*t for z,t in zip(mass,G));v=N
    while True:
        U=cut([(z*(u-v*t))*(N+1)-z for z,t in zip(mass,G)],E)
        f=sum(mass[i]*G[i] for i in U);g=sum(mass[i] for i in U)
        if f*v==u*g:break
        assert f*v<u*g
        u,v=f,g
    S=set(U)
    A=[V[i] for i in sorted(S-{j for i,j in E if i in S})]
    return [Q(sum(mass[i]*Qs[i][t] for i in U),g*y) for t,y in enumerate(n[2:])],A,g
def value(name,w):
    p,A,g=aux(w);p=[Q(R,R+1),Q(R,2*(R+1))]+p
    z=sum(t*a*b for t,a,b in zip(n,w,p))/sum(t*a for t,a in zip(n,w))
    print(name,'minima',A,'aux size',g,'below half',z<Q(1,2),float(z),'exact',z)
    return p
if __name__=='__main__':
    # Mixture of uniform auxiliary and upper cone of full L, the latter with mass 2/R.
    a=Q(R,R+1)
    p,A,g=aux([1,1,1,1,1])
    q=[Q((1<<r)+(r+1)*(1<<(ell-1)),N),Q((1<<(r-1))+r*(1<<ell),N),Q((r+1)*(1<<ell),N)]
    assert max((1-Q(2,R))*x+Q(2,R)*y for x,y in zip(q,p))<=a
    print('joint V',a)
    value('atom',[1,0,1,r-1,r])
    value('join',[1+d,1,1+2*r,1+(r-1)*(ell+1),r*(ell+1)])
    value('tilt',[1<<int(16*t) for t in [a,a/2]+q])
    w=[1]*5
    for i in range(9):
        p=value('uniform' if not i else 'MWU'+str(i),w)
        w=integral([y*(1+x) for x,y in zip(p,w)])
