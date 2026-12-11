"""B.2 menu prices as exact fractions; directed B/B endpoint supports."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from directed import I,Dec,ln,h
def menu():
    U=F('.925');cap=F('6.121807717454')
    rows=[('.020','.9342',8,'6.121807717454'),('.005','.9350',8,'5.597803213560'),('.034','.9330',3,'5.503908474799'),('.055','.9328',1,'3.800556820648')]
    for es,cs,N,claim in rows:
        e,C=F(es),F(cs)
        rr=(U+e-2*U*e)/(1-U*e)
        b=sum((1-(1-2*C**3)**(2*k))/((2*k)*(2*k-1)) for k in range(1,N+1))/C**3
        d=2*sum(F(1,2*k-1) for k in range(1,N+1))
        price=(d+b)/8*(C+(1-C)**2/3)*(U*(1-U)/(2*(C-U))+rr*(1-rr)/(C-rr))
        print('menu',es,'price',float(price),'upper',claim)
        assert price<=F(claim)
    slack=F(257363,27800)-F('2.47')-F('.97')*cap
    print('receipt coefficient',slack,float(slack))
    assert slack>F('.84950838')
def support():
    cuts=list(map(Dec,['.50','.55','.59','.62','.66','.69','.708','.99']))
    weights=list(map(Dec,['.20','.32','.43','.50','.75','.90','1']))
    low=Dec('Infinity');tested=0;skipped=0
    for a,b in combinations_with_replacement(range(len(weights)),2):
        factor=I(1)-I(weights[a])*I(weights[b])
        stack=[(cuts[a],cuts[a+1],cuts[b],cuts[b+1])]
        while stack:
            xl,xr,yl,yr=stack.pop()
            if xl*yl>=Dec('.5'):
                skipped+=1;continue
            x,y=I(xl,xr),I(yl,yr);p=I(xl)*I(yl)
            margin=factor*((1-y)*h(x)+(1-x)*h(y))-ln(p*p+3*(1-p)*(1-p))
            if margin.lo>=0:
                low=min(low,margin.lo);tested+=1;continue
            assert max(xr-xl,yr-yl)>Dec('1e-12'),(x,y,margin)
            if xr-xl>=yr-yl:
                m=(xl+xr)/2;stack.extend([(xl,m,yl,yr),(m,xr,yl,yr)])
            else:
                m=(yl+yr)/2;stack.extend([(xl,xr,yl,m),(xl,xr,m,yr)])
    print('compact B/B support: accepted rectangles, rectangles with xy>=1/2, smallest enclosure',tested,skipped,low)
    ratio=I('.80')*(1-I('.50')/I('.99'))*ln(100)
    assert ratio.lo>Dec('1.01')
    print('tail ratio lower endpoint',ratio.lo)
if __name__=='__main__':menu();support()
