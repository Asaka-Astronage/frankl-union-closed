"""Rebuild each of the 24 excluded sizes on six points and check a fresh LRAT proof."""
from pathlib import Path
import subprocess
import sys
import tempfile
from cardinality import CNF, atmost
def instance(n, M, mode):
    N = 1 << n; cnf = CNF(); g = [cnf.v() for _ in range(N)]
    if "P1" in mode:
        for A in range(N):
            bits = [i for i in range(n) if A >> i & 1]
            for a in range(len(bits)):
                for b in range(a + 1, len(bits)):
                    cnf.add([-g[A & ~(1 << bits[a])], -g[A & ~(1 << bits[b])], g[A]])
    if "P2" in mode:
        h = [cnf.v() for _ in range(N)]
        for A in range(N):
            for i in range(n):
                if A >> i & 1: cnf.add([-g[A & ~(1 << i)], g[A], h[A]])
        atmost(cnf, h, N // 2)
    atmost(cnf, g, M); atmost(cnf, [-x for x in g], N - M)          # |G| = M
    for i in range(n): atmost(cnf, [g[A] for A in range(N) if A >> i & 1], (M - 1) // 2)   # 2|G_i| < M
    return cnf

def check(mode, size, checker):
    cnf = instance(6, size, mode)
    with tempfile.TemporaryDirectory() as directory:
        problem = Path(directory) / "local.cnf"
        proof = Path(directory) / "local.lrat"
        with problem.open("w") as f:
            print("p cnf", cnf.n, len(cnf.cl), file=f)
            for row in cnf.cl:
                print(*row, 0, file=f)
        result = subprocess.run(["cadical", "-q", "--lrat=true", "--binary=false", problem, proof],
                                stdout=subprocess.DEVNULL)
        if result.returncode != 20:
            raise RuntimeError(f"{mode} {size}: solver did not return UNSAT")
        checked = subprocess.run([checker, problem, proof], check=True, capture_output=True)
        if b"c VERIFIED" not in checked.stdout.splitlines():
            raise RuntimeError("LRAT checker did not confirm proof")
    print(f"{mode} {size} VERIFIED", flush=True)

if __name__ == "__main__":
    checker = sys.argv[1] if len(sys.argv) > 1 else "lrat-check"
    for mode, first in [("P1", 22), ("P1P2", 18)]:
        for size in range(first, 32):
            check(mode, size, checker)
