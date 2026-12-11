"""Enumerate the 35 rows from their trace and omitted hidden points."""
from itertools import combinations

tags = (1, 2, 4)
x = {3, 4}
y = {5, 6}
z = 7
hidden = x | y | {z}
family = {0}
for trace in range(1, 8):
    for size in range(6):
        for subset in combinations(hidden, size):
            holes = set(subset)
            allowed = {
                1: holes <= x | {z},
                2: holes <= y | {z},
                4: z not in holes and len(holes & x) <= 1 and len(holes & y) <= 1,
                3: holes <= {z},
                5: holes <= x and size <= 1,
                6: holes <= y and size <= 1,
                7: not holes,
            }
            if allowed[trace]:
                family.add(trace | sum(1 << i for i in hidden - holes))
assert len(family) == 35 and all(a | b in family for a in family for b in family)
pairs = {pair: sum(row & sum(pair) == 0 for row in family)
         for pair in combinations([1 << i for i in range(8)], 2)}
assert max(row for row in family) == 255
assert min(pairs.values()) == 2
assert all(row & 7 for row in family if row)
assert sorted(pairs[t] for t in combinations(tags, 2)) == [9, 9, 10]
print("35 rows, transversal number 3, tag-pair misses 9, 9, 10, global minimum 2")
