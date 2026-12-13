"""Run the relevant read-only arithmetic checks, comparing archived stdout."""
from pathlib import Path
import subprocess
import sys

CHECKS = Path(__file__).resolve().parents[1] / "resampling-and-generators" / "checks"
names = ('triples quarter masks3 covered balanced neighbors gap leaves stars four '
         'five quartet triad double private half junction boundary upper lower '
         'doublemark onecontact contact_example').split()

for name in names:
    output = subprocess.run([sys.executable, '-IB', str(CHECKS/(name+'.py'))],
                            stdout=subprocess.PIPE, check=True).stdout
    if output != (CHECKS/(name+'.log')).read_bytes():
        raise ArithmeticError((name, output))
    print('matched',name,flush=True)
print('PASS:',len(names),'archive output comparisons')
