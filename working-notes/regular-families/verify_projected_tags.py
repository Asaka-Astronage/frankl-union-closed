"""Uniform tag projections, with all physical tags or one representative per label."""
from fractions import Fraction
from itertools import product
from verify_pooled_220 import block, material_rows


def check(rows, blocks, t, s, R, physical):
    picked = 0
    for start, width in blocks:
        picked |= block(start, width) if physical else (1 << start)
    family = {x & picked for x in rows}
    n = picked.bit_count()
    N0 = 4*(t+1) + 2*(t+1)**2 - 1
    assert len(family) == N0 + (n if physical else 0)
    for i, (start, width) in enumerate(blocks):
        expected = (3*t + 4) if i < 2*t else (2*t+3)
        expected += int(physical)
        for pos in (range(start, start+width) if physical else [start]):
            assert sum(not (x & (1 << pos)) for x in family) == expected
    main_l, main_r, sec_l, sec_r = [
        sum(block(start,w) & picked for start,w in blocks[j*t:(j+1)*t])
        for j in range(4)]
    flag = (sec_l | sec_r)
    secondary_reps = sum(1 << pos for pos, width in blocks[2*t:])
    first = {x for x in family if ((x & main_l) == main_l and not x & (main_r|sec_r)) or
                                  ((x & main_r) == main_r and not x & (main_l|sec_l))}
    assert len(first) == 2*(t+1)
    assert all((x & secondary_reps).bit_count() >= t-1 for x in first)
    assert all((x & secondary_reps).bit_count() >= 2*t-2 for x in family-first)
    fair = first | {main_l | flag, main_r | flag}
    assert fair <= family and len(fair) == 2*(t+2)
    assert all(sum(bool(x & (1 << pos)) for x in fair)*2 == len(fair)
               for pos in range(picked.bit_length()) if picked & (1 << pos))
    if physical:
        assert min(x.bit_count() for x in family) == n//2 - max(s, R-t*s)
    else:
        assert min(x.bit_count() for x in family) == 2*t-1
    return len(family), min(x.bit_count() for x in family), Fraction(sum(map(int.bit_count, family)),len(family))


def small(t, s):
    R=(t+2)*s
    widths=[R]*(2*t)+[s]*(2*t)
    blocks=[]
    offset=0
    for w in widths:
        blocks.append((offset,w))
        offset+=w
    def options(bs):
        full=sum(block(a,b) for a,b in bs)
        return [full^(block(a,b)) for a,b in bs]+[full]
    a,b,c,d=(options(blocks[i*t:(i+1)*t]) for i in range(4))
    rows={block(0,offset) ^ (1<<i) for i in range(offset)}
    rows.update(a[-1]|x for x in c)
    rows.update(b[-1]|x for x in d)
    rows.update(x|c[-1]|d[-1] for x in a+b)
    rows.update(a[-1]|b[-1]|x|y for x,y in product(c,d))
    rows.update(c[-1]|d[-1]|x|y for x,y in product(a,b))
    for physical in (True, False):
        check(rows, blocks, t,s,R,physical)

if __name__ == '__main__':
    rows=material_rows()
    blocks=[(20*j,20) for j in range(6)] + [(120+4*j,4) for j in range(6)]
    for physical in (True,False):
        print('220-point example, all physical tags' if physical else '220-point example, one per group',
              *check(rows,blocks,3,4,20,physical))
    for t,s in product(range(2,11), range(2,5)):
        small(t,s)
    print('separate tag-pattern constructions, parameter and projection checks',27,54)
