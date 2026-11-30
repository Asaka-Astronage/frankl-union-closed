"""Regenerate the compact certificate modules from the JSON in an empty scratch tree."""
import argparse
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

from module_sources import module_source

ap = argparse.ArgumentParser(description=__doc__)
ap.add_argument("--project", type=Path, default=Path(__file__).resolve().parents[1])
ap.add_argument("--scratch-parent", type=Path)
args = ap.parse_args()
root = args.project.resolve()
scripts = Path(__file__).resolve().parent
parent = (args.scratch_parent or root / ".work").resolve()
parent.mkdir(parents=True, exist_ok=True)
published = (root/"comparator.json").is_file()
cert = root/("certificate" if published else "inputs")/"frankl-38494648.json"
digest = hashlib.sha256(cert.read_bytes()).hexdigest()
if digest != "99b629221a5ee80a4260a874f13d0358dfb047648e53ad90a077187c6e5156c5":
    sys.exit("Unexpected input certificate.")
generators = ["tail_witness.py","gen_affine.py","gen_offers.py","gen_book.py",
              "columns.py","gen_common.py","gen_stages.py"]
print("Input SHA-256", digest, flush=True)
print("Target", "Palomar modules" if published else "research modules", flush=True)
with TemporaryDirectory(dir=parent, prefix="regen-") as td:
    tmp = Path(td)
    for sub in ("inputs","scripts","Lean/CertData"):
        (tmp/sub).mkdir(parents=True)
    shutil.copyfile(cert, tmp/"inputs"/cert.name)
    for name in ("Geometry.lean","Products.lean"):
        shutil.copyfile(root/"Lean/CertData"/name, tmp/"Lean/CertData"/name)
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1")
    for name in generators:
        shutil.copyfile(scripts/name, tmp/"scripts"/name)
    for name in generators:
        print("Run", name, flush=True)
        subprocess.run([sys.executable, str(tmp/"scripts"/name)], cwd=tmp, env=env, check=True)
    expected = root/"Lean/CompactData"
    output = tmp/"Lean/CompactData"
    listed = sorted(p.name for p in expected.glob("*.lean"))
    if listed != sorted(p.name for p in output.glob("*.lean")):
        sys.exit("Generated file names differ.")
    manifest = hashlib.sha256()
    for name in listed:
        f = output/name
        content = module_source(f).encode() if published else f.read_bytes()
        if content != (expected/name).read_bytes():
            sys.exit("Byte mismatch in CompactData/" + name)
        manifest.update(f"{hashlib.sha256(content).hexdigest()}  {name}\n".encode())
    print("Byte-identical CompactData files", len(listed))
    print("SHA-256 of sorted per-file hashes", manifest.hexdigest())
