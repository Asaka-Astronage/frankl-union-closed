"""二つの厳密列挙。追加パッケージ不要。表の同点は (b,x,頭の列型) 順。"""

from itertools import combinations, combinations_with_replacement, product


def head_upsets(h):
    """h 頭での上方集合。返り値は頭マスクをビット位置とするビット集合。"""
    return [g for g in range(1 << (1 << h))
            if all(not (g >> a & 1) or (g >> (a | (1 << j)) & 1)
                   for a in range(1 << h) for j in range(h))]


def check_singletons(family, low_bits, S, h):
    """任意の頭正規化済み小族で、強制行・低点周辺・二点跡を直接数える。"""
    H = (1 << h)-1
    low = [1 << (h+j) for j in range(low_bits)]
    outside = [y for y in low if y & S == 0]
    labels = [y for y in low if y & S]
    top = H | sum(low)
    columns = {y: {row for row in family if row & y} for y in low}
    d = max(map(len, columns.values()))
    x, s = d-low_bits, len(labels)
    reserved = {top}
    for y in outside:
        avoider = 0
        for row in family - columns[y]:
            avoider |= row
        assert avoider in family and avoider & S == S
        reserved.add(avoider)
    assert len(reserved) == 1+len(outside)
    singles = {row for row in family if (row & S).bit_count() == 1}
    assert all(len(singles & columns[y]) <= x+s for y in low)
    mode = {}
    for i in labels:
        frequency = {}
        for row in singles & columns[i]:
            mask = row & ~(H | S)
            frequency[mask] = frequency.get(mask, 0)+1
        mode[i] = max(frequency.values())
    if s >= 3:
        pairs = sum((row & S).bit_count() == 2 for row in family)
        assert (1 << h)*pairs >= sum(mode[i]*mode[j] for i in labels for j in labels if i < j)
    return x


def all_normalized(h, b):
    """h<=2,b=3。空の低点跡を全頭に置き、他の全跡に全上方集合を割当てる。"""
    C, full = 1 << h, (1 << b)-1
    upsets = head_upsets(h)
    checked = {}
    for assignment in product(upsets, repeat=full):
        slices = ((1 << C)-1,) + assignment
        if any(slices[t] & slices[u] & ~slices[t | u]
               for t in range(1, full) for u in range(t+1, full)):
            continue
        traces = {t for t, g in enumerate(slices) if g}
        columns = [frozenset(t for t in traces if t >> j & 1) for j in range(b)]
        if not all(columns) or len(set(columns)) != b:
            continue
        maximal = sum(1 << j for j in range(b)
                      if not any(columns[j] < col for col in columns))
        for S in range(1, 1 << b):
            s = S.bit_count()
            if s < 2 or S & ~maximal or any(t and not t & S for t in traces):
                continue
            if not all(any(t & S == i for t in traces)
                       for i in (1 << j for j in range(b)) if S & i):
                continue
            family = {a | (t << h) for t, g in enumerate(slices)
                      for a in range(C) if g >> a & 1}
            x = check_singletons(family, b, S << h, h)
            checked.setdefault(s, []).append(x)
    return {s: (len(xs), min(xs), max(xs)) for s, xs in sorted(checked.items())}


def check_pentagon():
    """五角形の辺が生成する16行の族で全ての頭の取り方と極小打集合を確認する。"""
    unions = {0}
    for j in range(5):
        edge = (1 << j) | (1 << ((j+1) % 5))
        unions |= {u | edge for u in unions}
    family = unions - {0}
    assert len(family) == 16
    counts = []
    for h in (1, 2, 3):
        checked = 0
        for heads in combinations(range(5), h):
            order = list(heads) + [j for j in range(5) if j not in heads]
            f = {sum(1 << j for j,q in enumerate(order) if a >> q & 1) for a in family}
            for j in range(h):
                bit = 1 << j
                f = {a | bit if not (a & bit) and (a | bit) not in f else a for a in f}
            f |= set(range(1 << h))
            cols = {1 << j: {a for a in f if a >> j & 1} for j in range(h,5)}
            for sub in range(1, 1 << (5-h)):
                S = sub << h
                if S.bit_count() < 2 or any(a >> h and not a & S for a in f):
                    continue
                if any(not any(a & S == i for a in f) or any(col < c for c in cols.values())
                       for i,col in cols.items() if i & S):
                    continue
                check_singletons(f, 5-h, S, h)
                checked += 1
        counts.append(checked)
    assert counts == [10, 10, 10]
    return counts


def nested_outside():
    """四低点の全低点跡族。二つの外側点間に真の含意がある場合だけ数える。"""
    count, smallest = 0, None
    for mask in range(1 << 15):
        traces = {0} | {t for t in range(1, 16) if mask >> (t-1) & 1}
        if 15 not in traces or any(u | v not in traces for u in traces for v in traces):
            continue
        cols = {i: {t for t in traces if t & i} for i in (1, 2, 4, 8)}
        if len({frozenset(col) for col in cols.values()}) < 4:
            continue
        for S in (3, 5, 6, 9, 10, 12):
            inside = [i for i in cols if S & i]
            y, z = sorted((i for i in cols if not S & i), key=lambda i: len(cols[i]))
            if not cols[y] < cols[z] or not any((t & S).bit_count() == 1 for t in cols[y]):
                continue
            if any(t and not t & S for t in traces):
                continue
            if any(not any(t & S == i for t in traces) or
                   any(cols[i] < col for col in cols.values()) for i in inside):
                continue
            # 一頭。非空跡は全頭でだけ使える。空跡は両頭層にある。
            family = {0} | {(t << 1) | 1 for t in traces}
            x = check_singletons(family, 4, S << 1, 1)
            witness = (len(traces), tuple(sorted(traces)), S, y, z, x)
            if smallest is None or witness < smallest:
                smallest = witness
            count += 1
    return count, smallest


def evaluate(h, s, columns, aux):
    """aux=0 は外側点なし。他はそのマスクと跡が交わると1外側点が使用可能。"""
    C = 1 << h
    core = s+bool(aux)
    traces = range(1, 1 << s)
    head_counts = [1 << sum(not (u & t) for u in columns) for t in traces]
    weights = [a*(1+bool(t & aux)) for t, a in zip(traces, head_counts)]
    R = sum(weights)
    degree = [sum(w for t, w in zip(traces, weights) if t >> i & 1) for i in range(s)]
    outside_d = sum(a for t, a in zip(traces, head_counts) if t & aux)
    D = max(*degree, outside_d)
    # 頭次数の2倍。元の h 本を上位に指定できる全設計を残す。
    if any(C+R+sum(w for t, w in zip(traces, weights) if u & t) < 2*D for u in columns):
        return None
    if R-D <= 1:
        return None
    b = max(core, 1 + (C+1)*(D-core)//(R-D-1))
    x = D-core
    assert b*(R-D-1) > (C+1)*x
    return b, x, columns


def verify_winner(h, s, aux, winner):
    b, x, columns = winner
    H = (1 << h)-1
    S = ((1 << s)-1) << h
    base = set()
    for t in range(1 << s):
        required = sum(1 << j for j, mask in enumerate(columns) if mask & t)
        for a in range(1 << h):
            if a & required != required:
                continue
            row = a | (t << h)
            base.add(row)
            if aux & t:
                base.add(row | (1 << (h+s)))
    core = s+bool(aux)
    # 同じ基部で x は鎖の長さに依らない。最初の破れで周波数を直接確認。
    family = base | {(1 << (h+i))-1 for i in range(core+1, b+1)}
    assert all((u | v) in family for u in base for v in base)
    columns = [frozenset(row for row in family if row >> i & 1) for i in range(h+b)]
    assert len(set(columns)) == h+b and all(columns)
    d = sorted(map(len, columns), reverse=True)[h]
    assert d-b == x and d*((1 << h)+b+1) < b*len(family)
    assert check_singletons(family, b, S, h) == x


def designs(h, s):
    # 特別点はラベル付き。頭を入れ替える同型だけ取り除く。
    types = (0, 1, (1 << s)-1)
    best = {aux: None for aux in types}
    count = 0
    for columns in combinations_with_replacement(range(1 << s), h):
        count += 1
        for aux in types:
            item = evaluate(h, s, columns, aux)
            if item is not None and (best[aux] is None or item < best[aux]):
                best[aux] = item
    for aux in types:
        verify_winner(h, s, aux, best[aux])
    return count, [best[aux][:2] for aux in types]


if __name__ == '__main__':
    print('pentagon', check_pentagon(), flush=True)
    print('nested outside', nested_outside(), flush=True)
    for h in (1, 2):
        print('all', h, all_normalized(h, 3), flush=True)
    for h in range(3, 7):
        for s in (2, 3, 4):
            print('designs', h, s, *designs(h, s), flush=True)
