"""問い2・3（乱択）：n=6..10 の乱択の和閉包を密度帯ごとに。層分け size（＋比較の層分け）で最良の x・距離条件の成否。
後半は山登り（最良比 ρ(F)=max_{x,条件} H_x/|G_0| を下げる向き）で失敗族を探す。整数の H、比だけ浮動小数。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, random, json, collections
import numpy as np, hx_core as hc
BANDS = [(0, .01), (.01, .03), (.03, .1), (.1, .3), (.3, 1.01)]
CMP = ['none', 'size', 'size+astar', 'size+ushadow', 'size+down_log2', 'd0xd1_log2', 'down_exact', 'exact']
def band(d): return next(i for i, (lo, hi) in enumerate(BANDS) if lo <= d < hi)
def rho(F, n, layers=('size',)):
    """層分けごとの (最良比, その x, 条件), Frankl の成否, 条件クラス別の成否（size のとき）"""
    conds = hc.conditions(n); best = {L: (-1, None, None) for L in layers}; frankl = False
    cls = dict(all=False, ge=False, le=False, far4=False, near3=False)
    for x in range(n):
        A0, A1, us, R = hc.table(F, n, x); g0, g1 = len(A0), len(A1)
        if g1 >= g0 and g1 > 0: frankl = True
        if g0 == 0:
            for L in layers: best[L] = (9.0, x, 'G0 空')
            for k in cls: cls[k] = True
            continue
        if len(us) == 0: continue
        keys = hc.layer_keys(F, n, x, us)[0] if set(layers) - {'size', 'none'} else {'size': hc.popc(us), 'none': np.zeros(len(us), np.int64)}
        for L in layers:
            for c in conds:
                h = hc.H_layers(hc.rvec(R, c), keys[L])[0]
                if h / g0 > best[L][0]: best[L] = (h / g0, x, c)
                if L == 'size' and h >= g0:
                    if c[0] == 'all': cls['all'] = True
                    if c[0] in ('ge', 'all'): cls['ge'] = True
                    if c[0] in ('le', 'all'): cls['le'] = True
                    if c == ('ge', 4): cls['far4'] = True
                    if c == ('le', 3): cls['near3'] = True
    return best, frankl, cls
def rand_family(n, rnd):
    g = rnd.choice([2, 3, 4, 5, 6, 8, 10, 14, 20, 30]); p = rnd.choice([.12, .2, .3, .4, .5, .6, .75])
    gens = [sum(1 << i for i in range(n) if rnd.random() < p) for _ in range(g)]
    gens = [v for v in gens if v]
    if not gens: return None
    return hc.closure_inc(gens, empty=rnd.random() < .7), gens
if __name__ == '__main__':
    mode = sys.argv[1]; seed = int(sys.argv[2]); budget = int(sys.argv[3])
    rnd = random.Random(seed)
    if mode == 'random':
        stat = collections.Counter(); fails = []; seen = set(); minr = {}
        tries = 0
        while tries < budget:
            tries += 1
            n = rnd.choice([6, 7, 8, 9, 10]); rf = rand_family(n, rnd)
            if rf is None: continue
            F, gens = rf
            if len(F) < 3 or F in seen: continue
            seen.add(F); b = band(len(F) / 2 ** n); key = (n, b)
            if stat[key] >= budget // 40: continue
            best, fr, cls = rho(F, n, CMP)
            stat[key] += 1; stat[(key, 'frankl')] += fr
            for k in cls: stat[(key, k)] += cls[k]
            for L in CMP:
                stat[(key, L)] += best[L][0] >= 1
            minr[key] = min(minr.get(key, 9), best['size'][0])
            if best['size'][0] < 1: fails.append(dict(n=n, F=sorted(F), gens=gens, ratio={L: best[L][0] for L in CMP}))
        print('n 密度帯 | 族の数 | size 層での成功：どれかの条件・全対・全対か遠・全対か近・距離≥4・距離≤3 | 最良比の最小 | 層分け別の成功', CMP)
        for n in range(6, 11):
            for b in range(5):
                k = (n, b)
                if stat[k]: print(n, BANDS[b], stat[k], '|', stat[(k, 'size')], stat[(k, 'all')], stat[(k, 'ge')], stat[(k, 'le')], stat[(k, 'far4')], stat[(k, 'near3')], '|', round(minr[k], 4), '|', [stat[(k, L)] for L in CMP])
        print('size 層で失敗した族', len(fails)); json.dump(fails, open(f'random_fails_{seed}.json', 'w'))
    else:   # 山登り
        n = int(sys.argv[4]); results = []
        for rs in range(budget):
            g = rnd.randint(3, 9); p = rnd.choice([.3, .4, .5, .6])
            gens = [sum(1 << i for i in range(n) if rnd.random() < p) or 1 for _ in range(g)]
            emp = rnd.random() < .7
            F = hc.closure_inc(gens, empty=emp); cur = rho(F, n)[0]['size'][0]
            for it in range(250):
                g2 = list(gens); r = rnd.random()
                if r < .4 and len(g2) > 2: g2.pop(rnd.randrange(len(g2)))
                elif r < .7: g2.append(sum(1 << i for i in range(n) if rnd.random() < p) or 1)
                else:
                    j = rnd.randrange(len(g2)); g2[j] ^= 1 << rnd.randrange(n)
                    if g2[j] == 0: continue
                F2 = hc.closure_inc(g2, empty=emp)
                if len(F2) < 3 or len(F2) > 600: continue
                c2 = rho(F2, n)[0]['size'][0]
                if c2 <= cur: gens, F, cur = g2, F2, c2
            results.append((cur, n, sorted(F), gens, emp)); print(rs, round(cur, 4), len(F), flush=True)
        results.sort(); json.dump(results, open(f'climb_n{n}_{seed}.json', 'w'))
        print('最小の最良比', results[0][0], '族', results[0][2])
