"""Check the hash of a second stock Lake build's full Challenge and Solution exports."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
from export_axioms import export_names

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("project", type=Path)
parser.add_argument("record", type=Path, help="EXPORTS.sha256 from the first independent build")
args = parser.parse_args()
cfg = json.loads((args.project / "comparator.json").read_text())
names = export_names(cfg["theorem_names"], cfg["permitted_axioms"], cfg["definition_names"])
expected = {filename: digest for digest, filename in (line.split() for line in args.record.read_text().splitlines())}
for module in (cfg["challenge_module"], cfg["solution_module"]):
    with subprocess.Popen(["lake", "env", "leanexport", module, "--", *names],
                          cwd=args.project, stdout=subprocess.PIPE) as proc:
        digest = hashlib.file_digest(proc.stdout, "sha256").hexdigest()
        if proc.wait() != 0:
            raise SystemExit(f"Export failed for {module}")
    print(f"{digest}  {module}.ndjson", flush=True)
    if digest != expected[module + ".ndjson"]:
        raise SystemExit(f"Different named export in independent build of {module}")
print("Both named exports are byte-identical to the recorded exports.")
