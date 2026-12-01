"""Exact counts and exhaustive checks for the pair-block construction."""

from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement
from math import lcm


def block_sizes(levels):
    """D[j] counts all positions that can vary in a single generator j."""
    incoming = [0] * (levels + 1)
    sizes = {}
    for j in range(1, levels + 1):
        for i in range(1, j):
            sizes[i, j] = incoming[i] + j - i
            incoming[j] += sizes[i, j]
        assert incoming[j] == 2**j - j - 1
    return sizes


def type_counts(levels, sizes):
    """Count by label set, with one marginal for each symmetry class."""
    layer_sizes = Counter()
    incidences = {j: Counter() for j in range(1, levels + 1)}
    for mask in range(1, 1 << levels):
        labels = {j for j in range(1, levels + 1) if mask & (1 << (j - 1))}
        layer = max(labels)
        free = {(i, k) for i, k in sizes if i not in labels and k in labels}
        count = 1 << sum(sizes[pair] for pair in free)
        layer_sizes[layer] += count
        for i in labels:
            incidences[layer][i] += count
        for pair in sizes:
            if pair[0] in labels:
                incidences[layer][pair] += count
            elif pair in free:
                incidences[layer][pair] += count // 2
    marginals = {}
    for coord in [*range(1, levels + 1), *sizes]:
        marginals[coord] = sum(
            Fraction(incidences[j][coord], levels * layer_sizes[j])
            for j in range(1, levels + 1)
        )
    return layer_sizes, marginals


def submasks(bits):
    subset = bits
    while subset:
        yield subset
        subset = (subset - 1) & bits
    yield 0


def exhaustive_check(levels, sizes, layer_sizes, marginals):
    """Generate the union closure directly and check all positive-support pairs."""
    coordinate_types = list(range(1, levels + 1))
    blocks = {}
    for pair, size in sizes.items():
        blocks[pair] = ((1 << size) - 1) << len(coordinate_types)
        coordinate_types.extend([pair] * size)

    family = set()
    for j in range(1, levels + 1):
        required = 1 << (j - 1)
        optional = 0
        for (source, target), bits in blocks.items():
            if source == j:
                required |= bits
            if target == j:
                optional |= bits
        generators = [required | choice for choice in submasks(optional)]
        mixed = {old | new for old in family for new in generators}
        family.update(generators, mixed)

    tags = (1 << levels) - 1
    layers = {s: (s & tags).bit_length() for s in family}
    actual_sizes = Counter(layers.values())
    assert 0 not in family and actual_sizes == layer_sizes
    scale = lcm(*actual_sizes.values())
    weights = {s: scale // actual_sizes[j] for s, j in layers.items()}
    total = sum(weights.values())
    assert total == levels * scale
    for a, b in combinations_with_replacement(family, 2):
        assert weights.get(a | b, 0) >= min(weights[a], weights[b])

    for index, coord in enumerate(coordinate_types):
        mass = sum(w for s, w in weights.items() if s & (1 << index))
        assert Fraction(mass, total) == marginals[coord]
    ratio = Fraction(max(weights.values()), min(weights.values()))
    assert ratio == layer_sizes[levels]
    return len(coordinate_types), len(family), len(family) * (len(family) + 1) // 2


if __name__ == "__main__":
    for levels in (2, 3, 4):
        sizes = block_sizes(levels)
        counts, marginals = type_counts(levels, sizes)
        n, support, pairs = exhaustive_check(levels, sizes, counts, marginals)
        delta = max(marginals.values())
        assert delta <= Fraction(3, levels)
        print(f"L={levels}  n={n}  N={list(counts.values())}  support={support}"
              f"  delta={delta}  R={counts[levels]}  pairs={pairs}")
