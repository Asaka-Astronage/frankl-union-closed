"""Recheck exact witnesses; --full also reconstructs the published enumeration tables."""
import argparse
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

root = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--full", action="store_true")
args = parser.parse_args()

def run(*arguments, cwd=root):
    return subprocess.check_output([sys.executable, "-B", *arguments], cwd=cwd, text=True)

def expected(name):
    return json.loads((root / name).read_text())

print(run("check_trial.py"), end="")
print(run("audit.py"), end="")
if args.full:
    for n, k, saved in [(5, 9, "five.log"), (6, 7, "six.log")]:
        assert run("run.py", str(n), str(k)) == (root / saved).read_text()
    rows = [json.loads(line) for line in run("common.py").splitlines()]
    assert rows == [json.loads(line) for line in (root / "counts.jsonl").read_text().splitlines()]
    assert json.loads(run("next.py")) == expected("next.json")
    with tempfile.TemporaryDirectory() as scratch:
        for dependency in ("optimize", "common", "run", "total", "witness"):
            shutil.copy(root / (dependency + ".py"), scratch)
        assert json.loads(run("optimize.py", "fit", cwd=scratch)) == expected("selected.json")
        assert json.loads(run("optimize.py", "test", cwd=scratch)) == expected("held.json")
    print("All census tables and the ten- and eleven-row comparisons reproduced.")
