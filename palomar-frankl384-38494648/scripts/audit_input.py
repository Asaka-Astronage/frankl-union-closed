"""Link the external certificate rows, profiles and kernel banks to the local Lean inputs."""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import re

EXPECTED = "99b629221a5ee80a4260a874f13d0358dfb047648e53ad90a077187c6e5156c5"
COUNTS = {"row":27228, "affineTail":6112, "same":190, "square":99, "same2":95,
          "affineBudget":79, "finiteG":3, "blend":1, "meshUcurve":1, "mesh":1, "entropy":1}
EQUALITY = {"entropy","same","same2"}

def require(condition, description):
    if not condition:
        raise ValueError(description)

def bank_data(lean, name):
    text = (lean / "BankData" / (name + ".lean")).read_text()
    raw = re.findall(r"^  ⟨([^⟩]+)⟩\]", text, re.M)
    require(len(raw) == 141, name + " node count")
    nodes = [json.loads("[" + s + "]") for s in raw]
    bank = re.search(r"^def bank : Kernel := ⟨([^\n]+)⟩$", text, re.M)[1]
    parts, coeff, rho, phase = bank.split(", ")
    require(parts.split(" ++ ") == [f"part{i:02}" for i in range(141)], name + " node order")
    return nodes, Q(coeff.strip("()")), Q(rho.strip("()")), phase == "true"

def check_banks(d, lean):
    grid, unit = d["grid"], d["unit"]
    for k, (_, wire) in enumerate(d["finiteGlobal"][:11]):
        nodes, coeff, rho, phase = bank_data(lean, f"Finite{k:02}")
        require((coeff,rho,phase) == (Q(1,unit**2),1,False), "finite tuning")
        require(wire["channel"] == "sign", "finite channel")
        for i, node in enumerate(nodes):
            require(node == [grid[i],wire["c"][i],[wire["b"][i]],
                             [v[i] for v in wire["v"]],[],0], f"finite bank {k} node {i}")
    for k, old in [(11,3),(12,7),(13,10)]:
        require(d["finiteGlobal"][k] == [96, d["finiteGlobal"][old][1]], "middle bank ID")
    for k in (73,74,79):
        nodes, coeff, rho, phase = bank_data(lean, f"Phase{k}")
        a = Q(d["amps"][k-1])
        m, n = a.numerator, a.denominator
        require((coeff,rho,phase) == (Q(1,(m*unit)**2),1,True), "phase tuning")
        for x, (_,c,u,v,w,f) in zip(grid,nodes):
            require((c,u,v,w) == (0,[min((n-m)*x,m*(unit-x))],[],[]) and f >= 0, "phase amplitude")
        require([z[0] for z in nodes] == grid, "phase positions")
    sp = d["spectralPlans"]
    blocks = sp["plans"][17]
    require((sp["grid"],sp["unit"],len(blocks)) == (grid,unit,97), "spectral plan dimensions")
    for c in range(4):
        nodes, coeff, rho, phase = bank_data(lean, f"Spectral{c:02}")
        require((coeff,rho,phase) == (Q(1,unit**2),Q(53,100),False), "spectral tuning")
        blk = blocks[32*c]
        require(blk["rho"] == [53,100], "certificate rho")
        for i, node in enumerate(nodes):
            axes = [[v[i] for v in blk[tag]] for tag in ("u","v","w")]
            require(node == [grid[i],blk["c"][i],*axes,0], "spectral node")
    geometry = (lean/"CertData/Geometry.lean").read_text()
    mesh = d["meshProfiles"]
    require(mesh["grid"] == grid, "mesh positions")
    for k in (7,9,10):
        matched = re.search(rf"^def profile{k} : Array \(Array ℕ\) := (#[^\n]+)$",geometry,re.M)
        printed = json.loads(matched[1].replace("#",""))
        require(len(printed)==4 and len(mesh["profiles"][k])==97, "mesh block dimensions")
        for b in range(97):
            require(mesh["profiles"][k][b] == printed[b//32], "mesh profiles")
            require(blocks[b] == blocks[32*(b//32)], "spectral block sharing")
    print("All 97 spectral blocks at rho=53/100 and all 291 active mesh profiles match the Lean banks.")
    print("Finite raw banks 0..10 and 96th-stage aliases 11->3, 12->7, 13->10 match.")
    print("Active phase channels, scales and grid coordinates match for IDs 73, 74 and 79.")

def check_rows(d, lean):
    seen = set()
    counts = Counter()
    totals = defaultdict(int)
    hashes = defaultdict(hashlib.sha256)
    budgets, orders = {}, Counter()
    fixed = {}
    affine_n = len(d["affines"])
    for side in ("leq","eq"):
        for raw, weight in d[side]:
            tag = [raw] if isinstance(raw,str) else raw
            name, *arg = tag
            require(name in COUNTS and (side=="eq") == (name in EQUALITY), f"row class {tag}")
            require(type(weight) is int and (side=="eq" or weight>0), "dual multiplier sign")
            unique = json.dumps(tag,separators=(",",":"))
            require(unique not in seen, f"duplicate {unique}")
            seen.add(unique)
            counts[name] += 1
            totals[name] += weight
            hashes[name].update(json.dumps([raw,weight],separators=(",",":")).encode()+b"\n")
            if name == "row":
                b,i,t = arg
                require(0<=b<=96 and 0<=i<141 and 0<=t<4, "conditional row")
            elif name == "square":
                b,k = arg
                require(0<=b<=96 and 0<=k<3, "square")
            elif name == "same":
                b,t = arg
                require(1<=b<96 and t in (0,1), "mass or first moment")
            elif name == "same2":
                b, = arg
                require(1<=b<96, "second moment")
            elif name == "affineBudget":
                j,k = arg
                require(0<=j<96 and k==10 and j not in budgets, "affine budget")
                budgets[j] = weight
            elif name == "affineTail":
                j,b,k,alts = arg
                require(0<=j<=b<96 and 0<=k<affine_n, "tail boundary or candidate")
                require(len(alts)==len(set(alts)) and all(0<=a<affine_n for a in alts), "tail alternatives")
                orders[j,b] += weight
            else:
                names = {"blend":("blendWeight",[0]),"meshUcurve":("curveWeight",[7]),
                         "mesh":("specWeight",[9,'["spectralBlend",17,0]']),
                         "entropy":("entropyWeight",[])}
                if name == "finiteG":
                    k, = arg
                    require(k in (11,12,13), "finite gain")
                    symbol = ("finiteA","finiteB","finiteC")[k-11]
                else:
                    symbol, args = names[name]
                    require(arg == args, name + " target parameters")
                fixed[symbol] = weight
    require(counts == COUNTS and len(seen)==33810, "row coverage")
    decl = (lean/"CommonKernel.lean").read_text()
    compiled = dict((name,int(weight)) for name,weight in re.findall(r"^abbrev (\w+) : [ℕℤ] := (-?\d+)$",decl,re.M))
    require(compiled == fixed, "fixed Lean multipliers")
    loss = sum(max(0,weight-budgets.get(j,0)) for (j,b),weight in orders.items())
    require(sum(budgets.values())==10786498279 and loss==234, "tail budget accounting")
    print("rows by type     count       signed weight total     SHA-256 of original ordered rows")
    for k in COUNTS:
        print(f"{k:15} {counts[k]:6} {totals[k]:24}     {hashes[k].hexdigest()}")
    print(f"{len(seen)} unique rows = {len(d['leq'])} inequalities + {len(d['eq'])} equalities")
    print("Seven global or middle-row multipliers match the corresponding Lean declarations.")
    print("Sum of boundary prices",sum(budgets.values()),"sum of positive overspends",loss)
    print("Active unpriced boundaries",sorted({j for j,_ in orders} - set(budgets)))

def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--project",type=Path,default=Path(__file__).resolve().parents[1])
    root = parser.parse_args().project.resolve()
    certificate = ("certificate" if (root/"comparator.json").exists() else "inputs")
    raw = (root/certificate/"frankl-38494648.json").read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    require(digest==EXPECTED,"pinned certificate hash")
    print("Certificate SHA-256", digest)
    d = json.loads(raw)
    require((Q(d["target"]),d["unit"],d["scale"],d["stages"],d["compact"],d["square_unit"]) ==
            (Q(38494648,10**8),10**8,10**11,96,True,10**5), "certificate shape")
    x = d["grid"]
    require(len(x)==141 and x[0]==0 and x[-1]==10**8 and all(a<b for a,b in zip(x,x[1:])), "grid")
    require(Q(d["peel"])==Q(38,100) and Q(d["tiny"])==Q(9,100),"entropy thresholds")
    check_banks(d,root/"Lean")
    check_rows(d,root/"Lean")

if __name__=="__main__":
    main()
