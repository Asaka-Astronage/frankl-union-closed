"""Verify loss-one Hall obstructions and strict local principal-ideal inequalities."""
from itertools import combinations

def verify(strings, maximal_only):
    family = {frozenset(s) for s in strings}
    assert all(a | b in family for a in family for b in family)
    pts = sorted(set().union(*family))
    degrees = {x: sum(x in a for a in family) for x in pts}
    targets = [x for x in pts if not maximal_only or degrees[x] == max(degrees.values())]
    for x in targets:
        left = [a for a in family if x not in a]
        right = [a for a in family if x in a]
        for k in range(1, len(left)+1):
            if any(sum(any(len(a-b)<=1 for a in sub) for b in right)<k for sub in combinations(left,k)):
                break
        else:
            raise ValueError(f"no Hall obstruction for {x}")
    return len(pts), len(family)

pairs = ["af", "bc", "dh", "eg", "ij"]
edges = [set(pairs[j]+pairs[(j+1)%5]) for j in range(5)]
doubled = {frozenset().union(*sub) for k in range(1,6) for sub in combinations(edges,k)}
# The closure of the five generators contains exactly sixteen distinct rows.
assert verify(doubled, False)==(10,16)
separating = "b fh ach bfh efh bdeg abch acdh acfh befh abdeg bdefg abcdh abcfh acdfh acefh abcdeg abdefg abcdfh abcefh acdefh bdefgh abcdefg abcdefh abcdegh abdefgh abcdefgh".split()
assert verify(separating, True)==(8,27)
assert len({tuple(x in a for a in separating) for x in "abcdefgh"})==8
f = {frozenset(x) for x in ["", "ad","cef","cdef","acdef","acdg","adfg","acdfg","acdefg"]}
assert all(a|b in f for a in f for b in f)
for a in f:
    covers = [b for b in f if a<b and not any(a<c<b for c in f)]
    if len(covers)==1:
        assert sum(b<=covers[0] for b in f)<2*sum(b<=a for b in f)
print("10/16, 8/27 and 6/9 witnesses verified")
