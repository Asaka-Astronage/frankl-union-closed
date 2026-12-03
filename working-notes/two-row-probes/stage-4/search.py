"""Optimise a fixed probing member, with the twin quotient taken first."""
from collections import Counter
from functools import lru_cache
from random import Random
import numpy as np


def closure(gens):
    rows = set()
    for g in gens:
        rows |= {g} | {x | g for x in rows}
    return sorted(rows)


def quotient(rows, n):
    reps = {}
    for i in range(n):
        col = tuple((x >> i) & 1 for x in rows)
        if any(col):
            reps.setdefault(col, i)
    return [sum(((x >> i) & 1) << j for j, i in enumerate(reps.values()))
            for x in rows], list(reps.values())


def local_blocks(rows, gens, n):
    columns = [sum(1 << k for k, g in enumerate(gens) if g >> i & 1)
               for i in range(n)]
    blocks = Counter()
    for x in rows:
        under = sum(1 << k for k, g in enumerate(gens) if g | x == x)
        groups = {}
        for i, col in enumerate(columns):
            if x >> i & 1:
                key = col & under
                groups[key] = groups.get(key, 0) | (1 << i)
        blocks.update(groups.values())
    return blocks


def matrices(rows, gens, n):
    """One q by q matrix for every possible choice of a single member."""
    ys = np.array(rows)
    cube = np.zeros((len(rows), n, n))
    for block, count in local_blocks(rows, gens, n).items():
        pts = [i for i in range(n) if block >> i & 1]
        if len(pts) == 1:
            cube[:, pts[0], pts[0]] += count
            continue
        bits = ((ys[:, None] >> np.array(pts)) & 1).astype(float)
        for side in (bits, 1-bits):
            weight = count / np.maximum(1, side.sum(axis=1))
            cube[:, np.ix_(pts, pts)[0], pts] += (
                weight[:, None, None] * side[:, :, None] * side[:, None, :])
    return cube / len(rows)


def direct_svd(rows, n):
    """Independent projection using the span of all lower incidence rows."""
    vals = np.array([[(x >> i) & 1 for i in range(n)] for x in rows])
    sums = np.zeros((len(rows), n, n))
    for ix, y in enumerate(vals):
        for x in rows:
            lower = vals[[j for j, z in enumerate(rows) if z | x == x]]
            data = np.vstack((lower*y, lower*(1-y)))
            _, s, vt = np.linalg.svd(data, full_matrices=False)
            basis = vt[s > 1e-8]
            sums[ix] += basis.T @ basis
    return sums / len(rows)


def audit(rows, n, cube):
    assert np.allclose(cube, direct_svd(rows, n), rtol=1e-12, atol=1e-13)


def run(check=None):
    rng = Random(120204)
    for n in range(10, 15):
        top = (1 << n)-1
        start = tuple(sorted([0, 1, 2, 4, 8, 16] + [top ^ (1 << i) for i in range(5,n)]))
        @lru_cache(None)
        def score(g):
            rows = closure(g)
            if len(rows)>100 or len(quotient(rows,n)[1])!=n:
                return None
            cube = matrices(rows,g,n)
            if check is not None:
                assert np.allclose(cube, check(rows,n), rtol=1e-12, atol=1e-13)
            p = np.array([sum(x >> i & 1 for x in rows)/len(rows) for i in range(n)])
            vals = np.linalg.eigvalsh(cube)[:, -1]
            assert np.allclose(cube.sum(axis=2),p)
            assert vals.max() <= p.max()+1e-12
            return float(vals.max()), len(rows)
        rows = closure(start)
        cube = matrices(rows,start,n)
        audit(rows,n,cube)
        p = cube[0].sum(axis=1)
        assert p@p/p.sum() < .5 and abs(score(start)[0]-p.max())<1e-12
        print('control',n,len(rows),round(p@p/p.sum(),9),score(start),flush=True)
        best, witness, valid = score(start), start, 0
        for _ in range(6):
            cur, g = score(start), start
            for step in range(60):
                prop = list(g)
                j = rng.randrange(len(g))
                u = rng.random()
                if u<.20 and len(g)>2:
                    prop.pop(j)
                elif u<.40 and len(g)<22:
                    prop.append(rng.randrange(1 << n))
                else:
                    prop[j] ^= 1 << rng.randrange(n)
                new = tuple(sorted(set(prop)))
                v = score(new)
                if v is None:
                    continue
                valid += 1
                if v < best:
                    best,witness = v,new
                if v[0]<=cur[0]+1e-12 or rng.random()<.09:
                    cur,g = v,new
        rows = closure(witness)
        audit(rows,n,matrices(rows,witness,n))
        print('hill',n,valid,best,'generators',witness,flush=True)


if __name__ == '__main__':
    run()
