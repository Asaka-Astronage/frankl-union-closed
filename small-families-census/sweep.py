"""Small union-closed families on their actual support; standard library only.

Enumerate one representative per orbit with the empty set suppressed. Toggling
it gives both possible denominators. A PILOT file next to this module selects
the smaller test band on 7 and 8 points. See the accompanying REPORT.md.
"""
import json
import math
import time
from collections import defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from pathlib import Path


# None = complete census. Otherwise bound the FOURTH LARGEST INCIDENCE COUNT.
PILOT = Path(__file__).with_name("PILOT").is_file()
CAP = {4: None, 5: None, 6: None, 7: 4 if PILOT else 12, 8: 4 if PILOT else 12}
# Brinkmann & Deklerck, J. Integer Seq. 21 (2018), Table 1; empty set required.
KNOWN = {4: (165, 2271), 5: (14480, 1373701), 6: (108281182, 75965474236)}
FORMAT = 1
SAVE_SECONDS = 25


def tasks():
    plan = [{"id": "landmark", "kind": "control"}]
    for n in (4, 5):
        plan.append(_task(n, 0, n))
    # Start the tight band beside the first large shards so a short run gets both.
    jobs = {n: [] for n in (6, 7, 8)}
    for n, first_t in ((6, 6), (7, 4), (8, 4)):
        for t in dict.fromkeys((first_t, *reversed(range(n + 1)))):
            parts = 1
            if n == 6 and t >= 4:
                parts = 6
            if not PILOT and 2 <= t <= 6 and n in (7, 8):
                parts = 4 if n == 7 else 8
            for shard in range(parts):
                jobs[n].append(_task(n, t, t, shard, parts))
    while any(jobs.values()):
        for group in jobs.values():
            if group:
                plan.append(group.pop(0))
    return plan


def _task(n, lo, hi, shard=0, parts=1):
    suffix = "" if CAP[n] is None else f"-c{CAP[n]}"
    if lo == hi:
        suffix += f"-t{lo}"
    if parts > 1:
        suffix += f"-s{shard:02d}"
    return {"id": f"n{n}{suffix}", "kind": "census", "n": n, "cap": CAP[n],
            "lo": lo, "hi": hi, "shard": shard, "parts": parts}


def incidence(n):
    return [sum(1 << a for a in range(1 << n) if a & (1 << x)) for x in range(n)]


def profile(family, columns):
    footprints = [family & column for column in columns]
    counts = sorted((column.bit_count() for column in footprints), reverse=True)
    return counts, len(set(footprints))


def landmark():
    # Written as in landmarks_frankl.md; point 1 is the least significant bit.
    words = ("", "1", "2", "3", "12", "13", "23", "123",
             "123456", "123457", "123467", "123567", "1234567")
    members = {sum(1 << (int(x) - 1) for x in word) for word in words}
    family = sum(1 << a for a in members)
    counts, distinct = profile(family, incidence(7))
    # Decreasing coatoms fix the four omitted labels to be the low four bits.
    # The remaining lower cube is invariant under permutations of its 3 labels.
    canonical = sum(1 << (((a & 7) << 4) | (a >> 3)) for a in members)
    return {"m": len(members), "counts": counts, "distinct": distinct,
            "closed": all((a | b) in members for a in members for b in members),
            "witness": hex(family), "canonical": hex(canonical)}


def cube_lift_count():
    """Independently count 13-member equality constructions 2^H ∪ (H + G).

    |H|=3. G has five nonempty members on four other points. The three
    frequencies 9/13 distinguish H, so nonisomorphic G give different lifts.
    """
    maps = [[sum(1 << p[x] for x in range(4) if a & (1 << x)) for a in range(16)]
            for p in permutations(range(4))]
    classes = set()
    for four in combinations(range(1, 15), 4):
        sets = {*four, 15}
        if any((a | b) not in sets for a in sets for b in sets):
            continue
        cols = [frozenset(a for a in sets if a & (1 << x)) for x in range(4)]
        if len(set(cols)) == 4 and max(map(len, cols)) == 4:
            classes.add(min(tuple(sorted(p[a] for a in sets)) for p in maps))
    return len(classes)


class Paused(Exception):
    pass


class Clock:
    def __init__(self, deadline, stop, save):
        self.deadline = deadline
        self.stop = stop
        self.save = save
        self.last_save = time.monotonic()
        self.ticks = 0

    def poll(self, force=False):
        self.ticks += 1
        if not force and self.ticks % 256:
            return
        if time.time() >= self.deadline or self.stop():
            raise Paused
        now = time.monotonic()
        if now - self.last_save >= SAVE_SECONDS:
            self.save()
            self.last_save = now


def coatom_group(n, t):
    """Images of masks under the coatom stabilizer, omitting the identity."""
    group = []
    identity = tuple(range(n))
    for left, right in product(permutations(range(t)), permutations(range(t, n))):
        perm = left + right
        if perm == identity:
            continue
        images = [0]
        for x in perm:
            bit = 1 << x
            images.extend([a | bit for a in images])
        group.append(bytes(images))
    return group


class Census:
    def __init__(self, n, cap, clock):
        self.n = n
        self.cap = cap
        self.clock = clock
        self.top = (1 << n) - 1
        self.one = tuple(1 << a for a in range(self.top + 1))
        self.columns = incidence(n)
        self.size = tuple(a.bit_count() for a in range(self.top + 1))
        self.order = sorted(range(1, self.top), key=lambda a: (self.size[a], a), reverse=True)
        self.rank = {a: i for i, a in enumerate(self.order)}
        self.lower = next(i for i, a in enumerate(self.order) if self.size[a] < n - 2)

    def root(self, t):
        coatoms = tuple(self.top ^ (1 << x) for x in range(t))
        family = self.one[self.top] | sum(self.one[a] for a in coatoms)
        return family, coatoms or (self.top,)

    def saturated(self, family):
        over = at = 0
        for x, col in enumerate(self.columns):
            c = (family & col).bit_count()
            if c > self.cap:
                over |= 1 << x
            elif c == self.cap:
                at |= 1 << x
        return over, at

    def canonical(self, group, layer, bits):
        """Among the relabelings fixing larger layers, maximize this layer."""
        if not group:
            return group
        stabilizer = []
        for perm in group:
            image = 0
            for a in layer:
                image |= self.one[perm[a]]
            if image > bits:
                return None
            if image == bits:
                stabilizer.append(perm)
        return stabilizer

    def walk(self, family, minimal, stabilizer, start, end, after=None,
             layer=(), layer_bits=0, above=None):
        """Preorder. With after supplied, fast-forward down the saved path.

        The layers sort by decreasing size, then masks decrease inside a layer.
        An improving image of any prefix also improves every extension. Within
        a layer one must use the stabilizer of ALL strictly larger layers.
        """
        self.clock.poll()
        if after is None:
            yield family, minimal, stabilizer
        resume_at = None
        if after:
            resume_at = min(self.rank[a] for a in members_of(after))
            start = resume_at
        if self.cap is not None:
            over, at = self.saturated(family)
        for i in range(start, end):
            a = self.order[i]
            if self.cap is not None and (over | (at & a)).bit_count() >= 4:
                continue
            # Checking inclusion-minimal B suffices. For other D choose B ⊆ D,
            # then A ∪ D = (A ∪ B) ∪ D, a union of old members.
            for b in minimal:
                if not family & self.one[a | b]:
                    break
            else:
                same_layer = layer and self.size[layer[0]] == self.size[a]
                group = above if same_layer else stabilizer
                new_layer = layer + (a,) if same_layer else (a,)
                new_bits = (layer_bits if same_layer else 0) | self.one[a]
                fixed = self.canonical(group, new_layer, new_bits)
                if fixed is None:
                    continue
                reduced = (a,) + tuple(b for b in minimal if b & a != a)
                rest = after ^ self.one[a] if i == resume_at else None
                yield from self.walk(family | self.one[a], reduced, fixed, i + 1, end, rest,
                                     new_layer, new_bits, group)


def members_of(family):
    while family:
        bit = family & -family
        yield bit.bit_length() - 1
        family ^= bit


# For a nonempty-member core of size s, store orbits by (s, distinct columns).
# low[k] and the c4 histogram count *orbits*. An example is an ordinary family
# bitset, even when several different rank positions have the same value.
class Stats:
    def __init__(self, rows=()):
        self.cells = {}
        for s, d, iso, labeled, low, hist in rows:
            self.cells[s, d] = [iso, labeled, low, {c: [h, top, f] for c, h, top, f in hist}]

    def observe(self, family, columns, labeled):
        counts, d = profile(family, columns)
        s = family.bit_count()
        cell = self.cells.get((s, d))
        if cell is None:
            cell = [0, 0, [[s + 1, 0, 0] for _ in range(3)], {}]
            self.cells[s, d] = cell
        cell[0] += 1
        cell[1] += labeled
        for i, rec in enumerate(cell[2]):
            c = counts[i]
            if c == rec[0]:
                rec[1] += 1
            elif c < rec[0]:
                cell[2][i] = [c, 1, family]
        c = counts[3]
        hit = cell[3].get(c)
        if hit is None:
            cell[3][c] = [1, counts[0], family]
        else:
            hit[0] += 1
            if counts[0] < hit[1]:
                hit[1:] = [counts[0], family]

    def rows(self):
        return [[s, d, iso, lab, low, [[c, *record] for c, record in sorted(hist.items())]]
                for (s, d), (iso, lab, low, hist) in sorted(self.cells.items())]


def write_state(path, state):
    tmp = path.with_suffix(".tmp")
    tmp.write_text(json.dumps(state, separators=(",", ":")), encoding="utf-8")
    tmp.replace(path)


def run_task(task, wd, deadline, stop):
    path = Path(wd) / "state.json"
    state = json.loads(path.read_text()) if path.exists() else {
        "format": FORMAT, "task": task, "complete": False}
    if state["format"] != FORMAT or state["task"] != task:
        raise ValueError(f"checkpoint mismatch in {path}")
    if state["complete"]:
        return {"complete": True}
    if stop() or time.time() >= deadline:
        return {"complete": False}
    if task["kind"] == "control":
        state.update(complete=True, control={**landmark(), "cube13": cube_lift_count()})
        write_state(path, state)
        return {"complete": True}

    n = task["n"]
    stats = Stats(state.pop("cells", []))
    cursor = state.setdefault("cursor", [task["lo"], 0, None])

    def save():
        write_state(path, {**state, "cells": stats.rows()})

    clock = Clock(deadline, stop, save)
    census = Census(n, task["cap"], clock)
    factorial = math.factorial(n)
    target = (int(landmark()["canonical"], 16) ^ 1) if n == 7 else None
    try:
        for t in range(cursor[0], task["hi"] + 1):
            clock.poll(True)
            root, minimal = census.root(t)
            if task["cap"] is not None and census.saturated(root)[0].bit_count() >= 4:
                cursor[:] = [t + 1, 0, None]
                continue
            group = coatom_group(n, t)
            # Partition by the entire layer of (n-2)-sets. An ordinal identifies
            # a canonical skeleton independent of worker count and interruptions.
            skeletons = census.walk(root, minimal, group, n, census.lower)
            for j, (base, reduced, fixed) in enumerate(skeletons):
                if j < cursor[1] or j % task["parts"] != task["shard"]:
                    continue
                after = cursor[2] if j == cursor[1] else None
                for family, _, aut in census.walk(base, reduced, fixed, census.lower,
                                                  len(census.order), after):
                    stats.observe(family, census.columns, factorial // (1 + len(aut)))
                    if family == target:
                        state["landmark_seen"] = True
                    cursor[:] = [t, j, family ^ base]
                cursor[:] = [t, j + 1, None]
            cursor[:] = [t + 1, 0, None]
        state["complete"] = True
    except Paused:
        pass
    save()
    return {"complete": state["complete"], "orbits": sum(v[0] for v in stats.cells.values())}


class SizeCell:
    """Separating families at fixed (support, member count), both empty choices."""
    def __init__(self):
        self.low = [None, None, None]
        self.hist = {}

    def merge(self, low, hist, empty):
        for k, (c, h, f) in enumerate(low):
            f |= empty
            old = self.low[k]
            if old is None or c < old[0]:
                self.low[k] = [c, h, f]
            elif c == old[0]:
                old[1] += h
                old[2] = min(old[2], f)
        for c, h, top, f in hist:
            f |= empty
            old = self.hist.get(c)
            if old is None:
                self.hist[c] = [h, top, f]
            else:
                old[0] += h
                if (top, f) < (old[1], old[2]):
                    old[1:] = [top, f]

    def fourth(self):
        c = min(self.hist)
        h, top, f = self.hist[c]
        return c, h, top, f


def summarize(sweep_dir):
    totals = {n: [0, 0, 0] for n in CAP}  # cores, labeled cores, separating cores
    planned, done = defaultdict(int), defaultdict(int)
    cells = {n: defaultdict(SizeCell) for n in CAP}
    min_top = {}  # all families, INCLUDING twins
    errors = {}
    control = None
    found = False
    for task in tasks():
        n = task.get("n")
        if n is not None:
            planned[n] += 1
        path = Path(sweep_dir) / "tasks" / task["id"] / "state.json"
        if not path.exists():
            continue
        state = json.loads(path.read_text(encoding="utf-8"))
        if state["format"] != FORMAT or state["task"] != task:
            errors["format", task["id"]] = f"{task['id']} の保存条件が今回の計画と違う。"
            continue
        if n is None:
            control = state.get("control")
            continue
        done[n] += int(state["complete"])
        found |= state.get("landmark_seen", False)
        if n == 7 and task["lo"] == 4 and task["shard"] == 0 and state["complete"]:
            if not state.get("landmark_seen"):
                errors["fixture", n] = "7点例の正準形が担当区画の列挙に現れなかった。"
        for s, d, iso, lab, low, hist in state["cells"]:
            totals[n][0] += iso
            totals[n][1] += lab
            top = Fraction(low[0][0], s + 1)
            min_top[n] = min(top, min_top.get(n, top))
            if 2 * low[0][0] < s + 1:
                errors["half", n] = f"n={n}, m={s+1} で f₁={top}。小台の下界を割った。F={hex(low[0][2] | 1)}"
            if (not 1 <= d <= n or sum(row[1] for row in hist) != iso
                    or not iso <= lab <= iso * math.factorial(n)
                    or any(row[0] > row[2] for row in hist)
                    or not low[0][0] >= low[1][0] >= low[2][0] >= min(h[0] for h in hist)):
                errors["account", n] = f"n={n}, s={s}, d={d} で度数または軌道重みが不整合。"
            if CAP[n] is not None and max(h[0] for h in hist) > CAP[n]:
                errors["cap", n] = f"n={n} の集計に c₄>{CAP[n]} がある。"
            if d == n:
                minima = [row[0] for row in low] + [min(h[0] for h in hist)]
                if any(c < n - i for i, c in enumerate(minima)):
                    errors["staircase", n] = f"n={n}, s={s} の分離族が階段下界 cₖ≥n−k+1 を割った。"
                totals[n][2] += iso
                for empty in (0, 1):
                    cells[n][s + empty].merge(low, hist, empty)
                c, _, _, f = min(hist)
                if n >= 7 and 13 * c < 4 * (s + 1):
                    errors["fourth", n] = f"n={n}, m={s+1} の分離族が f₄≥4/13 を割った。F={hex(f | 1)}"

    finished = {n: done[n] == planned[n] for n in CAP}
    table = ["台は全成員の和。個数は ∅ 必須（∅ 任意の総数はその2倍）。"
             "頻度は ∅ 有無の双方で計算。cₖ=m fₖ、m=成員数。"
             "「途中」は保存済み区画での観測値。", "",
             "| 台 | 範囲 | 完了区画 | 同型類（分離） | 分離族の最小 f₁, f₂, f₃, f₄ |",
             "|---:|---|---:|---:|---|"]
    for n, cap in CAP.items():
        values = []
        if cells[n]:
            for k in range(3):
                values.append(min(Fraction(cell.low[k][0], m) for m, cell in cells[n].items()))
            values.append(min(Fraction(min(cell.hist), m) for m, cell in cells[n].items()))
        status = "確定" if finished[n] else "途中" if done[n] or totals[n][0] else "未着手"
        scope = f"c₄≤{cap}" if cap is not None else "全数"
        count = f"{totals[n][0]:,}（{totals[n][2]:,}）" if totals[n][0] or done[n] else "—"
        table.append(f"| {n} | {scope} | {done[n]}/{planned[n]} {status} | {count} | "
                     + (", ".join(map(str, values)) or "—") + " |")

    table += ["", "| 陽性対照 | 実測 | 既知 |", "|---|---|---|"]
    for n, (iso, lab) in KNOWN.items():
        actual = totals[n][:2]
        flag = "" if finished[n] else "（途中）"
        observed = f"{actual[0]:,} / {actual[1]:,}{flag}" if any(actual) or finished[n] else "—"
        table.append(f"| {n}点 同型類 / ラベル付き | {observed} | {iso:,} / {lab:,} |")
        if ((finished[n] and actual != [iso, lab]) or actual[0] > iso or actual[1] > lab):
            errors["known count", n] = f"{n}点の個数が公刊表と不一致。"
        if finished[n] and min_top.get(n) != Fraction(1, 2):
            errors["min", n] = f"{n}点全数で min f₁=1/2 を再現できなかった。"
    table.append("| 4,5,6点 min f₁（全族） | " +
                 ", ".join(str(min_top.get(n, "—")) for n in KNOWN) + " | 1/2, 1/2, 1/2 |")
    # At m=2^n-1 the small-support half theorem and integrality round up.
    # Deleting ∅ from the power set attains the bound with distinct columns.
    odd = []
    for n in KNOWN:
        m = (1 << n) - 1
        cell = cells[n].get(m)
        observed = Fraction(cell.low[0][0], m) if cell else None
        odd.append(str(observed) if observed is not None else "—")
        if finished[n] and observed != Fraction(1 << (n - 1), m):
            errors["odd", n] = f"n={n}, m={m} の分離族 min f₁ が既知値と不一致。"
    table.append("| 同じ3台、m=2ⁿ−1 の分離族 min f₁ | " + ", ".join(odd) + " | 8/15, 16/31, 32/63 |")
    observed = "—"
    if control:
        c = control["counts"]
        closure = "和閉" if control["closed"] else "和閉性に違反"
        observed = f"f₄={c[3]}/{control['m']}、異なる列 {control['distinct']}、{closure}"
        if (not control["closed"] or control["distinct"] != 7 or control["m"] != 13
                or c != [9, 9, 9, 4, 4, 4, 4]):
            errors["landmark"] = "既知7点例の閉性・分離性・頻度の対照が不一致。"
    table.append(f"| 7点13成員の既知例 | {observed} | 4/13、7列、和閉 |")
    table.append(f"| 同例を全数列挙で回収 | {'回収済み' if found else '未観測'} | 1同型類を含む |")
    table += ["", "以下は分離族。完了した帯で同じ m に1例でもあれば、帯外は c₄ がさらに大きいため、"
              "その枠の min f₄ と等号数は全分離族について確定する。"
              "証人 F は十六進整数。ビット A が成員 A を表し、A の最下位ビットが点1。"]

    def witness(n, m, f, expected):
        # Re-read each highlighted certificate with direct set operations.
        sets = set(members_of(f))
        columns = [{a for a in sets if a & (1 << x)} for x in range(n)]
        counts = sorted(map(len, columns), reverse=True)
        if (len(sets) != m or not all(columns) or max(sets) >= 1 << n
                or len(set(map(frozenset, columns))) != n
                or any((a | b) not in sets for a in sets for b in sets)
                or any(counts[k - 1] != c for k, c in expected.items())):
            errors["witness", n] = f"n={n}, m={m} の掲載証人 {hex(f)} が直接検算と不一致。"
        return f"`{hex(f)}`"

    notes = []
    for n in (7, 8):
        if not cells[n]:
            if finished[n]:
                notes.append(f"{n}点・c₄≤{CAP[n]} に分離族は0類。分離族の階段下界は c₄≥{n-3}。")
            continue
        equal = defaultdict(int)
        strict = []
        eq_wit = None
        for m, cell in cells[n].items():
            for c, (h, _, f) in cell.hist.items():
                if 13 * c == 4 * m:
                    equal[m] += h
                    if eq_wit is None or (m, c, f) < eq_wit:
                        eq_wit = (m, c, f)
                elif 13 * c > 4 * m:
                    strict.append((Fraction(c, m), m, c, f))
        status = "確定" if finished[n] else "途中"
        detail = "、".join(f"m={m} で {h:,}類" for m, h in sorted(equal.items())) or "0類"
        line = f"{n}点・c₄≤{CAP[n]}（{status}）。4/13 等号は {detail}。"
        if eq_wit:
            m, c, f = eq_wit
            line += f"等号証人 {witness(n, m, f, {4: c})}。"
        if n == 7 and control and finished[n]:
            lifts = control["cube13"]
            line += f"3点のべき集合に4点5成員族を重ねる構成が、m=13 の {equal[13]} 類中 {lifts} 類を占める。"
            if equal[13] < lifts:
                errors["cube13"] = "7点13成員の等号数が、独立に構成した同型類の数を下回った。"
        if strict:
            ratio, m, c, f = min(strict)
            line += f"この帯で直上は {ratio}（m={m}、F={witness(n, m, f, {4: c})}）。"
        notes.append(line)

    jumps = []
    for n in range(5, max(CAP) + 1):
        if not (finished[n] and finished[n - 1]):
            continue
        common = cells[n].keys() & cells[n - 1].keys()
        shifts = []
        for m in sorted(common):
            a, h, _, _ = cells[n - 1][m].fourth()
            b, j, _, f = cells[n][m].fourth()
            if a != b:
                shifts.append((Fraction(abs(b - a), m), m, a, b, f))
            elif max(h, j) >= 4 * min(h, j):
                jumps.append((Fraction(max(h, j), min(h, j)), n, m, b, h, j, f))
        if shifts:
            _, m, a, b, f = max(shifts)
            notes.append(f"{n-1}→{n}点、同じ m で min f₄ が変化したのは比較可能な {len(common)} 枠中 "
                         f"{len(shifts)} 枠。最大差は m={m} の {Fraction(a,m)}→{Fraction(b,m)}、"
                         f"後者の F={witness(n, m, f, {4: b})}。")
    if jumps:
        _, n, m, c, h, j, f = max(jumps)
        notes.append(f"同じ最小値で等号数の倍率が最大（4倍以上）。{n-1}→{n}点、m={m}、"
                     f"min f₄={Fraction(c,m)} で {h:,}→{j:,}類。F={witness(n,m,f,{4:c})}。")

    gaps = []
    for n, group in cells.items():
        if finished[n]:
            for m, cell in group.items():
                c, _, forced, f = cell.fourth()
                top, _, other = cell.low[0]
                if forced > top:
                    gaps.append((Fraction(forced-top, m), n, m, c, top, forced, f, other))
    if gaps:
        diff, n, m, c, top, forced, f, other = max(gaps)
        notes.append(f"二つの最小値が両立しない最大の差（完了した範囲）。{n}点 m={m} で "
                     f"min f₄={Fraction(c,m)} を保つ最小 f₁ は {Fraction(forced,m)} "
                     f"（F={witness(n,m,f,{1:forced,4:c})}）。同じ枠の min f₁ は "
                     f"{Fraction(top,m)}（F={witness(n,m,other,{1:top})}）、差 {diff}。")
    return "\n".join(table), list(errors.values()), notes
