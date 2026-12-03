"""2-INJ test: exists x,y (x=y allowed) and an injection phi: {A in F: x,y notin A} -> {B in F: x,y in B}
with A subset of B (proper automatically).  By Hall this is the half-integral case p=(e_x+e_y)/2 of the
Estereg/(b) certificate.  Families are sets of bitmasks."""
import itertools, random, sys

def closure(gens):
    F = set(gens)
    changed = True
    while changed:
        changed = False
        L = list(F)
        for a in L:
            for b in L:
                c = a | b
                if c not in F:
                    F.add(c); changed = True
    return F

def max_matching(N, P):
    # N -> P, edge if a subset of b
    adj = [[j for j, b in enumerate(P) if a & b == a] for a in N]
    matchP = [-1] * len(P)
    def aug(i, seen):
        for j in adj[i]:
            if not seen[j]:
                seen[j] = True
                if matchP[j] < 0 or aug(matchP[j], seen):
                    matchP[j] = i
                    return True
        return False
    r = 0
    for i in range(len(N)):
        if aug(i, [False] * len(P)):
            r += 1
    return r

def pair_ok(F, x, y):
    mask = (1 << x) | (1 << y)
    N = [a for a in F if a & mask == 0]
    P = [a for a in F if a & mask == mask]
    if len(P) < len(N):
        return False, len(P) - len(N)
    r = max_matching(N, P)
    return r == len(N), r - len(N)

def support(F):
    s = 0
    for a in F: s |= a
    return [i for i in range(s.bit_length()) if s >> i & 1]

def analyse(F):
    """returns (#single points ok, #pairs ok (x<y), best deficiency)"""
    pts = support(F)
    singles = sum(pair_ok(F, x, x)[0] for x in pts)
    pairs = 0; best = -10**9
    for x, y in itertools.combinations(pts, 2):
        ok, d = pair_ok(F, x, y)
        pairs += ok; best = max(best, d)
    for x in pts:
        best = max(best, pair_ok(F, x, x)[1])
    return singles, pairs, best

def holds(F):
    pts = support(F)
    for x in pts:
        if pair_ok(F, x, x)[0]: return True
    for x, y in itertools.combinations(pts, 2):
        if pair_ok(F, x, y)[0]: return True
    return False

def from_strings(ss):
    return set(sum(1 << (ord(c) - 97) for c in s) for s in ss)

if __name__ == "__main__":
    pent = from_strings("bc ad cd acd bcd abcd ae be abe bce abce ade abde acde bcde abcde".split())
    print("pentagon16", analyse(pent))
    g5 = from_strings("b fh ach bfh efh bdeg abch acdh acfh befh abdeg bdefg abcdh abcfh acdfh acefh abcdeg abdefg abcdfh abcefh acdefh bdefgh abcdefg abcdefh abcdegh abdefgh abcdefgh".split())
    print("grave5_8pt27", analyse(g5))
    # doubled pentagon (each point -> two twins)
    dbl = set()
    for a in pent:
        b = 0
        for i in range(5):
            if a >> i & 1: b |= 3 << (2 * i)
        dbl.add(b)
    print("doubled pentagon", analyse(dbl))
    # product of two pentagons
    prod = set(a | (b << 5) for a in pent for b in pent)
    print("pentagon x pentagon", analyse(prod))
