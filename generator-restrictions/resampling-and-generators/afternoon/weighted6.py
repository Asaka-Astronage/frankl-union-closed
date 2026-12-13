"""Note 56. Four finite checks of the ordered entropy inequality.
Use python3 -IB weighted6.py [--direct]. No numerical libraries required.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess, sys
from math import comb
sys.path.insert(0,str(Path(__file__).resolve().parent))
from tier5 import bases
from tier4 import logarithms,compile_cpp
def main():
    if not __debug__:raise RuntimeError('assertions required')
    direct='--direct' in sys.argv
    low=list(bases())
    assert len(low)==1543
    assert sum(w for x,w in low)==sum(comb(6,i)*(1<<(15-comb(i,2))) for i in range(7))
    inp=logarithms()+''.join(f'{x:x} {w}\n' for x,w in low).encode()
    print('mode','direct dual, reverse ties and telescope' if direct else 'mask closure and individual splits',flush=True)
    with TemporaryDirectory() as tmp:
        exe=compile_cpp(tmp,'weighted6')
        run=subprocess.run([exe]+(['direct'] if direct else []),input=inp,capture_output=True,check=True)
    assert run.stdout==b''
    out=run.stderr.decode()
    print(out,end='')
    assert out.count('failed 0')==4
    print('PASS. Every equal case of a checked representation is a cube after removing constants and duplicate columns.')
if __name__=='__main__':main()
