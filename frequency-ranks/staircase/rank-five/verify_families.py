"""Construct the equality families and the first witness independently of the search."""
from fractions import Fraction
from itertools import combinations


def stacked_cube(k, b, cube_dimension):
    h = k-1
    head = (1<<h)-1
    rows = list(range(1<<h))
    rows.extend(head | (subset<<h) for subset in range(1,1<<cube_dimension))
    top = (1<<(h+cube_dimension))-1
    for point in range(h+cube_dimension,h+b):
        top |= 1<<point
        rows.append(top)
    return rows


def verify(k,b,cube):
    rows = stacked_cube(k,b,cube)
    n = k-1+b
    family = set(rows)
    assert len(family)==len(rows)
    assert all(x|y in family for x in family for y in family)
    support = 0
    for row in rows:
        support |= row
    assert support==(1<<n)-1
    columns = [tuple(j for j,row in enumerate(rows) if row>>i&1) for i in range(n)]
    assert all(columns) and all(x!=y for x,y in combinations(columns,2))
    degrees = sorted(map(len,columns),reverse=True)
    value = Fraction(degrees[k-1], len(rows))
    target = Fraction(b,2**(k-1)+b+1)
    if cube == 2:
        assert value == target
    else:
        assert value < target
    return [k,b,n,cube,len(rows),','.join(map(str,degrees)),value,target]


if __name__=='__main__':
    print('k\tb\tn\tcore_cube\tM\tdegrees_desc\tf_k\tchain')
    for case in [(5,6,2),(5,7,2),(5,8,2),(5,9,3),(6,17,3)]:
        print(*verify(*case),sep='\t')
