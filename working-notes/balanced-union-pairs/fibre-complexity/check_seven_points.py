"""Check the seven-point mixed-union example from its two lists of rows."""
from itertools import product

left = (5, 6, 7, 11, 15, 127)
right = (56, 80, 96, 112, 120, 127)
tag = 8
for arm in (left, right):
    assert all((x | y) in arm for x, y in product(arm, repeat=2))
for index in range(7):
    assert sum((row >> index) & 1 for row in left + right) == 6

unions = {x | y for x in left for y in right}
minima = {z for z in unions if not any(w != z and (w | z) == z for w in unions)}
expected = {
    (0, 0): (9, {85, 86, 101, 102}),
    (0, 8): (6, {61, 62}),
    (8, 0): (6, {91, 107}),
    (8, 8): (4, {59}),
}
buckets = {}
for traces, (size, expected_minima) in expected.items():
    values = {x | y for x in left for y in right if (x & tag, y & tag) == traces}
    assert len(values) == size and values & minima == expected_minima
    buckets[traces] = values
    print(traces, size, sorted(values & minima))
assert len(unions) == 21 and len(minima) == 9
for value, unique_source in [(59, (8, 8)), (61, (0, 8)), (91, (8, 0))]:
    assert [pair for pair, values in buckets.items() if value in values] == [unique_source]
