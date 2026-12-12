"""Replay signed local upper bounds. HiGHS proposes integer duals only in --build mode."""
import argparse
import csv
import sys
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "yz_squeeze_hybrid"))
from certify_records import I, Dec, h, ln, prepare, single_lp, np

# Each final column for arities >=41 uses the upper endpoint from prepare().
ARITIES = list(range(2, 42))
A = [I(1) / 2**j for j in ARITIES[:-1]] + [I(0, Dec(2)**-41)]
COST = [(j-1)*(1+2*a) if j<41 else I(40) for j,a in zip(ARITIES,A)]
CASES = {
    "receipt": (".3899", [".6845", ".85515"], ".295"),
    "receipt30": (".390", [".6845", ".85208"], ".30"),
    "B2": (".389105", [".6873", ".85236", ".85545"], ".295"),
    "S22": (".389105", [".6873", ".85236", ".85545"], ".295"),
    "both30": (".389105", [".6873", ".85236"], ".30"),
}

@lru_cache(None)
def instance(case):
    p, rates, emin = CASES[case]
    m = 1-I(p)
    g = 2*m-1
    table = []
    for x in rates:
        q=I(x)
        assert (m*h(q)/q).lo>Dec(emin)
        table.append(prepare(m,q))
    # Variables are all w_j followed by B,L. Each constraint is >=0.
    budget = [[g-2*m*a for a in A]+[g,I(-1)]]
    cost = [v + (I("1.750972") if case=="S22" and j==2 else 0)
            for j,v in zip(ARITIES,COST)]
    budget.append([-v for v in cost]+[I(1),I(0)])
    if case=="B2":
        budget.append([1-(I("20.7")+2*m/g)*a for a in A]+[I(1),I(0)])
    if case=="both30":
        # Necessary on the convex hull of the B2 scalar / full S22-reserve branches.
        budget.append([1-I("2.4")-(I("1.78")+2*m/g)*a for a in A]+[I(1),I(0)])
    return m,table,budget

def linear_endpoints(left,right,l,r):
    x=left+l*(right-left)
    y=left+r*(right-left)
    return I(min(x.lo,y.lo),max(x.hi,y.hi))

def matrix(case,lo,hi):
    m,table,budgets=instance(case)
    l,r=I(lo),I(hi)
    t=(l+r)/2
    x=m*m+t*(m-m*m)
    d=h(m*m)-h(m)
    J=h(x)-h(m*m)+t*d
    slope=(m-m*m)*ln((1-x)/x)+d
    rows=[]
    for b,c,f,H in table:
        # Copied row already maximized at zero. Upper tangent for the unexposed row.
        rows.append(f+[b,c])
        late=J+(1-t)*b+(I(lo,hi)-t)*(slope-b)
        rows.append([linear_endpoints(v,u,l,r) for v,u in zip(f,H)]
                    +[linear_endpoints(b,d,l,r),late])
    return rows+budgets,len(rows)

def bound(mat,n,weights):
    assert len(weights)==len(mat) and min(weights)>=0 and sum(weights[:n])>0
    col=[sum((I(k)*row[j] for k,row in zip(weights,mat) if k),I(0)).hi
         for j in range(len(mat[0]))]
    if max(col[-2:])>0:
        return Dec("Infinity")
    return (I(max(col[:-2]))/sum(weights[:n])).hi

def propose(mat,n):
    U=np.array([[float(x.hi) for x in row] for row in mat])
    opt=single_lp(np.r_[np.zeros(len(mat)),1], A_ub=np.c_[U.T,-np.ones(U.shape[1])],
                  b_ub=np.zeros(U.shape[1]), A_eq=[np.r_[np.ones(n),np.zeros(len(mat)-n+1)]],
                  b_eq=[1],bounds=[(0,None)]*len(mat)+[(None,None)])
    assert opt.success,opt.message
    return [round(10**12*max(v,0)) for v in opt.x[:-1]]

def run(case,build=False):
    path=HERE/f"dual_{case}.csv"
    if build:
        saved=[]
        stack=[(Dec(0),Dec(1))]
        while stack:
            lo,hi=stack.pop()
            mat,n=matrix(case,lo,hi)
            w=propose(mat,n)
            if bound(mat,n,w)<0:
                saved.append([lo,hi,*w])
                continue
            assert hi-lo>Dec("1e-8"),(case,lo,hi)
            mid=(lo+hi)/2
            stack.extend([(mid,hi),(lo,mid)])
        with path.open("w",newline="") as f:
            csv.writer(f).writerows(saved)
    edge=Dec(0)
    worst=Dec(-100)
    with path.open() as f:
        for k,(lo,hi,*ws) in enumerate(csv.reader(f),1):
            lo,hi=Dec(lo),Dec(hi)
            assert edge==lo<hi<=1
            mat,n=matrix(case,lo,hi)
            upper=bound(mat,n,list(map(int,ws)))
            assert upper<0,(case,lo,hi,upper)
            worst=max(worst,upper)
            edge=hi
    assert edge==1
    print(case,"p >=",CASES[case][0],"e >",CASES[case][2],"boxes",k,"worst upper",worst,flush=True)

def anchor():
    m=I(".61")
    b,_,f,H=prepare(m,I(".6845"))
    B=I(281)/44
    L=I(33)/25
    d=h(m*m)-h(m)
    E=B*d+H[0]
    F=(B+L)*b+f[0]
    # Independent full-domain upper check by concave tangents.
    grid=[Dec(i)/1024 for i in range(1025)]
    worst=Dec(-10)
    for l,r in zip(grid,grid[1:]):
        mid=I((l+r)/2)
        x=m*m+mid*(m-m*m)
        J=h(x)-h(m*m)+mid*d
        y=F+mid*(E-F)+L*J
        dy=E-F+L*((m-m*m)*ln((1-x)/x)+d)
        worst=max(worst,(y+(I(l,r)-mid)*dy).hi)
    assert worst<Dec("-.00557")
    print("pure 2, .390 T=6 q=.6845 unexposed sup upper",worst)

    def derivative(t):
        x=m*m+t*(m-m*m)
        return E-F+L*((m-m*m)*ln((1-x)/x)+d)
    lo,hi=Dec(0),Dec(1)
    assert derivative(I(lo)).lo>0 and derivative(I(hi)).hi<0
    for _ in range(96):
        mid=(lo+hi)/2
        sign=derivative(I(mid))
        if sign.lo>0:
            lo=mid
        else:
            assert sign.hi<0
            hi=mid
    t=I(lo,hi)
    J=h(m*m+t*(m-m*m))-h(m*m)+t*d
    maximum=F+t*(E-F)+L*J
    assert maximum.hi<worst
    print("unique maximizing t",lo,hi,"exact row maximum enclosed",maximum.lo,maximum.hi)

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build",action="store_true")
    parser.add_argument("cases",nargs="*",default=list(CASES))
    args=parser.parse_args()
    anchor()
    for case in args.cases:
        run(case,args.build)
