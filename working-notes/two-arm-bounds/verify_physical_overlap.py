"""Count the actual low and high phases of the three data-block construction."""
from itertools import combinations, product


def unions(parts):
    result={0}
    for vals in parts:
        result={x|y for x in result for y in vals}
    return result


def test(t,d,A,B):
    top=(1<<d)-1
    cells=[sum(1<<(i*t+j) for j in range(t)) for i in range(4)]
    H0,H1=cells[0]|cells[1],cells[2]|cells[3]
    V0,V1=cells[0]|cells[2],cells[1]|cells[3]
    def tags(v):return {v}|{v^(1<<i) for i in range(4*t) if (v>>i)&1}
    tag_groups=[{H0},{H1},tags(V0),tags(V1)]
    data_groups=[(A,A,A),(B,B,B),(A,B,(top,)),(B,A,(top,))]
    def encode(tags,blocks):
        return {tag|sum(x<<(4*t+j*d) for j,x in enumerate(word))
                for tag in tags for word in product(*blocks)}
    low=[encode(tags,blocks) for tags,blocks in zip(tag_groups,data_groups)]
    high=set()
    for k in (2,3,4):
        for modes in combinations(range(4),k):
            patterns=unions([tag_groups[j] for j in modes])
            blocks=[unions([data_groups[j][i] for j in modes]) for i in range(3)]
            high.update(encode(patterns,blocks))
    main=low[0]|low[2]
    opp=low[1]|low[3]
    assert not (main&opp or (main|opp)&high)
    assert len(main)==len(opp)==len(A)**3+(2*t+1)*len(A)**2
    deficit=[len(main)-sum(x>>i&1 for x in main|opp) for i in range(4*t+3*d)]
    assert set(deficit[:4*t])=={len(A)**2}
    assert deficit[4*t:4*t+d]==deficit[4*t+d:4*t+2*d]
    # A second count by direct binary joins, using the lower generators.
    for i in range(4):
        for j in range(i,4):
            image={x|y for x in low[i] for y in low[j]}
            assert image<=(low[i] if i==j else high)
    assert all(x|y in high for x in high for y in (next(iter(g)) for g in low))
    print('t,d, lower sizes per phase, high rows, four tag deficits, old deficits by block',
          t,d,list(map(len,low)),len(high),[deficit[i*t] for i in range(4)],
          [deficit[4*t+i*d:4*t+(i+1)*d] for i in range(3)])


def correction():
    # Different integer deficits are corrected at opposite horizontal tag patterns
    # on disjoint exchanged old coordinates, then with the same common hole list.
    for p in range(101,114):
        vals=[p,p+2,p+9,p+2]
        mx=max(vals)
        h=7
        J1=53
        T=mx-J1+h
        h2=12
        J2=T+2*h2
        assert all(J1+J2-(h+mx-v)-2*h2==v for v in vals)
    print('exact owner-specific private degree correction: 13 integer residual profiles')


if __name__=='__main__':
    for t in (2,3):
        test(t,2,(1,3),(2,3))
        test(t,4,(4,8,12,15),(1,2,3,15))
    correction()
