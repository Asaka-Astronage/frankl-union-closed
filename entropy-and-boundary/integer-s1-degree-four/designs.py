"""Generate matched-link examples and read all six supplied Phase 12 witnesses."""
from pathlib import Path
from itertools import combinations
import json
def mask(ids):
    return sum(1<<i for i in ids)
def send(name,n,g,expected=0,rows=0,sts=False):
    g=sorted(set(g))
    assert all(a>0 and a<1<<n and a.bit_count()>=3 for a in g)
    assert all((a&b).bit_count()<=1 for a,b in combinations(g,2))
    if sts:
        assert all(a.bit_count()==3 for a in g) and 6*len(g)==n*(n-1)
    print(name,n,len(g),expected,rows,*g)
def planes(q):
    def add(x,y):
        return x^y if q==4 else (x+y)%q
    def mul(x,y):
        if q!=4:return (x*y)%q
        # x^2+x+1=0 in the binary polynomial basis.
        r=(x if y&1 else 0)^((x<<1) if y&2 else 0)
        return r^7 if r>=4 else r
    aff=[]
    for m in range(q):
        for b in range(q):aff.append(mask(q*x+add(mul(m,x),b)for x in range(q)))
    for x in range(q):aff.append(mask(q*x+y for y in range(q)))
    proj=[a|(1<<(q*q+i//q))for i,a in enumerate(aff)]
    proj.append(mask(range(q*q,q*q+q+1)))
    if q>=3:send(f'AG2({q})',q*q,aff,sts=q==3)
    send(f'PG2({q})',q*q+q+1,proj,sts=q==2)
for q in (2,3,4):planes(q)
send('cyclic13',13,[mask((j+i)%13 for i in t)for t in [(0,1,4),(0,2,7)]for j in range(13)],sts=True)
send('binary15',15,[mask([x-1,y-1,(x^y)-1])for x,y in combinations(range(1,16),2)],sts=True)
bose=[mask([3*x,3*x+1,3*x+2])for x in range(5)]
for x,y in combinations(range(5),2):
    for z in range(3):bose.append(mask([3*x+z,3*y+z,3*((x+y)*3%5)+(z+1)%3]))
send('Bose15',15,bose,sts=True)
for n in range(9,12):
    a=json.loads(Path(f'inputs/linear_n{n}.json').read_text())
    for k in ('min_band','min_degree_two_best'):
        gap,rows,g=a[k]
        send(f'P12_{n}_{k}',n,g,gap,rows)
