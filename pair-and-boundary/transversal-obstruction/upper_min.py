"""Small-support SAT reduction for the minimum number of upper rows."""
from itertools import combinations
from pathlib import Path
import json
import subprocess
import tempfile

class CNF:
    def __init__(self, initial):
        self.n = initial
        self.clauses = []

    def fresh(self):
        self.n += 1
        return self.n

    def limit(self, literals, k):
        """Sinz-style prefix implications for at most k true literals."""
        if k >= len(literals):
            return
        if k == 0:
            self.clauses.extend([[-x] for x in literals])
            return
        previous = []
        for x in literals:
            current = [self.fresh() for _ in range(min(k, len(previous) + 1))]
            self.clauses.append([-x, current[0]])
            for j, flag in enumerate(previous):
                self.clauses.append([-flag, current[j]])
                self.clauses.append([-x, -flag] + ([current[j+1]] if j+1 < k else []))
            previous = current

    def at_least(self, literals, k):
        # Encode that the kth prefix threshold is reached, using implications
        # from the selected threshold toward a valid predecessor.
        previous = []
        for x in literals:
            current = [self.fresh() for _ in range(min(k, len(previous)+1))]
            for j, z in enumerate(current):
                same = [previous[j]] if j < len(previous) else []
                self.clauses.append([-z] + same + [x])
                if j:
                    self.clauses.append([-z] + same + [previous[j-1]])
            previous = current
        self.clauses.append([previous[k-1]] if k <= len(previous) else [])

def solve(h, lower=None, cap=False, seconds=180, ground_limit=False):
    lower = h-2 if lower is None else lower
    n = h - 1
    top = (1 << n) - 1
    rows = [r for r in range(1, top + 1) if r & 7]
    slices = [[r for r in rows if r & 7 == s] for s in range(8)]
    cnf = CNF(top)
    cnf.clauses.append([top])
    for a, b in combinations(rows, 2):
        c = a | b
        if c not in (a,b):
            cnf.clauses.append([-a,-b,c])
    for i,j in combinations(range(n), 2):
        pair = (1 << i) | (1 << j)
        cnf.clauses.append([r for r in rows if not r & pair])
    for s in (1,2,4):
        cnf.at_least(slices[s], lower)
        if cap:
            cnf.limit(slices[s], lower)
    upper = [r for r in rows if (r & 7).bit_count() >= 2]
    if ground_limit:
        cnf.limit(rows, 4*lower+2)
    else:
        cnf.limit(upper, h)
    with tempfile.TemporaryDirectory(dir=Path(__file__).resolve().parent) as directory:
        path = Path(directory) / 'problem.cnf'
        with path.open('w') as f:
            print('p cnf', cnf.n, len(cnf.clauses), file=f)
            for clause in cnf.clauses:
                print(*clause, 0, file=f)
        for command in (['cadical','-q','--check'], ['kissat','-q']):
            result = subprocess.run([*command, str(path)], capture_output=True,
                                    text=True, timeout=seconds)
            if result.returncode != 20:
                raise RuntimeError(f'{command[0]} failed to certify UNSAT: {result.returncode}')
        return dict(h=h, ground_limit=ground_limit, lower=lower, cap=cap, status='UNSAT',
                    variables=cnf.n, clauses=len(cnf.clauses))

if __name__ == '__main__':
    tests = [solve(h) for h in range(4, 9)]
    tests.extend([solve(9,7,True), solve(9,8,True), solve(9,10)])
    tests.extend(solve(8,m,ground_limit=True) for m in range(7,17))
    print(json.dumps(tests, indent=2))
