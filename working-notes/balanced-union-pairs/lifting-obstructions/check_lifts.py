"""Exhaust eligible binary columns on small pairs and check the 00 and 11 obstructions."""
from collections import Counter, defaultdict
from itertools import product


def families(n):
    for mask in range(1,1<<(1<<n)):
        f=tuple(x for x in range(1<<n) if mask>>x & 1)
        if all(x|y in f for x in f for y in f): yield f


def homs(f):
    maps=[]
    for m in range(1<<len(f)):
        value={x:m>>k&1 for k,x in enumerate(f)}
        if all(value[x|y]==(value[x]|value[y]) for x in f for y in f):
            maps.append(value)
    return maps


def check(n):
    groups=defaultdict(list)
    maps={}
    for f in families(n):
        maps[f]=homs(f)
        groups[len(f),tuple(sum(x>>j&1 for x in f) for j in range(n))].append(f)
    counts=Counter()
    for (a,degree), seq in list(groups.items()):
        if a<2: continue
        for A,B in product(seq,groups.get((a,tuple(a-d for d in degree)),[])):
            counts['pairs']+=1
            c={z for z in range(1<<n) if all(z|x in A for x in A) and all(z|y in B for y in B)}
            J={x|y for x in A for y in B}
            counts['stabilizer larger than mixed image']+=len(c)>len(J)
            counts['equal sizes']+=len(c)==len(J)
            copies={tuple(x>>j&1 for x in A+B) for j in range(n)}
            copies.update(((0,)*a+(1,)*a,(1,)*a+(0,)*a))
            for alpha,beta in product(maps[A],maps[B]):
                if sum(alpha.values())+sum(beta.values())!=a:continue
                counts['fair columns']+=1
                lifted={(x|y,alpha[x]|beta[y]) for x in A for y in B}
                is_copy=tuple(alpha.values())+tuple(beta.values()) in copies
                assert (len(lifted)==len(J))==is_copy
                counts['split columns']+=not is_copy
                if not is_copy:
                    x0=0
                    for x in A:
                        if not alpha[x]: x0 |= x
                    y0=0
                    for y in B:
                        if not beta[y]: y0 |= y
                    assert (x0|y0,0) in lifted and (x0|y0,1) in lifted
                # If a projected 00 row can be used, it has at most one lift.
                for z in c:
                    good=[v for v in (0,1) if all(alpha[x|z]==(v|alpha[x]) for x in A)
                          and all(beta[y|z]==(v|beta[y]) for y in B)]
                    assert len(good)<=1
                    counts['tested 00 masks and columns']+=1
    print('binary pairs',n,dict(counts))


if __name__=='__main__':
    for n in range(1,4):check(n)
