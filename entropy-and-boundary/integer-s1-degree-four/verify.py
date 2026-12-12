"""Exact dual checks, using unbounded Python integers."""
from math import comb as C
from pathlib import Path
import sys
S=10**9
def parts(left,b=2):
    yield ()
    for j in range(b,left+1):
        for tail in parts(left-j,j):
            yield (j,)+tail

def point_price(n,p,l,low):
    z=[C(n-1-sum(p),i)for i in range(n)]
    for b in p:
        z=[sum(z[j-i]*C(b,i) for i in range(min(b,j+1)))for j in range(n)]
    return (60*sum(l[j+1]*z[j] for j in range(n))
            +20*low[0]*(n-3)*p.count(2)+15*low[1]*p.count(3)
            +low[2]*(12*p.count(4)+60*C(p.count(2),2)))

def extra():
    from fractions import Fraction as Q
    p=Q(243,2048)
    assert (Q(103,50))**2 > Q(4,3)**5
    assert p*(1-p)+p*p*(8*Q(53,50)-Q(10,9)) < Q(27,128)
    for n,a in [(43,7),(45,7),(45,8),(61,8)]:
        w=4*(Q(27,128)*n+(a-n*p)**2)
        assert 4*(a*a-n+w)>((a-1)**2-w)**2
    assert (61*p-1)**2>3*61*Q(27,128)
    assert 19*Q(3,4)**9/2<Q(3,4)

def verify(it,n,d,deck):
    def row(k):
        a=list(map(int,next(it).split()))
        assert len(a)==k
        return a
    assert row(2)==[n,d]
    w,l,m=[row(n+1) for _ in range(3)]
    start=2 if d==5 else 3
    cap=row(C(n+2-start,2))
    assert min(m+cap)>=0
    if d==4:assert min(l)>=0
    assert not any(l[:3])
    pay={}
    for r in range(n,start-1,-1):
        a=0
        for c in range(n-r,-1,-1):
            a+=cap.pop()
            pay[r,c]=a
    V=2**n
    # Use denominator 2^18 for the variance and 15 for triple overlaps.
    den=15*2**18 if d in (0,4) else 60*2**22
    if d==5:den=105
    total=sum(w[s]*C(n,s)for s in range(n+1))*den
    low=[0]*3
    if d in (1,2,3):
        low=row(3)
        if d==1:
            assert not any(m)
            types=parts(n-1)
        elif d==2:
            assert not any(low)
            types=[(2,)*i for i in range(2,6)]
        else:
            assert not any(l+low)
            types=[()]
        # Sign of this term is opposite to the link lower bound.
        total+=2**22*n*max(point_price(n,p,l,low) for p in types)
        for a,t in enumerate(m):
            total+=60*V*t*(n*27*32768+(2048*a-243*n)**2)
    elif d==5:
        assert not any(l+m)
        sub=row(20)
        charge,h2,h3,mix,single=sub[15:]
        assert charge>=0
        # Each triple-pair intersection size uses a different multiplicity.
        weights=[
            *[15*x for x in sub[:15]],15*charge,3*charge,charge,
            3*mix,mix,0,15*h2,15*h3
        ]
        # For intersections 0,1,2 the pair-triple multiplicities are 5,15,35.
        weights=[x*7 for x in weights]
        weights[20]=3*mix
        maxima=[max(sum(a*b for a,b in zip(weights,v))for v in deck if v[0]==i) for i in [0,1]]
        print('Pair certificate local maxima times 105',maxima)
        total+=den*(charge*C(29,2)+single)+den//105*(140*maxima[0]+70*maxima[1])
    elif d==4:
        for s in range(3,n+1):
            links=sum(C(d,i)*2**i*C(n-1-2*d,s-1-i)
                      for i in range(min(s-1,d)+1))
            total-=den*n*links*l[s]
        for a,t in enumerate(m):
            total+=15*V*t*(n*(81*256+8*81*175)+(512*a-81*n)**2)
    else:
        assert not any(l+m)
        sub=row(11)
        charge=sub.pop()
        assert charge>=0
        def local(profile):
            return 15*sum(a*b for a,b in zip(profile,sub))+charge*sum(a*b for a,b in zip(profile[10:],(15,3,1)))
        mx=max(map(local,deck))
        print('six-set maximum, times 15 =',mx)
        total+=den*(charge*C(31,2))+2**18*210*mx
    def z(r,t):
        s=r+t
        x=S*((t==1)-(t==0))-w[s]+(1 if d==4 else -1)*l[s]*t-sum(b*max(a-t,0)**2 for a,b in enumerate(m))
        if d==5 and r:
            if s<=6:x-=C(10-s,4)*sub[C(s-1,2)+t]
            if (r,t)==(3,0):x-=28*charge+mix
            if (r,t)==(2,0):x-=single
        if not d and r:
            if s<=6:x-=C(10-s,6-s)*sub[C(s-2,2)+t]
            if s==3:x-=30*charge
        if (r,t) in [(3,1),(4,0),(5,0)]:x-=low[[(3,1),(4,0),(5,0)].index((r,t))]
        return x
    # No singleton. Each pair outside the family has empty core.
    total+=den*sum(C(n,t)*(z(0,t) if t<3 else max(0,z(0,t))) for t in range(n+1))
    if d==5:total-=den*z(0,2)
    for r in range(start,n+1):
        u=n-r
        excess=0
        for c in range(u+1):
            residual=z(r,0)+r*pay[r,c]
            if d==5 and r==3:residual-=h2*C(c,2)*(7-c)+h3*C(c,3)
            if c:residual+=c*z(r,1)
            if u>c:residual-=(u-c)*pay[r+1,c]
            if c>=2:
                P=C(c,2)
                y=z(r,2)
                bprice=2*pay[r+2,c-2]
                T=C(c,3)
                penalty=0
                if c>=3:
                    penalty=min(max(0,-z(r,3)),3*pay[r+3,c-3])
                # At most three breakpoints in the piecewise linear upper bound.
                opts=[0,P]
                if c>=3:opts.extend([c*(c-1)//6,(c*(c-1)+5)//6])
                residual+=max((P-b)*y-b*bprice-penalty*max(0,T-b*(c-2))for b in opts)
            excess=max(excess,residual)
        # Charge roundoff per possible row. Use the whole rank budget for t>=3.
        total+=den*excess*C(n,r)
        total+=den*sum(C(n,r+t)*max(0,z(r,t)) for t in range(3,u+1))
    goal=V*S*den
    print('n',n,'mode',d,'upper ppm (ceil)',-(-10**6*total//goal),'floor',total//(S*den))
    if d==5:assert total<257*den*S
    elif d:assert 4*total<goal
    else:assert total<254*den*S
    return total
def main(folder):
    deck=[list(map(int,s.split()))for s in (folder/'deck.data').read_text().splitlines()]
    assert all(len(v)==23 for v in deck)
    short=[v[1:2]+v[3:5]+v[6:9]+v[10:14]+v[15:18]for v in deck if not v[0]]
    assert len(set(map(tuple,short)))==12149
    with open('prices.txt') as it:
        vals=[verify(it,10,0,short)]+[verify(it,n,4,deck)for n in range(9,50)]
        assert it.read().strip()==''
    with open('linear.txt') as it:
        vals+=[verify(it,n,1 if n<=15 else 2 if n<=20 else 3,deck) for n in range(11,43)]
        assert it.read().strip()==''
    with open('one.txt')as it:
        vals.append(verify(it,10,5,deck))
        assert not it.read().strip()
    extra()
    (folder/'bounds').write_text(''.join(str(v)+'\n' for v in vals))
    assert (4**4*4**8-3**4*(4**8-3**8))**50*8**8 < (4**12)**50
if __name__=='__main__':main(Path(sys.argv[1]))
