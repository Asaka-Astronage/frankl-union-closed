"""Near-half construction. Verify the orbit counts with actual principal ideals."""
from fractions import Fraction as Q
from itertools import product
from functools import reduce
from operator import and_

def moments(k,t,s):
    g=2**k-1
    b=g**(t+1)
    m=b+(g+1)*(s+1)
    each=b//g
    p=(2**(k-1)*(each+s+1),2**(k-1)*each+(g+1)*(s+1),(g+1)*s)
    a=(each,each+(s+1),s-1)
    return m,p,a

def generate(k,t,s):
    group=(1<<k)-1
    shift=k*(t+1)
    e=(1<<s)-1
    rows=[sum(x<<(j*k) for j,x in enumerate(parts)) for parts in product(range(1,group+1),repeat=t+1)]
    fixed=((1<<shift)-1)^group
    rows.extend(fixed|h|(z<<shift) for h in range(group+1) for z in [e]+[e^(1<<j) for j in range(s)])
    return rows

def inspect(k,t,s):
    rows=generate(k,t,s)
    pool=set(rows)
    assert all(x|y in pool for x in rows for y in rows)
    columns=[1,1<<k,1<<(k*(t+1))]
    c=[reduce(and_,(x for x in rows if x|y==y)) for y in rows]
    out=tuple(tuple(sum(bool(x&col) for x in table) for col in columns) for table in (rows,c))
    assert (len(rows),*out)==moments(k,t,s)

def count_by_designated_group(k,t,s):
    """Count occurrences by inspecting each bit pattern in a designated group."""
    top=(1<<k)-1
    options=range(1,top+1)
    repetitions=top**t
    p=[0,0,0]
    a=[0,0,0]
    for mask in options:
        common=reduce(and_,(z for z in options if z|mask==mask))
        for group in (0,1):
            p[group]+=repetitions*(mask&1)
            a[group]+=repetitions*(common&1)
    m=repetitions*top
    for mask in range(top+1):
        # Number of choices, E representative present, and E row minimal.
        for count,inside,minimal in [(1,1,False),(1,0,True),(s-1,1,True)]:
            m+=count
            p[0]+=count*(mask&1)
            p[1]+=count
            p[2]+=count*inside
            if mask==0:
                a[1]+=count
                a[2]+=count*inside*minimal
    return m,tuple(p),tuple(a)

def explicit_bound():
    k,t=6,17
    s=63**15
    N=10**15
    m,p,a=moments(k,t,s)
    assert (m,p,a)==count_by_designated_group(k,t,s)
    sizes=(k,k*t,s)
    ans=Q(max(x-y for x,y in zip(p,a)),m)
    for color in (0,1):
        v=[Q(y*(x if color else m-x),m*m) for y,x in zip(a,p)]
        mu=sum(n*z for n,z in zip(sizes,v))
        norm=sum(n*z*z for n,z in zip(sizes,v))
        ans+=2*norm/mu+Q(2,N)+4*sum(sizes)/(N*mu)
    pmax=Q(max(p),m)
    assert Q(5080624,10**7)<pmax<Q(5080625,10**7) and ans<Q(492202,10**6)
    print('near-half (k,t,s,N)',k,t,s,N,'pmax',float(pmax),'finite upper',float(ans))
    print('rational comparisons pmax<0.51 and upper<0.5: passed')

if __name__=='__main__':
    for test in [(2,2,3),(3,1,4),(3,2,5)]: inspect(*test)
    print('3 full factor families, direct intersections and union closure: passed')
    explicit_bound()
