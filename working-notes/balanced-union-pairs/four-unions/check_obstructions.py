"""Construct the star obstruction with real unions and the abstract four-output code."""
from itertools import product


def parts(mask):
    value = mask
    while True:
        yield value
        if not value:
            return
        value = (value-1) & mask


def star(b):
    d = 1 << b
    l = d-1
    r = l << b
    u = (d*d-1) << (2*b)
    v = u << (2*b)
    a0 = {r} | {p | t | v | flag for p in parts(l) for t in parts(u) for flag in (0,r)}
    b0 = {l} | {q | t | u | flag for q in parts(r) for t in parts(v) for flag in (0,l)}
    j = {x | y for x, y in product(a0, b0)}
    a, right = a0 | j, b0 | j
    assert a & right == j
    assert len(j) == 5*d*d-3
    assert len(a) == len(right) == 2*d**3+3*d*d-2*d
    assert all(x | y in arm for arm in (a, right) for x, y in product(arm, repeat=2))
    assert {x | y for x, y in product(a, right)} == j
    base = (d-1)*(d*d-1)
    for pure, anchor in ((a-j,r), (right-j,l)):
        assert anchor in pure
        leaves = {x for x in pure if x != anchor and not x & anchor}
        assert len(leaves) == base
        assert len(pure) == 2*base+1
        assert all(x & y for x, y in product(pure-{anchor}, repeat=2))
    excess = [sum(z >> i & 1 for arm in (a,right) for z in arm)-len(a) for i in range(6*b)]
    assert any(excess)
    print('star', b, 'n,a,j,leaves,matching,degree excess range',
          6*b, len(a),len(j),base,1,(min(excess),max(excess)),flush=True)


def abstract_code():
    seen = [set() for _ in range(4)]
    decoders = [{} for _ in range(4)]
    for x, y in product(range(16), repeat=2):
        a,b,c,d = (x >> i & 1 for i in range(4))
        e,f,g,h = (y >> i & 1 for i in range(4))
        values = ((a,e,b^f),(c,f,d^e),(b,g,a^h),(d,h,c^g))
        for image, value in zip(seen, values):
            image.add(value)
        for lookup, (i,j), label in zip(decoders, ((0,1),(2,3),(0,2),(1,3)), (x,x,y,y)):
            assert lookup.setdefault((values[i], values[j]), label) == label
    assert [len(image) for image in seen] == [8]*4
    assert 8**4 == 16**3
    print('abstract code 16 x 16, corner alphabet 8, decoder table sizes',
          [len(table) for table in decoders])


if __name__ == '__main__':
    for width in (1,2,3):
        star(width)
    abstract_code()
