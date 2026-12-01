"""Run the pinned Palomar structural checks and inspect the independent interface."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

sys.dont_write_bytecode = True
parser = argparse.ArgumentParser()
parser.add_argument("palomar_submission", type=Path)
here = Path(__file__).resolve().parents[1]
parser.add_argument("--project", type=Path, default=here if (here/"comparator.json").is_file() else here/"palomar-frankl384")
parser.add_argument("--lake-build", type=Path)
args = parser.parse_args()
root = args.project.resolve()
sys.path.insert(0, str(args.palomar_submission.resolve()))
from scripts.source_requirements import inspect_lean_sources, lean_source_files, physical_lines
from scripts.submission_contract import load_formalization_metadata, normalized_provenance

stats, issues = inspect_lean_sources(root)
assert not issues, issues
src = sorted(lean_source_files(root))
assert stats["files_checked"] == len(src)
print("Official source requirements:", json.dumps(stats), "issues=0")
print("Maximum physical source lines:", max(physical_lines(f.read_text()) for f in src))
challenge = root / "Challenge.lean"
solution = root / "Solution.lean"
assert physical_lines(challenge.read_text()) <= 1000
print("Challenge lines and bytes:", physical_lines(challenge.read_text()), challenge.stat().st_size)
c = json.loads((root / "comparator.json").read_text())
assert c["permitted_axioms"] == ["propext", "Classical.choice", "Quot.sound"]
assert c["theorem_names"] == [f"FranklFrequency.union_closed_{n}" for n in (3850905,38494648,38447358,384462)] and not c["definition_names"]
holes = re.compile(r"\b(?:sorry|admit|native_decide|sorryAx|ofReduceBool)\b")
for f in src:
    assert holes.findall(f.read_text()) == (["sorry"] * len(c["theorem_names"]) if f == challenge else []), f
print("Proof holes: Challenge 4 (public statements), Solution and its dependencies 0.")
meta = load_formalization_metadata(root / "formalization.yaml")
origin = normalized_provenance(meta)
assert meta["project"]["authors"] == meta["project"]["responsible_maintainers"] == ["Asaka (GitHub: Asaka-Astronage)"]
assert meta["project"]["license"] == "Apache-2.0"
assert hashlib.sha256((root/"LICENSE").read_bytes()).hexdigest() == "c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4"
assert [i["lean"] for i in meta["alignment"]["statements"]] == c["theorem_names"]
print("Official formalization metadata validation: pass. Origin and role:", origin)
print("Expected theorem names, public attribution, classifiers and licence match:", meta["classification"])
if args.lake_build:
    build = args.lake_build.resolve()
    for f in [*src, *(root/n for n in ("lakefile.toml","lean-toolchain","lake-manifest.json","comparator.json"))]:
        assert f.read_bytes() == (build/f.relative_to(root)).read_bytes(), f
    report = json.loads(subprocess.check_output(
        ["lake","env","lean","--deps-json",*[str(build/f.relative_to(root)) for f in src]], cwd=build,text=True))
    assert len(report["imports"]) == len(src)
    assert all(not row["errors"] and row["result"]["isModule"] for row in report["imports"])
    print("Lake build inputs are byte-identical. Lean --deps-json reports isModule=true and no header errors for all", len(src), "files.")
for name in ("Challenge.lean","Solution.lean","comparator.json","formalization.yaml","LICENSE"):
    print(hashlib.sha256((root/name).read_bytes()).hexdigest(),name)
