"""Finite tests independent of the asymptotic plane estimate and contact dual."""
import sys
from collections import Counter
from itertools import combinations,product
from functools import cache
from math import prod
from certify import Q, TABLE, COST, lo, need, units

def zeroes(p):
    return [(p[:i]+(0,)+p[i+1:]) for i in range(3)]

def supports(dims):
    # Prefix recursion decides each subset once. A zeroed predecessor always
    # comes first lexicographically, so no support can be pruned in error.
    box=list(product(*(range(d) for d in dims)))
    pre=[set(zeroes(p))-{p} for p in box]
    seen={box[0]}
    def rec(i):
        if i==len(box):
            yield tuple(p for p in box if p in seen)
        else:
            yield from rec(i+1)
            if pre[i]<=seen:
                seen.add(box[i])
                yield from rec(i+1)
                seen.remove(box[i])
    yield from rec(1)

@cache
def compare(u,r,q,h0,h1,h2):
    for w,a,b,*_ in TABLE:
        v=2-2*w
        s=1+a*r+a*a*q
        t=s+b*(h0+a*h1+a*a*h2)
        lhs=s**int(100*(w-v))*t**int(100*v)
        need(lhs<=u**100)
        need((lhs==u**100)==(u==1))

@cache
def logint(n):return lo(Q(n))
@cache
def logint_hi(n):return -lo(Q(1,n))
def entropy_num(counts):
    # Upper bound on total count times empirical entropy.
    n=sum(counts)
    return n*logint_hi(n)-sum(k*logint(k) for k in counts if k)

@cache
def empirical(u,cells,proj,xy,z):
    n=sum(cells)
    for w,a,b,*_ in TABLE:
        v=2-2*w
        # Upper bounds on log a,b independently via reciprocal lower bounds.
        rhs=(w-v)*entropy_num(proj)+v*entropy_num(cells)-w*xy*lo(1/a)-v*z*lo(1/b)
        need(n*logint(u)>=rhs or u==1)

def test_supports(dims):
    number=0
    for support in supports(dims):
        number+=1
        planes=set().union(*(zeroes(p) for p in support))
        need(planes=={p for p in support if 0 in p})
        u=len(planes)
        for i in range(3):
            hist=[0]*6
            proj=Counter()
            cells=[]
            xy=z=0
            for p in support:
                key=p[:i]+p[i+1:]
                k=sum(t!=0 for t in key)
                f=int(p[i]!=0)
                hist[k+3*f]+=1
                # Include the mandatory output while allowing cells to have
                # different multiplicities (e.g. omitted internal coordinates).
                mult=1+int(p in planes)+(3*p[0]+p[1]+2*p[2])%4
                proj[key]+=mult
                cells.append(mult)
                xy+=mult*k
                z+=mult*f
            need(hist[0]==1 and len(proj)==sum(hist[:3]))
            compare(u,*hist[1:])
            empirical(u,tuple(sorted(cells)),tuple(sorted(proj.values())),xy,z)
    print('zero-closed supports',dims,number)
    return number

def check_laws(file):
    margin=Q(1)
    with open(file) as handle:
        for count,line in enumerate(handle,1):
            l,total,*entries=map(int,line.split())
            need(len(entries)==8 and min(entries)>=0 and sum(entries)==4*l)
            kl=sum(Q(m,4*l)*lo(Q(2*m,l)) for m in entries if m)
            p=Q(entries[-1],4*l)
            # Use only the first row since all weights are <= .73 in
            # this diagnostic test of the contact inequality without caps.
            g,c=TABLE[0][3:5]
            gap=g+kl+COST*p+c*Q(total,2*l)-1
            need(gap>0)
            margin=min(margin,gap)
    need(count==4100)
    print('empirical bit laws, first row excess in millionths',units(margin))

def family(masks,g):
    rows=[sum(1<<i for i,s in enumerate(masks) if s>>j&1) for j in range(g)]
    h={0}
    for r in rows:h|={t|r for t in h}
    return rows,h

def irreducible(rows,h):
    return (len(set(rows))==len(rows) and
            all(any((r>>j&1) and all(not(t>>j&1) for t in h if t!=r and (t&r)==t)
                    for j in range(r.bit_length())) for r in rows))
def anti(rows):
    return all(x&~y and y&~x for x,y in combinations(rows,2))

def examples():
    a,b,c,d=(frozenset(s) for s in ('hu','hv','hw','uvwd'))
    rows=[a,b,c,d]
    h={frozenset().union(*(s for s,v in zip(rows,bits) if v))
       for bits in product((0,1),repeat=4)}
    need(len(h)==10 and all(s|t in h for s in h for t in h))
    need(all(not(x<=y or y<=x) for x,y in combinations(rows,2)))
    need([sum(x in s for s in h) for x in 'huvwd']==[8,6,6,6,2])
    # Actually use the ten rows as a stable W, with the outside fixed.
    sizes=[]
    for flag in (False,True):
        group=[s for s in h if ('d' in s)==flag]
        out={s|t for s in group for t in (a,b,c)}
        label=lambda s:tuple(int(x not in s) for x in 'uvw')
        vals={label(s) for s in group}
        need({label(s) for s in out}==set().union(*(zeroes(p) for p in vals)))
        sizes.append((len(group),len(vals),len(out)))
    need(sizes==[(8,8,7),(2,1,1)])
    # Every nonempty subfamily of these ten rows stable under the four adds.
    ordered=sorted(h,key=lambda x:tuple(sorted(x)))
    stable=extra=0
    for bits in range(1,1<<len(h)):
        w={r for i,r in enumerate(ordered) if bits>>i&1}
        if any(r|s not in w for r in w for s in rows):continue
        stable+=1
        outside={r-frozenset('huvw') for r in w}
        for f in outside:
            group={r for r in w if r-frozenset('huvw')==f}
            out={r|s for r in group for s in rows[:3]}
            need(len(out)==len({t for r in group for t in zeroes(label(r))}))
        # For the enlarged cluster the outputs containing h are already
        # generated by A,B,C. Adjoining D also gives D when reachable.
        extra+=bool({r|s for r in w for s in rows}-{r|s for r in w for s in rows[:3]})
    print('Note 40 example (n, |T|, u)',sizes,'stable W',stable,'extra D output',extra)
    need((stable,extra)==(39,20))
    # On an abstract stable fiber add a private point on A and allow u alone.
    # All plane labels remain distinct and extra outputs are possible.
    h2={frozenset().union(*(s for s,v in zip((a|{'p'},b,c),bits) if v))|r
        for bits in product((0,1),repeat=3) for r in [frozenset(),frozenset('u')]}
    out={r|s for r in h2 for s in (a|{'p'},b,c)}
    need(len(out)==10 and len({label(r) for r in out})==7)
    print('private mark test, labels and outputs',len({label(r) for r in out}),len(out))

def exactcheck(r,h,masks):
    """Condition (20) and the pair refinement (21), counts before dividing by l."""
    g=len(r)
    l=len(h)
    q=[sum(not(t>>j&1) for t in h) for j in range(len(masks))]
    def minimum(bits):
        return min([l]+[q[t] for t in range(len(q)) if bits&(1<<t)])
    best=[minimum(row) for row in r]
    def pay(ids,bonus):
        chosen=sum(1<<i for i in ids)
        d=max((m&chosen).bit_count() for m in masks)
        target=l**(len(ids)-d)
        if prod(best[i] for i in ids)<=target:
            return True
        if bonus:
            for i,j in combinations(ids,2):
                if not (r[i]&r[j]):
                    continue
                num=minimum(r[i]&r[j])
                other=prod(best[k] for k in ids if k!=i and k!=j)
                gain=2*l-minimum(r[i]&~r[j])-minimum(r[j]&~r[i])
                if (num**2*other)**l <= target**l*2**gain:
                    return True
        return False
    def solve(b):
        return any(pay(ids,b) for k in range(1,g+1) for ids in combinations(range(g),k))
    return 1 if solve(False) else 2 if solve(True) else 0

def extensions():
    r,h=family([6,10,12,17,33,40,48],6)
    need(anti(r) and len(h)==32 and irreducible(r,h))
    for k in range(3,11):
        r,h=family([1+(1<<i) for i in range(1,k)]+[1<<i for i in range(1,k)],k)
        need(anti(r) and len(h)==2**k-1)
    for masks,g,length in [([3,2],2,3),([3,6,2,4],3,6),([3,6,4],3,5)]:
        r,h=family(masks,g)
        need(not anti(r) and irreducible(r,h) and len(h)==length,masks,len(h))
    # Complete enumeration of reducibility, connectivity and the
    # direct disjoint-generator criterion for columns on <=4 generators.
    for g in range(2,5):
        nested=solved=fractional=paired=remaining=0
        for group in range(1,1<<((1<<g)-1)):
            masks=[t for t in range(1,1<<g) if group>>(t-1)&1]
            r,h=family(masks,g)
            if anti(r) or not irreducible(r,h):continue
            u=r[0]
            for _ in r:
                for s in r:
                    if s&u:u|=s
            if any(t&~u for t in r):continue
            nested+=1
            q=[sum(not(t>>j&1) for t in h) for j in range(len(masks))]
            def pay(indices):
                if any(r[i]&r[j] for i,j in combinations(indices,2)):return False
                absent=[min(q[j] for j in range(len(q)) if r[i]>>j&1) for i in indices]
                return prod(absent)<=len(h)**(len(indices)-1)
            if any(pay(z) for k in range(1,g+1) for z in combinations(range(g),k)):
                solved+=1
            else:
                use=exactcheck(r,h,masks)
                if use==1:fractional+=1
                elif use==2:paired+=1
                else:
                    need(g==4 and len(h)==7)
                    remaining+=1
        print('connected nested, g',g,'direct criterion',solved,'of',nested)
        print('additional fractional, pair, uncovered',fractional,paired,remaining)
        need(nested==solved+fractional+paired+remaining)
        if g<=3:need(solved==nested>0)
        else:need((nested,solved,fractional,paired,remaining)==(11700,9700,1660,328,12))

if __name__=='__main__':
    need(test_supports((2,2,2))==19)
    need(test_supports((3,3,3))==15935)
    need(test_supports((2,3,4))==7031)
    print('distinct plane profiles',compare.cache_info().currsize,
          'empirical entropy profiles',empirical.cache_info().currsize)
    check_laws(sys.argv[1])
    examples()
    extensions()
    print('PASS: independent finite tests')
