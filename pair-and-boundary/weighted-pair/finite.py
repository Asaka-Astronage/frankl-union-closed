"""All intersection systems on [5] with top. Evaluate mandatory columns exactly."""
import itertools
import json
from collections import Counter
from hunt import ROOT

r=5
top=(1<<r)-1
order=sorted(range(top),key=lambda a:(a.bit_count(),a))
low=[sum(1<<s for s in range(top+1) if (s&a)==s) for a in range(top+1)]
above=[sum(1<<s for s in range(top+1) if (s&a)==a and s!=a) for a in range(top+1)]
# For each new row a, old row b requires a & b. Group b with the same requirement.
needs=[]
for i,a in enumerate(order):
    groups={}
    for b in order[:i]:
        c=a&b
        if c!=b:
            groups[c]=groups.get(c,0)|(1<<b)
    needs.append([(1<<c,bs) for c,bs in groups.items()])
cnt=Counter()
witness={}
def evaluate(f):
    cnt['moore']+=1
    if not f&1: return
    cnt['with_bottom_zero']+=1
    # A meet-irreducible has a strict minimum among its strict upper bounds.
    # The least numerical strict upper bound is the only possible candidate.
    mi=[]
    for a in order:
        if not (f>>a)&1: continue
        ups=f&above[a]
        first=(ups&-ups).bit_length()-1
        if not ups&~(above[first]|(1<<first)):
            if a==0: return
            mi.append(a)
    if len(mi)<2: return
    cnt['eligible']+=1
    N=f.bit_count()
    sizes={a:(f&low[a]).bit_count() for a in mi}
    S=max(N-4*(f&low[a&b]).bit_count()-2*abs(sizes[a]-sizes[b]) for a,b in itertools.combinations(mi,2))
    cnt['negative']+=S<0
    cnt['equal']+=S==0
    if not witness or S*witness['N']<witness['S']*N:
        witness.update(system=f,mandatory=mi,S=S,N=N)
def visit(i,f):
    if i==len(order):
        evaluate(f)
        return
    visit(i+1,f)
    if all(f&c or not f&bs for c,bs in needs[i]):
        visit(i+1,f|(1<<order[i]))
visit(0,1<<top)
assert cnt['moore']==1385552
print(cnt,witness)
(ROOT/'finite.json').write_text(json.dumps(dict(counts=cnt,witness=witness),indent=1)+'\n')
