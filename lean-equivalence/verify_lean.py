"""Compile every local Lean module into a fresh directory and replay it in the kernel."""
import argparse
import os
from pathlib import Path
import re
import subprocess
import tempfile


def ordered_modules(sources):
    modules = {p.stem: p for p in sources.glob("*.lean")}
    order, active, done = [], set(), set()

    def visit(name):
        if name in done:
            return
        if name in active:
            raise ValueError(f"Import cycle at {name}")
        active.add(name)
        imports = re.findall(r"^import\s+(\S+)", modules[name].read_text(), re.M)
        for dependency in imports:
            if dependency in modules:
                visit(dependency)
        active.remove(name)
        done.add(name)
        order.append(name)

    for name in sorted(modules):
        visit(name)
    return order


def checked(cmd, directory, environment=None):
    return subprocess.check_output(cmd, cwd=directory, env=environment, text=True).strip()


def run(project, out, kernel):
    source = Path(__file__).resolve().parent
    out.mkdir(parents=True, exist_ok=True)
    if any(out.iterdir()):
        raise ValueError(f"Output directory must be empty: {out}")
    paths = checked(["lake", "env", "printenv", "LEAN_PATH"], project)
    lean = checked(["lake", "env", "which", "lean"], project)
    checker = checked(["lake", "env", "which", "leanchecker"], project) if kernel else None
    env = dict(os.environ, LEAN_PATH=str(out)+os.pathsep+paths)
    names = ordered_modules(source)
    print(checked([lean, "--version"], project), flush=True)
    with (out/"verification.log").open("w") as summary:
        def step(cmd, name, kind):
            result = subprocess.run(cmd, cwd=project, env=env, capture_output=True, text=True)
            messages = result.stdout + result.stderr
            (out/f"{name}.{kind}.log").write_text(messages)
            print(f"{kind:6} {name} {result.returncode}", file=summary, flush=True)
            if result.returncode:
                raise RuntimeError(messages)
            for theorem, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", messages):
                axioms = [a.strip() for a in raw.split(",") if a.strip()]
                if any(a not in {"propext", "Classical.choice", "Quot.sound"} for a in axioms):
                    raise RuntimeError(f"{theorem}: {axioms}")
                print(f"{theorem}: {', '.join(axioms)}", file=summary, flush=True)
        for name in names:
            step([lean, "-R", str(source), "-o", str(out/(name+".olean")), str(source/(name+".lean"))],
                 name, "source")
        if checker:
            for name in names:
                step([checker, "-v", name], name, "kernel")
    print(f"{len(names)} source modules passed" + (f", {len(names)} kernel replays passed" if checker else ""),
          flush=True)


if __name__ == "__main__":
    root = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser()
    parser.add_argument("--mathlib-project", type=Path, default=root)
    parser.add_argument("--output", type=Path, help="Keep the artifacts in this empty directory.")
    parser.add_argument("--skip-replay", action="store_true")
    args = parser.parse_args()
    if args.output:
        run(args.mathlib_project.resolve(), args.output.resolve(), not args.skip_replay)
    else:
        with tempfile.TemporaryDirectory(prefix="frankl-triple-check-") as tmp:
            run(args.mathlib_project.resolve(), Path(tmp), not args.skip_replay)
