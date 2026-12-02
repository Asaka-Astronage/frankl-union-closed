"""Recreate both named Comparator exports from a stock Lake build and verify their digests."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
from export_axioms import check_export, export_names


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("destination", type=Path)
    parser.add_argument("--expected", type=Path,
                        default=Path(__file__).resolve().parents[1] / "EXPORTS.sha256")
    args = parser.parse_args()
    project = args.project.resolve()
    destination = args.destination.resolve()
    config = json.loads((project / "comparator.json").read_bytes())
    targets = export_names(config["theorem_names"], config["permitted_axioms"],
                           config["definition_names"])
    modules = [config["challenge_module"], config["solution_module"]]
    records = (line.split() for line in args.expected.read_text().splitlines())
    digests = {name: digest for digest, name in records}
    if set(digests) != {m + ".ndjson" for m in modules}:
        parser.error("The expected manifest must contain one digest for each named module.")
    destination.mkdir(parents=True, exist_ok=False)
    tmp = destination / "tmp"
    tmp.mkdir()
    env = dict(os.environ, TMPDIR=str(tmp), GIT_OPTIONAL_LOCKS="0")
    for module in modules:
        output = destination / (module + ".ndjson")
        with output.open("xb") as stream:
            subprocess.run(["lake", "env", "leanexport", module, "--", *targets],
                           cwd=project, env=env, stdout=stream, check=True)
        with output.open("rb") as stream:
            digest = hashlib.file_digest(stream, "sha256").hexdigest()
        if digest != digests[output.name]:
            raise ValueError(f"{output.name} digest differs from the recorded export: {digest}")
        allowed = list(config["permitted_axioms"])
        if module == config["challenge_module"]:
            allowed.append("sorryAx")
        print(check_export(output, config["theorem_names"], allowed), flush=True)
        print(digest, output.name, output.stat().st_size, "bytes", flush=True)
    print("Both named exports match the SHA-256 of the original official Comparator inputs.")


if __name__ == "__main__":
    main()
