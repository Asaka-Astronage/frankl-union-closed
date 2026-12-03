"""Two rational calculations for the explicit 1-probe finite upper bound."""
from fractions import Fraction as Q
from itertools import product
from functools import reduce
from operator import and_

def counts(t,k,s):
    b=(k+1)**t
    m=b+2*(s+1)
    return m,(b+s+1,b*k//(k+1)+2*(s+1),2*s),(b,b*(k-1)//(k+1)+s+1,s-1)

def scan(t,k,s):
    # Enumerate every factor member. Record one representative per point orbit.
    top=(1<<k)-1
    choices=[top]+[top^(1<<j) for j in range(k)]
    intersections={x:reduce(and_,(y for y in choices if x|y==x)) for x in choices}
    present=[0]*3
    forced=[0]*3
    m=0
    for row in product(choices,repeat=t):
        present[0]+=1
        present[1]+=row[0]&1
        forced[0]+=1
        forced[1]+=intersections[row[0]]&1
        m+=1
    # missing=-1 designates the full E set. In a lower row all D are forced.
    # An upper row contains both full-D-free variations of base rows and a lower row.
    for upper in (0,1):
        for missing in range(-1,s):
            present[0]+=upper
            present[1]+=1
            present[2]+=missing!=0
            forced[1]+=not upper
            forced[2]+=(not upper and missing>=1)
            m+=1
    return m,tuple(present),tuple(forced)

def bound(t,k,s,N):
    m,pc,ac=counts(t,k,s)
    sizes=(1,t*k,s)
    p=[Q(x,m) for x in pc]
    a=[Q(x,m) for x in ac]
    ans=max(x-y for x,y in zip(p,a))
    limit=ans
    for bit in (0,1):
        v=[y*(x if bit else 1-x) for x,y in zip(p,a)]
        mu=sum(n*x for n,x in zip(sizes,v))
        norm=sum(n*x*x for n,x in zip(sizes,v))
        ans+=2*norm/mu+Q(2,N)+4*sum(sizes)/(N*mu)
        limit+=norm/mu
    return ans,limit

def alternate_bound(t,k,s,N):
    m,p,a=scan(t,k,s)
    assert (m,p,a)==counts(t,k,s)
    sizes=(1,t*k,s)
    # Counts over ordered pairs (row,probe); expand all individual points.
    residual=max(Q(x-y,m) for x,y in zip(p,a))
    for bit in (0,1):
        hits=[y*(x if bit else m-x) for x,y,n in zip(p,a,sizes) for _ in range(n)]
        total=sum(hits)
        expected_square=Q(sum(x*x for x in hits),m**4)+Q(total,N*m*m)
        mean=Q(total,m*m)
        residual+=expected_square/(mean/2)+Q(len(hits),N)*mean/(mean/2)**2
    return residual

if __name__=='__main__':
    args=(6,7,32768,10000)
    finite,limit=bound(*args)
    assert finite==alternate_bound(*args)
    assert finite<Q(1,2)
    print('t,k,s,N',args,'factor counts',counts(*args[:3]))
    print('finite upper bound',finite,float(finite),'limit upper',float(limit))
