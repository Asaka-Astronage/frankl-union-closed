"""Integer checks for graph masks of binary linear functions and a single deficient mask."""
from fractions import Fraction
from itertools import combinations
from random import Random


def graph_masks(h):
    r=2**h
    return [sum(1<<(2*(x-1)+((l&x).bit_count()%2)) for x in range(1,r)) for l in range(r)]


def checks(h):
    r=2**h; a=r-1; size=2*a
    masks=graph_masks(h); full=(1<<size)-1
    assert all(m.bit_count()==a for m in masks)
    for j in range(size):
        assert sum(m>>j&1 for m in masks)==r//2
        for i in range(j):
            joint=sum((m>>j&1)*(m>>i&1) for m in masks)
            assert joint==(0 if i//2==j//2 else r//4)
    for i,j in combinations(range(r),2):
        assert (masks[i]&masks[j]).bit_count()==r//2-1
        assert size-2*(masks[i]^masks[j]).bit_count()==-2
    # All sums of arbitrarily many main masks. With the zero vector omitted,
    # flats are determined up to their trace on this punctured product.
    unions={0}
    for m in masks:
        unions|={z|m for z in unions}
    for z in unions:
        complement=full^z
        if not complement:continue
        # The original linear equations for a generating set of masks all hold.
        active=[m for m in masks if not m&complement]
        v=0
        for m in active:v|=m
        assert v==z
    # One rare mask has a+1 tags, including its unchanged mask. Each other
    # mask has a separate full-profile pool with multiplicity a.
    extras=[masks[0]]+[masks[0]^(1<<i) for i in range(size) if masks[0]>>i&1]
    for mult in (1,3,7):
        total=(r*a+1)*mult
        for i in range(size):
            f=mult*(sum(m>>i&1 for m in extras)+a*sum(m>>i&1 for m in masks[1:]))
            assert total-2*f==mult
    if h<=4:
        actual=unions.copy()
        for m in extras:actual|={z|m for z in actual}
        for z in actual:
            assert z in unions or any((z|(1<<i)) in unions for i in range(size) if not z>>i&1)
    cap='-'
    if size<=14:
        cap=max(sum(4*(m^c).bit_count()<=size for m in masks) for c in range(1<<size))
        assert cap<=4*r//(r-1)
    print('h,labels,size,distinct unions,minimum intersection,off-diagonal sign Gram,quarter-radius cap',
          h,r,size,len(unions),r//2-1,-2,cap,flush=True)


def width_and_noise():
    rng=Random(301414)
    for h in (2,3,4,5):
        masks=graph_masks(h);r=len(masks);base=2*(r-1);g=3
        copies=[sum(((1<<g)-1)<<(g*i) for i in range(base) if m>>i&1) for m in masks]
        minimum=g*(r//2-1);n=g*base
        for _ in range(3000):
            def row():
                value=0
                for l in [rng.randrange(r) for _ in range(rng.randrange(1,9))]:
                    m=copies[l]
                    if l==0 and rng.randrange(2):m &=~(1<<rng.choice([i for i in range(n) if m>>i&1]))
                    value|=m
                return value
            x,y=row(),row()
            assert (x&y).bit_count()>=minimum-2
        # Compare minimum with variance of the pair overlap under the unweighted mask law.
        vals=[(x&y).bit_count() for x in copies for y in copies]
        center=Fraction(n,4)
        variance=sum((v-center)**2 for v in vals)/len(vals)
        assert variance==Fraction(n*n,16*(r-1))
        assert center-min(vals)==Fraction(n,4*(r-1))
        print('copies,labels,minimum,overlap variance',g,r,minimum,variance,flush=True)


if __name__=='__main__':
    for h in range(2,6):checks(h)
    width_and_noise()
