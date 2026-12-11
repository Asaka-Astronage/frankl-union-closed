"""Compile inside a temporary directory, run both finite proofs, check completeness."""
import csv
import json
import os
import subprocess
import tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
os.chdir(here)
summary={}
with tempfile.TemporaryDirectory(dir=here) as temp:
    env=dict(os.environ,TMPDIR=temp,CLANG_MODULE_CACHE_PATH=temp)
    for source in ['glue7','poset_check']:
        exe=Path(temp)/source
        subprocess.run(['c++','-O3','-std=c++17',source+'.cpp','-o',str(exe)],env=env,check=True)
        if source=='glue7':
            subprocess.run([str(exe)],check=True)
            with Path('glue7.tsv').open() as f:
                rs=list(csv.DictReader(f,delimiter='\t'))
            sums={k:sum(int(r[k]) for r in rs) for k in rs[0] if k!='N'}
            assert sums==dict(tested=312624261,compatible=561110,equal=2,twin_free_equal=0,violations=0)
            summary['independent_gluing_7']=sums
            continue
        for n,buckets in [(7,[(2,15,100000),(16,31,100000),(32,63,100000)]),
                          (8,[(2,15,50000),(16,31,800000),(32,63,2000000),(64,127,200000)])]:
            out=[]
            for a,b,cap in buckets:
                subprocess.run([str(exe),*map(str,[n,a,b,cap])],check=True)
                result=json.loads(Path(f'poset_{n}_{a}_{b}.json').read_text())
                assert result['orders']=={7:2045,8:16999}[n]==result['resolved']
                assert result['unresolved']==result['ties_seen']==result['violations_seen']==0
                out.append(result)
            summary[f'poset_{n}']=out
Path('finite.json').write_text(json.dumps(summary,indent=1)+'\n')
