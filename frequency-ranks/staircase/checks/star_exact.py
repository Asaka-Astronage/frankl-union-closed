# 主任 12/03 02:4x: 不等式 (*) の総当たり検査（無重み、b ≤ 4 は全族、b=5 は乱択）。
# P: L=[b] 上の和閉・被覆（全体 L を含む）・分離な非空集合の族。D = 最大次数。
# ⇒ の極大点の中の任意の極小な打つ集合 S（全行を打つ）について |P| ≤ sD − g_s − (s−1)(b−s) を確認。
import sys, itertools, random
def g(s): return (s-2)*2**(s-1)+1
def closure(gens):
    fam=set()
    for G in gens:
        fam|={G|x for x in fam}; fam.add(G)
    return fam
def check(b, fam):
    full=(1<<b)-1
    if full not in fam: return None
    cols=[frozenset(S for S in fam if S>>i&1) for i in range(b)]
    if any(len(c)==0 for c in cols) or len(set(cols))<b: return None
    D=max(len(c) for c in cols)
    imp=lambda y,x: cols[y]<=cols[x]   # y ⇒ x
    maxi=[y for y in range(b) if not any(x!=y and imp(y,x) for x in range(b))]
    worst=None
    for r in range(1,len(maxi)+1):
        for S in itertools.combinations(maxi,r):
            Sm=sum(1<<y for y in S)
            if not all(P&Sm for P in fam): continue
            if any(all(P&(Sm&~(1<<y)) for P in fam) for y in S): continue  # 極小でない
            s=len(S); bound=s*D-g(s)-(s-1)*(b-s)
            if len(fam)>bound: return ('VIOLATION',sorted(fam),S,D)
            worst=max(worst or -10**9, len(fam)-bound)
    return worst
b=int(sys.argv[1]); mode=sys.argv[2]
cnt=0; tight=0
if mode=='all':
    nonempty=list(range(1,1<<b))
    seen=set()
    for r in range(1,len(nonempty)+1):
        pass
    # 生成元の部分集合から閉包（b ≤ 4 で 2^15 通り）
    for mask in range(1,1<<len(nonempty)):
        gens=[nonempty[i] for i in range(len(nonempty)) if mask>>i&1]
        fam=frozenset(closure(gens))
        if fam in seen: continue
        seen.add(fam)
        r=check(b,fam)
        if r is None: continue
        if isinstance(r,tuple): print(r); sys.exit(1)
        cnt+=1; tight+= (r==0)
else:
    rnd=random.Random(1)
    for _ in range(int(sys.argv[3])):
        gens=[rnd.randrange(1,1<<b) for _ in range(rnd.randrange(1,2*b))]
        fam=frozenset(closure(gens)); r=check(b,fam)
        if r is None: continue
        if isinstance(r,tuple): print(r); sys.exit(1)
        cnt+=1; tight+=(r==0)
print(f"b={b} {mode}: 検査した族 {cnt}、違反 0、等号 {tight}")
