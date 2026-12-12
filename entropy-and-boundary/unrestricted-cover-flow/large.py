from examples import *
from collections import Counter

def orbit_test(name,rep,rows,successors,features,weights):
    count=Counter(map(rep,rows));R=sorted(count)
    idx={x:i for i,x in enumerate(R)}
    E=[(idx[x],idx[y]) for x in R for y in set(map(rep,successors(x)))]
    C=[features(x) for x in R]
    mult=[count[x] for x in R];M=sum(mult)
    print(name,'M,orbits,arcs',M,len(R),len(E))
    for w in weights:
        p=[sum(a*b for a,b in zip(w,row)) for row in C]
        v=sum(a*b for a,b in zip(mult,p));d=M
        while True:
            U=cut([(v-d*x)*(M+1)*b-b for x,b in zip(p,mult)],E)
            u=sum(p[i]*mult[i] for i in U);e=sum(mult[i] for i in U)
            assert u*d<=v*e
            if u*d==v*e:break
            v,d=u,e
        assert e==M
        print('per bit',w,'worst=full',Q(u,e*sum(a*b for a,b in zip(w,C[-1]))))
    return mult,C

def cyclic():
    k=16; tag=1<<16
    def rot(x,r):return ((x>>r)|(x<<(16-r)))&65535
    gates={rot(16255,r) for r in range(16)}
    ext=[x|tag for x in range(tag) if any(x&g==g for g in gates)]
    rows=set(range(tag))|set(ext)
    assert len(rows)==65609
    def rep(x):return min(rot(x&65535,r) for r in range(16))|(x&tag)
    def succ(x):return [x|1<<i for i in range(17) if not x>>i&1 and x|1<<i in rows]
    def feat(x):return ((x&65535).bit_count(),x>>16)
    d=sum(x&1 for x in rows)
    assert d>len(ext) and len(gates)==16 and sum(x&1 for x in gates)==13
    pair=[1,1]
    # MWU iterates stay between uniform physical and uniform core
    orbit_test('cyclic',rep,rows,succ,feat,[(1,0),pair,(14,16),(2**(16*d//len(rows)),1)])
    a=(d+len(rows))**8;b=(len(ext)+len(rows))**8
    print('V=uniform maximum',Q(d,len(rows)),'MWU8',Q(16*a*d+b*len(ext),len(rows)*(16*a+b)))

def PG4():
    # GF(4), polynomial basis modulo t^2+t+1
    def times(i,j):
        z=(i if j&1 else 0)^((i<<1) if j&2 else 0)
        return z^7 if z&4 else z
    V=[(1,i,j) for i in range(4) for j in range(4)]+[(0,1,i) for i in range(4)]+[(0,0,1)]
    gen=[sum(1<<i for i,y in enumerate(V) if not reduce(lambda a,b:a^b,[times(a,b) for a,b in zip(x,y)])) for x in V]
    for g in [gen,[(1<<21)-1-x for x in gen]]:
        R=close(g);I={x:i for i,x in enumerate(R)}
        assert all(x.bit_count()==g[0].bit_count() for x in g)
        E=[(I[x],I[y]) for x in R for y in {x|a for a in g} if x!=y]
        d=[sum(x>>i&1 for x in R) for i in range(21)]
        assert len(set(d))==1
        m=len(R);U=cut([(21*d[0]-m*x.bit_count())*(m+1)-1 for x in R],E)
        assert len(U)==m
        print('PG4',g[0].bit_count(),m,Q(d[0],m))
def factor_checks():
    k=20000;m=8
    v=Q(k,k+2)
    assert Q(k-1,k)>v and (k*Q(k-1,k)+1)/(k+2)==v
    print('D power', (k+2)**m,v)
    # Boolean core with an extra top, power and product cases
    for d,b in [(11,6),(1,1),(12,0)]:
        v=Q(2**(d-1)+1,2**d+1)
        assert Q(1,2)<v<Q(1)
        print('one gate + free cube',d,b,(2**d+1)*2**b,v)
    # symbolic auxiliary O + D + clone factors
    d=1024;r=5;m=6;ell=d+r+2;K=4*(m*(d+1)+ell+r)
    L=2**ell; D=2**r; N=1+L*(r+1)+D
    a=Q(2**d,1+2**d)
    print('joint',m,d,r,ell,K,'V>=2^d/(1+2^d), and special cap',Q((r+1)*L,N)>a)
if __name__=='__main__':
    cyclic();PG4();factor_checks()
