"""Rebuild a Palomar source snapshot with stock Lake and local pinned dependency packages."""
import argparse
from datetime import datetime
import hashlib
import json
import os
from pathlib import Path
import platform
import re
import shutil
import subprocess
import sys

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument("project",type=Path)
parser.add_argument("destination",type=Path)
parser.add_argument("--offline-packages",type=Path,required=True)
parser.add_argument("--batch",type=int,default=6)
args=parser.parse_args()
if args.batch < 1:
    parser.error("--batch must be positive")
project=args.project.resolve()
dest=args.destination.resolve()
packages=args.offline_packages.resolve()
if dest.exists() and any(dest.iterdir()):
    sys.exit("A clean snapshot rebuild needs an empty destination.")
dest.mkdir(parents=True,exist_ok=True)
def log(*parts):
    print(datetime.now().astimezone().isoformat(timespec="seconds"),*parts,flush=True)
def source_files(root):
    return [*sorted((root/"Lean").rglob("*.lean")),
            *(root/f for f in ("Challenge.lean","Solution.lean","lean-toolchain","lakefile.toml",
                               "lake-manifest.json","comparator.json"))]
def digests(root):
    return {f.relative_to(root).as_posix():hashlib.sha256(f.read_bytes()).hexdigest() for f in source_files(root)}
pinned=digests(project)
for name in pinned:
    (dest/name).parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(project/name,dest/name)
log("EMPTY BUILD; project artifacts at start",len(list(dest.rglob("*.olean"))))
log("Source/configuration fingerprint",
    hashlib.sha256("".join(f"{h}  {n}\n" for n,h in sorted(pinned.items())).encode()).hexdigest())
lake_dir=dest/".lake"
lake_dir.mkdir()
target=lake_dir/"packages"
if platform.system()=="Darwin":
    subprocess.run(["cp","-cR",packages,target],check=True)
elif platform.system()=="Linux":
    subprocess.run(["cp","-a","--reflink=auto",packages,target],check=True)
else:
    shutil.copytree(packages,target,symlinks=True)
for p in json.loads((dest/"lake-manifest.json").read_bytes())["packages"]:
    rev=subprocess.check_output(["git","-C",target/p["name"],"rev-parse","HEAD"],text=True).strip()
    if rev!=p["rev"]:
        sys.exit("Pinned revision mismatch for "+p["name"])
    log("pinned dependency",p["name"],rev)
tmp=lake_dir/"tmp"
tmp.mkdir()
env=dict(os.environ,TMPDIR=str(tmp),GIT_OPTIONAL_LOCKS="0")
for cmd in (["lean","--version"],["lake","--version"]):
    log(subprocess.check_output(cmd,cwd=dest,env=env,text=True).strip())
counts=set()
inputs={f.stem for f in (dest/"Lean").glob("*.lean")}
inputs.update(".".join(p.relative_to(dest/"Lean").with_suffix("").parts) for p in (dest/"Lean").rglob("*.lean"))
inputs.update(["Challenge","Solution"])
def run(cmd,filter_output):
    log("running", " ".join(str(v).replace(str(dest),"<build>").replace(str(project),"<source>").replace(str(Path.home()),"<home>") for v in cmd))
    proc=subprocess.Popen(cmd,cwd=dest,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                          text=True,errors="replace")
    for line in proc.stdout:
        built=re.search(r"\] Built ([\w.]+) \(",line)
        if built and built[1] in inputs:
            counts.add(built[1])
        if not filter_output or built or any(s in line for s in ("error:", "failed", "depends on axioms", "Finished ", "declaration uses","✖")):
            if "Replayed" in line or ("info: " in line and "depends on axioms" in line):
                continue
            print(line.replace(str(dest),"<build>").replace(str(Path.home()),"<home>").rstrip(),flush=True)
    status=proc.wait()
    log("exit",status)
    if status:
        raise SystemExit(status)
helper=Path(__file__).with_name("lake_batches.py")
run([sys.executable,str(helper),str(dest),"Solution","Challenge","--batch",str(args.batch)],True)
run(["lake","--no-cache","build"],True)
run(["lake","env","lean","Solution.lean"],False)
if pinned!=digests(dest) or pinned!=digests(project):
    sys.exit("Inputs changed during the snapshot build.")
compiled={p.relative_to(lake_dir/"build/lib/lean").with_suffix("").as_posix().replace("/",".")
          for p in (lake_dir/"build/lib/lean").rglob("*.olean")}
if compiled!=inputs or counts!=inputs:
    sys.exit(f"Owned source coverage mismatch: missing artifacts {inputs-compiled}, missing build events {inputs-counts}.")
log("Confirmed byte-identical input sources and config before and after the build.")
log("All",len(compiled),"owned modules produced by stock Lake from zero owned project artifacts.")
