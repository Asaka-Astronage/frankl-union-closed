"""Integer-only replay of an orbit branch tree, including all disjunctions."""
import argparse
import json
from collections import Counter
from pathlib import Path
from search_weighted_core import make_system, verify_dual


def replay(d, k, filename, pairs=True):
    seen = {}
    for line in Path(filename).read_text().splitlines():
        row = json.loads(line)
        assert row['path'] not in seen
        seen[row['path']] = row
    used = set()
    stats = Counter()
    stack = [('', ((1 << k) - 1,), frozenset(x for x in range(1 << d) if 0 < x.bit_count() < k))]
    while stack:
        path, required, absent = stack.pop()
        row = seen[path]
        used.add(path)
        inequalities, equations, _, orbits, t = make_system(d, required, absent, pairs)
        if 'dual' in row:
            cert = row['dual']
            assert len(set(i for i,_ in cert)) == len(cert)
            assert all(type(i) is int and type(v) is int and 0<=i<len(inequalities)+len(equations) for i,v in cert)
            verify_dual(inequalities,equations,t,cert)
            stats['integer duals'] += 1
            shadow = [0] * len(equations)
            for i,v in cert:
                if i >= len(inequalities):
                    shadow[i-len(inequalities)] = v
            if all(v>=0 for v in shadow) and any(v>0 for v in shadow):
                stats['nonnegative point certificates'] += 1
        else:
            orbit = tuple(row['branch'])
            assert orbit in orbits and set(orbit).isdisjoint(absent)
            assert all(x not in required and x.bit_count() < d-1 for x in orbit)
            assert 'candidate' not in row
            stack.append((path+'0', required, absent | frozenset(orbit)))
            stack.append((path+'1', required + (orbit[0],), absent))
            stats['orbit branches'] += 1
    assert used == set(seen)
    print('verified integer tree',d,k,dict(stats),flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('d',type=int)
    parser.add_argument('k',type=int)
    parser.add_argument('filename')
    parser.add_argument('--no-pairs',action='store_true')
    args = parser.parse_args()
    replay(args.d,args.k,args.filename,not args.no_pairs)
