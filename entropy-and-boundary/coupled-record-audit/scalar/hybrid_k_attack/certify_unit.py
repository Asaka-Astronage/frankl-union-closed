"""Directed dual for paired unit-price hybrid and ordinary pools. Factor r at the endpoint."""
from games import np,single_lp
from certify_records import I,Dec,h,ln,ln2,prepare
from interval_arithmetic import hp
from functools import lru_cache

def verify(pl,pr,row_charge="0"):
    charge=Dec(row_charge)
    assert 0 <= charge <= 1
    m=1-I(pl); y=m*m; d0=h(y)-h(m)
    qs=['.639','.650','.655','.67','.676','.681','.6845','.689','.695','.7','.73','.78','.825','.8499','.8545','.8553','.85545']
    js=list(range(2,41))+[41]
    a=[I(1)/2**j for j in js[:-1]]+[I(0,Dec(2)**-41)]
    info=[]
    for qs0 in qs:
        q=I(qs0)
        if (m*h(q)/q).lo<=Dec('.295') or q.lo<m.hi:continue
        base,cm,F,H=prepare(m,q)
        b=m/q;v=b*b;t=2*m*q/(m+q)
        O=-2*b*h(q)+2*m*(1-m)*ln2+v*h(q*q)+v*(1-q*q)*h(2*q/(1+q))+(1-v)*h(t)
        late=[f-(1-h(aa)/ln2)*O for aa,f in zip(a,F)]
        cp=[b*cm*(1-2*aa) for aa in a]
        info.append((base,cm,F,late,cp))
    @lru_cache(maxsize=4096)
    def timing(tl,th):
        t=I(tl,th);r=1-t
        J=h(y+t*(m-y))-h(y)-t*(h(m)-h(y))
        # J/r via secant slope with one endpoint m; valid even at t=1.
        low=y+t*(m-y)
        jr=h(m)-h(y)-(m-y)*hp(I(low.lo,m.hi))
        if r.lo>0:
            zz=J/r
            jr=I(max(jr.lo,zz.lo),min(jr.hi,zz.hi))
        rows=[(d0,d0+jr,H,[I(0)]*len(a))]
        for bu,cm,F,late,cp in info:
            rows.append((bu,cm,F,cp))
            rows.append((bu+t*(d0-bu),jr+bu,[f+t*(ho-f) for f,ho in zip(F,H)],late))
        return rows
    def check(lo,hi,tl,th):
        s=1-I(lo,hi);g=2*s-1; r=1-I(tl,th)
        da=[g-2*s*aa for aa in a]
        rows=[]
        for base,c,ord_,hyb in timing(tl,th):
            rows.append([x.hi for x in [f+k*r*c for f,k in zip(ord_,da)]+[f+k*c for f,k in zip(hyb,da)]+[base+g*r*c]])
        coeff=[x.hi for x in [r*k for k in da]+da+[r*g]]
        n=len(rows)
        mat=np.c_[np.array(rows,float).T,np.array(coeff,float),-np.ones(len(coeff))]
        rhs=np.zeros(len(coeff))
        if charge:
            mat=np.vstack((mat,np.r_[0,np.full(n-1,float(charge)),0,0]))
            rhs=np.r_[rhs,float(lo)-1e-10]
        lp=single_lp(np.r_[np.zeros(n+1),1],A_ub=mat,b_ub=rhs,A_eq=[np.r_[np.ones(n),0,0]],b_eq=[1],
                     bounds=[(0,None)]*(n+1)+[(None,None)])
        if not lp.success or lp.fun>=0:return None
        ww=[round(10**12*max(v,0)) for v in lp.x[:-2]]
        l=round(10**12*max(lp.x[-2],0))
        if charge*sum(ww[1:]) > lo*sum(ww):return None
        val=max((sum(I(w)*row[i] for w,row in zip(ww,rows) if w)+I(l)*coeff[i]).hi for i in range(len(coeff)))
        if val<0:return (I(val)/sum(ww)).hi
    stack=[(Dec(pl),Dec(pr),Dec(0),Dec(1))]; n=0;worst=-1
    while stack:
        lo,hi,tl,th=stack.pop()
        val=check(lo,hi,tl,th)
        if val is not None:n+=1;worst=max(val,worst);continue
        if max(hi-lo,th-tl)<Dec('.0000001'):
            raise RuntimeError(('unresolved',lo,hi,tl,th))
        if (hi-lo)*14>th-tl:
            mid=(lo+hi)/2
            stack.extend([(lo,mid,tl,th),(mid,hi,tl,th)])
        else:
            mid=(tl+th)/2
            stack.extend([(lo,hi,tl,mid),(lo,hi,mid,th)])
    print('accepted',pl,pr,n,'max scaled column bound',worst,flush=True)
if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("--row-charge",default="0",help="E2 scalar cost of each construction row")
    parser.add_argument("--range",nargs=2,metavar=("LOW","HIGH"))
    args=parser.parse_args()
    for lo,hi in ([args.range] if args.range else [('.389105','.38913'),('.38913','.3893'),('.3893','.39'),('.39','.392'),('.392','.4'),('.4','.42'),('.42','.5')]):
        verify(lo,hi,args.row_charge)
