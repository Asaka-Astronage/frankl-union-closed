"""Compute Theta(n) by branching on subset weights. No layer or file input."""
import argparse
from collections import deque
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm
import os

for variable in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "VECLIB_MAXIMUM_THREADS",
                 "MKL_NUM_THREADS", "BLIS_NUM_THREADS"):
    os.environ[variable] = "1"

import numpy as np
from scipy.optimize import OptimizeWarning, linprog
import warnings


def propagate(order, triples):
    """order[a] contains all b currently known to satisfy w(a) <= w(b)."""
    while True:
        previous = order.copy()
        for a, b, u in triples:
            if order[a] >> b & 1:
                order[a] |= 1 << u
            if order[b] >> a & 1:
                order[b] |= 1 << u
        for k, implied in enumerate(order):
            for a, row in enumerate(order):
                if row >> k & 1:
                    order[a] |= implied
        if order == previous:
            return


def integral_witness(multipliers):
    rational = [Fraction(float(x)).limit_denominator(10**6) for x in multipliers]
    denominator = lcm(*(z.denominator for z in rational))
    y = [int(z * denominator) for z in rational]
    common = gcd(*y)
    if common == 0 or min(y) < 0:
        raise ArithmeticError("invalid coordinate multipliers")
    return [v // common for v in y]


def prove_on_order(order, y, goal):
    """Exact transportation of negative costs to greater weights with positive costs."""
    N = len(order)
    costs = [goal.denominator * sum(t for i, t in enumerate(y) if s & (1 << i))
             - goal.numerator * sum(y) for s in range(1, N+1)]
    if sum(costs) != 0:
        raise ArithmeticError("the uniform upper bound must balance costs")
    need = sum(-v for v in costs if v < 0)
    source, sink = N, N+1
    cap = [[0]*(N+2) for _ in range(N+2)]
    for a, cost in enumerate(costs):
        if cost < 0:
            cap[source][a] = -cost
            for b, demand in enumerate(costs):
                if demand > 0 and order[a] >> b & 1:
                    cap[a][b] = need
        elif cost > 0:
            cap[a][sink] = cost
    while need:
        parent = [-1]*(N+2)
        parent[source] = source
        pending = deque([source])
        while pending and parent[sink] == -1:
            a = pending.popleft()
            for b, residual in enumerate(cap[a]):
                if residual > 0 and parent[b] == -1:
                    parent[b] = a
                    pending.append(b)
        if parent[sink] == -1:
            return False
        v, step = sink, need
        while v != source:
            u = parent[v]
            step = min(step, cap[u][v])
            v = u
        v = sink
        while v != source:
            u = parent[v]
            cap[u][v] -= step
            cap[v][u] += step
            v = u
        need -= step
    return True


def solve(n):
    N = 2**n - 1
    point = np.array([[int(bool(s & (1 << i))) for s in range(1, N+1)]
                      for i in range(n)])
    uniform = np.ones(N+1, dtype=int)
    uniform[0] = 0
    if any(uniform[a | b] < min(uniform[a], uniform[b])
           for a in range(N+1) for b in range(a, N+1)):
        raise ArithmeticError("invalid upper-bound example")
    goal = Fraction(int(max(point @ uniform[1:])), int(sum(uniform)))
    # Work with zero-based variable indices. Actual subset labels start at one.
    triples = [(a-1, b-1, (a|b)-1) for a, b in combinations(range(1, N+1), 2)
               if (a|b) not in (a, b)]
    left, right, union = np.array(triples).T
    objective = np.zeros(N+1)
    objective[-1] = 1
    normalization = np.ones((1, N+1))
    normalization[0, -1] = 0
    nodes = leaves = depth_max = max_y = 0
    witnesses = set()

    def visit(order, depth):
        nonlocal nodes, leaves, depth_max, max_y
        propagate(order, triples)
        nodes += 1
        depth_max = max(depth_max, depth)
        edges = [(a,b) for a,row in enumerate(order) for b in range(N)
                 if a != b and row >> b & 1]
        matrix = np.zeros((n + len(edges), N+1))
        matrix[:n, :-1] = point
        matrix[:n, -1] = -1
        for row, (a,b) in enumerate(edges, n):
            matrix[row,a], matrix[row,b] = 1, -1
        result = linprog(objective, A_ub=matrix, b_ub=np.zeros(len(matrix)),
                         A_eq=normalization, b_eq=[1], bounds=(0,None),
                         method="highs-ds", options={"threads":1})
        if not result.success:
            raise ArithmeticError(result.message)
        if result.fun >= float(goal) - 1e-9:
            y = integral_witness(-result.ineqlin.marginals[:n])
            if not prove_on_order(order, y, goal):
                raise ArithmeticError(f"integer lower-bound check failed at {depth}: {y}")
            leaves += 1
            witnesses.add(tuple(y))
            max_y = max(max_y, max(y))
            return
        w = result.x[:-1]
        violation = np.minimum(w[left], w[right]) - w[union]
        k = int(violation.argmax())
        a,b,_ = triples[k]
        if violation[k] <= 1e-9:
            raise ArithmeticError(f"possible admissible improvement: {result.fun}, {w}")
        if order[a] >> b & 1 or order[b] >> a & 1:
            raise ArithmeticError("selected a comparison already decided")
        for smaller, larger in ((a,b), (b,a)):
            child = order.copy()
            child[smaller] |= 1 << larger
            visit(child, depth+1)

    order = [1 << a for a in range(N)]
    for i in range(n-1):  # Permute point names to put singleton weights in order.
        order[(1 << i)-1] |= 1 << ((1 << (i+1))-1)
    visit(order, 0)
    if nodes != 2*leaves-1:
        raise ArithmeticError("incomplete binary tree")
    print(f"n={n} variables={N} nontrivial_union_pairs={len(triples)} "
          f"uniform_total={sum(uniform)} marginals={list(map(int,point @ uniform[1:]))}")
    print(f"nodes={nodes} exact_flow_leaves={leaves} max_depth={depth_max} "
          f"distinct_y={len(witnesses)} max_y_component={max_y}")
    print(f"Theta({n})={goal}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n", type=int, choices=[3,4,5], nargs="?", default=5)
    args = parser.parse_args()
    # SciPy forwards this native HiGHS option, warning that it is solver-specific.
    warnings.filterwarnings("ignore", message="Unrecognized options detected.*threads",
                            category=OptimizeWarning)
    solve(args.n)
