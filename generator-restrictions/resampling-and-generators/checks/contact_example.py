"""Note 40, a family meeting all three structural conditions."""
from itertools import combinations
rows=[frozenset(s) for s in ('hu','hv','hw','uvwd')]
assert all(not (a<=b or b<=a) for a,b in combinations(rows,2))
H={frozenset().union(*(r for i,r in enumerate(rows) if m>>i&1)) for m in range(16)}
assert len(H)==10 and all(a|b in H for a in H for b in H)
ir={s for s in H if s and frozenset().union(*(t for t in H if t<s))!=s}
assert ir==set(rows)
deg={x:sum(x in r for r in rows) for x in 'huvwd'}
trace=[set(x for x in r if deg[x]>=3) for r in rows]
assert trace==[{'h'}]*3+[set()] and all(r&rows[3] for r in rows[:3])
print('generators',len(ir),'unions',len(H))
print('degrees',deg)
print('occurrences',{x:sum(x in r for r in H) for x in deg})
