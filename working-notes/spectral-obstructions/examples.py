"""Check the structural witnesses with finite sets and transitive closure."""
from itertools import combinations, product


def lattice(name, covers):
    vertices = sorted({v for pair in covers for v in pair})
    below = {(v, v) for v in vertices} | set(covers)
    for b in vertices:
        below |= {(a, c) for a in vertices for c in vertices
                  if (a, b) in below and (b, c) in below}
    # Every finite join semilattice embeds into a union-closed family this way.
    family = {frozenset(y for y in vertices if (x, y) not in below) for x in vertices}
    assert len(family) == len(vertices)
    return inspect(name, family)


def inspect(name, family):
    top = frozenset.union(*family)
    bottom = frozenset.intersection(*family)
    assert top in family and bottom in family
    assert all((x | y) in family for x, y in product(family, repeat=2))
    def meet(x, y):
        return frozenset.union(*(z for z in family if z <= x & y))
    def covers(a, b):
        return a < b and not any(a < z < b for z in family)
    mu = {}
    for x in sorted(family, key=len, reverse=True):
        mu[x] = 1 if x == top else -sum(mu[y] for y in mu if x < y)
    coatoms = [x for x in family if covers(x, top)]
    atoms = [x for x in family if covers(bottom, x)]
    def meet_all(rows):
        answer = top
        for row in rows:
            answer = meet(answer, row)
        return answer
    coatomistic = all(meet_all(c for c in coatoms if x <= c) == x for x in family)
    atomistic = all(frozenset.union(bottom, *(a for a in atoms if a <= x)) == x
                    for x in family)
    upper = all(not covers(meet(x,y),x) or covers(y,x|y)
                for x,y in product(family, repeat=2))
    lower = all(not covers(x,x|y) or covers(meet(x,y),y)
                for x,y in product(family, repeat=2))
    left = any(all((x|meet(c,y))==meet(x|c,y)
                   for x in family for y in family if x < y) for c in coatoms)
    comp = all(any(y >= x and meet(b,y)==x and b|y==top for y in family)
               for x in family for b in family if b>=x)
    pos = sum(v>0 for v in mu.values())
    neg = sum(v<0 for v in mu.values())
    minimum = min(sum(i in x for x in family) for i in top)
    values=(len(family), pos, neg, mu[bottom], minimum, atomistic, coatomistic,
            upper, lower, left, comp)
    print(name, *map(int, values))
    return values


def powerset(items):
    return {frozenset(s) for k in range(len(items)+1) for s in combinations(items,k)}


print("lattice M n+ n- mu_bottom min_frequency atomistic coatomistic upper lower left_coatom upper_intervals_complemented")
old = powerset([0,1,2])
family = old | {x|{3} for x in old if len(x)>=2}
assert inspect("rare_coatomistic",family)[4:7] == (4,False,True)
bool3 = [(str(x),str(x|(1<<i))) for x in range(8) for i in range(3) if not x&(1<<i)]
nine = lattice("B3_plus_line",bool3+[('1','w'),('w','7')])
assert nine[1]+nine[2]==9 and nine[3]==-1 and nine[7] and not nine[5]
square = [('0',f'v{i}') for i in range(4)]+[(f'e{i}','t') for i in range(4)]
square += [(f'v{(i+j)%4}',f'e{i}') for i in range(4) for j in (0,1)]
poly = lattice("square",square)
assert poly[1]+poly[2]==poly[0] and not any(poly[7:10])
extra = lattice("square_isolated_atom",square+[('0','w'),('w','t')])
assert extra[10] and extra[1]+extra[2]<extra[0] and 2*max(extra[1:3])<extra[0]
diamond = [('0','b')]+[edge for v in '123' for edge in [('b',v),(v,'t')]]
extended = lattice("diamond_extra_bottom",diamond)
assert not extended[10] and 2*max(extended[1:3])>=extended[0]
chain = lattice("chain3",[('0','1'),('1','2')])
assert all(chain[7:10]) and not chain[6] and chain[1]+chain[2]<chain[0]

def majority(a,b,c):
    return (a+b+c)>=2

def quadratic(a,b,c,d):
    return (a and b) or ((a!=b) and c==d)

def cubic(bits):
    s,a,b,c,d,x,y,z=bits
    return majority(x,y,z) if s else quadratic(a,b,c,d)

def quartic(bits):
    s,*rest=bits
    a,b,c,d,e=rest[8:]
    return majority(a,b,majority(c,d,e)) if s else cubic(rest[:8])

def degree_example(label,n,fn,expected,check_pairs=True):
    rows={x for x in range(1<<n) if fn([(x>>i)&1 for i in range(n)])}
    if check_pairs:
        assert all((x|y) in rows for x,y in product(rows,repeat=2))
    coeff=[int(x in rows) for x in range(1<<n)]
    for i in range(n):
        for x in range(1<<n):
            if x & (1<<i):
                coeff[x] ^= coeff[x^(1<<i)]
    d=max(x.bit_count() for x,a in enumerate(coeff) if a)
    freq=[sum(bool(x & (1<<i)) for x in rows) for i in range(n)]
    e=sum(any((x^(1<<i)) not in rows for x in rows) for i in range(n))
    print(label, "degree",d,"essential",e,"members",len(rows),"max_frequency",max(freq))
    assert (d,e)==(expected,n)

degree_example("quadratic",4,lambda bits:quadratic(*bits),2)
degree_example("cubic",8,cubic,3)
degree_example("quartic",14,quartic,4,False)
