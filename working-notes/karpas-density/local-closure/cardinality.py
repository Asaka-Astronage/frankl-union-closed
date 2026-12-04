"""DIMACS variables and a sequential at-most constraint."""
class CNF:
    def __init__(s): s.n = 0; s.cl = []
    def v(s): s.n += 1; return s.n
    def add(s, c): s.cl.append(c)
def atmost(cnf, lits, t, g=None):
    """(g →) sum(lits) ≤ t。逐次計数器。"""
    pre = [] if g is None else [-g]
    if t >= len(lits): return
    if t == 0:
        for l in lits: cnf.add(pre + [-l])
        return
    n = len(lits); S = [[cnf.v() for j in range(t)] for i in range(n)]
    cnf.add([-lits[0], S[0][0]])
    for j in range(1, t): cnf.add([-S[0][j]])
    for i in range(1, n):
        cnf.add([-lits[i], S[i][0]]); cnf.add([-S[i-1][0], S[i][0]])
        for j in range(1, t):
            cnf.add([-lits[i], -S[i-1][j-1], S[i][j]]); cnf.add([-S[i-1][j], S[i][j]])
        cnf.add(pre + [-lits[i], -S[i-1][t-1]])
