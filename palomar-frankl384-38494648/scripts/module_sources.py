"""Convert research proof sources to Lean's public module system."""
import argparse
from pathlib import Path
import re
import shutil

def module_source(p):
    text = p.read_text()
    if re.search(r"(?m)^module\s*$", text):
        return text
    imports = list(re.finditer(r"(?m)^import [^\n]+$", text))
    if not imports:
        raise ValueError(f"No imports: {p}")
    before = re.sub(r"(?m)^import ", "public import ", text[:imports[-1].end()])
    body = text[imports[-1].end():].lstrip("\n")
    if re.search(r"(?:simp|rw |unfold |dsimp|norm_num)[^\n]*\bbinEntropy\b", body):
        before += "\nimport all Mathlib.Analysis.SpecialFunctions.BinaryEntropy"
    if p.stem == "Diagonal":
        before += "\nimport Mathlib.Analysis.Convex.SpecificFunctions.Basic"
    # Exposed computational bodies must be able to refer to their data tables.
    body = re.sub(r"(?m)^private ((?:noncomputable )?(?:def|abbrev) )", r"\1", body)
    if p.parent.name == "CompactData" and p.stem.startswith("Candidates"):
        body = re.sub(r"(?m)^private theorem (ok\d+) ", r"theorem \1 ", body)
    if p.stem == "BankModel":
        body = body.replace("private theorem alignment ", "theorem alignment ")
    if p.parent.name == "ScalarData":
        body = re.sub(r"\bcuts\b", "cuts" + p.stem.removeprefix("Part"), body)
    return "module\n\n" + before + "\n\n@[expose] public section\n\n" + body

def main():
    args = argparse.ArgumentParser()
    args.add_argument("source", type=Path)
    args.add_argument("destination", type=Path)
    a = args.parse_args()
    if a.source.resolve() == a.destination.resolve():
        raise ValueError("Separate source and destination directories are required.")
    for p in a.source.rglob("*"):
        if not p.is_file():
            continue
        q = a.destination / p.relative_to(a.source)
        q.parent.mkdir(parents=True, exist_ok=True)
        if p.suffix == ".lean":
            content = module_source(p)
            if not q.exists() or q.read_text() != content:
                q.write_text(content)
        else:
            shutil.copyfile(p, q)

if __name__ == "__main__":
    main()
