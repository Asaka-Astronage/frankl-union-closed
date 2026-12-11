"""Generate all order types by adjoining a maximal element, independently encode by linear extensions."""
import json
from pathlib import Path

def canonical(order):
    n = len(order)
    above = [tuple(j for j in range(n) if order[j] & (1 << i)) for i in range(n)]
    def extend(prefix, remaining, chosen):
        if not remaining:
            return ()
        eligible = [i for i in remaining if not order[i] & ~chosen]
        code = {i: sum(1 << j for j, x in enumerate(prefix) if order[i] & (1 << x)) for i in eligible}
        least = min(code.values())
        tied = {}
        for i in eligible:
            if code[i] == least:
                tied[above[i]] = i   # same predecessors and successors, a transposition
        return (least,) + min(extend(prefix+(i,), remaining-{i}, chosen | (1 << i)) for i in tied.values())
    return extend((), set(range(n)), 0)

def main():
    level = {()}
    sizes = []
    for n in range(1,9):
        candidates = set()
        for p in level:
            for lower in range(1 << (n-1)):
                if all(not lower >> i & 1 or not d & ~lower for i,d in enumerate(p)):
                    candidates.add(canonical(p+(lower,)))
        level = candidates
        sizes.append(len(level))
        Path(f'orders{n}.txt').write_text(''.join(' '.join(map(str,p))+'\n' for p in sorted(level)))
    print(json.dumps(sizes))
if __name__ == '__main__':
    main()
