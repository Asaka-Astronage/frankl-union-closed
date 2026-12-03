import itertools, json
n=4; U=(1<<n)-1
fams=[]
for m in range(1,1<<(1<<n)):
    S=[s for s in range(1<<n) if m>>s&1]
    if all(s==0 for s in S): continue
    ok=all((m>>(a|b))&1 for a in S for b in S)
    if not ok: continue
    M=len(S); fr=[sum(1 for s in S if s>>i&1) for i in range(n)]
    fams.append((S,M,fr))
best=[f for f in fams if 2*max(f[2])==f[1]]  # max freq exactly half
# canonical under permutations
def canon(S):
    best=None
    for p in itertools.permutations(range(n)):
        T=sorted(sum(((s>>i)&1)<<p[i] for i in range(n)) for s in S)
        if best is None or T<best: best=T
    return tuple(best)
seen={}
for S,M,fr in best:
    c=canon(S); seen.setdefault(c,(S,M,fr))
print("union-closed families n=4:",len(fams),"; with max freq exactly 1/2:",len(best),"; up to isomorphism:",len(seen))
out=[]
for c,(S,M,fr) in sorted(seen.items(),key=lambda t:(t[1][1],t[0])):
    comp=sum(1 for s in S if (U^s) in S)
    out.append({"sets":list(c),"M":M,"comp":comp})
    print(M,[format(s,'04b')[::-1] for s in c],"complement-closed pairs",comp)
json.dump(out,open('fr4.json','w'))
