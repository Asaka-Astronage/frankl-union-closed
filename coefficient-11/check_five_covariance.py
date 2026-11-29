"""Exact enumeration for the five-point finite correction."""

def check_five():
    top = 31
    included = [top]
    present = [False] * 32
    present[top] = True
    sizes = [mask.bit_count() for mask in range(32)]
    cost = [37 * size * (size - 1) - 68 * size for size in sizes]
    loss = [9 - 17 * (mask & 1) for mask in range(32)]
    counts = [0, 0]

    def visit(mask, slack, deficit):
        if mask < 0:
            counts[0] += 1
            assert slack >= 0
            if slack:
                assert 7 * deficit <= 16 * slack
            else:
                counts[1] += 1
            return
        visit(mask - 1, slack, deficit)
        if all(present[mask | other] for other in included):
            included.append(mask)
            present[mask] = True
            visit(mask - 1, slack + cost[mask], deficit + loss[mask])
            present[mask] = False
            included.pop()

    visit(30, cost[top], loss[top])
    assert counts == [2747402, 10]

check_five()
print("2,747,402 union-closed layers; 10 equality layers; all finite inequalities verified.")
