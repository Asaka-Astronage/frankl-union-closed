"""size 層・全条件・全点で失敗する最小の族を、小さい和閉族の直積の中で探す。整数の H。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, itertools, random, json
from multiprocessing import Pool
import hx_core as hc
from enum_small import iso_classes
from random_search import rho
def prod(fams):
    F = [0]; off = 0
    for G, n in fams:
        F = [a | (g << off) for a in F for g in G]; off += n
    return frozenset(F), off
def job(fams):
    F, n = prod(fams)
    if len(F) < 3: return None
    best, fr, cls = rho(F, n)
    return best['size'][0], n, len(F), [sorted(G) for G, _ in fams], cls['all']
if __name__ == '__main__':
    cl = {}
    for n in (2, 3, 4):
        cl[n] = []
        for F in iso_classes(n):
            for emp in (True, False):
                G = F if emp else F - {0}
                if len(G) >= 2 and max(G).bit_length() == n and any(all(g >> i & 1 == 0 for g in G) for i in range(n)) is False: cl[n].append((frozenset(G), n))
                elif len(G) >= 2: cl[n].append((frozenset(G), n))
    small = cl[2] + cl[3]
    rnd = random.Random(0)
    tasks = [list(c) for c in itertools.combinations_with_replacement(small, 3)]
    tasks += [list(c) for c in rnd.sample(list(itertools.combinations_with_replacement(cl[4], 2)), 6000)]
    tasks += [list(c) for c in rnd.sample(list(itertools.combinations_with_replacement(small, 4)), 3000)]
    print('直積の数', len(tasks), flush=True)
    with Pool(4) as p: res = [r for r in p.imap_unordered(job, tasks, chunksize=20) if r]
    res.sort(key=lambda r: (r[0] >= 1, r[1], r[2]))
    print("Failed with all pairs alone:",sum(not r[4] for r in res),flush=True)
    fails = [r for r in res if r[0] < 1]
    print('失敗（最良比 < 1）', len(fails), '/', len(res))
    for r in fails[:15]: print('  ', r)
    if fails: print('最小の n', min(r[1] for r in fails), ' 最小の比', min(r[0] for r in fails))
    json.dump(fails[:500], open('prod_search_fails.json', 'w'))
