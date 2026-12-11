"""Certify exclusion using the homogeneous row and a genuine copied-prefix row."""
from intervals import I,Dec,h,ln
from intercept import np,linprog


def try_box(p0,p1,t0,t1):
    s=1-I(p0,p1);g=2*s-1
    theta=I(t0,t1)
    base=h(s*s)-h(s)
    com=h(s*s+theta*s*(1-s))-h(s)
    rates=[I(i)/100 for i in range(64,85,2)]
    rows=[]
    ls=[I(1)/2**j for j in range(2,21)]+[I(0,Dec(2)**-21)]
    for q in [None]+rates:
        if q:
            b=s/q
            e=b*h(q)
            assert e.lo>Dec('.295')
            feature=(h(I('.91')*q)/I('.91')-h(q))/q+ln(I('.91'))
            assert e.lo>Dec('.350') or feature.hi<Dec('.158')
            cm=(1-theta)*s*(1-q)*ln(q/(1-q))
            bu=b*b*h(q*q)-e
        else:
            cm=com;bu=base
        vals=[]
        for a in ls:
            z=s*s+2*a*s*(1-s)
            if q:
                live=b*b+2*a*b*(1-b)
                pool=live*h(z/live)-e
            else:pool=h(z)-h(s)
            vals.append((pool+(g-2*s*a)*cm).hi)
        vals.append((bu+g*cm).hi)
        rows.append(vals)
    # Nonnegative dual multiplier on T=B-nu.
    cost=[(1-2*s*a/g).hi for a in ls]+[Dec(1)]
    n=len(rows)
    ub=np.c_[np.array(rows,dtype=float).T,np.array(cost,float),-np.ones(len(cost))]
    res=linprog(np.r_[np.zeros(n+1),1],A_ub=ub,b_ub=np.zeros(len(cost)),
                A_eq=[np.r_[np.ones(n),0,0]],b_eq=[1],bounds=[(0,None)]*(n+1)+[(None,None)],method="highs")
    assert res.success
    if res.fun>=0:return False
    y=[max(0,round(x*10**12)) for x in res.x[:-2]]
    mul=max(0,round(res.x[-2]*10**12))
    # Scale the multiplier and the convex mixture together.
    return all((sum(w*I(row[i]) for w,row in zip(y,rows))+mul*I(cost[i])).hi<0
               for i in range(len(cost))) and sum(y)>0


if __name__=="__main__":
    test=[(Dec(".41060"),Dec(".413052"),Dec(0),Dec(1))]
    accepted=0
    while test:
        lo,hi,a,b=test.pop()
        if try_box(lo,hi,a,b):
            accepted+=1
        elif (hi-lo)*65>b-a:
            mid=(hi+lo)/2
            test.extend([(lo,mid,a,b),(mid,hi,a,b)])
        else:
            mid=(a+b)/2
            test.extend([(lo,hi,a,mid),(lo,hi,mid,b)])
        assert (hi-lo)+(b-a)>Dec('1e-10'),(lo,hi,a,b)
    print("all cuts, all dyadic arities and limit: excluded [.41060,.413052], boxes",accepted)
