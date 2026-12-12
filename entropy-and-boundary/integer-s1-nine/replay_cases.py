"""Re-run an explicit list of zero-based input indices with independent per-case budgets."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess
p=argparse.ArgumentParser()
p.add_argument("kind",choices=["orders","pairs","joint"])
p.add_argument("lo",type=int);p.add_argument("hi",type=int);p.add_argument("cap",type=int)
p.add_argument("source");p.add_argument("indices");p.add_argument("prefix")
p.add_argument("--mode",choices=["nopairs","pure3","tight","no2tight","transfer","enhanced","tie","tieplus"])
p.add_argument("--jobs",type=int,default=6)
p.add_argument("--exe")
a=p.parse_args()
ids={int(s) for s in Path(a.indices).read_text().split()}
with open(a.source) as f: cases=[(i,s) for i,s in enumerate(f) if i in ids]
assert len(cases)==len(ids)
def run(pair):
    i,s=pair
    cmd=(['/tmp/p12_cert',str(a.lo),str(a.hi),'0','1',str(a.cap)]+([a.mode] if a.mode else [])
         if a.kind=='orders' else ['/tmp/p12_pairs',str(a.lo),str(a.hi),str(a.cap)]+([a.mode] if a.mode else []))
    if a.kind=='joint':cmd[0]='/tmp/p12_joint'
    if a.exe:cmd[0]=a.exe
    r=subprocess.run(cmd,input=s,text=True,capture_output=True,check=True)
    v=r.stdout.split()
    left=int(v[6] if a.kind=='orders' else v[v.index('unfinished')+1])
    return i,left,r.stdout.strip()
with ThreadPoolExecutor(max_workers=a.jobs) as pool:out=list(pool.map(run,cases))
Path(a.prefix+'.log').write_text(''.join(f'{i} {s}\n' for i,left,s in out))
left=[i for i,open_,s in out if open_]
Path(a.prefix+'.open').write_text(''.join(f'{i}\n' for i in left))
print('tested',len(out),'unfinished',len(left))
