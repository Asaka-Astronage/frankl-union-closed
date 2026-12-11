"""Deterministic search. A mask denotes one row or one generator."""
import argparse
import hashlib
import itertools as it
import json
import math
import random
from collections import Counter
from fractions import Fraction
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parent


def mask(points):
    return sum(1 << i for i in points)


def closure(gens):
    rows = {0}
    for g in sorted(set(gens)):
        rows.update([a | g for a in rows])
    return rows


def columns(rows, n):
    a = np.fromiter(rows, dtype=np.uint32, count=len(rows))
    return [int.from_bytes(np.packbits((a >> i) & 1, bitorder="little").tobytes(), "little")
            for i in range(n)]


def assess(rows, n):
    # Always include the empty row. Omitting it increases every integer score by 3.
    N = len(rows)
    dcols = columns(rows, n)
    d = [c.bit_count() for c in dcols]
    if min(d) == 0 or max(d) == N - 1:
        return
    leaders = [i for i, f in enumerate(d) if f == max(d)]
    if any(any(a and a.bit_count() < 3 and not (a >> i & 1) for a in rows) for i in leaders):
        return
    best = local = plain = -4 * N
    for i, j in it.combinations(range(n), 2):
        u = N - (dcols[i] | dcols[j]).bit_count()
        s = N - 4*u - 2*abs(d[i]-d[j])
        best = max(best, s)
        plain = max(plain, N - 4*u)
        if d[i] == max(d) or d[j] == max(d):
            local = max(local, s)
    return best, N, local, plain


class Log:
    def __init__(self):
        self.counts = {}
        self.witness = {}
        self.seen = {}

    def visit(self, kind, n, gens, name='', rows=None):
        key = f'{kind}/{n}'
        count = self.counts.setdefault(key, Counter())
        count['proposed'] += 1
        rows = closure(gens) if rows is None else rows
        ans = assess(rows, n)
        if ans is None:
            return
        s, N, local, plain = ans
        count['eligible'] += 1
        count['zero'] += s == 0
        count['negative'] += s < 0
        count['negative_leader'] += local < 0
        signature = hashlib.blake2b(np.array(sorted(rows),dtype='<u4').tobytes(),digest_size=16).digest()
        self.seen.setdefault(key,set()).add(signature)
        w = dict(name=name,gens=list(gens),N=N,S=s,leader=local,plain=plain)
        for mode, value in [('best',s),('leader',local)]:
            k = key+'/'+mode
            old = self.witness.get(k)
            if old is None or value*old['N'] < old['S' if mode=='best' else 'leader']*N:
                self.witness[k] = w
        if s < 0:
            (ROOT/f'negative_{n}_{signature.hex()}.json').write_text(json.dumps(w))
        return s/N

    def save(self, kind):
        for k, v in self.seen.items():
            self.counts[k]['distinct_labelled'] = len(v)
        (ROOT/f'{kind}.json').write_text(json.dumps(dict(counts=self.counts,witness=self.witness),indent=1)+'\n')


def randrow(r,n,k):
    return mask(r.sample(range(n), k))


def orbit(n, g):
    full=(1<<n)-1
    return sorted({((g<<i)|(g>>(n-i)))&full for i in range(n)})


def algebra(L):
    rng=random.Random(43122)
    for n in range(7,21):
        for k in (3,4):
            seen=set()
            for t in it.combinations(range(1,n),k-1):
                o=orbit(n,1|mask(t))
                if o[0] in seen:
                    continue
                seen.add(o[0])
                L.visit('orbit',n,o,f'cyclic {k}')
                if len(o)>3:
                    L.visit('broken_orbit',n,rng.sample(o,len(o)-2),f'delete two/{k}')
        for j in range(260):
            k=rng.choice(range(3,min(8,n-1)+1))
            gen={randrow(rng,n,k) for _ in range(rng.randrange(4,19))}
            L.visit('uniform',n,sorted(gen),f'k={k}')
        for j in range(400):
            gen={randrow(rng,n-1,rng.randrange(3,min(n-1,7)+1))<<1 for _ in range(rng.randrange(2,8))}
            gen.update(1|(randrow(rng,n-1,rng.randrange(0,min(6,n-1)+1))<<1) for _ in range(rng.randrange(3,12)))
            L.visit('layers',n,sorted(gen),'pivot 0')
        print('algebra',n,flush=True)
    for q in (2,3):
        pts=[a for a in it.product(range(q),repeat=3) if any(a) and next(x for x in a if x)==1]
        lines=[mask(i for i,p in enumerate(pts) if sum(x*y for x,y in zip(p,v))%q==0) for v in pts]
        L.visit('projective',len(pts),lines,f'PG(2,{q})')
    for n in (7,9,13,15,19):
        if n in (7,15):
            blocks={mask([i-1,j-1,(i^j)-1]) for i,j in it.combinations(range(1,n+1),2)}
        elif n==9:
            blocks=set()
            for i,j in it.combinations(range(9),2):
                blocks.add(mask([i,j,3*((-(i//3)-(j//3))%3)+((-i-j)%3)]))
        else:
            diffs=[(0,1,4),(0,2,7)] if n==13 else [(0,1,5),(0,2,8),(0,3,10)]
            blocks=set().union(*(orbit(n,mask(t)) for t in diffs))
        assert all(sum((a&b)==b for a in blocks)==1 for b in map(mask,it.combinations(range(n),2)))
        L.visit('Steiner',n,sorted(blocks),'STS')
        for _ in range(50):
            L.visit('partial_STS',n,rng.sample(sorted(blocks),rng.randint(4,len(blocks)-1)))
    for v,k in [(5,2),(6,2),(6,3)]:
        pts=list(it.combinations(range(v),k))
        for relation in ('Kneser','Johnson'):
            blocks=[mask(j for j,b in enumerate(pts) if len(set(a)&set(b))==(0 if relation=='Kneser' else k-1)) for a in pts]
            if min(g.bit_count() for g in blocks)>=3:
                L.visit(relation,len(pts),blocks,f'{relation}({v},{k})')
    L.save('algebra')


def anneal(L):
    rng=random.Random(885031)
    for n in range(7,17):
        for restart in range(30):
            def fresh():
                if restart%3==1 and rng.random()<.65:
                    return 1|(randrow(rng,n-1,rng.randrange(0,min(6,n-1)+1))<<1)
                return randrow(rng,n,rng.randint(3,min(n-1,8)))
            full=(1<<n)-1
            while True:
                if restart%3==2:
                    # Blow up the six-row sharp family to three nonempty blocks.
                    perm=rng.sample(range(n),n)
                    a,b,c=mask(perm[:3]),mask(perm[3:6]),mask(perm[6:])
                    g={a,b,a|c}
                else:
                    g={fresh() for _ in range(rng.randint(5,14))}
                cur=L.visit('anneal',n,sorted(g),'start')
                if cur is not None: break
            for t in range(220):
                h=set(g)
                op=rng.randrange(6)
                a=rng.choice(sorted(h))
                if op==0 and len(h)>2: h.remove(a)
                elif op==1 and len(h)<24: h.add(fresh())
                elif op==2:
                    h.remove(a)
                    h.add(fresh())
                elif op==3:
                    h.remove(a)
                    h.add(a^(1<<rng.randrange(n)))
                elif op==4:
                    h.add(a&(full^(1<<rng.randrange(n))))
                else:
                    h.remove(a)
                    h.add(a|1<<rng.randrange(n))
                h.discard(0)
                val=L.visit('anneal',n,sorted(h),f'restart {restart} step {t}')
                temp=.038*(.018**(t/220))
                if val is not None and (val<=cur or rng.random()<math.exp((cur-val)/temp)):
                    g,cur=h,val
        print('anneal',n,flush=True)
        L.save('anneal')


def wang(L):
    # One extension from a single old point. Prefix a tag to a chosen generator class.
    for r in (2,3,4):
        for t in (1,2,3):
            for sizes in it.combinations_with_replacement(range(1,8),r):
                n=r*t+sum(sizes)
                if n>20 or n<6: continue
                Y=[mask(range(j*t,(j+1)*t)) for j in range(r)]
                old=sum(Y)
                start=r*t
                X=[]
                for s in sizes:
                    X.append(mask(range(start,start+s)))
                    start+=s
                for twist in ('raw','old_above','new_above','one_above','one_below'):
                    tagged=twist!='raw'
                    dim=n+tagged
                    if not 7<=dim<=20: continue
                    tag=1<<n
                    gen={old|(tag if twist=='old_above' else 0)}
                    for j,(x,y) in enumerate(zip(X,Y)):
                        base=x|(tag if (twist=='new_above' or (twist=='one_above' and j==0) or (twist=='one_below' and j!=0)) else 0)
                        gen.add(base)
                        free=(sum(X)^x)|y
                        gen.update(base|(1<<i) for i in range(n) if free>>i&1)
                    kind='wang_equal' if all(s==2*t for s in sizes) else 'wang_asymmetric'
                    L.visit(kind,dim,sorted(gen),f'r={r},t={t},s={sizes},{twist}')
        print('Wang',r,flush=True)
        L.save('wang')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('mode',choices=['algebra','anneal','wang'])
    args=parser.parse_args()
    globals()[args.mode](Log())
