"""Twin-free hard starts and local mutations of triple obstructions."""
import math
import random
from hunt import ROOT, Log, closure, columns, mask, randrow, assess
import itertools

def run():
    L=Log()
    rng=random.Random(12355499)
    for n in range(7,21):
        x=1<<(n-1)
        for j in range(24):
            k=3 if j%3 else 4
            b=(1<<k)-1
            if n-k-1<2: continue
            aux=list(range(k,n-1))
            # Local cube on three deficient traces, padded by independent bits.
            partition=[1<<i for i in range(k)]
            if k==4:
                partition=[3,4,8]
            special=[x|p|mask(set(aux[:3])- {aux[i%len(aux)]}) for i,p in enumerate(partition)]
            gen={x,b,*special}
            if n<=12 or j%4==0 and n<=15:
                gen.update(x|1<<i for i in aux)
            else:
                gen.update(x|1<<i|1<<aux[(a+1)%len(aux)] for a,i in enumerate(aux))
            kind='local' if j%2 else 'distinct'
            metric='leader' if j%4 in (0,1) else 'all'
            kind+='_'+metric
            # Start with at most a modest number of rows at high dimension.
            if n>=15:
                gen={x,b}|{x|randrow(rng,n-1,rng.randint(3,7)) for _ in range(13)}
            def score(gs):
                rows=closure(gs)
                if kind.startswith('distinct') and len(set(columns(rows,n)))!=n: return
                ans=assess(rows,n)
                if ans is None: return
                L.visit(kind,n,sorted(gs),f'run {j}',rows)
                return ans[0 if metric=='all' else 2]/ans[1]
            cur=score(gen)
            if cur is None: continue
            for t in range(350):
                other=sorted(gen-{x,b})
                if not other: continue
                a=rng.choice(other)
                h=set(gen)
                op=rng.randrange(8)
                if op<3:
                    h.remove(a)
                    h.add(a^(1<<rng.randrange(n-1)))
                elif op==3 and len(gen)>4: h.remove(a)
                elif op==4 and len(gen)<25:
                    h.add(x|randrow(rng,n-1,rng.randint(1,min(n-2,7))))
                elif op==5:
                    h.remove(a)
                    h.add(x|randrow(rng,n-1,rng.randint(1,min(n-2,7))))
                elif op==6 and len(gen)<25:
                    h.add(a^(1<<rng.randrange(n)))
                else:
                    h.remove(a)
                    h.add(a^x)
                h.discard(0)
                val=score(h)
                temp=.035*(.013**(t/350))
                if val is not None and (val<=cur or rng.random()<math.exp((cur-val)/temp)):
                    cur,gen=val,h
        L.save('focused')
        print(n,flush=True)
if __name__=='__main__': run()
