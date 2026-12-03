"""Exhaust the coatom-to-top collision bound for exact-type upper closures."""
from collections import Counter
from itertools import product
from math import comb


def compositions(total, parts):
    if parts == 1:
        if total >= 1:
            yield (total,)
        return
    for x in range(1, total-parts+2):
        for tail in compositions(total-x, parts-1):
            yield (x,)+tail


def check_types(n, b, stats):
    top = (1 << n)-1
    mandatory = {top} | {top ^ (1 << i) for i in range(n)}
    optional = sorted(set(range(1 << n))-mandatory)
    for flags in product((False,True), repeat=len(optional)):
        alphabet = sorted(mandatory | {x for x,flag in zip(optional,flags) if flag})
        if any(x|y not in alphabet for x,y in product(alphabet,repeat=2)):
            continue
        words = list(product(alphabet,repeat=b))
        if len(alphabet) > b:
            continue
        for profile in compositions(b,len(alphabet)):
            base = [x for x in words if tuple(x.count(i) for i in alphabet)==profile]
            core = set(base)
            for _ in range(b):
                core.update({w[:f]+(letter,)+w[f+1:]
                             for w in core for f in range(b) for letter in alphabet if w[f]|letter==letter})
            physical = [sum(v << (f*n) for f,v in enumerate(w)) for w in core]
            for keep in range(1 << (b*n)):
                lost = [set(f for f in range(b) if not keep & (1 << (f*n+i))) for i in range(n)]
                i = max(range(n),key=lambda i:len(lost[i]))
                t = len(lost[i])
                if not t:
                    continue
                co = top^(1 << i)
                projected = Counter(x & keep for x in physical)
                rhs = 0
                for x in physical:
                    k = sum(((x >> (f*n)) & top)==co for f in lost[i])
                    assert projected[x & keep] >= 1 << k
                    rhs += 1 << (t-k)
                assert len(projected)*(1 << t) <= rhs
                # Average over permutations, conditional on a type, of the
                # chance that all randomly tested positions avoid the coatom.
                for count in {w.count(co) for w in core}:
                    summed = sum(comb(count,k)*comb(b-count,t-k)*2**(t-k)
                                 for k in range(t+1))
                    assert summed*(b**t) <= comb(b,t)*(2*b-count)**t
                stats['projections'] += 1
                stats['proper support contraction'] += len(projected)<len(core)
            stats['alphabet/type choices'] += 1


def low_duplicates():
    # Fair three-point transversal. All three private bits have frequency 9/10.
    f = set()
    for visible in range(1,8):
        f.add(visible | 56)
        if visible.bit_count()==1:
            f.add(visible | (56 ^ (visible << 3)))
    assert all(x|y in f for x,y in product(f,repeat=2))
    assert [sum(bool(x & (1<<i)) for x in f) for i in range(6)]==[5,5,5,9,9,9]
    D,A,B,H = [[x for x in f if x & 3 == tag] for tag in range(4)]
    assert len(D)==len(H)==2 and len(A)==len(B)==3
    for keep_hidden in range(8):
        keep = 4 | (keep_hidden << 3)
        arms = [Counter(x & keep for x in arm) for arm in (A,B)]
        lhs = sum(1 if x&4 else -1 for arm in arms for x in arm)
        lo = sum(n-1 for arm in arms for x,n in arm.items() if not x&4)
        hi = sum(n-1 for arm in arms for x,n in arm.items() if x&4)
        assert lhs==lo-hi-2*sum(bool(x & 4) for x in H)
        if not keep_hidden:
            assert lhs==0 and lo==2 and hi==0
    print('six physical points, ten rows', sorted(f),'degrees',[5,5,5,9,9,9],
          'both visible arms {0,1}, low excess 2, high excess 0, refinements 8')


if __name__=='__main__':
    stats = Counter()
    for n in range(1,4):
        for b in range(1,7//n+1):
            check_types(n,b,stats)
    print('all top/coatom alphabets and positive types; up to seven physical bits',dict(stats))
    # Two logical bits, each coatom occurs in the type. Higher frame count
    # is used separately to test multiple erased frames of the same type.
    stats = Counter()
    check_types(2,4,stats)
    print('eight physical bits',dict(stats))
    low_duplicates()
