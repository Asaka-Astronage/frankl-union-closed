"""Note 46. A changed forecast mean, with the original pointwise certificate.
Input: Long's weights.txt from the pinned revision. No solver or floating point.
The original comparisons of pairs of rectangles must be checked separately.
"""
from fractions import Fraction as Q
from functools import lru_cache
from hashlib import sha256
from pathlib import Path
import sys

def require(test, *data):
    if not test:
        raise ArithmeticError(data)

PIN = 'f54baf1222a616656fc5529d70a16731f463694f5723c368a92aca28dc4a56bb'
D, k0, q0, delta = map(Q, ('1.8047', '.764', '.59834', '.00000355'))
q = q0-delta
slack = Q(1,10**8)
target = D+slack
# Integers divided by 10^6. For the ranges [i,i+5]/1000, ordered by
# left and right endpoint, bound W - ((t-l)V+ + (r-t)V-)/delta by a+b*x+c*h(x).
PLANES = {
    585: [(553849,-504049,1476671), (399465,-392493,1666002)],
    590: [(1508063,-707662,193376), (506729,-473343,1567177)],
    595: [(393706,-295555,1485183), (414527,-391700,1617301)],
    600: [(732170,-650321,-882744), (657404,-590208,-804554)],
}

# Integer endpoints enclosing 10^22 log(u); no calls to log or exp.
S=10**22
def small(u):
    require(1<=u<=2)
    v=(u-1)/(u+1)
    L=2*S*sum(v**j/j for j in range(1,44,2))
    R=L+2*S*v**45/(45*(1-v*v))
    return int(L),int(R)+1
two=small(Q(2))

@lru_cache(None)
def neglog(x):
    require(0<x<=1)
    n=0
    while x<1:
        x*=2
        n+=1
    a,b=small(x)
    return Q(n*two[0]-b,S),Q(n*two[1]-a,S)

@lru_cache(None)
def H(x):
    if x in (0,1):return (Q(0),Q(0))
    return tuple(x*u+(1-x)*v for u,v in zip(neglog(x),neglog(1-x)))

def envelope(xs,ys,abc):
    # ys is piecewise linear. If c<0 use an upper tangent for h on each
    # subinterval. Otherwise concavity makes the knot checks sufficient.
    a,b,c=abc
    if c>=0:
        for x,y in zip(xs,ys):
            require(a+b*x+c*H(x)[0]>=y,abc,x,y)
        return len(xs)
    accepted=0
    stack=list(zip(xs,xs[1:],ys,ys[1:]))
    while stack:
        l,r,u,v=stack.pop()
        m=(l+r)/2
        hi,lo=neglog(m)[1],neglog(1-m)[1]
        if all(a+b*x+c*(x*hi+(1-x)*lo)>=y for x,y in [(l,u),(r,v)]):
            accepted+=1
        else:
            require(r-l>Q(1,10**14),abc,l,r,u,v)
            mid=(u+v)/2
            stack.extend([(l,m,u,mid),(m,r,mid,v)])
    return accepted

def parse(path):
    raw=Path(path).read_bytes()
    require(sha256(raw).hexdigest()==PIN)
    data=iter(map(int,raw.split()))
    def take(n):
        return [next(data) for _ in range(n)]
    def counted():
        return take(next(data))
    def read(n,d=10**10):
        return [Q(x,d) for x in take(n)]
    def nodes(grid,ks):
        out=[Q(0)]+[Q(grid[j],10**8) for j in ks]+[Q(1)]
        require(all(l<r for l,r in zip(out,out[1:])))
        return out
    def base(c,e):
        return sum(x*y for x,y in zip(c,(1,2*q,q*q,2*e,2*q*e,e*e)))
    small_margin=2*q*(k0+Q(3,4))-Q(25,4000)-target
    require(small_margin>0 and 0<q<q0 and H(q)[1]<Q('.674'))
    print('omission mean',q,'frequency threshold',1-q,'gain coefficient',slack)
    print('tiny entropy margin over target',small_margin,'coverage h(q) < .674')
    grid,sigma,ks=counted(),counted(),counted()
    xs=nodes(grid,ks)
    require(len(grid)==len(sigma))
    prior=0
    low=[]
    for _ in range(next(data)):
        l,r,lam=read(3,10**8)
        require(prior==l<r)
        prior=r
        c=read(6)
        a,b,d,f=read(4)
        vs=read(len(ks))
        take(2*len(grid))
        require(c[5]<=0 and f<=0)
        M=max([Q(0)]+[v/H(x)[0] for x,v in zip(xs[1:-1],vs)])
        require(all(H(x)[0]>0 for x in xs[1:-1]))
        require(all(M*H(x)[0]>=v for x,v in zip(xs[1:-1],vs)))
        for e in (Q(1,4000),Q('.366')):
            for z in (l,r):
                B=base(c,e)+2*z*(a+b*q+d*e)+f*z*z
                margin=B/e-2*delta*M-target
                require(margin>0,l,r,e,z,margin)
                low.append(margin)
    require(len(low)==92 and prior>=Q('.39')>=(9*Q('.366')+q)/10)
    print('low mean checks',len(low),'min surplus >',int(min(low)*10**10)-1,'/ 10^10')
    prior=366
    hi=[]
    used=[]
    for _ in range(next(data)):
        grid=counted()
        rho=next(data)
        for _ in range(next(data)):
            left,right=take(2)
            require(prior==left<right)
            l,r=Q(left,1000),Q(right,1000)
            prior=right
            take(2*len(grid))
            ks=counted()
            xs=nodes(grid,ks)
            c=read(6)
            def curve():
                return [Q(0)]+read(len(ks))+[Q(0)]
            W,P,N=curve(),curve(),curve()
            require(min(P+N)>=0 and c[5]<=0)
            for i,t in enumerate([l,r]):
                M=max(W)
                if left in PLANES:
                    require(right==left+5)
                    a,b,d=[Q(z,10**6) for z in PLANES[left][i]]
                    ys=[w-((t-l)*p+(r-t)*n)/delta for w,p,n in zip(W,P,N)]
                    n=envelope(xs,ys,(a,b,d))
                    # The *actual* mean entropy may be anywhere in [l,r].
                    M=a+b*q+d*(r if d>=0 else l)
                    used.append((left,i))
                    print('envelope',left,'side',i,'nodes or intervals',n,'upper mean',M)
                margin=(base(c,t)-2*delta*M)/t-target
                require(margin>0,left,right,i,margin)
                hi.append((margin,left,i))
        take(7*len(grid)*(len(grid)-1))
    require(next(data,None)==None and prior==674 and len(hi)==68)
    require(used==[(j,i) for j in PLANES for i in (0,1)])
    print('high mean checks',len(hi),'min surplus, left, side',*min(hi))
    require(min(hi)[0]>Q(1,10**9))
    print('PASS mean transfer only. Requires the original pointwise inequalities.')
if __name__=='__main__':
    default=Path('weights.txt')
    if len(sys.argv)>2 or (len(sys.argv)==1 and not default.is_file()):
        raise SystemExit('Usage: python3 -IB move.py /path/to/weights.txt')
    parse(sys.argv[1] if len(sys.argv)>1 else default)
