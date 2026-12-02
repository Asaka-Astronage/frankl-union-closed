"""Representatives of the choices of one heaviest set in each cardinality."""
import itertools

def representatives(blocks, size):
    for counts in itertools.product(*(range(len(b) + 1) for b in blocks)):
        if sum(counts) != size:
            continue
        mask = sum(1 << i for b, k in zip(blocks, counts) for i in b[:k])
        refined = [part for b, k in zip(blocks, counts) for part in (b[:k], b[k:]) if part]
        yield mask, refined

def visit(blocks, reps):
    if len(reps) == 6:
        for a in reps[2:]:
            print((1 << 64)-1, (1 << 64)-2, a, *reps)
        return
    for mask, refined in representatives(blocks, len(reps)+1):
        visit(refined, [*reps, mask])

if __name__ == '__main__':
    visit([list(range(7))], [])
