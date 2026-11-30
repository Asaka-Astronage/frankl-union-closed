"""Inventory the actual axiom declarations in a lean4export 3.x stream."""
import json


def export_names(theorems, axioms, definitions=()):
    """Match the primitive names requested by the pinned Comparator."""
    return ["Quot", "Quot.mk", "Quot.lift", "Quot.ind", *theorems, *axioms,
            "Nat.add", "Nat.sub", "Nat.mul", "Nat.pow", "Nat.gcd", "Nat.div", "Nat.mod",
            "Nat.beq", "Nat.ble", "Nat.land", "Nat.lor", "Nat.xor", "Nat.shiftLeft",
            "Nat.shiftRight", "String.ofList", "Char.ofNat", "List", "eagerReduce", "Nat",
            "String", "String.mk", "Char", "optParam", "autoParam", "semiOutParam", "outParam",
            *definitions]


def check_export(path, theorem_names, allowed):
    names = {0: ""}
    axioms = set()
    theorems = set()
    with path.open("rb") as stream:
        metadata = json.loads(next(stream))["meta"]
        if not metadata["format"]["version"].startswith("3."):
            raise ValueError("Unsupported lean4export format")
        for line in stream:
            if line.startswith(b'{"in":'):
                record = json.loads(line)
                part = record.get("str") or record["num"]
                parent = names[part["pre"]]
                name = str(part["str"] if "str" in part else part["i"])
                names[record["in"]] = parent + "." + name if parent else name
            elif line.startswith(b'{"axiom":'):
                axiom = json.loads(line)["axiom"]
                if axiom["isUnsafe"]:
                    raise ValueError("Unsafe axiom in theorem export")
                axioms.add(names[axiom["name"]])
            elif line.startswith(b'{"thm":'):
                theorems.add(names[json.loads(line)["thm"]["name"]])
    if axioms != set(allowed) or not set(theorem_names) <= theorems:
        raise ValueError(f"{path.name}: axioms={sorted(axioms)}, missing theorems={set(theorem_names)-theorems}")
    return f"{path.name}: lean4export {metadata['exporter']['version']}, theorems {sorted(theorem_names)}, axioms {sorted(axioms)}"
