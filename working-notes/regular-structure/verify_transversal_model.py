"""Materialized small triple-partition models and integer bounds for the infinite sequence."""
from fractions import Fraction as F
from itertools import combinations
from math import comb,isqrt

def mask(offset,length):
    return ((1<<length)-1)<<offset

def deletions(base, positions, limit):
    return [base^sum(1<<i for i in hole)
            for j in range(limit+1) for hole in combinations(positions,j)]

def check(m,l,t,q):
    d=2*l+q;c=2*d-2*t;n=m+3*c;top=(1<<n)-1
    v=mask(m,d);u=mask(m+d,c);group=[0]*4
    triples=[]
    for i in range(m//3):
        g=0 if 2*i < m//3 else 1
        group[g]|=1<<(3*i)
        group[3-g]|=3<<(3*i+1)
        triples.append(7<<(3*i))
    others=list(range(m,m+d))+list(range(m+d+c,n))
    triples += [(1<<(m+d+i)) | (1<<others[2*i]) | (1<<others[2*i+1]) for i in range(c)]
    assert sum(triples)==top and all(z.bit_count()==3 for z in triples)
    arms=[]
    for mode in range(2):
        j=group[mode]|group[2+mode]
        main=deletions(j,[i for i in range(m) if group[2+mode]>>i&1],1)
        aux=deletions(v,range(m+mode*l,m+(mode+1)*l),t)
        arms.append({x|y|u for x in main for y in aux})
    r={group[2]|group[3]|u|mask(m,2*l)|(i<<(m+2*l)) for i in range(1<<q)}
    family=set()
    for z in arms[0]|arms[1]|r:
        family.update([z|x for x in family]+[z])
    family|={top}|{top^(1<<i) for i in range(n)}
    assert all(all(x&z for z in triples) for x in family)
    assert all(x|y in family for x,y in combinations(family,2))
    h=(m//3+1)**2
    assert len(family)==sum(map(len,arms))+len(r)+h+2+n+1
    for i in range(m):
        if not (group[0]>>i&1):continue
        for j in range(m):
            if not (group[1]>>j&1):continue
            assert {x for x in family if not x&((1<<i)|(1<<j))}==r
            assert sum((x>>i)&(x>>j)&1 for x in family)==h+n-1
    return n,len(family)

for m,l,t,q in ((6,2,1,1),(12,2,1,2),(12,4,1,3),(18,2,1,3),(24,2,0,1),(24,4,1,2)):
    print('full union closure & triples, m,L,t,q,n,M:',m,l,t,q,*check(m,l,t,q))

for l in (32,48,64,80,96,128,160):
    t=l//8;a=sum(comb(l,j) for j in range(t+1))
    p=isqrt(a)//6;m=6*(p+int(a>(6*p+3)**2))
    q=(m*m//3).bit_length()-1;b=1<<q
    d=2*l+q;c=2*d-2*t;n=m+3*c;k=n//2-1
    count=2*(m//3+1)*a;h=(m//3+1)**2; rem=h+2+n+1;total=count+b+rem
    ex=F(1,m//3+1)+F(1,6)+F((b+rem)*(n-k),count)
    assert min(m//6+t+1-q,2*a-rem-b,b-rem)>0
    assert total<n**3 and ex<1
    print('actual size and two fibres, m,L,n,M,00,11:',m,l,n,total,b,h+n-1)
