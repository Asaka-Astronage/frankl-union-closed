"""Recheck every project module against the pinned Lake dependencies."""
from datetime import datetime
from hashlib import sha256
import os
from pathlib import Path
import re
from shutil import copy2, copytree
import subprocess
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
PACKAGES = ROOT / ".lake/packages"
if not (PACKAGES / "mathlib").is_dir():
    raise SystemExit("Run lake exe cache get first.")
VENDOR = ("Law Transition Rounding Conditioning Interpolation FiniteEntropy OutputEntropy "
          "Family History ProductStep LogBounds ScalarEnvelope DiagonalMean").split()
RANK = ("Basic Heads Cells Parents Counts Integer Binary BinaryCertificate Weights "
        "EntropyCap Growth Size Finite Main Sharp").split()

EXTENSION = ("Weights", "Growth", "Cap", "Size", "Main", "ThirdTables")

def log(message):
    print(message, flush=True)

with TemporaryDirectory(prefix=".verify-", dir=ROOT) as fresh:
    project = Path(fresh)
    for name in ("lakefile.toml", "lake-manifest.json", "lean-toolchain"):
        copy2(ROOT / name, project)
    for folder in ("Rank", "Vendor", "Extension"):
        copytree(ROOT / folder, project / folder)
    cache = project / ".lake"
    cache.mkdir()
    (cache / "packages").symlink_to(PACKAGES, target_is_directory=True)
    out = cache / "build/lib/lean"
    (out / "Rank").mkdir(parents=True)
    (out / "Extension").mkdir()
    assert list(project.rglob("*.olean")) == []
    env = os.environ.copy()
    env.pop("LEAN_PATH", None)
    (project / "tmp").mkdir()
    env["TMPDIR"] = str(project / "tmp")

    def run(*args):
        proc = subprocess.run(args, cwd=project, env=env, stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT, text=True)
        if proc.stdout:
            log(proc.stdout.rstrip())
        proc.check_returncode()
        return proc.stdout

    log(f"Start {datetime.now().astimezone().isoformat(timespec='seconds')}")
    log("Fresh local Lake project. Initial project .olean count = 0.")
    log("Only Mathlib and its locked package dependencies are shared.")
    run("lake", "env", "lean", "--version")
    extension_audit = []
    for folder, names in (("Vendor", VENDOR), ("Rank", RANK), ("Extension", EXTENSION)):
        for name in names:
            source = Path(folder) / f"{name}.lean"
            target = Path(f"{name}.olean") if folder == "Vendor" else source.with_suffix(".olean")
            log(f"lake env lean -o .lake/build/lib/lean/{target} {source}")
            output = run("lake", "env", "lean", "-o", str(out / target), str(source))
            if "declaration uses " in output or "sorryAx" in output:
                raise ValueError(f"Unproved declaration in {source}")
            if folder == "Extension" and name in {"Main", "ThirdTables"}:
                extension_audit.append(output)
    log("lake env lean Rank/Audit.lean")
    result = run("lake", "env", "lean", "Rank/Audit.lean") + "\n".join(extension_audit)
    reports = re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", result)
    expected = {"NagelRank." + s for s in ("le_fourth_iff", "Binary.product", "Weight.pair",
                "entropy_cap", "size_bound", "transversal_exists", "finite_bound",
                "fourth_frequency", "sharpFamily_spec")}
    expected.update({
        "NagelRank.Five.fifth_frequency",
        "NagelRank.Five.equalityFamily_spec",
        "NagelRank.ThirdTable.entropyCertificatesChecked",
        "NagelRank.ThirdTable.third_candidates",
    })
    assert {name for name, _ in reports} == expected
    for name, axioms in reports:
        assert set(axioms.split(", ")) == {"propext", "Classical.choice", "Quot.sound"}, name
    module_count = len(VENDOR) + len(RANK) + len(EXTENSION)
    assert len(list(out.rglob("*.olean"))) == module_count
    for source in sorted([*project.glob("Rank/*.lean"), *project.glob("Vendor/*.lean"), *project.glob("Extension/*.lean")]):
        assert source.read_bytes() == (ROOT / source.relative_to(project)).read_bytes()
        log(f"{sha256(source.read_bytes()).hexdigest()}  {source.relative_to(project)}")
    log(f"Verified {module_count} project modules and {len(expected)} axiom lists. Exit 0.")
    log(f"Finish {datetime.now().astimezone().isoformat(timespec='seconds')}")
