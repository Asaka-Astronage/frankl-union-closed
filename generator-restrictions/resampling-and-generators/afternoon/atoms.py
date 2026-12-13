"""Notes 65 and 66. Integer checks of the two structural lemmas."""
from itertools import combinations
from math import prod

def bits(s):
    while s:
        yield s&-s
        s &= s-1
def subsets(s):
    t=s
    while True:
        yield t
        if not t:return
        t=(t-1)&s

def posets(n):
    # All lower sets of a naturally labelled poset. The strict
    # predecessors of the next point can be any one such set.
    if not n:
        yield [0]
        return
    for A in posets(n-1):
        for b in A:
            yield A+[x+(1<<(n-1)) for x in A if x&b==b]

def order_check():
    total=squares=caps=0
    for A in posets(6):
        total+=1
        M=sum(i for i in bits(63) if i in A)
        # a[S] counts the ideals avoiding every minimum in S.
        a={s:sum(not (x&s) for x in A) for s in subsets(M)}
        assert a[0]==len(A) and a[M]==1
        for s in subsets(M):
            for i,j in combinations(bits(M^s),2):
                assert a[s|i]*a[s|j]<=a[s]*a[s|i|j]
                squares+=1
        # The product of ratios for each possible physical mask.
        t=0
        ab={}
        for i in bits(M):
            ab[i]=a[t],a[t|i]
            t|=i
        for s in subsets(M):
            assert a[s]*prod(ab[i][0] for i in bits(s)) <= len(A)*prod(
                    ab[i][1] for i in bits(s))
            caps+=1
    print('Six-point posets with natural labels:', total,
          'local squares:',squares,'subset capacities:',caps)
    # Three atoms, three pairwise unions all equal to the top.
    assert 5**2*2**3>5**3 and 2*2>3*1
    print('Five-row obstruction to atom allocation: verified')

def projection_check():
    tests=unweighted=0
    for w in range(1,1<<16):
        W=[i for i in range(16) if w>>i&1]
        D=[r for r in range(16) if all(w>>(z|r)&1 for z in W)]
        for weights in [(1,1,1,1),(1,2,3,4),(0,1,1,3)]:
            cost=[sum(v for i,v in enumerate(weights) if r>>i&1) for r in range(16)]
            z=min(W,key=cost.__getitem__)
            J=15^z
            traces={r&J for r in D}
            assert {z|t for t in traces} <= set(W)
            deficit=sum(cost[t] for t in traces)
            assert sum(cost[v]-cost[z] for v in W)>=deficit
            tests+=1
            if weights==(1,1,1,1):unweighted+=1
    print('Nonempty candidate families on four points:',unweighted,
          'weighted and unweighted projections:',tests)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    order_check()
    projection_check()
    print('PASS. All checks use integers.')
