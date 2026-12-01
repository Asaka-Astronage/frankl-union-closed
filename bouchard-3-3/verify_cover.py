from fractions import Fraction as F

def rows():
    return {x for x in range(64) if x & 3 and
            (not x & 1 or x & 12) and (not x & 2 or x & 48)}

def check(family):
    assert all(x | y in family for x in family for y in family)
    assert all(x & 3 for x in family)
    degrees = [sum((x >> j) & 1 for x in family) for j in range(6)]
    assert degrees[0] == max(degrees) and 3 * max(degrees) < 2 * len(family)
    print('rows', len(family), 'unions', len(family)**2, 'degrees', degrees)

check(rows())
check(rows() - {2 | 16})
for s in range(1, 9):
    q = 2**(s+1)
    v = F(1, 2**(2*s))
    u = 1 - (1-v)**q
    p = (1+u)/(2+u)
    data = F(1,2) + p*v*(1-v)**(q-1)/(2*u)
    assert data <= p and q*v/(1+q*v) <= u <= q*v
    assert 2**s*(p-F(1,2)) >= F(1,6) and 2**s*(p-F(1,2)) <= F(1,2)
    print('s', s, 'd', 2*s*q, 'millionths floor of tag, data', int(10**6*p), int(10**6*data))
