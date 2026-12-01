"""Exact finite checks for the two constructions in REPORT.md (standard library)."""

from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import prod


def subsets(items):
    for size in range(len(items) + 1):
        yield from combinations(items, size)


def closed(members):
    return all(a | b in members for a, b in combinations(members, 2))


def families(n):
    for rows in subsets(range(1 << n)):
        if any(rows) and closed(set(rows)):
            yield rows


def upper(part, family):
    return all(b in part for a in part for b in family if a | b == b)


def check_fibre(family, n, gates):
    # Enumerate the ambient Boolean cube and accept extensions by their traces.
    # All gates have a private two-bit block, including those using just one bit.
    old_mask = (1 << n) - 1
    lift = set()
    for encoded in range(1 << (n + 2 * len(gates))):
        base = encoded & old_mask
        if base not in family:
            continue
        for j, (part, fibre) in enumerate(gates):
            block = (encoded >> (n + 2 * j)) & 3
            if block not in (fibre if base in part else (0,)):
                break
        else:
            lift.add(encoded)
    assert closed(lift)
    weights = {a: prod(len(h) for u, h in gates if a in u) for a in family}
    assert len(lift) == sum(weights.values())
    if family == (0, 1, 2, 3):
        assert weights[0] * weights[3] >= weights[1] * weights[2]
    counts = [sum(bool(row & (1 << i)) for row in lift)
              for i in range(n + 2 * len(gates))]
    for i in range(n):
        assert counts[i] == sum(w for a, w in weights.items() if a & (1 << i))
    for j, (part, fibre) in enumerate(gates):
        mass = sum(weights[a] for a in part)
        anchors = [i for i in range(n) if all(a & (1 << i) for a in part)]
        assert anchors
        for bit in range(2):
            observed = counts[n + 2 * j + bit]
            assert observed * len(fibre) == mass * sum(bool(a & (1 << bit)) for a in fibre)
            assert observed <= mass <= min(counts[i] for i in anchors)


def fibres_suite():
    h_choices = [h for h in subsets(range(4)) if 0 in h and closed(set(h))]
    total_families = singles = doubles = nonprincipal = 0
    for f in families(3):
        total_families += 1
        parts = [u for u in subsets(f) if u and upper(u, f)
                 and any(all(a & (1 << i) for a in u) for i in range(3))]
        nonprincipal += sum(not any(all(a | b == b for b in u) for a in u) for u in parts)
        for u, h in product(parts, h_choices):
            check_fibre(f, 3, [(u, h)])
            singles += 1
        for u, v in combinations_with_replacement(parts, 2):
            check_fibre(f, 3, [(u, (0, 1)), (v, (0, 1))])
            doubles += 1
    print(f"fibres: {total_families} base families, {singles} single gates, "
          f"{doubles} gate pairs, {nonprincipal} nonprincipal upper sets (family, set)")


def check_layers(f, weights, n, k):
    w = dict(zip(f, weights))
    support = [a for a in f if w[a]]
    z = sum(weights)
    p = [Q(sum(w[a] for a in f if a & (1 << x)), z) for x in range(n)]
    variance = sum(q * (1 - q) for q in p) / k
    masses = {}
    empirical_counts = {}
    for word in product(support, repeat=k):
        encoded = sum(a << (n * i) for i, a in enumerate(word))
        masses[encoded] = prod(w[a] for a in word)
        empirical_counts[encoded] = [
            sum(bool(a & (1 << x)) for a in word) for x in range(n)]
    assert sum(masses.values()) == z**k
    squared = {r: sum((Q(c, k) - q)**2 for c, q in zip(cs, p))
               for r, cs in empirical_counts.items()}
    # Directly sum variances under the product law, before forming any levels.
    assert sum(masses[r] * v for r, v in squared.items()) == z**k * variance
    total = between = within_and_between = law_between = Q(0)
    reconstructed = dict.fromkeys(masses, 0)
    best_error = None
    top = max(support)  # The union of all support members is a support member.
    top_word = sum(top << (n * i) for i in range(k))
    previous = 0
    for height in sorted(set(masses.values())):
        layer = {r for r, m in masses.items() if m >= height}
        assert top_word in layer and top_word != 0 and closed(layer)
        for r in layer:
            for i in range(k - 1):
                left, right = n*i, n*(i+1)
                diff = ((r >> left) ^ (r >> right)) & ((1 << n)-1)
                assert (r ^ (diff << left) ^ (diff << right)) in layer
        step = height - previous
        mixture = Q(len(layer) * step, z**k)
        total += mixture
        for r in layer:
            reconstructed[r] += step
        shares = [Q(sum(bool(r & (1 << x)) for r in layer), len(layer)) for x in range(n)]
        for i in range(k):
            for x, share in enumerate(shares):
                assert len(layer) * share == sum(bool(r & (1 << (i*n+x))) for r in layer)
        error = sum((b - a)**2 for a, b in zip(p, shares))
        first_rows = [r & ((1 << n)-1) for r in layer]
        law = {a: Q(first_rows.count(a), len(layer)) for a in f}
        assert all(law[a] <= law[b] for a, b in product(f, repeat=2) if a | b == b)
        law_between += mixture * sum((law[a] - Q(w[a], z))**2 for a in f)
        second = sum(squared[r] for r in layer) / len(layer)
        assert error <= second
        within_and_between += mixture * second
        between += mixture * error
        best_error = error if best_error is None else min(best_error, error)
        previous = height
    assert total == 1 and reconstructed == masses
    assert within_and_between == variance and best_error <= between <= variance
    assert law_between <= (1 - sum(Q(v, z)**2 for v in w.values())) / k
    return len(set(masses.values()))


def layers_suite(n, allowed, powers):
    base_count = cases = powers_checked = layers = zeros = 0
    for f in families(n):
        base_count += 1
        ordered_pairs = [(i, j) for i, a in enumerate(f) for j, b in enumerate(f)
                         if a != b and a | b == b]
        for w in product(allowed, repeat=len(f)):
            if not any(a and weight for a, weight in zip(f, w)):
                continue
            if any(w[i] > w[j] for i, j in ordered_pairs):
                continue
            cases += 1
            zeros += 0 in w
            for k in powers:
                layers += check_layers(f, w, n, k)
                powers_checked += 1
    print(f"layers n={n}: {base_count} base families, {cases} weights "
          f"({zeros} with a zero), {powers_checked} powers, {layers} layers")


def controls():
    # A common-element-free upper set with a nested four-member fibre.
    family = set(range(4))
    lift = {a | (h << 2) for a in family for h in ((0, 1, 3, 7) if a else (0,))}
    counts = [sum(bool(row & (1 << i)) for row in lift) for i in range(5)]
    assert closed(lift) and len(lift) == 13 and counts == [8, 8, 9, 6, 3]
    # Two nested positive rows with decreasing weights. The two-factor level fails UC.
    w = {1: 2, 3: 1}
    assert all(w[a | b] >= min(w[a], w[b]) for a, b in product(w, repeat=2))
    level = {a | (b << 2) for a, b in product(w, repeat=2) if w[a]*w[b] >= 2}
    assert not closed(level)
    # The top-only gate eliminates the tentative gap around 3/5 in the lead's notes.
    for n in range(2, 13):
        w = [1] * (1 << n)
        w[-1] = 1 + 2**(n-2)
        for bit in range(n):
            assert Q(sum(w[a] for a in range(1 << n) if a & (1 << bit)), sum(w)) == Q(3, 5)
    # The empty-set-free convention differs at finite size by a known factor.
    checked = 0
    for f in families(3):
        if 0 not in f:
            continue
        for k in (1, 2, 3):
            words = {sum(a << (3*i) for i, a in enumerate(t)) for t in product(f, repeat=k)}
            words.remove(0)
            assert closed(words) and len(words) == len(f)**k - 1
            for x in range(3):
                q = Q(sum(bool(a & (1 << x)) for a in f), len(f))
                assert (Q(sum(bool(a & (1 << x)) for a in words), len(words))
                        == q * Q(len(f)**k, len(f)**k-1))
            checked += 1
    print(f"controls: fibre counts {counts}/13, min-only product fails UC, "
          f"3/5 matched for n=2..12, empty-row deletion {checked} powers")


def square_characterization():
    # Check all functions, even those with non-closed positive support.
    passes = total = 0
    for w in product(range(3), repeat=8):
        if not any(w):
            continue
        s = [a for a in range(8) if w[a]]
        monotone_and_closed = closed(set(s)) and all(
            w[a] <= w[b] for a, b in product(s, repeat=2) if a | b == b)
        mass = {a | (b << 3): w[a]*w[b] for a, b in product(s, repeat=2)}
        layers_closed = all(closed({r for r, m in mass.items() if m >= t})
                            for t in set(mass.values()))
        assert monotone_and_closed == layers_closed
        passes += layers_closed
        total += 1
    print(f"square characterization: {total} functions, {passes} pass both criteria")


def one_layer_example():
    f = (1, 2, 3, 5, 7)
    u = (2, 3, 7)
    w = {a: 1 + (a in u) for a in f}
    assert closed(set(f)) and upper(u, f)
    assert [sum(w[a] for a in f if a & (1 << x)) for x in range(3)] == [6, 6, 3]
    assert [max(Q(sum(bool(a & (1 << x)) for a in g), len(g)) for x in range(3))
            for g in (f, u)] == [Q(4, 5), 1]
    t = {a | (b << 3) for a, b in product(f, repeat=2) if w[a]*w[b] >= 2}
    assert closed(t) and len(t) == 21
    assert [sum(bool(r & (1 << i)) for r in t) for i in range(6)] == [16, 15, 8]*2
    print("single-copy levels: 4/5 and 1; weighted: 3/4; two-copy level: 16/21")


if __name__ == "__main__":
    fibres_suite()
    layers_suite(2, range(4), (1, 2, 3))
    layers_suite(3, range(3), (2,))
    controls()
    square_characterization()
    one_layer_example()
