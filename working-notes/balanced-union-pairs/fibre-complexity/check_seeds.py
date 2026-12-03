"""Which projected mixed outputs can repeated arm additions recover?"""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations, product
from pathlib import Path
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "atom-representatives"))
from check_fibres import bits, cells, census, closed_families, rows, six, submasks


def minima(f):
    return frozenset(x for x in f if not any(y != x and y & x == y for y in f))


def group_sizes(a, b, t, target):
    groups = defaultdict(lambda: defaultdict(set))
    for x, y in product(a,b):
        z = x | y
        groups[z&t][x&t,y&t].add(z)
    minimal = minima(target)
    max_needs = 0
    one_fails = best_fails = union_of_bests_fails = False
    for v,g in groups.items():
        needed = {z for z in minimal if z&t == v}
        if not needed:
            continue
        cover = list(g.values())
        best = [s for s in cover if len(s) == max(map(len,cover))]
        one_fails |= not any(needed <= s for s in cover)
        best_fails |= not any(needed <= s for s in best)
        union_of_bests_fails |= not needed <= set().union(*best)
        for k in range(1,len(needed)+1):
            if any(needed <= set().union(*ss) for ss in combinations(cover,k)):
                max_needs = max(max_needs,k)
                break
        else:
            raise AssertionError("minimal output has no pair of input traces")
    return one_fails, best_fails, union_of_bests_fails, max_needs


def register(out, flags, weight=1):
    one,best,all_best,k=flags
    out["cuts"]+=weight
    out["every single choice fails"]+=weight*one
    out["every largest choice fails"]+=weight*best
    out["combined largest choices fail"]+=weight*all_best
    out["maximum required classes"]=max(out["maximum required classes"],k)


def independent(n):
    full=(1<<n)-1
    fam=list(closed_families(n))
    out=Counter()
    exact=Counter()
    witness=None
    for a,b in product(fam,repeat=2):
        target={x|y for x,y in product(a,b)}
        for z in target:
            # Direct semigroup action, without using comparison in the inclusion order.
            reached={z}
            while True:
                step=reached|{w|x for w in reached for x in (*a,*b)}
                if step==reached:
                    break
                reached=step
            assert reached == {w for w in target if z&w==z}
            out["individual seed closures"]+=1
        fair=(len(a)==len(b) and all(sum(bool(x&i) for x in (*a,*b))==len(a)
                                          for i in bits(full)))
        for t in submasks(full):
            result=group_sizes(a,b,t,target)
            register(out,result)
            if fair:
                register(exact,result)
                if result[0] and witness is None:
                    witness=(a,b,t,sorted(minima(target)))
    print("arms",n,len(fam)**2,dict(out),"exact balance",dict(exact),"witness",witness,flush=True)


@cache
def compressed_cut(a,b,t):
    target={x|y for x,y in product(a,b)}
    return group_sizes(a,b,t,target)


def physical(n):
    full=(1<<n)-1
    if n==6:
        families=((tuple(rows(mask)),w) for mask,w,_ in six()
                  if all(2*sum(bool(x&i) for x in rows(mask))==mask.bit_count() for i in bits(full)))
    elif n==5:
        families=((tuple(rows(mask)),w) for mask,w,_ in census(n) if mask>>full)
    else:
        families=((f,1) for f in closed_families(n) if full in f)
    out=Counter()
    for f,w in families:
        out['families']+=w
        fair=[i for i in bits(full) if 2*sum(bool(x&i) for x in f)==len(f)]
        for x,y in combinations(fair,2):
            d,a,b,h=cells(f,x,y)
            if not a:
                continue
            out['tag pairs']+=w
            out['h<a']+=w*(len(h)<len(a))
            j={v|s for v,s in product(a,b)}
            assert j<=set(h) and all(z|r in h for z in h for r in (*a,*b))
            out['nonmixed H present']+=w*(len(j)<len(h))
            for t in submasks(full^x^y):
                register(out,compressed_cut(a,b,t),w)
    print("physical",n,dict(out),flush=True)


if __name__=="__main__":
    for n in (1,2,3):
        independent(n)
    for n in (2,3,4,5,6):
        physical(n)
