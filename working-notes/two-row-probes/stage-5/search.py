"""Hill climb on two fair marked points. Integer bitsets store tag up-sets."""
from fractions import Fraction as Q
from random import Random


def swap(mask, n):
    result = 0
    for i in range(n):
        j = i ^ 1
        result |= ((mask >> i) & 1) << (j if j < n else i)
    return result


def bitsets(n):
    size = 1 << n
    all_tags = (1 << size) - 1
    cols = [sum(1 << x for x in range(size) if x >> i & 1) for i in range(n)]
    principal = [all_tags]
    for x in range(1, size):
        bit = x & -x
        principal.append(principal[x ^ bit] & cols[bit.bit_length() - 1])
    return cols, principal


def summarize(n, gens, cols, principal):
    a = b = 0
    for g in gens:
        a |= principal[g]
        b |= principal[swap(g, n)]
    overlap = a & b
    na, nv = a.bit_count(), overlap.bit_count()
    M = 2 * (na + nv)
    if not nv or nv >= na:
        return None
    counts = [((a & col).bit_count() + (b & col).bit_count()
               + 2 * (overlap & col).bit_count()) for col in cols]
    # Every tag coatom in the 11 layer certifies separation and the top
    # eigenvalue using just one probe. Both marks have such coatoms as well.
    top = (1 << n) - 1
    if any(not (overlap >> (top ^ (1 << j)) & 1) for j in range(n)):
        return None
    return M, max(counts), nv


def proposals(check=None):
    rng = Random(120205)
    for n in range(8, 13):
        cols, principals = bitsets(n)
        for mode in ('spectral', 'joint'):
            best = None
            valid = 0
            audited = set()
            for restart in range(5):
                current = [1, 4]  # two singleton generators in the first arm
                key = None
                for step in range(81):
                    g = current.copy()
                    if step:
                        op = rng.randrange(3)
                        if op == 0 and len(g) > 1:
                            g.pop(rng.randrange(len(g)))
                        elif op == 1 or len(g) == 1:
                            g.append(rng.randint(1, (1 << n) - 1))
                        else:
                            g[rng.randrange(len(g))] ^= 1 << rng.randrange(n)
                    g = sorted(set(g))
                    val = summarize(n, g, cols, principals)
                    if val is None:
                        continue
                    M, high, both = val
                    if 4 * both >= M:
                        continue
                    p, c = Q(high, M), Q(both, M)
                    score = (p, c) if mode == 'spectral' else (max(p-Q(1, 2), c), p, c)
                    valid += 1
                    if check and tuple(g) not in audited:
                        check(n, g, val)
                    audited.add(tuple(g))
                    if best is None or score < best[0]:
                        best = score, g, val
                    if key is None or score <= key or rng.random() < .07:
                        key, current = score, g
            assert best
            _, g, (M, high, both) = best
            print(n+2, mode, 'scored', valid, 'distinct', len(audited),
                  'M', M, 'Lambda2', Q(high, M), 'joint', Q(both, M), 'gens', g)


if __name__ == '__main__':
    proposals()
