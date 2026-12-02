"""Replay the public solution modules using the stock LeanChecker.replayFromImports."""
import argparse
from collections import deque
from datetime import datetime
import hashlib
import os
from pathlib import Path
import re
import subprocess
import sys
import time

RUNNER = '''import LeanChecker
open Lean

unsafe def replayNamedModules : IO Unit := do
  initSearchPath (← findSysroot)
  let some entries ← IO.getEnv "FRANKL_REPLAY_MODULES" | throw <| IO.userError "Missing module names"
  let out ← IO.getStdout
  for m in entries.splitOn "\\n" do
    replayFromImports m.toName
    out.putStrLn s!"PASS {m}"
    out.flush

#eval replayNamedModules
'''

def stamp():
    return datetime.now().astimezone().isoformat(timespec="seconds")

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("lake_project",type=Path)
    ap.add_argument("scratch",type=Path)
    ap.add_argument("log",type=Path)
    ap.add_argument("--jobs",type=int,default=8)
    ap.add_argument("--stop-on-accept",type=Path)
    args=ap.parse_args()
    if args.jobs<1:ap.error("--jobs must be positive")
    project=args.lake_project.resolve()
    scratch=args.scratch.resolve()
    scratch.mkdir(parents=True,exist_ok=False)
    source=project/"Lean"
    modules={".".join(f.relative_to(source).with_suffix("").parts) for f in source.rglob("*.lean")}
    modules.add("Solution")
    if len(modules)!=3176:raise ValueError(f"Expected the 3176 solution modules, got {len(modules)}.")
    for m in modules:
        if not (project/".lake/build/lib/lean"/(m.replace(".","/")+".olean")).is_file():
            raise RuntimeError(f"Build {m} first.")
    driver=scratch/"ReplayNamed.lean"
    driver.write_text(RUNNER)
    cache=Path(__file__).resolve().parents[1]/"VERIFY.log"
    weights={}
    if cache.is_file():
        weights={m:float(t) for m,t in re.findall(r" PASS ([\w.]+) ([\d.]+)s",cache.read_text())}
    order=sorted(modules,key=lambda n:(-weights.get(n,0.0),n))
    batches=deque([order[k:k+8] for k in range(0,len(order),8)])
    env=dict(os.environ,GIT_OPTIONAL_LOCKS="0",TMPDIR=str(project/".lake/tmp"),LEAN_NUM_THREADS="1")
    prefix=subprocess.check_output(["lean","--print-prefix"],cwd=project,env=env,text=True).strip()
    env["LEAN_PATH"]=subprocess.check_output(["lake","env","printenv","LEAN_PATH"],cwd=project,env=env,text=True).strip()
    exe=Path(prefix)/"bin/lean"
    passed=set()
    active={}
    log=args.log.open("w",buffering=1)
    print(stamp(),"stock LeanChecker.replayFromImports, all named public solution modules, jobs",args.jobs,file=log)
    print("Each replay uses the module's own imported environment and all of its declarations. Challenge is excluded.",file=log)
    print("Runner SHA-256",hashlib.sha256(driver.read_bytes()).hexdigest(),file=log)
    nextid=0
    try:
        while active or batches:
            if args.stop_on_accept and "Your solution is okay!" in args.stop_on_accept.read_text():
                print(stamp(),"stopped after official Comparator acceptance",file=log)
                return
            while batches and len(active)<args.jobs:
                batch=batches.popleft()
                nextid+=1;path=scratch/f"group{nextid:04}.log"
                with path.open("w") as output:
                    p=subprocess.Popen([exe,"-j1",str(driver)],cwd=project,
                        env=dict(env,FRANKL_REPLAY_MODULES="\n".join(batch)),
                        stdout=output,stderr=subprocess.STDOUT)
                active[p]=(batch,path)
            for p,(batch,path) in list(active.items()):
                if p.poll() is None:continue
                txt=path.read_text()
                got=re.findall(r"^PASS ([\w.]+)$",txt,re.M)
                if p.returncode or got!=batch:
                    raise RuntimeError(f"Replay failed for {batch}: {txt[-800:]}")
                if passed.intersection(got):raise RuntimeError("Duplicate receipt")
                passed.update(got)
                print(stamp(),len(passed),"/",len(modules),"PASS"," ".join(got),file=log)
                del active[p]
            if active:time.sleep(2)
        assert passed==modules
        print(stamp(),"stock Lean module replay accepted all",len(passed),"solution modules; exit 0",file=log)
    finally:
        for p in active:
            if p.poll() is None:p.terminate()
        for p in active:p.wait()
        log.close()

if __name__=="__main__":main()
