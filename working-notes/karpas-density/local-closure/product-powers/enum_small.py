"""問い2・3（全数）：n ≤ 5 の全ての和閉族（同型を除く、∅ あり・なし）で、
最良の x・最良の距離条件での H_x ≥ |G_0| の成否を数える。層分けごとに。整数だけ。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, itertools, json, collections
import numpy as np
import hx_core as hc

def iso_classes(n):
    """∅ を含む和閉族の同型類（代表）を、1集合を足して閉じる操作の探索で全て出す。族は「部分集合 s の番号のビット」の整数。"""
    full = 1 << n; perms = list(itertools.permutations(range(n)))
    nb = (full + 7) // 8
    tabs = []
    for p in perms:
        pm = [sum(1 << p[i] for i in range(n) if s >> i & 1) for s in range(full)]
        T = [[sum(1 << pm[8 * b + j] for j in range(8) if v >> j & 1 and 8 * b + j < full) for v in range(256)] for b in range(nb)]
        tabs.append(T)
    def canon(m):
        bs = [(m >> (8 * b)) & 255 for b in range(nb)]
        best = None
        for T in tabs:
            v = 0
            for b in range(nb): v |= T[b][bs[b]]
            if best is None or v < best: best = v
        return best
    def sets(m): return [s for s in range(full) if m >> s & 1]
    start = 1; seen = {start}; stack = [start]
    while stack:
        m = stack.pop(); F = sets(m)
        for s in range(1, full):
            if m >> s & 1: continue
            g = m
            for a in F: g |= 1 << (a | s)
            c = canon(g)
            if c not in seen: seen.add(c); stack.append(c)
    return [frozenset(sets(m)) for m in seen]

LAYERS = ['none', 'size', 'astar', 'size+astar', 'ushadow', 'size+ushadow', 'down_log2', 'size+down_log2', 'up_log2', 'd0xd1_log2', 'down_exact', 'exact']

def analyse(F, n):
    """返り値：層分けごとに {best 条件クラスごとの成否}, 細目"""
    conds = hc.conditions(n)
    res = {L: dict(any=False, all=False, far4=False, near3=False, ge=False, le=False, ratio=0.0) for L in LAYERS}
    frankl = False; detail = []
    for x in range(n):
        A0, A1, us, R = hc.table(F, n, x)
        g0, g1 = len(A0), len(A1)
        if g1 >= g0: frankl = True
        if g0 == 0:
            for L in LAYERS:
                for k in ('any', 'all', 'far4', 'near3', 'ge', 'le'): res[L][k] = True
                res[L]['ratio'] = max(res[L]['ratio'], 9.0)
            continue
        if len(us) == 0: continue
        keys, _ = hc.layer_keys(F, n, x, us)
        for L in LAYERS:
            lam = keys[L]
            for c in conds:
                h = hc.H_layers(hc.rvec(R, c), lam)[0]
                ok = h >= g0
                res[L]['ratio'] = max(res[L]['ratio'], h / g0)
                if ok:
                    res[L]['any'] = True
                    if c[0] == 'all': res[L]['all'] = True
                    if c == ('ge', 4): res[L]['far4'] = True
                    if c == ('le', 3) or (c[0]=='all' and n<=3): res[L]['near3'] = True
                    if c[0] in ('ge', 'all'): res[L]['ge'] = True
                    if c[0] in ('le', 'all'): res[L]['le'] = True
    return frankl, res

def fmt(F, n):
    return '{' + ','.join(''.join(str(i + 1) for i in range(n) if a >> i & 1) or '∅' for a in sorted(F, key=lambda v: (bin(v).count('1'), v))) + '}'

if __name__ == '__main__':
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 5
    classes = [tuple(sorted(F)) for F in iso_classes(N) if len(F) > 1]
    print('n =', N, ' ∅ を含む和閉族の同型類（非空成員あり）', len(classes))
    out = []
    stat = collections.Counter(); fails = collections.defaultdict(list)
    for c in sorted(classes, key=lambda t: (len(t), t)):
        for with_empty in (True, False):
            F = frozenset(c) if with_empty else frozenset(c) - {0}
            fr, res = analyse(F, N)
            stat['total'] += 1; stat['frankl'] += fr
            for L in LAYERS:
                for k in ('any', 'all', 'far4', 'near3', 'ge', 'le'):
                    stat[(L, k)] += res[L][k]
                if not res[L]['any']: fails[L].append((sorted(F), round(res[L]['ratio'], 4)))
            if '--save-records' in sys.argv: out.append(dict(F=sorted(F), empty=with_empty, frankl=fr, res={L: res[L] for L in LAYERS}))
    print('族の数（∅ あり・なしを別に数える）', stat['total'], ' Frankl が成り立つ族', stat['frankl'])
    print('層分け | どれかの条件 | 全対 | 距離≥4 | 距離≤3 | 全対か遠い対(≥t) | 全対か近い対(≤t)  （成功した族の数）')
    for L in LAYERS:
        print(f"{L:16s}", *[stat[(L, k)] for k in ('any', 'all', 'far4', 'near3', 'ge', 'le')])
    for L in ['none', 'size', 'size+astar', 'size+ushadow', 'size+down_log2', 'down_exact', 'exact']:
        print(f'--- 層分け {L} で全条件・全点が失敗する族：{len(fails[L])} 個')
        for F, r in fails[L][:60]: print('   ', fmt(F, N), ' 最良比', r)
    if '--save-records' in sys.argv:
        with open(f'enum_n{N}.json', 'w') as stream:
            json.dump(out, stream)
