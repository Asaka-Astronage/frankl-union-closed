"""Projection of the two-tag completion, using actual distinct rows and two right-hand tests."""
from itertools import product
from check_cells import closure_from_generators


def arm(side):
    normal, patch = set(), set()
    for a,b in product((1,2,3),repeat=2):
        w = (a,b)
        obs = a | b<<2
        offset = 5 + 4*side
        full = 15 << offset
        # Class c pins c to full and reads the other position. Its two
        # incomparable boxes use the actual minima 01 and 10.
        gates = [sum((letter!=w[1-c])<<i for i,letter in enumerate((1,2))) for c in range(2)]
        normal.add(obs | ((gates[0] | gates[1]<<2)<<offset))
        for c in range(2):
            if w[c] != 3:
                continue
            for g in {gates[c],3}:
                patch.add(obs | 16 | ((full & ~(3<<(offset+2*c))) | (g<<(offset+2*c))))
    return normal | patch


def test(k):
    h = 2**k
    bottom = (1<<13)-1
    x, right_tag = (1<<(13+k+i) for i in range(2))
    y, z = 1<<9, 1<<10
    def window(row,side):
        return sum(((row >> ((i+2*side)%4))&1)<<i for i in range(k))
    tl, tr = [{v | (window(v,side)<<13) for v in arm(side)} for side in range(2)]
    assert not any(v&(y|z) for v in tl) and all(v&(y|z) for v in tr)
    ups = {w for w in range(h) if any(w | (v>>13) == w for v in tl|tr)}
    assert len(ups)<=h//2
    for w in reversed(range(h)):
        if len(ups)==h//2:
            break
        ups.add(w)
    top = lambda w: bottom | (w<<13)
    caps = {top(w) for w in ups}
    high = {v|w for v in tl for w in tr} | caps
    assert len(high)<=h
    for w in reversed(range(h)):
        if len(high)==h:
            break
        high.add(top(w))
    old = {top(w) for w in range(h)} | {x|v for v in tl|caps}
    old |= {right_tag|v for v in tr|caps} | {x|right_tag|v for v in high}
    closure_from_generators(old)
    projected = {v & ~right_tag for v in old}
    losses = [sum(bool(v&x)==i for v in old)-sum(bool(v&x)==i for v in projected) for i in (0,1)]
    assert losses==[h//2,h//2] and 2*sum(bool(v&x) for v in projected)==len(projected)
    vulnerable = sorted((v for v in projected if v&x and v&16 and not v&(y|z)),
                        key=lambda v:(v.bit_count(),v))
    for r in range(len(vulnerable)+1):
        f = projected - set(vulnerable[:r])
        closure_from_generators(f)
        assert all(v&(x|y|z) for v in f)
        assert sum(bool(v&x and v&(y|z)) for v in f)==h
        assert len(f)-2*sum(bool(v&x) for v in f)==r
        p = {v&15 for v in f if v&x and not v&(y|z)}
        q = {v&15 for v in f if not v&x}
        assert p==q=={a|(b<<2) for a,b in product((1,2,3),repeat=2)}
    right_patterns = [sum(not v&x and v&(y|z)==p for v in projected) for p in (y,z,y|z)]
    assert min(right_patterns)>0
    print('projection: k,N_before,N_projected,losses,b3,all deletion sizes,right patterns',
          k,len(old),len(projected),losses,h,len(vulnerable)+1,right_patterns)


if __name__=='__main__':
    for k in (9,10):
        test(k)
