"""Check coverage, the two log budgets and the spread estimate by integer arithmetic."""
from collections import Counter
from itertools import combinations, product
from math import prod, log2
from check_readers import census, six, rows, submasks, union, fibers


def entropy(parts):
    total=sum(parts)
    return log2(total)-sum(v*log2(v) for v in parts)/total


def weights(f,n):
    prev=0.
    result=[]
    for i in range(n):
        mask=(2<<(i))-1
        ent=entropy(Counter(x&mask for x in f).values())
        result.append(ent-prev)
        prev=ent
    return result



def inspect(f,n,mult,out):
    full=(1<<n)-1
    fair=sum(1<<i for i in range(n) if 2*sum(x>>i & 1 for x in f)==len(f))
    if n==6 and fair!=full:
        return
    out['families']+=mult
    for x,y in combinations((1<<i for i in range(n) if fair>>i & 1),2):
        data=full^(x|y)
        D,A,B,H=[[r&data for r in f if r&(x|y)==t] for t in (0,x,y,x|y)]
        if not A:
            continue
        a,h=len(A),len(H)
        M={v|w for v in A for w in B}
        for keep in submasks(data):
            aa,bb,dd,hh,mm=(fibers(c,keep) for c in (A,B,D,H,M))
            if len(aa)!=len(bb):
                continue
            S=len(aa)
            out['equal_support_settings']+=mult
            for z in H:
                assert S <= h * 2**((z&keep).bit_count())
            if not keep & ~fair and all(sum(bool(v & (1<<i)) for arm in (aa,bb) for v in arm)==S
                                        for i in range(n) if keep>>i & 1):
                def score(v):
                    return 2*v.bit_count()-keep.bit_count()
                excess=sum((len(parent)-1)*score(v) for arm in (aa,bb) for v,parent in arm.items())
                assert -excess==2*(sum((z&keep).bit_count() for z in H)-sum((keep&~z).bit_count() for z in D))
                out['score_checks']+=mult
            for d,ff in dd.items():
                if len(ff)<2:
                    continue
                c=weights(ff,n)
                budget=sum(log2(len(arm[d|v])) for arm in (aa,bb) for v in arm)/S
                present=lambda arm,i:sum(bool(rows_[-1] & (1<<i)) for rows_ in arm.values())/S
                degree=sum(w*(present(aa,i)+present(bb,i)-1) for i,w in enumerate(c))
                assert degree >= log2(len(ff))-budget-1.e-10
                out['bottom_budgets']+=mult
            for left,right in ((aa,bb),(bb,aa)):
                for u,low in left.items():
                    L=len(low)
                    if L==1:
                        continue
                    var=union(low)&union(data^v for v in low)
                    minread=min(sum(not parent[-1] & (1<<i) for arm in (left,right) for parent in arm.values())
                                for i in range(n) if var>>i & 1)
                    same=prod(len(left[u|v]) for v in left)
                    cross=prod(len(mm[u|v]) for v in right)
                    assert L**minread <= same*cross
                    if not var & ~fair:
                        assert minread>=2*S-a-h
                        target_count=sum(len(left[u|v])>1 for v in left)+sum(len(mm[u|v])>1 for v in right)
                        assert target_count>=2*S-a-h
                        out['fair_coverage_tests']+=mult
                        out['positive_fair_floor']+=mult*(2*S>a+h)
                    occ=Counter(u|v for v in right)
                    assert cross*S**S<=len(M)**S*prod(cnt**cnt for cnt in occ.values())
                    c=weights(low,n)
                    pr=lambda arm,i: sum(bool(v[-1] & (1<<i)) for v in arm.values())/S
                    signed=sum(w*(pr(left,i)+pr(right,i)-1) for i,w in enumerate(c))
                    gain=log2(L)+entropy(occ.values())-log2(len(M))-log2(same)/S
                    assert signed>=gain-1.e-10
                    out['positive_signed_certificate']+=mult*(gain>1.e-9)
                    out['budget_tests']+=mult
                    out['positive_actual_coverage']+=mult*(minread>0)


def product_test():
    # A non-uniform factor mixture, as with different product sections under a marker.
    factors=({0,1,3},{0,2,3},{1,2,3})
    total=sharp=0
    for t in (1,2,3):
        for fs in product(factors,repeat=t):
            words=[sum(x<<(2*i) for i,x in enumerate(w)) for w in product(*fs)]
            for u in range(1<<(2*t)):
                touched=sum(((u>>(2*i))&3)!=3 for i in range(t))
                hist=Counter(u|w for w in words)
                assert max(hist.values())*3**touched<=len(words)*2**touched
                total+=1
                sharp+=max(hist.values())*3**touched==len(words)*2**touched
    print('six or fewer physical data bits, product masks tested; sharp',total,sharp)


if __name__=='__main__':
    for n in range(2,7):
        out=Counter()
        for mask,w,_ in (census(n) if n<6 else six()):
            f=rows(mask)
            if f[-1]==(1<<n)-1:
                inspect(f,n,w,out)
        print(n,dict(sorted(out.items())),flush=True)
    product_test()
