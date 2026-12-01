"""Run the official local Comparator and preserve its judgement with sanitized paths."""
import argparse
import datetime
import json
import os
from pathlib import Path
import subprocess
import sys

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('project',type=Path);ap.add_argument('log',type=Path)
    ap.add_argument('--local-macos',action='store_true')
    args=ap.parse_args();project=args.project.resolve()
    cfg=json.loads((project/'comparator.json').read_text())
    names=cfg['theorem_names']
    assert names[0]=='FranklFrequency.union_closed_3850905' and len(names)==4
    cmd=['lake','comparator','--config','comparator.json']
    if args.local_macos:cmd.append('--inadvisably-no-sandbox')
    env=dict(os.environ,GIT_OPTIONAL_LOCKS='0',TMPDIR=str(project/'.lake/tmp'),LEAN_NUM_THREADS='6')
    (project/'.lake/tmp').mkdir(parents=True,exist_ok=True)
    seen=False
    with args.log.open('w',buffering=1) as log:
        print(datetime.datetime.now().astimezone().isoformat(timespec='seconds'),*cmd,file=log)
        proc=subprocess.Popen(cmd,cwd=project,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,errors='replace')
        for line in proc.stdout:
            if 'Your solution is okay!' in line:seen=True
            log.write(line.replace(str(project),'<project>').replace(str(Path.home()),'<home>'))
        code=proc.wait()
        print(datetime.datetime.now().astimezone().isoformat(timespec='seconds'),'exit',code,'accepted',seen,file=log)
    if code or not seen:sys.exit(code or 1)
if __name__=='__main__':main()
