"""Direct integer check of the 224/445 upper bound on seven points."""
from fractions import Fraction


def span(generators):
    family = {0}
    for generator in generators:
        family.update({s | generator for s in family})
    return family - {0}


def main():
    # Bit i-1 encodes point i. The four families are listed from inside out.
    families = [span(generators) for generators in (
        [7], [7, 16, 32, 64], [7, 16, 32, 64, 8, 10],
        [7, 16, 32, 64, 8, 10, 1, 4],
    )]
    weights = [sum(c for c, f in zip((8, 5, 4, 2), families) if s in f)
               for s in range(128)]
    if weights[0] != 0 or min(weights) < 0:
        raise ValueError('invalid weight')
    pairs = 0
    for s in range(128):
        for t in range(s, 128):
            if weights[s | t] < min(weights[s], weights[t]):
                raise ValueError((s, t))
            pairs += 1
    hits = [sum(w for s, w in enumerate(weights) if s >> i & 1) for i in range(7)]
    total = sum(weights)
    if hits != [224] * 7 or total != 445:
        raise ValueError((hits, total))
    print('pairs', pairs, 'sizes', list(map(len, families)), 'hits', hits,
          'total', total, 'delta', Fraction(max(hits), total))


if __name__ == '__main__':
    main()
