"""Run the modified, outward-rounded source verifiers on E2 exclusion bands."""
import subprocess
import sys
from pathlib import Path

base = Path(__file__).resolve().parent.parent
for source in ['yz_squeeze_hybrid/certify_records.py', 'hybrid_k_attack/certify_unit.py']:
    for charge, start in [('0','.389105'),('.5','.3892'),('1','.3897')]:
        edges = [start, '.390', '.392', '.400']
        for lo, hi in zip(edges, edges[1:]):
            print(source, 'charge', charge, 'range', lo, hi, flush=True)
            subprocess.run([sys.executable,'-B',str(base/source),'--row-charge',charge,'--range',lo,hi],check=True)
