"""Enumerate max-closed and min-closed rank words on a Cartesian grid."""
from collections import Counter, defaultdict
from itertools import combinations, product


def grid_families(shape):
    words = list(product(*(range(q) for q in shape)))
    joins = [[1 << words.index(tuple(map(max, zip(x, y)))) for y in words] for x in words]
    for mask in range(1, 1 << len(words)):
        indices = [i for i in range(len(words)) if mask >> i & 1]
        if all(joins[i][j] & mask for i, j in combinations(indices, 2)):
            yield frozenset(words[i] for i in indices)


def signature(words, shape):
    return tuple(sum(row[j] == v for row in words) for j, q in enumerate(shape) for v in range(q))


def reflected(words, shape):
    return frozenset(tuple(q - 1 - v for q, v in zip(shape, row)) for row in words)


def sorting_graph(a, b):
    return {x: {y for y in b if tuple(map(min, zip(x, y))) in a
                and tuple(map(max, zip(x, y))) in b} for x in a}


def hall(graph):
    match = {}
    def augment(x, visited):
        for y in sorted(graph[x] - visited):
            visited.add(y)
            if y not in match or augment(match[y], visited):
                match[y] = x
                return True
        return False
    for x in sorted(graph):
        if not augment(x, set()):
            return False
    return True


def sweep(shape):
    by_sig = defaultdict(list)
    families = list(grid_families(shape))
    for a in families:
        b = reflected(a, shape)
        by_sig[signature(b, shape)].append(b)
    counts = Counter()
    witness = None
    for a in families:
        key = signature(a, shape)
        if 0 in key:
            continue
        for b in by_sig[key]:
            counts['balanced, all levels'] += 1
            g = sorting_graph(a, b)
            legal = sum(map(len, g.values()))
            counts['some illegal swaps'] += legal < len(a)**2
            if not hall(g):
                counts['no perfect matching'] += 1
                candidate = len(a), sorted(a), sorted(b), legal
                if witness is None or candidate < witness:
                    witness = candidate
    print('grid', shape, 'max-closed families', len(families), dict(counts), 'Hall witness', witness, flush=True)


def witness_products():
    a=((0,1),(1,0),(1,1),(2,2))
    b=((0,0),(1,1),(1,2),(2,1))
    for k in (1,2,3,4):
        def refined(rows):
            return frozenset((k*x+i,k*y+j) for x,y in rows for i,j in product(range(k),repeat=2))
        left,right=refined(a),refined(b)
        graph=sorting_graph(left,right)
        assert signature(left,(3*k,3*k))==signature(right,(3*k,3*k))
        assert all(bool(g)==(tuple(t//k for t in x)!=(2,2)) for x,g in graph.items())
        assert all(len(g)==3*k*k for g in graph.values() if g)
        print('refined ranks',3*k,'rows per arm',len(left),'nonisolated left',sum(map(bool,graph.values())))
    for t in (1,2,3):
        left=frozenset(sum(p,()) for p in product(a,repeat=t))
        right=frozenset(sum(p,()) for p in product(b,repeat=t))
        graph=sorting_graph(left,right)
        assert sum(map(bool,graph.values()))==3**t
        assert all(len(g)==3**t for g in graph.values() if g)
        print('witness power',t,'rows per arm',len(left),'legal edges',sum(map(len,graph.values())))


if __name__ == '__main__':
    witness_products()
    for shape in [(3, 3), (3, 4), (3, 2, 2), (4, 4)]:
        sweep(shape)
