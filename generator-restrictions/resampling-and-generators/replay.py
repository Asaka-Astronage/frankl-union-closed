"""Run the saved Python comparisons and two compact C++ tests.
This checks reproducibility, not the proof or the external theorem.
For the large 9-generator enumeration, recheck the outputs only.
Run 'python3 -IB replay.py' from outputs. Python 3.10+ and clang++.
"""
from pathlib import Path
import subprocess, tempfile, sys, difflib
from hashlib import sha256
root=Path(__file__).resolve().parent
ck=root/'checks'
gs=root/'generators'
python=[sys.executable,'-IB']
def check_log(log,cmd):
    got=subprocess.run(cmd,stdout=subprocess.PIPE,check=True,cwd=log.parent).stdout
    want=log.read_bytes()
    if got!=want:
        print(''.join(difflib.unified_diff(want.decode().splitlines(True),got.decode().splitlines(True))))
        raise ArithmeticError(log.name)
    print('OK', log.relative_to(root),sha256(got).hexdigest(),flush=True)
def main():
    py=sorted(ck.glob('*.py'))
    for path in py:check_log(path.with_suffix('.log'),python+[path])
    with tempfile.TemporaryDirectory() as d:
        for name in ('dense','leaf'):
            exe=Path(d)/name
            subprocess.run(['clang++','-std=c++20','-O3',ck/(name+'.cpp'),'-o',exe],check=True)
            check_log(ck/(name+'.log'),[exe])
    check_log(gs/'both9.log',python+[gs/'audit9.py','.', '--both'])
    check_log(gs/'structure9.log',python+[gs/'structure9.py'])
    print('PASS',len(py),'Python logs + 2 C++ logs + 2 rechecks of generator search outputs')
if __name__=='__main__':main()
