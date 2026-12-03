"""Exact two-level tags, finite joins, pooling, and asymptotic integer instances."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from math import comb
from random import Random
from verify_cubic_fibres import balanced_slice


def cutoff(b,count):
    total=0
    for j in range(b,-1,-1):
        total+=comb(b,j)
        if total>=count:return j
    raise ValueError('insufficient old block')


def data(t,g,R,b,d,n,D):
    r=d+2
    assert t%2==g%2==1 and d>=2
    m=((g+1)**2+r*(t*t-1)+n)//2
    v=(t+1)*m+(g*g-1+r*(t+1)**2+n)//2
    u0,u1=cutoff(b,v),cutoff(b,m)
    pad=n//2-D-(R*t+g-1+b+u0)
    flag=R-g-1+u0-u1-d
    dummy=n-(2*R*t+2*g+2*b+d+pad+flag)
    assert min(pad,flag,dummy-2)>0 and u0<u1
    def old_total(s,count):
        return s*count+sum((j-s)*comb(b,j) for j in range(s+1,b+1))
    M=2*((g+1)*v+(t+1)*m)+(g+1)**2+r*(t+1)**2+n+2
    primary=2*((g+1)*(v*(R*t+b+pad)+old_total(u0,v))+v*g*g)
    secondary=2*((t+1)*(m*(2*g+b+pad+flag+d)+old_total(u1,m))+m*R*t*t)
    high1=(g+1)**2*(2*R*t+2*b+pad)+2*g*g*(g+1)
    high2=r*((t+1)**2*(2*g+2*b+pad+flag)+2*R*t*t*(t+1))+d*d*(t+1)**2
    weight=primary+secondary+high1+high2+n+n*(n-1)+n-2
    assert 2*weight<=M*n
    assert -2*m+(g+1)**2+r*(t*t-1)+n==0
    assert -2*v+2*(t+1)*m+g*g-1+r*(t+1)**2+n==0
    return m,v,u0,u1,pad,flag,dummy,M,weight


def finite():
    t=g=3;R=10;b=12;d=2;n=150;D=10
    m,v,u0,u1,pad,flag,dummy,M,weight=data(t,g,R,b,d,n,D)
    U=balanced_slice(b,u0,v);S=balanced_slice(b,u1,m)
    keys=[0,1,2,3];allkey=3
    sizes=(R*t,R*t,g,g,b,b,d,pad,flag,dummy)
    shifts=[];c=0
    for s in sizes:shifts.append(c);c+=s
    assert c==n
    full=[(1<<s)-1 for s in sizes]
    def pack(vals):
        return sum(x<<z for x,z in zip(vals,shifts))
    def options(count,block):
        a=(1<<(count*block))-1
        return [a^(((1<<block)-1)<<(i*block)) for i in range(count)]+[a]
    main=options(t,R);second=options(g,1)
    def row(a,c,e,f,x,y,k,on):
        return pack((a,c,e,f,x,y,k,full[7],full[8] if on else 0,0))
    L,Rarm,H1,H2=set(),set(),set(),set()
    for a in second:
        for x in U:
            L.add(row(main[-1],0,a,0,full[4],x,0,False))
            Rarm.add(row(0,main[-1],0,a,x,full[5],0,False))
    pure0=set(L)
    for a in main:
        for x in S:
            L.add(row(a,0,second[-1],second[-1],full[4],x,allkey,True))
            Rarm.add(row(0,a,second[-1],second[-1],x,full[5],allkey,True))
    for a in second:
        for c in second:H1.add(row(main[-1],main[-1],a,c,full[4],full[5],0,False))
    for a in main:
        for c in main:
            for k in keys:H2.add(row(a,c,second[-1],second[-1],full[4],full[5],k,True))
    top=(1<<n)-1
    F=L|Rarm|H1|H2|{top,top^(3<<(n-2))}|{top^(1<<i) for i in range(n)}
    assert len(F)==M and sum(map(int.bit_count,F))==weight and min(map(int.bit_count,F))==n//2-D
    assert all(2*sum(x>>i&1 for x in F)==M for i in range(2*R*t+2*g))
    for x,y in combinations_with_replacement(F,2):assert (x|y) in F
    pairs={}
    for i in range(t):
        for j in range(t):
            mask=(1<<(i*R))|(1<<(t*R+j*R))
            cell={x for x in F if not x&mask}
            assert len(cell)==2*m+len(keys)
            assert sum((x>>shifts[6])&allkey != allkey for x in cell)==len(keys)-1
            pairs[i,j]=cell
    for ij in ([(0,1)],[(0,0),(1,1)],[(0,1),(0,2),(2,0)],list(pairs)):
        seeds=set.union(*(pairs[k] for k in ij));out=set(seeds)
        for z in sorted(seeds):out.update([x|z for x in out])
        assert out<=F and {x>>shifts[6]&allkey for x in out}==set(keys)
        a=len({i for i,j in ij});c=len({j for i,j in ij})
        assert sum(x>>shifts[6]&allkey!=allkey for x in out)<=len(keys)*(a+1)*(c+1)
        print('pooled logical pairs, seeds, true closure, all-key rows',
              len(ij),len(seeds),len(out),sum(x>>shifts[6]&allkey==allkey for x in out),flush=True)
    anchor_cells=0
    for y in Rarm:
        # Only primary left inputs must be represented; every U row is hidden by y.
        counts={}
        for z in F:
            pat=z&~y
            counts[pat]=counts.get(pat,0)+1
        for a in second:
            pat=row(main[-1],0,a,0,full[4],U[0],0,False)&~y
            assert counts[pat]>=v
            anchor_cells+=1
    kp=Q(sum(x>>shifts[6]&1 for x in F),M)
    print('n,M,min,mean,fair physical tags,parent key,00 key,anchors,label checks,all unordered joins',
          n,M,n//2-D,Q(weight,M),2*R*t+2*g,kp,Q(2*m+2,2*m+4),len(Rarm),anchor_cells,
          M*(M+1)//2,flush=True)


if __name__=='__main__':
    finite()
    for l in (8,16,32,64,128):
        t=g=(1<<l)-1;b=8*l;R=g+3*b
        n=2*(R*t+g+10*b)
        for d in (2,l):
            m,v,u0,u1,pad,flag,dum,M,weight=data(t,g,R,b,d,n,20)
            assert M<n**3 and Q(M,n*n*(d+2))<2
            keydegree=2*(t+1)*m+d*(t+1)**2+n+1
            assert keydegree*2<M and t*keydegree<3*M
            assert Q(d,d+2)>=Q(1,2)
            print('l,d,n,ceil-log2-M,M/(n^2 r) upper-millionths, original key upper-millionths,mean surplus above minimum upper hundredths',
                  l,d,n,(M-1).bit_length(),(10**6*M+n*n*(d+2)-1)//(n*n*(d+2)),
                  (10**6*keydegree+M-1)//M,(100*(weight-(n//2-20)*M)+M-1)//M,flush=True)
