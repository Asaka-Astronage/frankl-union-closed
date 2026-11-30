#!/usr/bin/env python3
"""Warm the genuine Lake build in bounded batches and let Lake verify the final target."""
import argparse
from pathlib import Path
import datetime
import os
import re
import subprocess
import sys
import time

parser = argparse.ArgumentParser()
parser.add_argument("project", type=Path)
parser.add_argument("modules", nargs="*")
parser.add_argument("--batch", type=int, default=6)
args = parser.parse_args()
if args.batch < 1:
    parser.error("--batch must be positive")
root = args.project.resolve()
source = root / "Lean"
files = {".".join(p.relative_to(source).with_suffix("").parts): p for p in source.rglob("*.lean")}
for k in ("Solution", "Challenge"):
    if (root / (k + ".lean")).exists():
        files[k] = root / (k + ".lean")
pattern = re.compile(r"^\s*(?:public\s+)?import\s+(?:all\s+)?([\w.]+)", re.MULTILINE)
deps = {m: set(pattern.findall(p.read_text())).intersection(files) for m,p in files.items()}
want = set()
def visit(m):
    if m not in want:
        for d in deps[m]:
            visit(d)
        want.add(m)
if not args.modules:
    args.modules = ["Solution","Challenge"] if "Solution" in files and "Challenge" in files else ["Main"]
for m in args.modules:
    if m not in files:
        parser.error("No project source module named " + m)
    visit(m)
out = root / ".lake/build/lib/lean"
def dest(m):
    return out / (m.replace(".", "/") + ".olean")
finished = {m for m in want if dest(m).exists() and dest(m).stat().st_mtime >= files[m].stat().st_mtime}
waiting = want - finished
failed = set()
tmp = root / ".lake" / "tmp"
tmp.mkdir(parents=True, exist_ok=True)
env = dict(os.environ, TMPDIR=str(tmp), GIT_OPTIONAL_LOCKS="0")
def run(batch):
    cmd = ["lake","--no-cache","build",*["+" + m + ":olean" for m in batch]]
    print(datetime.datetime.now().isoformat(timespec="seconds"), *cmd, flush=True)
    return subprocess.run(cmd,cwd=root,env=env).returncode
while waiting:
    ready = sorted(m for m in waiting if deps[m] <= finished)
    if not ready:
        break
    batch = ready[:args.batch]
    result = run(batch)
    waiting.difference_update(batch)
    if result:
        for m in batch:
            if dest(m).exists() and dest(m).stat().st_mtime >= files[m].stat().st_mtime:
                finished.add(m)
            else:
                failed.add(m)
    else:
        finished.update(batch)
print(f"Finished {len(finished)}/{len(want)} | failures {sorted(failed)} | blocked {sorted(waiting)}", flush=True)
if failed or waiting:
    sys.exit(1)
sys.exit(run(args.modules))
