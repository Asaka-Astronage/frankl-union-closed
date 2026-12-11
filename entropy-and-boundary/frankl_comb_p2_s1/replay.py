"""Replay upstream verifier on its own catalogues in an isolated local directory."""
from pathlib import Path
import json, shutil, subprocess, tempfile
prior=Path('../../pair-and-boundary/integer-boundary').resolve()
with tempfile.TemporaryDirectory(dir='.') as temp:
    t=Path(temp).resolve()
    shutil.copy(prior/'posets8.txt',t/'posets8.txt')
    subprocess.run(['c++','-std=c++17','-O3',str(prior/'poset_check.cpp'),'-o',str(t/'original')],check=True)
    for lo,hi,cap in [(2,15,50000),(16,31,800000),(32,63,2000000),(64,127,200000)]:
        subprocess.run([str(t/'original'),'8',str(lo),str(hi),str(cap)],cwd=t,check=True)
        name=f'poset_8_{lo}_{hi}.json'
        result=json.loads((t/name).read_text())
        assert result==json.loads((prior/name).read_text())
        print(json.dumps(result),flush=True)
