"""YZ prices, maximal-incidence deletion, and independent evaluation of (5.1)."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cache, reduce
from itertools import product
from operator import or_
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'yz_exterior_audit'))
from finite_exact import sig, ent
from dint import I, D

s, T, abar = F('.6112'), F('9.55'), F('.12875')
gamma = 2*s-1
theta = (F(1, 2)-s*s)/(s-s*s)-F('.014')
B, L = T-1+2*s*abar/gamma, gamma*T
weights = {2: F('.03'), 3: F('.97')}
sigma = abar*(1-gamma)/gamma


def bits(mask):
    return [1 << i for i in range(mask.bit_length()) if mask >> i & 1]


def masks(v):
    m = v
    while True:
        yield m
        if m == 0:
            break
        m = (m-1) & v


def support(rows):
    return reduce(or_, rows, 0)


def physical(rows, cap):
    members = set(rows)
    return (len(rows) >= 2 and len(members) == len(rows) and support(rows) != 0
            and all(sum(bool(x & b) for x in rows) <= cap*len(rows) for b in bits(support(rows)))
            and all(x | y in members for x in rows for y in rows))


@cache
def tier(law):
    m = sum(q*p for q,p in law)
    e = sum((I(p)*ent(q) for q,p in law), I(0))
    feature = sum((I(p)*(ent(F('.91')*q)/I('.91')-ent(q)+I(q)*I('.91').log())
                   for q,p in law), I(0)) / I(m) if m else I(0)
    for threshold in ('.295', '.350'):
        assert not e.lo <= D(threshold) <= e.hi
    if e.hi <= D('.295'):
        return 1
    if e.lo > D('.350'):
        return 0
    assert not feature.lo <= D('.158') <= feature.hi
    return 2 if feature.lo > D('.158') else 0


def paths(rows, first=False):
    """Yield (retained mask, deletion sequence of bit MASKS), testing at each complement."""
    U = support(rows)
    inc = {b: frozenset(x for x in rows if x & b) for b in bits(U)}
    classes = sorted({v for v in inc.values() if not any(v < z for z in inc.values())},
                     key=lambda v: min(b for b in inc if inc[b] == v))

    @cache
    def reading(cur, b):
        return tier(sig(rows, cur ^ b, b))

    def walk(cur, protected, stage, history):
        dominated = cur & ~protected
        choices = [b for b in bits(dominated or cur) if reading(cur, b) == stage]
        for b in choices:
            yield from walk(cur ^ b, protected, stage, history + (b,))
        if not choices and not dominated:
            if stage == 1:
                yield from walk(cur, protected, 2, history)
            else:
                yield cur, history

    for reps in product(*[[b for b in inc if inc[b] == v] for v in classes]):
        for path in walk(U, sum(reps), 1, ()):
            yield path
            if first:
                return


@cache
def ilog(q):
    return I(q).log()


def entropy(hist):
    n = sum(hist.values())
    return -sum((I(F(v,n))*ilog(F(v,n)) for v in hist.values() if v), I(0))


def joined(counts, k):
    """Integer counts for the OR of k independent draws from one finite table."""
    out = Counter({0: 1})
    for _ in range(k):
        nxt = Counter()
        for x,n in out.items():
            for y,m in counts.items():
                nxt[x|y] += n*m
        out = nxt
    return out


def expectation(counts, func):
    n = sum(counts.values())
    return sum((I(F(v,n))*func(x) for x,v in counts.items()), I(0))


def common(rows, V, k, cut=theta):
    fibres = Counter(x & V for x in rows)
    value = I(0)
    for mask in masks(V):
        prob = cut**mask.bit_count()*(1-cut)**(V^mask).bit_count()
        if not prob:
            continue
        groups = defaultdict(Counter)
        for x in rows:
            groups[x & mask][x & V] += 1
        for table in groups.values():
            value += I(prob*F(sum(table.values()),len(rows)))*expectation(
                joined(table,k), lambda x: ilog(fibres[x]))
    return value


def exterior(rows, V, deletion, *, omission=s, multiplier=T, menu=None, cut=theta, common_arity=2):
    """Separate direct (5.1) and signed-contrast evaluations, including conditional TC."""
    menu = weights if menu is None else menu
    assert all(w >= 0 for w in menu.values()) and sum(menu.values()) == 1
    a_mean = sum(w*F(1,2**j) for j,w in menu.items())
    g = 2*omission-1
    base = multiplier-1+2*omission*a_mean/g
    common_price = g*multiplier
    shift = a_mean*(1-g)/g
    n = len(rows)
    assert set(bits(support(rows)^V)) == set(deletion) and len(set(deletion))==len(deletion)
    fibres = Counter(x & V for x in rows)
    H_E = expectation(fibres, lambda x: ilog(fibres[x]))
    TC_X = sum((ent(F(sum(bool(x&b) for x in rows),n)) for b in bits(V)), I(0))-entropy(fibres)
    counts, receipt, G, full_union = Counter(), defaultdict(Counter), Counter(), Counter()
    for x,y in product(rows,repeat=2):
        K = ((x&y)&V,(x|y)&V)
        counts[K] += 1
        receipt[K,(x|y)&~V][x&V] += 1
        G[K[1]] += 1
        full_union[x|y] += 1
    TC_K = -entropy(counts)
    for b in bits(V):
        single = Counter()
        for (both,either),v in counts.items():
            single[bool(either&b)+bool(both&b)] += v
        TC_K += entropy(single)
    CG = expectation(G,lambda x: ilog(fibres[x]))
    CW = common(rows,V,common_arity,cut)
    LE, debit, Q, prior = I(0), I(0), I(0), V
    for b in reversed(deletion):
        law = sig(rows,prior,b)
        m = sum(q*p for q,p in law)
        e = sum(I(p)*ent(q) for q,p in law)
        u = sum(I(p*z)*ent(q*y) for q,p in law for y,z in law)
        LE += u
        debit += I(2*m)*e-u
        Q += I(2*(m-omission))*e
        prior |= b
    h_receipt = entropy({r:sum(v.values()) for r,v in receipt.items()})
    lam = h_receipt-entropy(counts)-LE
    i0 = entropy(full_union)-entropy(G)-h_receipt+entropy(counts)
    xi = CG-entropy(full_union)+entropy(G)
    direct = I(common_price)*CW-I(multiplier+shift)*(debit-Q)+I(a_mean)*Q+I(base)*(lam+i0+xi)
    contrast = I(base)*(CG-H_E)+I(common_price)*(CW-H_E)
    for j,w in menu.items():
        a = F(1,2**j)
        output = defaultdict(Counter)
        for (K,_),tab in receipt.items():
            size = sum(tab.values())
            for x,v in joined(tab,j).items():
                output[K][x] += F(v,size**(j-1))
        cj,tc = I(0),I(0)
        for K,tab in output.items():
            mass = F(counts[K],n*n)
            assert sum(tab.values()) == counts[K]
            cj += I(mass)*expectation(tab,lambda x:ilog(fibres[x]))
            tc += I(mass)*(sum((ent(sum((v for x,v in tab.items() if x&b),F(0))/counts[K])
                              for b in bits(V)),I(0))-entropy(tab))
        orientation = ent(a)/ilog(2)*(2*TC_X-TC_K)-tc
        direct += I(w)*(cj-I(1-a)*LE-I(a)*debit+orientation)
        contrast += I(w)*(cj-H_E+orientation)
    assert max(direct.lo,contrast.lo) <= min(direct.hi,contrast.hi)
    return direct, contrast


def marked_path(rows):
    return max(paths(rows), key=lambda path: path[1][:1] == (64,))


def marked(d):
    pool = sorted(range(32),key=lambda x:(x.bit_count(),x))
    return sorted(set(pool[-(31-d):]) | {32+i for i in pool[-(d-1):]} | {95} | {96+i for i in pool[-18:]})


def main():
    rows = (0,1,2,3,7)
    assert B == F(257363,27800) and theta == F(6011117,11603250)
    direct,contrast = exterior(rows,4,(1,2))
    coeff = B+L*(1-theta)+1-2*abar
    exact = -I(F(4,25)*coeff)*ilog(4)
    assert max(exact.lo,direct.lo,contrast.lo)<=min(exact.hi,direct.hi,contrast.hi)
    print('YZ parameters',B,L,theta,'singleton bracket',coeff,'multiplier of -ln4',F(4,25)*coeff)
    print('code 143 (5.1)',direct,'signed contrast',contrast,'closed form',exact)
    print('code 143 legal paths',list(paths(rows)),'admitted',physical(rows,F('.3888')))
    for d in (4,10,11,12):
        rows = marked(d)
        V,history = marked_path(rows)
        print('49 rows d',d,'counts',[sum(bool(x&b) for x in rows) for b in bits(127)],
              'V',V,'deleted masks',history,'YZ',exterior(rows,V,history)[0])
        assert not physical(rows,F('.4'))
    # Relaxed positive controls exercise every arity and the full receipt audit.
    import families
    for d in (4,10,11):
        rows = marked(d)
        V,history = marked_path(rows)
        families.audit(rows,7,V,tuple(b.bit_length()-1 for b in reversed(history)))
    for tag in ('identity B1 fibre substitution','inequality S2 total correlation cap',
                'inequality S4 joint stock with primal endpoint','inequality S10 literal stock',
                'inequality common fibre minus upper bound on all gates','inequality B2 single menu',
                'inequality 8.4 with endpoint and gate upper witnesses','identity S5 future chain',
                'inequality exterior sign on locally eligible sites'):
        print(tag, families.stats[tag][:2])

if __name__ == '__main__':
    main()
