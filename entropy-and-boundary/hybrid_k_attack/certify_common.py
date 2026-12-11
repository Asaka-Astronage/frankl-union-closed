"""All k and all cut densities on the copied and homogeneous row majorant."""
from games import np,single_lp
from certify_records import I,Dec,h,ln,ln2,prepare
from functools import lru_cache
def verify(pl,pr,floor):
    m=1-I(pl);d0=h(m*m)-h(m)
    qs=['.65','.68','.73','.78','.82','.84','.8499','.85','.851','.852','.8524','.8526','.8528','.853','.8532','.8534','.8536','.8538','.854']
    data=[]
    for v in qs:
        q=I(v)
        if (m*h(q)/q).lo<=Dec('.295'):continue
        assert (m*(1-q*q)*ln(q/(1-q)) - h(m*m*m) + m*h(q)/q).lo>0
        b,_,F,H=prepare(m,q)
        data.append((b,ln(q/(1-q)),F))
    js=list(range(2,41))+[41]
    a=[I(1)/2**j for j in js[:-1]]+[I(0,Dec(2)**-41)]
    costs=[(j-1)*(1+2*aa) if floor and j<41 else I(40 if floor else 0) for j,aa in zip(js,a)]
    @lru_cache(None)
    def records(zl,zh):
        z=I(zl,zh)
        return [(d0,h(z)-h(m),H)]+[(b,(m-z)*s,F) for b,s,F in data]
    def check(lo,hi,zl,zh):
        s=1-I(lo,hi);g=2*s-1;da=[g-2*s*aa for aa in a]
        rows=[]
        for b,c,F in records(zl,zh):
            # B=Bfree+mean(cost); cost is a lower bound even for arity tail.
            bc=b+g*c
            rows.append([(f+k*c+l*bc).hi for f,k,l in zip(F,da,costs)]+[bc.hi])
        hc=[(k+g*c).hi for k,c in zip(da,costs)]+[g.hi]
        n=len(rows)
        lp=single_lp(np.r_[np.zeros(n+1),1],A_ub=np.c_[np.array(rows,float).T,hc,-np.ones(len(hc))].astype(float),
                     b_ub=np.zeros(len(hc)),A_eq=[np.r_[np.ones(n),0,0]],b_eq=[1],bounds=[(0,None)]*(n+1)+[(None,None)])
        if not lp.success or lp.fun>=0:return None
        w=[round(10**12*max(x,0)) for x in lp.x[:-2]];l=round(10**12*max(lp.x[-2],0))
        v=max((sum(I(x)*row[i] for x,row in zip(w,rows) if x)+I(l)*hc[i]).hi for i in range(len(hc)))
        if v<0:return (I(v)/sum(w)).hi
    stack=[(Dec(pl),Dec(pr),Dec(0),m.hi)];worst=-1;n=0
    while stack:
        lo,hi,zl,zh=stack.pop()
        v=check(lo,hi,zl,zh)
        if v is not None:
            n+=1;worst=max(worst,v);continue
        if max(hi-lo,zh-zl)<Dec('.0000001'):
            print('unresolved',lo,hi,zl,zh,flush=True);return
        if (hi-lo)*8>zh-zl:
            mid=(lo+hi)/2
            stack.extend([(lo,mid,zl,zh),(mid,hi,zl,zh)])
        else:
            mid=(zl+zh)/2;stack.extend([(lo,hi,zl,mid),(lo,hi,mid,zh)])
    print('accepted',floor,pl,pr,n,worst,flush=True)
if __name__=='__main__':
    for floor,first in [(True,'.39446'),(False,'.39608')]:
        for lo,hi in [(first,'.397'),('.397','.400'),('.400','.42'),('.42','.5')]:verify(lo,hi,floor)
