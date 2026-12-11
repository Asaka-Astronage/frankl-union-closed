"""Integer scoring on full-support generated families. Randomness only selects proposals."""
import itertools, json, math, random
from fractions import Fraction
from pathlib import Path
import numpy as np
rng=random.Random(703041)

def closure(gens, limit=None):
    rows={0}
    for g in gens:
        rows.update([x|g for x in rows])
        if limit and len(rows)>limit: return None
    return rows

def generators(rows):
    return [x for x in sorted(rows) if x and not any(a|b==x for a in rows if a!=x for b in rows if b!=x)]

def score(rows,n):
    data=np.fromiter(rows,dtype=np.uint32)
    cols=[int.from_bytes(np.packbits((data & (1<<i))!=0).tobytes(),'big') for i in range(n)]
    d=[x.bit_count() for x in cols]
    return max((len(rows)-4*(len(rows)-(a|b).bit_count())-2*abs(d[i]-d[j]),i,j)
               for i,a in enumerate(cols) for j,b in enumerate(cols[:i]))

def fixture():
    tags=[]
    for t in [1,2,4]:
        for h in range(32):
            if ((t==1 and not h&12) or (t==2 and not h&3) or
                (t==4 and not h&16 and (h&3).bit_count()<=1 and (h&12).bit_count()<=1)):
                tags.append(t|((31^h)<<3))
    f=closure(tags)
    assert len(f)==35
    return generators(f)

def clone(gens,n,m):
    return [g | sum(1<<i for i in range(m,n) if g & (1<<(i%m))) for g in gens]

def plane(q):
    def mul(x,y):
        if q!=4:return x*y%q
        return ((x if y&1 else 0)^(((x<<1)^(7 if x&2 else 0)) if y&2 else 0))
    def add(x,y):
        return x^y if q==4 else (x+y)%q
    points=[v for v in itertools.product(range(q),repeat=3) if next((a for a in v if a),0)==1]
    lines=[sum(1<<i for i,w in enumerate(points) if add(add(mul(v[0],w[0]),mul(v[1],w[1])),mul(v[2],w[2]))==0) for v in points]
    assert all(g.bit_count()==q+1 for g in lines)
    assert all((a&b).bit_count()==1 for a,b in itertools.combinations(lines,2))
    return lines

def run():
    base=fixture()
    out={}
    for n in range(7,25):
        full=(1<<n)-1
        planeq=4 if n>=21 else 3 if n>=13 else 2
        pg=plane(planeq)
        seeds={'plane':clone(pg,n,len(pg)), 'sharp':clone([1,2,6],n,3),
               'fixture':clone(base,n,8) if n>=8 else [g&full for g in base],
               'plane_complements':clone([((1<<len(pg))-1)^g for g in pg],n,len(pg))}
        if n>=16:
            t=n//8
            seeds['tensor']=clone([g<<(8*j) for j in range(t) for g in base],n,8*t)
        seen=set()
        best=None
        evaluated=0
        fixed={}
        def evaluate(gens,cap):
            nonlocal evaluated,best
            s=tuple(sorted(set(g for g in gens if g)))
            if not s or np.bitwise_or.reduce(s)!=full or np.bitwise_and.reduce(s)!=0:return None
            rows=closure(s,cap)
            if rows is None:return None
            seen.add(s)
            margin,i,j=score(rows,n)
            obj=Fraction(margin,len(rows))
            evaluated+=1
            if best is None or obj<best[0]:
                best=(obj,dict(N=len(rows),S=margin,pair=[i,j],generators=s))
            return obj,len(rows),margin
        for name,s in seeds.items():
            val=evaluate(s,None)
            fixed[name]=[val[1],val[2]] if val else None
        for name,seed in seeds.items():
            for restart in range(2):
                # Large exact seeds are scored above; perturb a subset within a closure budget.
                state=list(seed)
                if len(state)>17:state=rng.sample(state,17)
                curr=evaluate(state,2400)
                for step in range(125):
                    prop=state.copy()
                    action=rng.randrange(5)
                    if action==0 and len(prop)>2: prop.pop(rng.randrange(len(prop)))
                    elif action==1 and len(prop)<24:
                        prop.append(sum(1<<i for i in rng.sample(range(n),rng.randint(1,min(7,n)))))
                    else:
                        j=rng.randrange(len(prop))
                        prop[j]^=1<<rng.randrange(n)
                    test=evaluate(prop,2400)
                    if test and (curr is None or test[0]<=curr[0] or
                                 rng.random()<math.exp(-float(test[0]-curr[0])/(.001+.06*(1-step/125)))):
                        state=prop;curr=test
        out[n]=dict(evaluations=evaluated,distinct_generator_lists=len(seen),seed_scores=fixed,best=best[1])
        print(n,evaluated,len(seen),best[0],flush=True)
        Path('pairs.json').write_text(json.dumps(out,indent=1)+'\n')
if __name__=='__main__':run()
