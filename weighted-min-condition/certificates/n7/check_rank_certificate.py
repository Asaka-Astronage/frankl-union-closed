"""Audit the complete orbit cover, then replay all trees using verify7.cpp."""
import argparse
import concurrent.futures
import gzip
from pathlib import Path
import re
import subprocess
import sys
import tempfile

RESULT = re.compile(rb'verified roots=(\d+) nodes=(\d+) leaves=(\d+) depth=(\d+) leaf_search_states=(\d+)\s*')

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('certificate', type=Path)
    ap.add_argument('verifier', help='path to the compiled independent verifier')
    ap.add_argument('--jobs', type=int, default=1)
    args = ap.parse_args()
    if not 1 <= args.jobs <= 8:
        ap.error('jobs must be 1 to 8')

    # Recover the list of roots from the certificate itself. The orbit audit
    # counts *all* required root classes without reading the generating program.
    with gzip.open(args.certificate, 'rb') as stream:
        tree_blocks = []
        roots = []
        for line in stream:
            if line.startswith(b'p '):
                tree_blocks.append(bytearray())
                roots.append(line[2:])
            if not tree_blocks:
                raise ValueError('tree data before the first root')
            tree_blocks[-1].extend(line)
    audit = Path(__file__).with_name('rank_audit.py')
    subprocess.run([sys.executable, '-B', str(audit)], input=b''.join(roots), check=True)

    with tempfile.TemporaryDirectory() as tmp:
        def check_part(j):
            indices = range(j, len(roots), args.jobs)
            path = Path(tmp) / f'part-{j}.tree'
            with path.open('wb') as output:
                for i in indices:
                    output.write(tree_blocks[i])
            check = subprocess.run(
                [args.verifier, str(path), '--ranks'],
                input=b''.join(roots[i] for i in indices), stdout=subprocess.PIPE, check=True)
            match = RESULT.fullmatch(check.stdout)
            if match is None:
                raise ValueError(check.stdout)
            counts = tuple(map(int, match.groups()))
            if counts[0] != len(indices):
                raise ValueError('root count mismatch')
            return counts

        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            results = list(pool.map(check_part, range(args.jobs)))

    root, node, leaf, depth, states = zip(*results)
    print(f'verified roots={sum(root)} nodes={sum(node)} leaves={sum(leaf)} '
          f'depth={max(depth)} leaf_search_states={sum(states)}')

if __name__ == '__main__':
    main()
