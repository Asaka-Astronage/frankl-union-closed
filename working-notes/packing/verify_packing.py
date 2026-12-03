"""Small exact fractional-cover optima and checks for two-tag deletion."""
from fractions import Fraction as Q
from functools import cache
from itertools import combinations, product
from random import Random

@cache
def matching(edges, d):
    # Enumerate vertices of the dual covering polyhedron in at most four dimensions.
    # Ignore redundant supersets and use x_i=0 for boundary constraints.
    if 0 in edges:
        return None
    minimal=[s for s in edges if not any(t!=s and t&s==t for t in edges)]
    constraints=[(s,1) for s in minimal]+[(1<<i,0) for i in range(d)]
    best=Q(d)
    for active in combinations(constraints,d):
        mat=[[Q((s>>i)&1) for i in range(d)]+[Q(rhs)] for s,rhs in active]
        for i in range(d):
            j=next((j for j in range(i,d) if mat[j][i]),None)
            if j is None: break
            mat[i],mat[j]=mat[j],mat[i]
            pivot=mat[i][i]
            mat[i]=[x/pivot for x in mat[i]]
            for j in range(d):
                if i!=j:
                    coeff=mat[j][i]
                    mat[j]=[a-coeff*b for a,b in zip(mat[j],mat[i])]
        else:
            x=[row[-1] for row in mat]
            if min(x)>=0 and all(sum(x[i] for i in range(d) if s>>i&1)>=1 for s in minimal):
                best=min(best,sum(x))
    return best

def unions(a,b):
    return frozenset(x|y for x in a for y in b)

def check(a,b,c,d):
    assert unions(a,b)<=c and unions(a,c)<=c and unions(b,c)<=c
    h=len(c)
    if not 0<h<min(len(a),len(b)): return False
    for arm,opposite in [(a,b),(b,a)]:
        count=len(opposite)
        v=matching(arm|c,d)
        assert v is not None and count**v.numerator <= h**v.numerator * count**v.denominator
    n=min(len(a),len(b))
    v=matching(a|b|c,d)
    assert v is not None and n**v.numerator <= h**v.numerator * n**(2*v.denominator)
    return True

for d in (1,2,3):
    subs=[frozenset(i for i in range(1<<d) if mask>>i&1) for mask in range(1<<(1<<d))]
    closed=[a for a in subs if a and unions(a,a)==a]
    triples=compressed=0
    for a in closed:
        for b in closed:
            j=unions(a,b)
            for c in closed:
                if not (j<=c and unions(a,c)<=c and unions(b,c)<=c): continue
                triples+=1
                compressed+=check(a,b,c,d)
    print('data points, nonempty UC triples, two-sided compression',d,triples,compressed)
rng=Random(316)
cases=0
for run in range(320):
    # All supersets of at least one random nonempty base row.
    def up():
        generators=rng.sample(range(1,16),rng.randint(1,3))
        return frozenset(x for x in range(16) if any(x&g==g for g in generators))
    a,b=up(),up()
    cases+=check(a,b,unions(a,b),4)
print('four points random compressed triples',cases,'of 320')

# Check product minima by a direct four-point dual
# enumeration for all nonempty hypergraphs on each two-point factor with no empty edge.
fs=[frozenset(i+1 for i in range(3) if mask>>i&1) for mask in range(1,8)]
for a,b in product(fs,repeat=2):
    h=frozenset(x|(y<<2) for x in a for y in b)
    assert matching(h,4)==min(matching(a,2),matching(b,2))
print('four-point product equalities',len(fs)**2)
triangle=frozenset([3,5,6])
assert matching(triangle,3)==Q(3,2)
# The singleton edge on a disjoint coordinate has to be covered independently.
assert matching(triangle|{8},4)==Q(5,2)
product_edges=frozenset(x|y for x in triangle for y in (8,16))
assert matching(product_edges,5)==Q(3,2)
print('triangle, triangle plus disjoint singleton, product with two singletons',Q(3,2),Q(5,2),Q(3,2))

# Fair toy block with near-half minimum size. This checks the incidence argument
# only: a Frankl counterexample is not used. On 2d points take all d-sets.
from math import comb
for d in (2,3,4):
    g=comb(2*d,d)
    assert 2*comb(2*d-1,d-1)==g
    print('uniform layer on',2*d,'points: size',g,'minimum',d,'packing',2)

# Exercise the exact fairisation step with a strict regular incidence table.
# The base is deliberately not union-closed. The degree correction uses no closure.
base=[sum(1<<i for i in pair) for pair in combinations(range(5),2)]+[31]
t=3
v=5*t
s=(len(base)-2*5)*len(base)**(t-1)+2
widths=[s//v+(i<s%v) for i in range(v)]
images=[]
offset=0
for width in widths:
    images.append(((1<<width)-1)<<offset)
    offset+=width
rows=set()
for word in product(base,repeat=t):
    rows.add(sum(images[5*j+i] for j,x in enumerate(word) for i in range(5) if x>>i&1))
top=(1<<s)-1
coatoms={top^(1<<i) for i in range(s)}
assert not rows&coatoms
fixed=rows|coatoms
assert all(2*sum(x>>i&1 for x in fixed)==len(fixed) for i in range(s))
print('fairisation incidence test: points, rows, degree, minimum size',s,len(fixed),len(fixed)//2,min(x.bit_count() for x in fixed))
