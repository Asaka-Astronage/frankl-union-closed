"""Exhaustively test the matching-mask lift independently of a Frankl input."""
from fractions import Fraction
from itertools import combinations, product
from math import comb
from random import Random


def make_masks(k, degree):
    width = 2*k
    n = 3*width
    none = (None,)
    options = [none + tuple(range(s*width, (s+1)*width)) for s in range(3)]
    lower = {frozenset(x for x in selection if x is not None)
             for selection in product(*options)}
    # A circulant regular graph on the even cycle.
    steps = list(range(1, degree//2 + 1))
    if degree%2: steps.append(k)
    edges = {frozenset((s*width+i,s*width+(i+j)%width))
             for s in range(3) for i in range(width) for j in steps}
    assert len(edges)==n*degree//2 and edges.isdisjoint(lower)
    assert all(t-{i} in lower for t in lower|edges for i in t)
    return lower, edges


def check(k, d):
    lower, edges = make_masks(k,d)
    normal = sum(Fraction(1,k**len(s)) for s in lower)
    new_only = Fraction(len(edges),k*k)
    assert normal==27 and new_only/normal==Fraction(d,9*k)
    for i in range(6*k):
        prob = sum((Fraction(1,k**len(s)) for s in lower if i in s),Fraction())/normal
        other = Fraction(sum(i in s for s in edges),len(edges))
        assert prob==other==Fraction(1,3*k)
    return len(lower),len(edges)


def moment(decorations, sites):
    return Fraction(sum(all(x>>i&1 for i in sites) for x in decorations),len(decorations))


def exercise_lift():
    # Two different uniform supports with fair singles, as a test of the
    # statistical assertion. Union closure is tested separately on mask ideals.
    inner=[(0,3), (1,2)]
    lower, extra = make_masks(1,1)
    n=6
    def probability(maskset, bits):
        # k=1 gives equally likely hidden masks; the internal alphabets have equal size.
        grouped = [(i,tuple(bit%2 for bit in bits if bit//2==i)) for i in range(n)]
        val = 0
        for s in maskset:
            p=Fraction(1)
            for i,where in grouped:
                if where: p *= moment(inner[i in s],where)
            val+=p
        return val/len(maskset)
    counts=[]
    for degree in range(1,5):
        c=0
        for bits in combinations(range(2*n),degree):
            c+=probability(lower,bits)!=probability(extra,bits)
        counts.append(c)
    assert counts[:3]==[0,0,0] and counts[3]>0
    print("12-bit physical test, unequal moments for orders 1..4",counts)


if __name__=="__main__":
    for k,d in [(1,1),(2,2),(5,9),(8,8),(9,9),(12,12),(18,18)]:
        print("k,degree,lower masks,extra masks",k,d,*check(k,d))
    exercise_lift()
    # An integer certificate for the published universal exponent.
    assert 54<2**6
    print("54 < 2^6, hence log_54(2) > 1/6")
