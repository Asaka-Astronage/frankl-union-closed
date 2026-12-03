"""Independent certificates for b=10 and for the matching finite families."""
from fractions import Fraction
from itertools import combinations_with_replacement
from bounds import degrees, reimer


def relaxed_profile(s, axes, candidates):
    """Forget which column sizes each point uses, retaining only its support size."""
    b = 10
    m = len(axes)
    full = axes.count(s)
    reserve = max(0, b-s-full)
    rows = (1 << s)-1+sum((1 << k)-1 for k in axes)+reserve
    load = s*((1 << (s-1))+reserve)+sum(k*(1 << (k-1)) for k in axes if k)
    costs = [1 << (k-1) for k in axes if 0<k<s]
    minimum = [(1+full)*(1 << (s-1))+reserve]
    maximum = minimum.copy()
    for cheap, expensive in zip(costs, reversed(costs)):
        minimum.append(minimum[-1]+cheap)
        maximum.append(maximum[-1]+expensive)
    target = sum(axes)
    for d in candidates:
        size = 43*d//10+1
        budget, need = s*d-load, size-32-rows
        if budget<max(0,need):
            continue
        harris = (d << m)//((1 << m)+max(0,size-32-d))
        options = []
        for extra, (lo, hi) in enumerate(zip(minimum, maximum)):
            p = extra+full
            cap = min(1 << p, harris)-1-p
            upper = min(cap, d-lo)
            if upper>=0 and budget-max(0,d-hi-cap)>=need:
                options.append((p,upper))
        required = 2*need-budget
        if not options or s*max(u for _,u in options)<required:
            continue
        best = {0:0}
        for _ in range(s):
            previous, best = best, {}
            for used, total in previous.items():
                for p, upper in options:
                    if used+p<=target:
                        best[used+p]=max(best.get(used+p,-1), total+upper)
        if target in best and best[target]>=required:
            return True
    return False


def check_ten():
    for s in (5,6,7):
        candidates = degrees(10,s)
        assert not any(relaxed_profile(s,axes,candidates)
                       for axes in combinations_with_replacement(range(s+1),15-s))


def witness(b,c):
    head = (1 << 5)-1
    rows = list(range(head+1))
    rows += [head | (t << 5) for t in range(1,1 << c)]
    rows += [(1 << (5+j))-1 for j in range(c+1,b+1)]
    family = set(rows)
    assert len(rows)==len(family)
    assert all((x|y) in family for x in family for y in family)
    columns = [tuple((x >> i)&1 for x in rows) for i in range(5+b)]
    assert all(map(any,columns)) and max(rows)==(1 << (5+b))-1
    assert len(set(columns))==len(columns)
    d = sorted(map(sum,columns),reverse=True)[5]
    value = Fraction(d,len(rows))
    threshold = Fraction(b,33+b)
    if c==2:
        assert value==threshold
    else:
        assert b==17 and (len(rows),d)==(53,18) and value<threshold
    return b,len(columns),len(rows),d,value,threshold


def check_partial_top():
    # b=12, all J are S. This is the first surviving state in the stride-20000 test.
    s, r, d = 5, 7, 615
    varieties = [{0,1,3}]*4 + [{0,2,3}]
    generated = [{0}]
    for trace in range(1,1 << s):
        i = (trace & -trace).bit_length()-1
        generated.append({x|y for x in varieties[i] for y in generated[trace & (trace-1)]})
    generated[-1].add(3)
    remaining = r-2
    p = sum(map(len,generated))+remaining*((1 << s)-1)
    low_load = sum(t.bit_count()*len(masks)+sum(x.bit_count() for x in masks)
                   for t,masks in enumerate(generated))
    low_load += remaining*s*(1 << (s-1))+remaining*(remaining+1)//2
    other = (33+12)*d//12+1-p
    assert (p,low_load,reimer(p,1),reimer(other,31),12*d)==(264,810,1062,6173,7380)


if __name__=='__main__':
    check_ten()
    check_partial_top()
    print('b\tsupport\trows\td\tfrequency\tchain')
    for b,c in ((9,2),(10,2),(11,2),(17,3)):
        print(*witness(b,c),sep='\t')
