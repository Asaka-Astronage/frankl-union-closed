"""Three nested slices and replicated secondary tags. All counts are integers."""
from itertools import combinations_with_replacement
from math import comb
from fractions import Fraction as Q
from random import Random
from verify_cubic_fibres import balanced_slice
from verify_quadratic_fibres import cutoff


def params(t,s,R,b,d,n,D,a):
    g=t;r=d+2
    m=((g+1)**2+r*(t*t-1)+n)//2
    v=(t+1)*m+(g*g-1+r*(t+1)**2+n)//2
    u,h,k=[cutoff(b,x) for x in (a,v,m)]
    p=n//2-D-(R*t+g*s+b+u)
    f=s+u-h;w=R-(g+1)*s+h-k-d
    dummy=n-2*(R*t+g*s+b)-d-p-f-w
    assert min(p,f,w,dummy-2)>0 and u<h<k
    M=2*(a+(g+1)*v+(t+1)*m)+(g+1)**2+r*(t+1)**2+1+n+1
    def old(level,count):
        return level*count+sum((j-level)*comb(b,j) for j in range(level+1,b+1))
    A=2*(a*(R*t+g*s+b+p)+old(u,a))
    B=2*((g+1)*(v*(R*t+b+p+f)+old(h,v))+v*s*g*g)
    C=2*((t+1)*(m*(2*g*s+b+p+f+w+d)+old(k,m))+m*R*t*t)
    Hbase=2*R*t+2*g*s+2*b+p
    H1=(g+1)**2*(2*R*t+2*b+p+f)+2*s*g*g*(g+1)
    H2=r*((t+1)**2*(2*g*s+2*b+p+f+w)+2*R*t*t*(t+1))+d*d*(t+1)**2
    mass=A+B+C+Hbase+H1+H2+n*n
    assert 2*mass<=M*n
    assert -2*m+(g+1)**2+r*(t*t-1)+n==0
    assert -2*v+2*(t+1)*m+g*g-1+r*(t+1)**2+n==0
    return m,v,u,h,k,p,f,w,dummy,M,mass


def small():
    t=3;s=4;R=20;b=12;d=2;n=220;D=10;a=2000
    m,v,u,h,k,p,f,w,dum,M,mass=params(t,s,R,b,d,n,D,a)
    sizes=(t*R,t*R,t*s,t*s,b,b,d,p,f,w,dum);starts=[];offset=0
    for z in sizes:starts.append(offset);offset+=z
    assert offset==n
    full=[(1<<z)-1 for z in sizes]
    def opts(c):
        return [((1<<(t*c))-1)^(((1<<c)-1)<<(i*c)) for i in range(t)]+[(1<<(t*c))-1]
    main=opts(R);sec=opts(s)
    def row(l,r,g,j,x,y,key,level):
        vals=(l,r,g,j,x,y,key,full[7],full[8] if level>=1 else 0,full[9] if level>=2 else 0)
        return sum(q<<start for q,start in zip(vals,starts))
    F=set();right=set()
    for level,amount,cut in ((0,a,u),(1,v,h),(2,m,k)):
        old=balanced_slice(b,cut,amount)
        mats=[(main[-1],sec[-1],0)] if level==0 else (
            [(main[-1],z,0) for z in sec] if level==1 else [(z,sec[-1],sec[-1]) for z in main])
        for ml,sl,sr in mats:
            for x in old:
                key=full[6] if level==2 else 0
                F.add(row(ml,0,sl,sr,full[4],x,key,level))
                right.add(row(0,ml,sr,sl,x,full[5],key,level))
    F.update(right)
    F.add(row(main[-1],main[-1],sec[-1],sec[-1],full[4],full[5],0,0))
    for l in sec:
        for r in sec:F.add(row(main[-1],main[-1],l,r,full[4],full[5],0,1))
    for l in main:
        for r in main:
            for key in (0,1,2,3):F.add(row(l,r,sec[-1],sec[-1],full[4],full[5],key,2))
    top=(1<<n)-1;F.add(top);F.update(top^(1<<i) for i in range(n))
    assert len(F)==M and sum(map(int.bit_count,F))==mass and min(map(int.bit_count,F))==n//2-D
    assert all(2*sum((x>>i)&1 for x in F)==M for i in range(2*t*(R+s)))
    assert sum((x>>starts[6])&1 for x in F)==2*(t+1)*m+d*(t+1)**2+n
    for x,y in combinations_with_replacement(F,2):assert x|y in F
    for i in range(t):
        for j in range(t):
            mask=(1<<(i*R))|(1<<(t*R+j*R))
            cell=[x for x in F if not x&mask]
            assert len(cell)==2*m+4 and sum(x>>starts[6]&3!=3 for x in cell)==3
    # Every primary input has the same outside part for each opposite pure anchor.
    base=[row(main[-1],0,sec[-1],0,full[4],x,0,0) for x in balanced_slice(b,u,a)]
    for y in right:assert all((z&~y)==(base[0]&~y) for z in base)
    print('n,M,minimum,mean,exact-half tags,right anchors,base rows per anchor,all unordered joins',
          n,M,n//2-D,Q(mass,M),2*t*(R+s),len(right),a,M*(M+1)//2,flush=True)


if __name__=='__main__':
    small()
    for l in (8,16,32,64):
        t=(1<<l)-1;b=12*l
        for d in (2,l,t):
            s=2*d+3*b;R=(t+1)*s+2*d+3*b;n=2*(R*t+t*s+10*(s+d+b))
            m,v,u,h,k,p,f,w,dum,M,mass=params(t,s,R,b,d,n,20,n*n)
            r=d+2
            assert 2*n*n<M<3*n*n
            assert (2*(t+1)*m+d*(t+1)**2+n)*t<M*2
            assert Q(r*(t+1)**2,2*t*m)<=Q(3,t)
            print('l,keys,n, M/n^2 upper millionths, parent all-key upper millionths, 00 simultaneous lower millionths',
                  l,d,n,(M*10**6+n*n-1)//(n*n),
                  ((2*(t+1)*m+r*(t+1)**2+n+1)*10**6+M-1)//M,
                  (2*m+1)*10**6//(2*m+r),flush=True)
