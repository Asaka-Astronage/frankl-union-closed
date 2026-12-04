from collections import Counter
from fractions import Fraction
from pathlib import Path
import json
here = Path(__file__).resolve().parent
rows = json.loads((here / "runs.json").read_text())
assert {(r["b"],r["seed"]) for r in rows} == {(b,i) for b in range(12,17) for i in range(8)}
for r in rows:
    assert Fraction(r["top_six"][-1], r["members"]) == Fraction(r["sixth"]) >= Fraction(r["target"])
best = min(rows, key=lambda r: Fraction(r["sixth"]))
family = set(json.loads((here / "best-family.json").read_text()))
assert len(family) == best["members"] and all(a|b in family for a in family for b in family)
cols = {tuple(sorted(a for a in family if a>>i&1)) for i in range(best["n"])}
assert len(cols) == best["n"] and () not in cols
assert sorted(map(len,cols), reverse=True)[:6] == best["top_six"]
print("40 records checked. Best family verified:", best["n"], len(family), best["sixth"])
