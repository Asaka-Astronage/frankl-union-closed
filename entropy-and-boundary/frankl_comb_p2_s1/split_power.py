"""Symbolically test both coordinate splits on powers of a small block."""
import json,itertools,math
from fractions import Fraction
from audit_graph import close,cost,B
from tactics import subparts
def power_test(f,n,k,table=False):
    m=len(f);N=m**k
    def margin(blocks):
        parts=[subparts(f,ids) for ids in blocks]
        total=0;free=k-len(parts)
        for tags in itertools.product(*(p.keys() for p in parts)):
            gs=[p[t] for p,t in zip(parts,tags)]
            if not all(gs):continue
            sz=math.prod(map(len,gs))*m**free
            fixed=[set.intersection(*(set(i for i in range(n) if a>>i&1) for a in g)) for g in gs]
            mins=[sum(1<<i for i in v) for v in fixed]
            zero=[v in g for v,g in zip(mins,gs)]
            total+=B(sz)+sz*(sum(t.bit_count() for t in tags)+sum(map(len,fixed)))
            if not all(zero):
                singles=sum(sum((x^v).bit_count()==1 for x in g) for j,(g,v) in enumerate(zip(gs,mins)) if all(zero[:j]+zero[j+1:]))
                total+=B(sz+1)-B(sz)-singles
            for g,t,ids,p in zip(gs,tags,blocks,parts):
                for i in ids:
                    if t>>i&1:total+=sz//len(g)*len(g&p[t^(1<<i)])
        return total-B(N)
    if table:
        return {str(ids):margin(ids) for ids in (
            [(0,)],[(3,)],[(0,1)],[(0,3)],[(3,4)],[(0,),(0,)],[(0,),(3,)],[(3,),(3,)])}
    one=max(margin([(i,)]) for i in range(n))
    two=max([margin([ids]) for ids in itertools.combinations(range(n),2)]+[margin([(i,),(j,)]) for i in range(n) for j in range(n) if k>=2])
    return one,two
def main():
    tried=0;best=None
    for n in (3,4,5):
        t=7
        pairs=[(1<<i)|(1<<j) for i,j in itertools.combinations(range(n),2)]
        seen=set()
        for mask in range(1<<len(pairs)):
            gs=[a for i,a in enumerate(pairs) if mask>>i&1]
            if t in close(gs):continue
            f=close(gs+[t]);m=len(f)
            if max(f)!=2**n-1 or tuple(sorted(f)) in seen:continue
            seen.add(tuple(sorted(f)))
            for k in range(1,18):
                if not 2**(n*k-3)<=m**k<2**(n*k-2):continue
                one,two=power_test(f,n,k);tried+=1
                if max(one,two)<0:
                    return dict(tried=tried,n=n,k=k,gens=gs+[t],N=m**k,C=k*m**(k-1)*cost(f,n),B=B(m**k),one=one,two=two,orbit_margins=power_test(f,n,k,True))
    return dict(tried=tried)
if __name__=='__main__':print(json.dumps(main()))
