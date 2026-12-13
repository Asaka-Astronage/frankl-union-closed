"""Exact all-max scoring on block systems and their transposes."""
from itertools import combinations,product
from fractions import Fraction
from verify import closure,bits,join,check
from collections import Counter

def mask(seq):return join(1<<i for i in seq)
def cyclic(n,bases):
    return {mask((i+j)%n for i in B) for B in bases for j in range(n)}
def transpose(g):
    return {mask(j for j,t in enumerate(sorted(g)) if b&t) for b in bits(join(g))}
def steiner(n,G):
    assert all(t.bit_count()==3 for t in G)
    assert all(sum(t&a==a for t in G)==1 for a in map(mask,combinations(range(n),2)))
    return G

def affine(q):
    return {mask(x*q+(a*x+b)%q for x in range(q)) for a,b in product(range(q),repeat=2)} | {mask(x*q+y for y in range(q)) for x in range(q)}
def projective(q):
    pts=[t for t in product(range(q),repeat=3) if any(t) and next(i for i in t if i)==1]
    return {mask(i for i,p in enumerate(pts) if sum(x*y for x,y in zip(p,t))%q==0) for t in pts}
def kneser(n,k):
    vertices=list(map(mask,combinations(range(n),k)))
    return {mask(i for i,v in enumerate(vertices) if not v&t) for t in vertices}
def lines4():
    return {mask([a-1,b-1,(a^b)-1]) for a,b in combinations(range(1,16),2)}
def test(name,g):
    f=closure(g);N=len(f)
    top=join(g)
    assert not any(all(t&y for t in g) for y in bits(top))
    # Packed incidence columns for joint absence counts.
    B=list(bits(top));nb=(N+7)//8
    absent={}
    for y in B:
        c=bytearray(nb)
        for i,t in enumerate(f):
            if not t&y:c[i//8]|=1<<(i%8)
        absent[y]=int.from_bytes(c,'little')
    a=min(v.bit_count() for v in absent.values());winners=[];hard=[]
    for x,U in absent.items():
        if U.bit_count()!=a:continue
        score=-4*N;fair=False
        for y,V in absent.items():
            if x==y:continue
            h=V.bit_count();r=(U&V).bit_count()
            s=N-4*r-2*(h-a)
            assert N-1-4*(r-1)-2*(h-a)==s+3
            fair|=2*h==N and 2*r==a
            score=max(score,s)
        assert score>0 or score==0 and fair
        winners.append(score);hard.append(min(t.bit_count() for t in g if not x&t))
        if N<=120:assert check(f,x,Counter())==score
    s=min(winners)
    print(name,len(B),len(g),N,len(winners),min(hard),s,Fraction(N-s,4*N),flush=True)

if __name__=='__main__':
    # The generalized quadrangle of order two has incidence graph girth eight.
    pairs=list(combinations(range(6),2))
    doily={mask(a) for a in combinations(range(15),3) if len(set().union(*(pairs[j] for j in a)))==6}
    assert len(doily)==15
    for i,j in combinations(range(15),2):
        common=[B for B in doily if B&(1<<i) and B&(1<<j)]
        assert len(common)<=1
    assert not any(a&b and a&c and b&c and not a&b&c for a,b,c in combinations(doily,3))
    designs={
        'Fano':steiner(7,projective(2)),
        'AG23_STS9':steiner(9,affine(3)),
        'STS13':steiner(13,cyclic(13,[(0,1,4),(0,2,7)])),
        'PG32_STS15':steiner(15,lines4()),
        'PG23':projective(3),
        'GQ22':doily,'Cyclic11':cyclic(11,[(1,3,4,5,9)]),
        'Cyclic17':cyclic(17,[(0,1,4)]),
        'Kneser5_2':kneser(5,2),'Kneser6_2':kneser(6,2),
    }
    print('name n generators N maxima min_avoiding_generator maxS_worst D_worst')
    for name,g in designs.items():
        test(name,g)
        test(name+'_transpose',transpose(g))
