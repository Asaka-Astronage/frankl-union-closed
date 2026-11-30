"""Audit a stock Lake build, run Comparator and check the same named export with two additional kernels."""
import argparse
import concurrent.futures
from datetime import datetime, timedelta, timezone
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
from statement_controls import compare_controls
from export_axioms import check_export, export_names

ap = argparse.ArgumentParser()
ap.add_argument("project", type=Path)
ap.add_argument("--logs", type=Path, required=True)
ap.add_argument("--artifacts", type=Path, required=True)
ap.add_argument("--local-macos", action="store_true", help="Use Comparator's documented local mode without bubblewrap.")
ap.add_argument("--external-jobs", type=int, default=3)
ap.add_argument("--skip-build", action="store_true", help="Run the checks on an already successful Lake build.")
args = ap.parse_args()
if args.external_jobs < 1:
    ap.error("--external-jobs must be positive")
project, logs, scratch = (p.resolve() for p in (args.project, args.logs, args.artifacts))
logs.mkdir(parents=True,exist_ok=True)
scratch.mkdir(parents=True,exist_ok=True)
def lean_sources(directory):
    sources = list((directory/"Lean").rglob("*.lean"))
    sources += [directory/n for n in ("Solution.lean","Challenge.lean","comparator.json","lakefile.toml","lake-manifest.json","lean-toolchain")]
    return {f.relative_to(directory).as_posix(): hashlib.sha256(f.read_bytes()).hexdigest() for f in sources}
pinned_sources = lean_sources(project)
if (logs/"Solution.lean").is_file() and lean_sources(logs) != pinned_sources:
    raise SystemExit("The evidence destination contains a different Lean project. Refusing to attach a result to different source files.")
source_digest = hashlib.sha256("".join(f"{h}  {n}\n" for n,h in sorted(pinned_sources.items())).encode()).hexdigest()
tmp = scratch/"tmp"
tmp.mkdir(exist_ok=True)
env = dict(os.environ, TMPDIR=str(tmp), LEAN_NUM_THREADS="6", GIT_OPTIONAL_LOCKS="0")
prefix = Path(subprocess.check_output(["lake","env","lean","--print-prefix"],cwd=project,env=env,text=True).strip())
paths = [(str(x),y) for x,y in [(project,"<build-project>"),(scratch,"<scratch>"),(prefix,"<lean-toolchain>"),
                                (Path(__file__).resolve().parents[1],"<workspace>"),(Path.home(),"<home>")]]
def clean(line):
    for x,y in paths: line=line.replace(x,y)
    return line
def stamp():
    return datetime.now(timezone(timedelta(hours=9))).isoformat(timespec="seconds")
def run(cmd,logfile,append=False,summary=False):
    with logfile.open("a" if append else "w",buffering=1) as log:
        print(stamp(),clean(" ".join(map(str,cmd))),file=log)
        proc=subprocess.Popen(list(map(str,cmd)),cwd=project,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,errors="replace")
        (scratch/(logfile.name+".pid")).write_text(str(proc.pid)+"\n")
        for line in proc.stdout:
            if not summary or any(k in line for k in ("Built ","error:","failed","declaration uses","depends on axioms","Build completed","Build finished","up-to-date")):
                log.write(clean(line))
        ret=proc.wait()
        print(stamp(),f"exit={ret}",file=log)
    return ret
buildlog=logs/"VERIFY.log"
if not args.skip_build:
    with buildlog.open("w") as f:
        print("Lake build and public axiom audit. All package sources are committed Lean inputs.",file=f)
        print("SHA-256 of sorted source and configuration hashes:",source_digest,file=f)
        print("Dependency revisions were read from the local pinned checkout.",file=f)
        for item in json.loads((project/"lake-manifest.json").read_text())["packages"]:
            path=project/".lake/packages"/item["name"]
            sha=subprocess.check_output(["git","-C",str(path),"rev-parse","HEAD"],text=True).strip()
            assert sha==item["rev"]
            print(item["name"],sha,file=f)
    for cmd in [["lean","--version"],["lake","build"],["lake","env","lean","Solution.lean"]]:
        if run(cmd,buildlog,True,cmd==["lake","build"]):
            sys.exit("Lake build or solution axiom audit failed")
    audit = buildlog.read_text()
    for name in json.loads((project/"comparator.json").read_text())["theorem_names"]:
        assert f"'{name}' depends on axioms: [propext, Classical.choice, Quot.sound]" in audit

cfg=json.loads((project/"comparator.json").read_text())
names=export_names(cfg["theorem_names"], cfg["permitted_axioms"], cfg["definition_names"])
exports={}
for module in [cfg["challenge_module"],cfg["solution_module"]]:
    dest=scratch/(module+".ndjson")
    with dest.open("wb") as f:
        subprocess.run(["lake","env","leanexport",module,"--",*names],cwd=project,env=env,stdout=f,check=True)
    exports[module]=dest
with (logs/"EXPORT-AXIOMS.log").open("w") as f:
    for module, path in exports.items():
        allowed = list(cfg["permitted_axioms"])
        if module == cfg["challenge_module"]:
            allowed.append("sorryAx")
        print(check_export(path, cfg["theorem_names"], allowed), file=f)
with (logs/"EXPORTS.sha256").open("w") as f:
    for m,d in exports.items():
        with d.open("rb") as src:
            digest=hashlib.file_digest(src,"sha256").hexdigest()
        print(digest,d.name, file=f)
sol=exports[cfg["solution_module"]]
(scratch/"export-targets.json").write_text(json.dumps(names))
config=scratch/"nanoda.json"
config.write_text(json.dumps({"use_stdin":False,"export_file_path":str(sol),"permitted_axioms":cfg["permitted_axioms"],
    "unpermitted_axiom_hard_error":True,"num_threads":args.external_jobs,"nat_extension":True,"string_extension":True}))
cmd=["lake","comparator","--config","comparator.json"]
if args.local_macos: cmd.append("--inadvisably-no-sandbox")
checks=[
    (cmd,logs/"COMPARATOR.log"),
    ([prefix/"bin/con-ron",f"--jobs={args.external_jobs}","--progress=120s",sol], logs/"CON-RON.log"),
    ([prefix/"bin/nanoda_bin",config],logs/"NANODA.log")]
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    jobs=[pool.submit(run,cmd,log) for cmd,log in checks]
    compare_controls(project,scratch,logs,prefix,env,names,sol,args.local_macos)
    codes=[j.result() for j in jobs]
print(stamp(), "Comparator, con-ron, NanoDa exit codes:", codes)
sys.exit(int(any(codes)))
