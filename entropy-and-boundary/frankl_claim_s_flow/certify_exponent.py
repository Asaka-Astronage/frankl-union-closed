"""Reuse the archived rational entropy lemmas, changing only the stated inputs."""
import sys
from fractions import Fraction as Q
from pathlib import Path

prior = Path(__file__).resolve().parent / 'entropy_bounds'
sys.dont_write_bytecode = True
sys.path.insert(0, str(prior))
import verify_quarter as archive

if __name__ == '__main__':
    beta = Q(sys.argv[1]) if len(sys.argv) > 1 else Q('2.7504')
    archive.prepare()
    archive.tighter_lines()
    print('beta', beta, flush=True)
    margin = archive.verify(beta, archive.V, archive.NU, archive.SHIFTS, archive.CUTS)
    assert margin > 0
    print('PASS')
