"""Four W points, eight lower cube points, and disjoint upper tag blocks."""
from kalai24 import subsets

def rows():
    W, B = 15, 255
    low = {W | (b << 4) for b in subsets(B)}
    coats = {W}
    for i in range(4):
        p = W ^ (1 << i)
        coats.add(p)
        hole = (1 << i) | (1 << (i+4))
        low.update(p | (b << 4) for b in subsets(B ^ hole))
    # The first mode omits a lower cube point. All other omissions
    # use disjoint, upper-only coordinates.
    widths = [6, 11, 11]
    start = 12
    missing = [1 << 7]
    for d in widths:
        missing.append(((1 << d)-1) << start)
        start += d
    upper_base = ((1 << start)-1) ^ W
    high = {upper_base | s for s in range(16)}
    for miss, hole in zip(missing, (6,8,1,1)):
        choices = coats | {s for s in range(16) if not s & hole}
        high.update((upper_base ^ miss) | s for s in choices)
    return low | high

if __name__ == '__main__':
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--trim',action='store_true',help='delete six rows to obtain the 567-member family')
    args=parser.parse_args()
    family=rows()
    if args.trim:
        removed={7,142,267,1037,536870898,1098975018992}
        assert removed<=family
        family-=removed
    for s in sorted(family):
        print(s)
