"""Note 53. Verify the two local bounds and check the masks on both inputs."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from six import get

cases={
    '810000240':(13,[(35,9),(28,6)]),
    '200041080':(15,[(33,7),(18,None),(12,None)])
}

def bounds():
    # k >= 16 gives 20 log2 k >= 80, whereas all affine bounds are <=72.
    for k in range(1,16):
        lhs=k**(20*k)
        for e in [55*k-70,45*k-51,72*k-129]:
            assert e<=0 or lhs>=1<<e
    assert 16**20>=1<<72

def verify(code):
    bounds()
    S,H=get(int(code,16))
    X=frozenset.union(*S)
    l,blocks=cases[code]
    assert len(H)==l
    n={x:sum(x not in r for r in H) for x in X}
    covered=set()
    score=0
    for x,y in blocks:
        assert frozenset([x]) in H
        T={x} if y is None else {x,y}
        assert frozenset(T) in H and not (T&covered)
        covered|=T
        if y is None:
            score+=55*l-70*n[x]
        else:
            assert x!=y
            score+=72*l-51*n[x]-27*n[y]
    assert covered==X and score>0 and (1<<score)>=l**(20*l)
    return l,score,20*l
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    for code in cases:print(code,verify(code))
