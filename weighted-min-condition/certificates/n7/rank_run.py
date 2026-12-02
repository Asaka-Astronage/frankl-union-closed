"""Build or independently replay rank-maximum certificates, one case per worker."""
import argparse
import concurrent.futures
import gzip
import os
from pathlib import Path
import subprocess
import time

def main():
    p = argparse.ArgumentParser()
    p.add_argument('action', choices=['build', 'verify', 'pack'])
    p.add_argument('roots', type=Path)
    p.add_argument('work', type=Path)
    p.add_argument('program', help='generator, verifier, or output gzip file')
    p.add_argument('--jobs', type=int, default=1)
    p.add_argument('--timeout', type=int, default=0, help='per-case seconds, zero for no limit')
    p.add_argument('--modes', type=Path, help='optional case index and generating mode, one pair per line')
    p.add_argument('--num',type=int,default=1)
    p.add_argument('--den',type=int,default=2)
    p.add_argument('--first',type=int,default=0)
    p.add_argument('--count',type=int)
    a = p.parse_args()
    if not 1 <= a.jobs <= 8: p.error('jobs must be 1 to 8')
    all_roots = a.roots.read_bytes().splitlines(keepends=True)
    modes = {}
    if a.modes is not None:
        for line in a.modes.read_text().splitlines():
            case, mode = line.split()
            if mode not in ('--ranks', '--rank-domains'):
                p.error('invalid generating mode')
            modes[int(case)] = mode
    a.work.mkdir(parents=True, exist_ok=True)
    def filename(i):
        return a.work / str(i//500) / ('%05d.tree' % i)
    if a.action=='pack':
        with open(a.program,'wb') as raw:
            with gzip.GzipFile(fileobj=raw,filename='',mode='wb',mtime=0) as out:
                for i, root in enumerate(all_roots):
                    data=filename(i).read_bytes()
                    if not data.startswith(b'p '+root): raise ValueError(i)
                    out.write(data)
        return
    def run(i):
        dest=filename(i)
        dest.parent.mkdir(parents=True,exist_ok=True)
        if a.action=='build' and dest.exists():return 'cached'
        mark=dest.with_suffix('.verified')
        if a.action=='verify' and mark.exists():return 'cached'
        tmp=dest.with_suffix('.part')
        target=tmp if a.action=='build' else dest
        if a.action=='verify' and not dest.exists():return 'absent'
        mode=modes.get(i,'--ranks') if a.action=='build' else '--ranks'
        args=[a.program,str(target)]
        if a.action=='build':
            args.extend([str(a.num),str(a.den)])
        args.append(mode)
        try:
            r=subprocess.run(args,input=all_roots[i],capture_output=True,timeout=a.timeout or None)
        except subprocess.TimeoutExpired:
            return 'timeout'
        if r.returncode:
            print('error',i,r.stderr[-600:].decode(errors='replace'),flush=True)
            return 'error'
        if a.action=='build':
            os.replace(tmp,dest)
        else:
            mark.write_bytes(r.stdout)
        return 'ok'
    end=len(all_roots) if a.count is None else min(len(all_roots),a.first+a.count)
    # Deterministic mixing avoids concentrating all the hard cases in one block.
    from random import Random
    ids=list(range(a.first,end))
    Random(72843).shuffle(ids)
    totals={};t=time.monotonic()
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
        for j,outcome in enumerate(pool.map(run,ids),1):
            totals[outcome]=totals.get(outcome,0)+1
            if j%1000==0 or j==len(ids):
                print(j,totals,round(time.monotonic()-t,1),flush=True)

    if any(totals.get(key,0) for key in ('timeout','error','absent')):
        raise SystemExit(1)

if __name__=='__main__':main()
