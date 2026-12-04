"""Check actual local union tables and integer packet marginals."""
from collections import Counter
from itertools import combinations, product
from math import prod


def subsets(mask):
    s = mask
    while True:
        yield s
        if s == 0:
            return
        s = (s - 1) & mask


def descriptors(letters, g, edges):
    return [(z, edge) for z in letters[:-1] for edge in edges]


def ordinary(word, desc):
    return sum(1 << j for j, (z, edge) in enumerate(desc)
               if any(a & ~z for i, a in enumerate(word) if i not in edge))


def local(letters, g, edges, target=None, root_family=None):
    desc = descriptors(letters, g, edges)
    full = (1 << len(desc)) - 1
    groups = {z: sum(1 << j for j, (root, _) in enumerate(desc) if root == z)
              for z in letters[:-1]}
    data = {}
    base = {}
    for word in product(letters, repeat=g):
        b = ordinary(word, desc)
        base[word] = b
        out = {b, full}
        for z, mask in groups.items():
            if all((v & z) == z for v in word) and word != (z,) * g:
                out.update(b | sub for sub in subsets(mask & ~b))
        data[word] = out
    initial = sum(map(len, data.values()))
    if root_family is not None:
        assert len(groups) == 1
        word = (letters[0],) * g
        data[word].update(base[word] | v for v in root_family)
    if target is not None:
        step, rem = divmod(target - initial, len(groups))
        assert step >= 0
        for r, (z, mask) in enumerate(groups.items()):
            word = (z,) * g
            quota = step + (r < rem)
            # Descending numeric order is a linear extension of reverse inclusion.
            for sub in subsets(mask):
                if quota == 0:
                    break
                new = base[word] | sub
                if new not in data[word]:
                    data[word].add(new)
                    quota -= 1
            assert quota == 0
        assert sum(map(len, data.values())) == target
    return data, base, initial


def check_seven():
    # Five data bits, two physical helper bits. All choices of both distinct edges,
    # and all upper families in their cube, including the empty family.
    counts = Counter()
    worst = 0
    for edges in combinations(combinations(range(5), 2), 2):
        for mask in range(16):
            selected = {v for v in range(4) if mask >> v & 1}
            if any((x | y) not in selected for x in selected for y in range(4)):
                continue
            data, ordinary_rows, _ = local((0, 1), 5, edges, root_family=selected)
            encode = lambda word: sum(v << i for i, v in enumerate(word))
            rows = {encode(w) | (b << 5) for w, values in data.items() for b in values}
            assert all(x | y in rows for x in rows for y in rows)
            assert len(set(ordinary_rows.values())) > 1
            physical = [tuple((r >> j) & 1 for r in
                              [encode(w) | (b << 5) for w, b in ordinary_rows.items()])
                        for j in range(7)]
            assert len(set(physical)) == 7
            counts['tables'] += 1
            counts['ordered_joins'] += len(rows)**2
            worst = max(worst, len(rows))
    print('7 points: complete two-edge choices and all upper root families',
          dict(counts), 'largest table', worst)


def cyclic_edges(g, count):
    edges = []
    for shift in range(1, (g + 1) // 2):
        edges.extend(tuple(sorted((i, (i + shift) % g))) for i in range(g))
        if len(edges) >= count:
            return edges[:count]
    raise ValueError('too few edges')


def actual_packets():
    # Jointly balanced nonempty supports on four physical data points.
    # A packet is encoded as 8 observed letters, with many more physical helpers.
    g = 8
    alphabets = [(1, 2, 3, 15), (4, 8, 12, 15)]
    d = 4
    P = d**g
    edges = cyclic_edges(g, (P - 1).bit_length() + 2)
    assert len(set(edges)) == len(edges)
    for letters in alphabets:
        for target in [2*P, 2*P - P//16]:
            data, base, initial = local(letters, g, edges, target=target)
            degree = [[sum(len(states) for w, states in data.items() if w[p] & (1 << j))
                       for j in range(4)] for p in range(g)]
            baseline = [sum(bool(v & (1 << j)) for v in letters) for j in range(4)]
            min_drop = min(target*baseline[j] - d*t[j] for t in degree for j in range(4))
            assert 5*d*(d-1)*min_drop >= d*target
            # Exhaust all possible surviving free bits on each non-root projected word.
            desc = descriptors(letters, g, edges)
            for w in data:
                for z in letters[:-1]:
                    if w == (z,)*g or any(v & z != z for v in w):
                        continue
                    free = [j for j, (root, _) in enumerate(desc) if root == z and not base[w] >> j & 1]
                    diff = sum(v != z for v in w)
                    assert len(free) <= (6 if diff == 1 else int(diff == 2))
            print('integer table', letters, 'baseline', P, 'before roots', initial,
                  'after', target, 'min drop', f'{min_drop}/{d*target}',
                  'normal helper patterns', len(set(base.values())), flush=True)


if __name__ == '__main__':
    check_seven()
    actual_packets()
