"""Exact rational certificates for applying Das--Wu, Thm. 2.6."""
from fractions import Fraction as Q
from math import gcd

def series(x):
    z=(x-1)/(x+1)
    v=sum((2*z**(2*j+1)/(2*j+1) for j in range(16)),Q(0))
    return v,v+2*z**33/(33*(1-z*z))

def log_interval(x):
    x=Q(x)
    shift=0
    while x<1:
        x*=2
        shift-=1
    while x>=2:
        x/=2
        shift+=1
    lo,hi=series(x)
    l2,u2=series(Q(2))
    return lo+min(shift*l2,shift*u2),hi+max(shift*l2,shift*u2)

def entropy(z):
    lo,hi=log_interval(1/z)
    a,b=log_interval(1/(1-z))
    return z*lo+(1-z)*a,z*hi+(1-z)*b

def lambda_lower(alpha,ell):
    return entropy(2*alpha-alpha**2)[0]>=ell*entropy(alpha)[1]

def power_cap(k,ell,cap,elog=Q(15,8)):
    D=2**(k-1)
    A=ell*Q((k-1)*D,D-1)
    # cap^(ell-1) * (15/8) A > 2^A.
    lcm=lambda x,y:x*y//gcd(x,y)
    s=lcm((ell-1).denominator,A.denominator)
    return Q(cap)**int(s*(ell-1))*(elog*A)**s > 2**int(s*A)

def small(k,alpha,ell,cap,min_degree=2):
    assert lambda_lower(alpha,ell) and power_cap(k,ell,cap)
    D=2**(k-1)
    possible=[]
    for d in range(min_degree,1+int(alpha*cap)):
        for m in range(d,cap):
            if d>alpha*m: continue
            for t in range(1,1+d.bit_length()):
                if 2**(t-1)>d:continue
                collision=(t-2)*2**(t-1)+1
                if m<=D+t*d-collision:possible.append((m,d,t))
    expected=[] if k==2 or min_degree==4 else [(D+3,2,2)]
    assert possible==expected,(k,possible)
    print(k,alpha,ell,cap,possible)

if __name__=='__main__':
    for rec in [(2,Q(7,19),Q(10219,10000),29),(3,Q(2,7),Q(23,20),14),
                (4,Q(2,11),Q(4,3),24),(5,Q(2,19),Q(37,25),60),
                (6,Q(2,35),Q(159,100),160),(7,Q(2,67),Q(83,50),512)]:
        small(*rec)

    for k,ell,cap in [(4,Q(121,100),56),(5,Q(139,100),90),(6,Q(153,100),200),
                      (7,Q(162,100),600),(8,Q(169,100),1850),(9,Q(173,100),6500)]:
        small(k,Q(3,2**(k-1)+4),ell,cap,min_degree=4)
    from itertools import combinations_with_replacement
    all_tail=admissible=0
    for xs in combinations_with_replacement([1,5],2):
        for ys in combinations_with_replacement([2,6],2):
            T=xs+ys+(7,)
            all_tail+=1
            patterns=set(T)
            cols=[tuple((x>>i)&1 for x in T) for i in range(3)]
            if len(set(cols))==3 and max(map(sum,cols))<=3 and all((x|y) in patterns for x in T for y in T):
                admissible+=1
    assert admissible==0
    print('three low columns, two x-only and two y-only rows:',all_tail,'profiles,',admissible,'admissible')
    for k in range(3,12):
        head=(1<<(k-1))-1
        for r,patterns,d in [(2,[1,2,3],2),(3,[3,5,6,7],3)]:
            rows=set(range(head+1))|{head|(t<<(k-1)) for t in patterns}
            assert all(x|y in rows for x in rows for y in rows)
            cols=[tuple((x>>i)&1 for x in rows) for i in range(k+r-1)]
            assert len(set(cols))==len(cols) and sorted(map(sum,cols),reverse=True)[k-1]==d
    print('sharp examples, full joins and separation: k=3..11, two tails per k')

    assert Q(1957,720)*2*(Q(1,3)+Q(1,81)+Q(1,1215)+Q(1,15309))>Q(1883,1000)
    for k,l,cap in [(3,Q(1349,1250),47),(4,Q(13,10),28),(5,Q(147,100),60),
                    (6,Q(158,100),170),(7,Q(166,100),520)]:
        D=2**(k-1);a=Q(1,D//2+1)
        assert lambda_lower(a,l) and power_cap(k,l,cap,Q(1883,1000))
        head_limit=1 if k==3 else D//2
        for m in range(1,cap):
            for d in range(2,int(a*m)+1):
                for t in range(1,d.bit_length()+1):
                    assert m>head_limit+t*d-1-(t-2)*2**(t-1)
        print('intersecting: rank, lambda lower, exclusive size cap, no d>=2:',k,l,cap)
