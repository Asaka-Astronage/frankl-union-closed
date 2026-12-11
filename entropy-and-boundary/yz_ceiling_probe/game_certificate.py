"""Dual certificates for a receiver-free nested-record adversary.

Decimal interval tests validate every LP suggestion before accepting a box.
The terminal column includes every arity greater than 20.
"""
from intervals import I,Dec,h,ln2,ln
from intercept import np,linprog


def bisect(a,b):
    m=(a+b)/2
    return (a,m),(m,b)


def prepare(m, rates):
    records=[]
    def at(q):
        v=m*m/(q*q)
        e=m*h(q)/q
        u=v*h(q*q)
        t0=2*m*q/(q+m)
        t=2*q*(1-q)
        ik=2*h(m)-2*m*(1-m)*ln2-u-v*(1-q*q)*h(2*q/(1+q))-(1-v)*h(t0)
        out=[]
        for j in range(2,21):
            a=I(1)/2**j
            pool=v*h(q*q+a*t)+(1-v)*h(a*t0)-e-h(a)/ln2*(2*(h(m)-e)-ik)
            out.append(pool)
        return u-e,out+[u-e],e
    values=[at(q) for q in rates]
    for i,ai in enumerate(rates):
        for j in range(i,len(rates)):
            for k in {i,j}:
                c,q=rates[k],rates[j]
                early,pa,_=values[i]
                late,pl,e=values[j]
                assert e.lo>Dec('.295')
                chi=(h(I('.91')*q)/I('.91')-h(q))/q+ln(I('.91'))
                assert e.lo>Dec('.350') or chi.hi<Dec('.158')
                records.append((early,late,pa,pl,m*c,m*c/(q*q)*h(q*q)-e))
    return records


def enclosure(theta,s,m,record):
    early,late,pa,pl,y,uc=record
    r=1-theta
    base=late+theta*(early-late)
    # Change of variables avoids spurious inclusion of values above 1.
    common=r*uc+h(y+theta*(m-y))-h(y)-theta*(h(m)-h(y))
    g=2*s-1
    row=[]
    for index,(pv,lv) in enumerate(zip(pa,pl)):
        a=I(1)/2**(index+2) if index<19 else I(0)
        out=lv+theta*(pv-lv)+(g-2*s*a)*common
        if index==19:
            # For every a <= 2^-21, Fannes for a bit costs h(a).
            # Each mutual information is bounded by log of its alphabet.
            aa=I(1)/2**21
            out+=h(aa)*5+2*aa*I(max(abs(common.lo),abs(common.hi)))
        row.append(out.hi)
    row.append((base+g*common).hi)
    return row


def verify(p,mval,high=None):
    m=I(mval)
    rates=[m]+[I(x) for x in ('.630','.652','.675','.685','.705','.750','.800','.8499','.8551')]
    rates=[q for q in rates if (m*h(q)/q).lo>Dec(".295")]
    rec=prepare(m,rates)
    # T=B-nu. Allow all B>=0, including choices with negative T.
    # Slots 0..19 are the return columns and slot 20 is the coefficient of B.
    def check(theta,s):
        raw=[enclosure(theta,s,m,r) for r in rec]
        arr=np.asarray(raw,dtype=float)
        n=len(arr)
        res=linprog(np.r_[np.zeros(n),1],A_ub=np.c_[arr.T,-np.ones(arr.shape[1])],
                    b_ub=np.zeros(arr.shape[1]),A_eq=[np.r_[np.ones(n),0]],b_eq=[1],
                    bounds=[(0,None)]*n+[(None,None)],method="highs")
        assert res.success
        if res.fun>=-1e-12:return None
        weights=[(i,round(w*10**12)) for i,w in enumerate(res.x[:-1]) if w>1e-12]
        norm=sum(w for i,w in weights)
        margins=[sum(w*I(raw[i][j]) for i,w in weights)/norm for j in range(21)]
        return max(x.hi for x in margins) if all(x.hi<0 for x in margins) else None
    # Certify the queried frequency, over every cut.
    s=1-I(p,high or p)
    queue=[(Dec(0),Dec(1))]
    worst=Dec(-1);accepted=0
    while queue:
        a,b=queue.pop()
        upper=check(I(a,b),s)
        if upper is None:
            assert b-a>Dec('0.000001'),(a,b)
            queue.extend(bisect(a,b))
        else:
            worst=max(worst,upper);accepted+=1
    print("p, retained mean, boxes, dual upper, any j incl limit",p,high or p,mval,accepted,worst,flush=True)


if __name__=="__main__":
    for lo,hi in (('.38913','.3893'),('.3893','.390'),('.390','.392'),('.392','.400'),('.400','.413052')):
        verify(lo,str(Dec(1)-Dec(lo)),hi)
    for p in ('.391','.395','.400'):
        verify(p,str(Dec(1)-Dec(p)))
