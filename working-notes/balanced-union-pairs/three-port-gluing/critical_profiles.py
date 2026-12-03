"""All positive, nonzero-skew three-fair-bit profiles at the stated smoothness cutoff."""
from collections import defaultdict
from itertools import combinations, product

def profiles(bound):
    values=set()
    x=1
    while x<=bound:
        y=x
        while y<=bound:
            values.add(y)
            y*=3
        x*=2
    pairs=defaultdict(list)
    for lo,hi in combinations(sorted(values),2):
        pairs[hi-lo].append((lo,hi))
    for group in pairs.values():
        for slots in product(group,repeat=4):
            for step in (1,-1):
                c=[0]*8
                for u,pair in zip((1,2,4,7),slots):
                    c[7-u],c[u]=pair[::step]
                h,a=c[3]+c[7],c[1]+c[5]
                if a>1 and h**3<=a**2:
                    yield c

if __name__=='__main__':
    for c in profiles(4096):
        print(*c)
