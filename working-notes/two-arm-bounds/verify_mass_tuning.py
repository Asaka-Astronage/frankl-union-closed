"""Verify the two vertical fibres, their common heads and the tuned tag scale."""
from fractions import Fraction
from itertools import chain
from math import comb


def submasks(mask):
    subset = mask
    while subset:
        yield subset
        subset = (subset - 1) & mask
    yield 0


def bank(half, width, blocks):
    windows = []
    for offset in range(half):
        one_half = sum(1 << ((offset + j) % half) for j in range(width // 2))
        both = one_half | (one_half << half)
        windows.append(sum(both << (2 * half * b) for b in range(blocks)))
    masks = set(chain.from_iterable(map(submasks, windows)))
    if len(masks) % 2:
        masks.difference_update(windows)
    assert len(masks) % 2 == 0 and 0 in masks
    assert all((m ^ (1 << i)) in masks for m in masks for i in range(2 * half * blocks) if m & (1 << i))
    return masks


def vertical_fibres(t, u, v, blocks):
    holes = bank(u, v, blocks)
    B = len(holes)
    D = B // 2
    cells = [((1 << t) - 1) << (k * t) for k in range(4)]
    plus = cells[0] | cells[2]
    minus = cells[1] | cells[3]
    n_old = 2 * u * blocks
    left, right = set(), set()
    heads = {(plus, 0), (minus, 0)}
    for side, cell in enumerate((cells[0], cells[2])):
        arm = (left, right)[side]
        tags = [plus ^ (1 << i) for i in range(4 * t) if cell & (1 << i)]
        for h in holes:
            marker = h << (side * n_old)
            if h:
                arm.add((plus, marker))
            arm.update((trace, marker) for trace in tags)
    total_plus = (2 * t + 2) * B - 1
    total_minus = total_plus - B
    count = (total_minus - 1) // 2
    # Any initial segment in size order, together with its type-swap.
    selected = sorted(range(1, 1 << n_old), key=lambda h:(h.bit_count(), h))[:count]
    assert len(selected) == count
    for side, arm in enumerate((left, right)):
        arm.update((minus, h << ((2 + side) * n_old)) for h in selected)
    assert not (left & right or (left | right) & heads)
    assert len(left) == len(right)
    full = left | right | heads
    assert len(full) == total_plus + total_minus
    for i in range(4 * t):
        deg = sum(1 for tag, _ in left | right if tag & (1 << i))
        assert len(left) - deg == D
    primaries = len(left) + len(right)
    for extra_common in (2, 11, D + 8, 3 * D + 12):
        assert primaries + extra_common == (8 * t + 6) * D + extra_common - 4
    print(f't={t} u={u} v={v} b={blocks} B={B} D={D}: private verticals={primaries}, heads=2')


def tuned_length(m, B, power):
    # Smallest t satisfying t^(1+a) >= m/B, with integer arithmetic.
    p = power.numerator + power.denominator
    q = power.denominator
    left, right = 0, 1
    target = m ** q
    weight = B ** q
    while weight * right ** p < target:
        right *= 2
    while right - left > 1:
        middle = (left + right) // 2
        if weight * middle ** p >= target:
            right = middle
        else:
            left = middle
    return right


def tuned_scenarios():
    checked = 0
    for a in map(Fraction, ('1/11','1','2','3/2')):
        for b in (8,17,31):
            m = comb(8 * b, 4 * b)
            B = 2 ** (5 * b)
            D = B // 2
            t = tuned_length(m, B, a)
            p, q = a.numerator + a.denominator, a.denominator
            assert (t - 1)**p * B**q < m**q <= t**p * B**q
            I = D + 2
            U = (8 * t + 6) * D + I - 4
            assert 8 * t * D < U < (8 * t + 8) * D
            checked += 1
    print('rational exponents and ceiling with exact integer powers:', checked)
    for q in (1,2,3,4):
        for s in (2,11,100):
            b = 2 * s
            m, B = 1 << (11 * b), 1 << (7 * b)
            t = m // (B * b**q)
            assert t * B * b**q <= m < (t+1) * B * b**q
    print('logarithmic boundary tuning: 12 integer brackets')


if __name__ == '__main__':
    vertical_fibres(2, 3, 2, 1)
    vertical_fibres(3, 5, 4, 1)
    vertical_fibres(4, 3, 2, 2)
    tuned_scenarios()
