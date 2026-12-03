"""Verify the common fair reference word, including conditional support capacities."""
from collections import Counter
from fractions import Fraction as Q
from math import lcm, log, log2, sqrt
from check_fibres import bits, submasks, entropy, binary_entropy, union_all
from check_projection import closed_families

EPS=1e-9


def primitive(table, width):
    denominator=lcm(*(p.denominator for p in table.values()))
    return tuple(int(table.get(i,0)*denominator) for i in range(width))


def join(x,y):
    result=[0]*len(x)
    for i,a in enumerate(x):
        if a:
            for j,b in enumerate(y):
                result[i|j]+=a*b
    return tuple(result)


def law(f,p,exact):
    """V is either one label, or the exact profile on all unretained coordinates."""
    support = list(submasks(p))
    by_trace={z:[s for s in f if s&p==z] for z in support}
    groups={}
    u=union_all(f)
    for z,rows in by_trace.items():
        if rows:
            label=tuple(Q(sum(bool(s&i) for s in rows),len(rows)) for i in bits(u&~p)) if exact else ()
            groups.setdefault(label,[]).extend(rows)
    answer={z:Counter() for z in support}
    cond_h=0.
    for rows in groups.values():
        traces=Counter(s&p for s in rows)
        cond_h+=len(rows)*entropy(traces.values())/len(f)
        probs={(0,0):Q(1)}
        last=0
        for bit in bits(p):
            new=Counter()
            for (ref,x),mass in probs.items():
                c=sum(v for z,v in traces.items() if z&last==x)
                s=sum(v for z,v in traces.items() if z&last==x and z&bit)
                prob=Q(s,c)
                b11=min(Q(1,2),prob)
                for refbit,xbit,pr in ((1,1,b11),(1,0,Q(1,2)-b11),
                                      (0,1,prob-b11),(0,0,Q(1,2)-prob+b11)):
                    if pr:
                        new[ref|refbit*bit,x|xbit*bit]+=mass*pr
            probs=new
            last|=bit
        for (ref,x),mass in probs.items():
            for s in by_trace[x]:
                answer[ref][s]+=mass*Q(len(rows),len(f)*traces[x])*len(support)
    assert all(sum(c.values())==1 for c in answer.values())
    assert all(sum(c[s] for c in answer.values())==Q(len(support),len(f)) for s in f)
    k=p.bit_count()
    mismatch=sum(float(x)*((ref^s)&p).bit_count() for ref,c in answer.items() for s,x in c.items())/len(support)
    assert mismatch <= sqrt(max(0,0.5*log(2)*k*(k-cond_h)))+EPS
    if exact:
        for bit in bits(u&~p):
            orig=Q(sum(bool(s&bit) for s in f),len(f))
            assert all(sum(x for s,x in c.items() if s&bit)==orig for c in answer.values())
    return answer,mismatch


def cap(k,e):
    return k*binary_entropy(min(0.5,e/k)) if k else 0


def prepare(f,p,width,exact):
    c,errors=law(f,p,exact)
    result={}
    k=p.bit_count()
    for ref,table in c.items():
        data=primitive(table,width)
        powers=data
        for _ in range(4):
            powers=join(powers,data)
        assert sum(powers)==sum(data)**5
        outside=Counter()
        for s,mass in table.items():
            outside[s&~p]+=mass
        result[ref]=(data,powers,entropy(list(outside.values())))
    hout=sum(entry[2] for entry in result.values())/len(result)
    hself=sum(entropy(entry[1]) for entry in result.values())/len(result)
    b=log2(len(f))-k
    assert b-cap(k,errors)<=hout+EPS
    assert hself<=b+cap(k,5*errors)+EPS
    return result,errors


def examine(n,p,exact):
    fam=list(closed_families(n))
    cached={f:prepare(f,p,1<<n,exact) for f in fam}
    k=p.bit_count()
    cnt=Counter()
    for a in fam:
        states,ma=cached[a]
        for b in fam:
            targets,mb=cached[b]
            averaged=0
            mean_log_fibre=0.
            mixed={x|y for x in a for y in b}
            ax={i:[s for s in a if s&p==i] for i in submasks(p)}
            by={i:[s for s in b if s&p==i] for i in submasks(p)}
            sizes={(i,j):len({s|t for s in aa for t in bb}) for i,aa in ax.items() for j,bb in by.items() if aa and bb}
            good=True
            nontrivial=False
            for ref,(x,self_x,hout) in states.items():
                y=targets[ref][0]
                xp={i:sum(x[s] for s in aa)/sum(x) for i,aa in ax.items()}
                yp={j:sum(y[t] for t in bb)/sum(y) for j,bb in by.items()}
                mean_log_fibre+=sum(xp[i]*yp[j]*log2(nv) for (i,j),nv in sizes.items())/len(states)
                m=join(x,y)
                hz=entropy(m)
                averaged+=hz/len(states)
                high,low=0,0
                for i in bits(((1<<n)-1)&~p):
                    px=Q(sum(z for s,z in enumerate(x) if s&i),sum(x))
                    py=Q(sum(z for s,z in enumerate(y) if s&i),sum(y))
                    if px<=Q(1,8):
                        low|=i
                    else:
                        high|=i
                        if 1-py<Q(1,16):
                            good=False
                if good:
                    hself_low=Counter()
                    for s,w in enumerate(self_x):
                        hself_low[s&low]+=w
                    assert hout<=16*hz+5/9*entropy(list(hself_low.values()))+EPS
                    nontrivial |= hout>EPS and high>0
            assert averaged<=log2(len(mixed))-k+cap(k,ma+mb)+EPS
            assert mean_log_fibre<=log2(len(mixed))-k+cap(k,ma+mb)+EPS
            cnt['all']+=1
            cnt['uniform mask bound applies']+=good
            cnt['applies with exterior information']+=good and nontrivial
    return dict(cnt)


if __name__=='__main__':
    for n,p in ((2,1),(3,1),(3,3)):
        for exact in (False,True):
            print(n,p,'exact labels',exact,examine(n,p,exact),flush=True)
    assert Q(14,4096)+16*Q(13,2048)+Q(5,9)*Q(11,512)<Q(4,27)
