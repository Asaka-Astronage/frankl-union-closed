"""Run reproducible order shards, keeping the exact list of open order indices."""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess

p = ArgumentParser()
p.add_argument("lo", type=int)
p.add_argument("hi", type=int)
p.add_argument("cap", type=int)
p.add_argument("--orders", default="/tmp/p12_orders9.txt")
p.add_argument("--exe", default="/tmp/p12_cert")
p.add_argument("--jobs", type=int, default=6)
p.add_argument("--mode",choices=["nopairs","pure3","tight","no2tight","transfer","enhanced","tie","tieplus"])
a = p.parse_args()
def run(shard):
    with open(a.orders) as stream:
        res = subprocess.run([a.exe, str(a.lo), str(a.hi), str(shard), "36", str(a.cap)]+([a.mode] if a.mode else []),
                             stdin=stream, text=True, capture_output=True, check=True)
    return res.stdout, res.stderr
with ThreadPoolExecutor(max_workers=a.jobs) as pool:
    results = list(pool.map(run, range(36)))
stem = f"cert_{a.lo}_{a.hi}_{a.cap}" + ("_"+a.mode if a.mode else "")
lines = [x.strip() for x,_ in results]
opens = sorted(int(s.split()[1]) for _,e in results for s in e.splitlines())
totals = [sum(int(row.split()[i]) for row in lines) for i in range(4,11)]
assert totals[0] == 183231 and len(opens) == totals[2]
Path(stem+".log").write_text("lo hi shard mod orders surviving open nodes heads projection price\n"+"\n".join(lines)+"\ntotals "+" ".join(map(str,totals))+"\n")
Path(stem+".open").write_text("".join(f"{i}\n" for i in opens))
print(stem, totals)
