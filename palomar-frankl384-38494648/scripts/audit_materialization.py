"""Read the emitted Lean literals back and reconcile individual JSON rows without the generators."""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from fractions import Fraction as Q
import json
from pathlib import Path
import re
from audit_input import bank_data, require

MASK = (1<<128)-1
N = 141

def tables(source):
    pattern = r"^(?:private )?def (\w+) : (?:Frankl\.Packed\.)?Table := ⟨(0x[0-9a-f]+), (\d+), (\d+)⟩$"
    result = {}
    for name, raw, bias, bound in re.findall(pattern, source, re.M):
        value, offset = int(raw,16), int(bias)
        coords = []
        for _ in range(N):
            coords.append((value & MASK)-offset)
            value >>= 128
        require(value == 0 and max(map(abs,coords))<=int(bound), "table certificate "+name)
        result[name] = coords
    return result

def candidates(lean, compact, data):
    result = {}
    unit = data["unit"]
    phases = {k:[n[-1] for n in bank_data(lean,f"Phase{k}")[0]] for k in (73,74,79)}
    for f in sorted(compact.glob("Candidates*.lean")):
        for name, arr in tables(f.read_text()).items():
            k = int(re.fullmatch(r"v(\d+)",name)[1])
            kind,*args = data["affines"][k]
            if kind == "zero":
                reference = [0]*N
            elif kind == "phase":
                channel, t = args
                t = Q(t)
                reference = [(10**10*(2*t*Q(x,10**14)-t*t))//1 for x in phases[channel]]
            else:
                require(kind=="finite", "affine candidate kind")
                bank, z = args
                wire = data["finiteGlobal"][bank][1]
                require(len(z)==len(wire["v"]), "affine centre dimension")
                reference = [(2*unit*c-sum((v[i]-a)**2 for v,a in zip(wire["v"],z)))*10**10//unit**2
                             for i,c in enumerate(wire["c"])]
            require(arr==reference, "candidate "+str(k))
            result[k] = arr
    require(len(result)==4196, "active candidate count")
    return result

def corrections(compact, cands, x):
    results = {}
    pieces, cells = 0,0
    for f in sorted(compact.glob("Offers*.lean")):
        source = f.read_text()
        arrays = tables(source)
        faces = dict(re.findall(r"def faces(\d+) : List Face := \[(.*)\]$",source,re.M))
        pat = r"def offer(\d+) : Offer := Offer.withFaces cand(\d+) bonus(\d+) .* faces(\d+) "
        for offer,base,bonus_id,face_id in re.findall(pat,source):
            require(offer==bonus_id==face_id, "offer table linkage")
            base = int(base)
            bonus = arrays["bonus"+bonus_id]
            bvals = cands[base]
            start = 0
            alts = set()
            for end, aid, m, a, den in re.findall(r"⟨(\d+),cand(\d+),(-?\d+),(-?\d+),(\d+)⟩",faces[face_id]):
                end, aid, m, a, den = map(int,(end,aid,m,a,den))
                require(start<end<N and den>0, "face domain")
                alt = cands[aid]
                require(all(m*v+a<=den*(y-z) for v,y,z in zip(x,alt,bvals)), "support below candidate difference")
                require(all(den*bonus[i]<=m*x[i]+a for i in range(start,end+1)), "support above correction")
                alts.add(aid)
                cells += end-start
                pieces += 1
                start = end
            require(start==N-1,"uncovered cell")
            results[int(offer)] = (base,bonus,alts)
    require((len(results),pieces,cells)==(4084,169186,571760), "support coverage")
    print(f"{len(cands)} affine candidates, {len(results)} corrections, {pieces} pieces, {cells} table/cell pairs.")
    return results

def reconcile(compact, d, cands, offers):
    local, square, moment = Counter(), Counter(), Counter()
    prices, orders = {}, defaultdict(list)
    for tag,w in d["leq"] + d["eq"]:
        name,*args = [tag] if isinstance(tag,str) else tag
        if name=="row":
            b,i,t = args
            local[b,t,i]+=w
        elif name=="square":
            b,k = args
            square[b,k]+=w
        elif name in ("same","same2"):
            b=args[0]
            k=2 if name=="same2" else args[1]
            moment[0,k]+=w
            moment[b,k]-=w
        elif name=="affineBudget":
            j,k = args
            prices[j]=w
        elif name=="affineTail":
            j,b,k,alts = args
            orders[j,b].append((w,k,set(alts)|{k}))
    expected_keys = set(orders)
    seen_offers,used_cands = set(),set()
    aggregate = [[0]*N for _ in range(97)]
    cut_ids = set()
    for f in sorted(compact.glob("Cut[0-9]*.lean")):
        source = f.read_text()
        j,p = map(int,re.search(r"def cut\d+ : Cut := ⟨(\d+),(\d+),",source).groups())
        require(j==int(f.stem[3:]) and p==prices.get(j,0), "cut identity and price")
        cut_ids.add(j)
        for b,body in re.findall(r"^  \| (\d+) => \[(.*)\]$",source,re.M):
            key=j,int(b)
            require(key in expected_keys, "extra order location")
            expected_keys.remove(key)
            items = re.findall(r"\((\d+),(?:offer(\d+)|\(Offer.plain cand(\d+)\))\)",body)
            require(len(items)==len(orders[key]),"order count")
            for (w,oid,plain),(weight,base,allowed) in zip(items,orders[key]):
                require(int(w)==weight, "individual tail multiplier")
                if j:
                    require(oid and not plain, "missing tail correction")
                    idx=int(oid)
                    k,bonus,alts = offers[idx]
                    require(k==base and alts<=allowed, "alternative used outside the JSON row")
                    seen_offers.add(idx)
                    used_cands.update(alts)
                    for i,v in enumerate(bonus):
                        aggregate[j-1][i]+=weight*v
                else:
                    require(plain and int(plain)==base and not oid, "unpriced initial correction")
                used_cands.add(base)
                for i,v in enumerate(cands[base]):
                    aggregate[int(b)][i]+=weight*v
    require(not expected_keys and seen_offers==set(offers) and used_cands==set(cands), "tail coverage")
    bookline = re.search(r"def book : Book := \[([^\]]+)\]",(compact/"AllCuts.lean").read_text())[1]
    book = list(map(int,re.findall(r"cut(\d+)",bookline)))
    require(len(book)==len(cut_ids) and set(book)==cut_ids==set(prices)|{j for j,_ in orders}, "boundary list")
    for b in range(97):
        source=(compact/f"Stage{b:02}.lean").read_text()
        vectors = tables(source)
        require(aggregate[b]==vectors[f"aff{b}Tab"],"aggregate affine column")
        for t in range(4):
            require(vectors[f"wt{b}_{t}Tab"]==[local[b,t,i] for i in range(N)], "local row weights")
        found = re.search(r"  squares t := \(if t.val<1 then (\d+) else \(if t.val<2 then (\d+) else (\d+)\)\)",source)
        require(list(map(int,found.groups()))==[square[b,k] for k in range(3)], "square weights")
        for k in range(3):
            require(int(re.search(rf"  same{k} := (-?\d+)",source)[1])==moment[b,k],"signed moment")
        require(int(re.search(r"  price := (\d+)",source)[1]) == sum(p for j,p in prices.items() if j<=b), "active price")
    print("All 6,112 tail bids match their original boundaries, stages, individual weights, bases and admissible alternatives.")
    print("All 79 budget multipliers, 27,228 local multipliers, 99 squares and 285 signed shared-moment rows match.")
    print("Independently accumulated affine columns agree on all 97 × 141 positions, including zero entries.")

def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("--project",type=Path,default=Path(__file__).resolve().parents[1])
    root=parser.parse_args().project.resolve()
    source=root/("certificate" if (root/"comparator.json").is_file() else "inputs")/"frankl-38494648.json"
    d=json.loads(source.read_bytes())
    lean=root/"Lean"
    compact=lean/"CompactData"
    cs=candidates(lean,compact,d)
    offers=corrections(compact,cs,d["grid"])
    reconcile(compact,d,cs,offers)

if __name__=="__main__":
    main()
