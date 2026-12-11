"""Deterministic finite-family tests. Run inside the requested directory."""
import hashlib
import itertools as it
import json
import math
import random
import runpy
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from pathlib import Path

import numpy as np

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
SEED = 70303851


def closure(gens, empty=False):
    rows = {0}
    for g in gens:
        rows.update([a | g for a in rows])
    if not empty:
        rows.discard(0)
    return rows


def basis(rows, hinted=None):
    result = []
    for j in sorted(set(rows if hinted is None else hinted) - {0}, key=lambda x: (x.bit_count(), x)):
        union = 0
        for k in result:
            if k & j == k:
                union |= k
                if union == j:
                    break
        if union != j:
            result.append(j)
    return result


def compact(rows):
    top = max(rows, default=0)
    bits = [1 << i for i in range(top.bit_length()) if top >> i & 1]
    if top != (1 << len(bits)) - 1:
        rows = {sum(1 << i for i, b in enumerate(bits) if a & b) for a in rows}
    return rows


def columns(rows, n):
    # A row-index bitset per coordinate, plus the upper endpoints of its internal edges.
    arr = np.array(rows, dtype=np.int32 if n<31 else np.int64)
    def pack(bools):
        return int.from_bytes(np.packbits(bools, bitorder='little').tobytes(), 'little')
    bits, edges = [], []
    for i in range(n):
        b = 1 << i
        present = (arr & b) != 0
        low = arr & ~b
        pos = np.searchsorted(arr, low)
        bits.append(pack(present))
        edges.append(pack(present & (arr[pos] == low)))
    return bits, edges


@lru_cache(4096)
def logcost(N):
    # ceil(N log2 N). Test the sign of S1 without floating point.
    return (N**N-1).bit_length()


def measure(family, hinted=None):
    rows = sorted(family)
    N = len(rows)
    n = rows[-1].bit_length() if N else 0
    if not n:
        return {}, []
    assert rows[-1] == (1 << n)-1
    J = basis(rows, hinted)
    F = (1 << N)-1
    bits, edges = columns(rows, n)
    present = [v.bit_count() for v in bits]
    absent = [F ^ v for v in bits]
    E = [v.bit_count() for v in edges]
    has0 = int(rows[0] == 0)
    positive = F ^ has0
    stats = {}
    ideals = []
    gaps = []
    for j in J:
        up, avoid = F, F
        for i in range(n):
            if j >> i & 1:
                up &= bits[i]
                avoid &= absent[i]
        ideals.append(up)
        gaps.append(up.bit_count()-avoid.bit_count())
    stats['C1'] = Q(min(gaps), N)

    pairs = [(i,j,absent[i] & absent[j]) for i,j in it.combinations(range(n), 2)]
    if n >= 2 and all(v & positive for v in absent):
        stats['P2'] = Q(N-4*min(v.bit_count() for i,j,v in pairs), 4*N)
        # Require both P2 and nonpositive avoidance covariance for the same pair.
        stats['C2'] = Q(max(min(N*(N-4*v.bit_count()),
                                  4*((N-present[i])*(N-present[j])-N*v.bit_count()))
                              for i,j,v in pairs), 4*N*N)
        stats['weighted'] = Q(max(N-4*v.bit_count()-2*abs(present[i]-present[j])
                                  for i,j,v in pairs), 4*N)
        stats['C5'] = Q(2*max((a^b).bit_count() for a,b in it.combinations(ideals,2))-N,2*N)
    if n >= 3:
        triples = [(v & absent[k]) for i,j,v in pairs for k in range(j+1,n)]
        if all(v & positive for i,j,v in pairs):
            stats['P3'] = Q(N-8*min(v.bit_count() for v in triples),8*N)
        # Coordinates whose every occurrence meets T. Empty-fibre convention K_T=U.
        tsum = sum(n if not (v & positive) else sum(not (v & b) for b in bits) for v in triples)
        r = N-has0
        minsize = min(a.bit_count() for a in rows if a)
        width2 = max(0, n-2*minsize)
        stats['C3'] = 3+width2+Q(n*max(0,2*max(present)-r),r)-Q(tsum,len(triples))

    C = sum(present)+sum(E)
    stats['S1'] = (C, N)
    k = N.bit_length()-1
    stats['sharp'] = Q(C-N*(k+2)+(1<<(k+1)),N)
    assert (C >= logcost(N)) == (C/N-math.log2(N) >= -1e-11)
    if N >= 2:
        def split(i):
            b = present[i]
            a = N-b
            return (b+E[i], a, b)
        # Constants present everywhere are legitimate splits. Inactive coordinates were removed.
        stats['C4'] = max(map(split, range(n)), key=lambda s: value('C4',s))
    if n >= 2:
        best = min(Q(max(present[j]-(bits[j]&edges[i]).bit_count() for j in range(n) if j!=i),
                     N-E[i]) for i in range(n))
        stats['C6'] = Q(max(present),N)-best
    return stats, J


def value(key, x):
    if key=='S1':
        c,n = x
        return c/n-math.log2(n)
    if key=='C4':
        c,a,b = x
        n = a+b
        return (c+sum(v*math.log2(v/n) for v in (a,b) if v))/n
    return float(x)


def negative(k,x):
    if k=='S1':
        return x[0] < logcost(x[1])
    if k=='C4':
        c,a,b=x
        # Almost all comparisons are far from zero. Use integer arithmetic for every sign.
        return (a**a*b**b << c) < (a+b)**(a+b)
    return x < 0


def encode(x):
    return str(x) if isinstance(x,Q) else list(x)


def generators(rng,n,style):
    full=(1<<n)-1
    if style==0:
        return [rng.randint(1,full) for _ in range(rng.randint(3,14))]
    if style==1:
        return [sum(1<<i for i in rng.sample(range(n),rng.randint(1,min(n,3))))
                for _ in range(rng.randint(3,12))]
    if style==2:
        block=rng.randint(1,full-1)
        return [(rng.choice([block,full^block]) ^ (1<<rng.randrange(n))) or full
                for _ in range(rng.randint(3,12))]
    if style==3:
        base=rng.randint(1,full-1)
        return [((base<<i)|(base>>(n-i))) & full for i in range(n) if rng.random()<0.84]
    if style==4:
        # Cube with a small random deletion of singleton generators, plus substitute pairs.
        return [(1<<i) | (0 if rng.random()<0.6 else 1<<rng.randrange(n)) for i in range(n)]
    if style==5:
        perm=rng.sample(range(n),n)
        return [sum(1<<k for k in perm[:i]) for i in range(1,n+1) if rng.random()<0.85]
    return [sum(1<<i for i in rng.sample(range(n),n//2)) for _ in range(rng.randint(2,10))]


def exhaustive(n):
    for code in range(1<<(1<<n)):
        rows={a for a in range(1<<n) if code>>a & 1}
        if all((a|b) in rows for a,b in it.combinations(rows,2)):
            yield rows


def zoo():
    kit=runpy.run_path(str(OUT/'named_families.py'))
    kalai=runpy.run_path(str(ROOT/'research-notes-2026-11-29/kalai24.py'))
    upward={sum(1<<(ord(c)-97) for c in w) for w in
            'bc ad cd acd bcd abcd ae be abe bce abce ade abde acde bcde abcde'.split()}
    yield 'upward16',upward
    pent,_=kit['pentagon']()
    yield 'doubledC5',{sum(3<<(2*i) for i in range(5) if a>>i&1) for a in pent}
    yield 'eight27',kit['eight27']()[0]
    yield 'Z11_343',kit['z11_343']()[0]
    yield 'Hstar111',{0}|{s for s in range(1,256) if s & 7
        and (not s&2 or s&8 or s&240==240)
        and (not s&4 or s&48==48 or s&192==192)}
    yield 'Kalai3205',kalai['family']()
    # Fano points are the seven nonzero vectors in F_2^3.
    lines={sum(1<<(v-1) for v in {i,j,i^j}) for i,j in it.combinations(range(1,8),2)}
    yield 'FanoLineUnions',closure(lines,True)
    yield 'FanoFlatsDual',{127^s for s in ({0,127}|{1<<i for i in range(7)}|lines)}
    # All subspaces of F2^4, represented by their complements on the 15 nonzero vectors.
    subs={frozenset([0])}
    for v in range(1,16):
        subs.update([s|{w^v for w in s} for s in subs])
    yield 'F2_4_dual',{32767^sum(1<<(w-1) for w in s if w) for s in subs}
    # PG(2,3): 13 projective points and 13 lines from orthogonality.
    pts=[v for v in it.product(range(3),repeat=3) if next((i for i in v if i),0)==1]
    lines={sum(1<<i for i,p in enumerate(pts) if sum(x*y for x,y in zip(p,v))%3==0) for v in pts}
    yield 'PG23_lineUnions',closure(lines,True)
    for n in range(6,15):
        full=(1<<n)-1
        yield f'cubeMinusSingleton{n}',set(range(full+1))-{1}
        yield f'upperPairs{n}',{0}|{a for a in range(full+1) if a.bit_count()>=2}
        yield f'upperCo3_{n}',{0}|{a for a in range(full+1) if a.bit_count()>=n-3}
        half=(1<<(n//2))-1
        yield f'twoBlocks{n}',{half,full^half,full}


class Log:
    def __init__(self):
        self.count=defaultdict(Counter)
        self.bad=defaultdict(Counter)
        self.minima=defaultdict(dict)
        self.small={}
        self.named={}
        self.seen=defaultdict(set)
        self.dims=defaultdict(Counter)
        self.focus={}
        self.balance=Counter()

    def record(self,group,rows,hinted=None,name=None,objective=None):
        rowlist=sorted(rows)
        n=max(rows,default=0).bit_length()
        stats,J=measure(rows,hinted)
        if group in ('random','anneal'):
            h=hashlib.blake2b(np.array(rowlist,dtype='<u2').tobytes(),digest_size=16).hexdigest()
            self.seen[group].add(h)
        self.dims[group][n]+=1
        self.count[group]['families']+=1
        if n>=3:
            positive=[a for a in rows if a]
            if all(2*sum(a>>i&1 for a in positive)<=len(positive) for i in range(n)):
                self.balance[group]+=1
        def cert():
            return dict(n=n,N=len(rows),gens=J,empty=0 in rows,name=name)
        for k,x in stats.items():
            self.count[group][k]+=1
            v=value(k,x)
            bad=negative(k,x)
            if bad:
                self.bad[group][k]+=1
                if k not in self.small or (len(rows),n)<(self.small[k]['N'],self.small[k]['n']):
                    self.small[k]=dict(**cert(),margin=encode(x),value=v)
            old=self.minima[group].get(k)
            if old is None or v<old['value']-1e-13:
                self.minima[group][k]=dict(**cert(),margin=encode(x),value=v)
        if objective is not None:
            key=f'{n}:{objective}'
            rec=self.focus.setdefault(key,dict(evaluated=0,eligible=0,minimum=None))
            rec['evaluated']+=1
            if objective in stats:
                rec['eligible']+=1
                x=stats[objective]
                if rec['minimum'] is None or value(objective,x)<rec['minimum']['value']-1e-13:
                    rec['minimum']=dict(**cert(),margin=encode(x),value=value(objective,x))
        if name:
            self.named[name]=dict(n=n,N=len(rows),twinfree=len({tuple(a>>i&1 for a in rowlist) for i in range(n)})==n,
                                  margins={k:encode(x) for k,x in stats.items()})
        return {k:value(k,x) for k,x in stats.items()}

    def save(self):
        data=dict(seed=SEED,counts=self.count,negative=self.bad,minima=self.minima,smallest=self.small,
                  zoo=self.named,distinct={k:len(s) for k,s in self.seen.items()},dimensions=self.dims,
                  anneal_objectives=self.focus,balanced_C3=self.balance)
        (OUT/'results.json').write_text(json.dumps(data,indent=1)+'\n')


def main():
    log=Log()
    for n in range(5):
        for rows in exhaustive(n):
            log.record('exhaustive'+str(n),compact(rows))
    for name,rows in zoo():
        log.record('zoo',rows,name=name)
    log.save()
    print('exhaustive and zoo finished',flush=True)
    rng=random.Random(SEED)
    for n in range(5,15):
        for t in range(650):
            g=generators(rng,n,t%7)+[(1<<n)-1]
            log.record('random',closure(g,rng.getrandbits(1)),g)
    log.save()
    print('random finished',flush=True)
    for n in range(6,15):
        keys=['C1','P2','C2','weighted','P3','C3','C4','S1','C5','C6','sharp'] if n<=12 else ['S1','C4','sharp']
        full=(1<<n)-1
        for key in keys:
            for restart in range(3):
                g={v for v in generators(rng,n,[0,2,4][restart]) if v and v!=full}
                empty=True
                old=math.inf
                for step in range(70):
                    trial=set(g)
                    empty1=empty
                    move=rng.randrange(5)
                    if move==0:
                        empty1=not empty
                    elif move==1 and len(trial)>1:
                        trial.remove(rng.choice(sorted(trial)))
                    elif move==2 and trial:
                        a=rng.choice(sorted(trial))
                        trial.remove(a)
                        trial.add(a^(1<<rng.randrange(n)))
                    elif move==3:
                        trial.add(sum(1<<i for i in rng.sample(range(n),rng.choice([1,2,3]))))
                    else:
                        trial.add(rng.randint(1,full))
                    trial.discard(0)
                    trial.discard(full)
                    rows=closure(trial|{full},empty1)
                    vals=log.record('anneal',rows,trial|{full},objective=key)
                    score=vals.get(key,10**5)
                    heat=(0.13 if key=='C3' else 0.022)*(1-step/70)+0.0001
                    if score<=old or rng.random()<math.exp(min(0,(old-score)/heat)):
                        g,empty,old=trial,empty1,score
        log.save()
        print('anneal finished',n,flush=True)


if __name__=='__main__':
    main()
