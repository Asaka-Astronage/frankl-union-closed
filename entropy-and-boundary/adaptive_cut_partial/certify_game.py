"""Dual tests for independently labeled cuts and shared nonnegative prices.

The worst late row is independent of t. Branch on its index. At its own
cut we can impose *both* unexposed rows, its copied row, and other copied
rows at their (optimistic) zero cut. All coefficients use Decimal enclosures.
"""
import csv
import sys
from functools import lru_cache
from row_game import TRACK, np
from certify_records import I, Dec, h, ln, prepare, single_lp
m = I(".610895")
rates = [I(".6845"), I(".85545")]
prepared = [prepare(m,q) for q in rates]
coeff_a = [I(1)/2**j for j in range(2,41)]+[I(0,Dec(2)**-41)]
d0 = h(m*m)-h(m)
g0=2*m-1

def affine(x,y,l,r):
    low=x+l*(y-x)
    high=x+r*(y-x)
    return I(min(low.lo,high.lo),max(low.hi,high.hi))

@lru_cache(maxsize=8192)
def rows(lo,hi):
    l,r=I(lo),I(hi)
    mid=(l+r)/2
    point=m*m+mid*(m-m*m)
    J=h(point)-mid*h(m)-(1-mid)*h(m*m)
    slope=(m-m*m)*ln((1-point)/point)-h(m)+h(m*m)
    result=[]
    for bu,cm,F,H in prepared:
        # Use the concave tangent to J(t)+ (1-t)bu.
        center=J+(1-mid)*bu
        common=center+(I(lo,hi)-mid)*(slope-bu)
        un=[affine(x,y,l,r) for x,y in zip(F,H)]+[affine(bu,d0,l,r),common]
        copied=F+[bu,(1-l)*cm]
        result.append((un,copied,F+[bu,cm]))
    return result

def constraints(worst,lo,hi):
    data=rows(lo,hi)
    ret=[z[0] for z in data]+[z[1 if i==worst else 2] for i,z in enumerate(data)]
    # Feasible at every p in the stated range.
    return ret+[[g0-2*m*a for a in coeff_a]+[g0,I(-1)]]

def upper_bound(matrix,weights):
    assert min(weights)>=0 and sum(weights[:-1])>0
    maximum=max(sum(I(w)*row[j] for w,row in zip(weights,matrix) if w).hi
                for j in range(len(matrix[0])))
    return (I(maximum)/sum(weights[:-1])).hi

def propose(matrix):
    upper=np.array([[float(c.hi) for c in row] for row in matrix])
    n=len(matrix)-1
    lp=single_lp(np.r_[np.zeros(n+1),1],A_ub=np.c_[upper.T,-np.ones(upper.shape[1])],
                 b_ub=np.zeros(upper.shape[1]),A_eq=[np.r_[np.ones(n),0,0]],b_eq=[1],
                 bounds=[(0,None)]*(n+1)+[(None,None)])
    assert lp.success
    return [round(1e11*max(0,x)) for x in lp.x[:-1]] if lp.fun<0 else None

def generate():
    with open('dual_boxes.csv','w',newline='') as stream:
        wr=csv.writer(stream)
        wr.writerow(['worst','lo','hi','un_low','un_high','copied_low','copied_high','budget'])
        for worst in range(len(rates)):
            stack=[(Dec(0),Dec(1))]
            while stack:
                lo,hi=stack.pop()
                matrix=constraints(worst,lo,hi)
                weights=propose(matrix)
                if weights and upper_bound(matrix,weights)<0:
                    wr.writerow([worst,lo,hi,*weights])
                else:
                    assert hi-lo>Dec('1e-7'),(worst,lo,hi)
                    mid=(lo+hi)/2
                    stack.extend([(mid,hi),(lo,mid)])

def replay():
    with open('dual_boxes.csv',newline='') as stream:
        reader=csv.reader(stream)
        next(reader)
        boxes=list(reader)
    assert {int(row[0]) for row in boxes}==set(range(len(rates)))
    for worst in range(len(rates)):
        edge=Dec(0);largest=Dec(-100);num=0
        for label,lo,hi,*raw in boxes:
            if int(label)!=worst:continue
            lo,hi=Dec(lo),Dec(hi)
            assert edge==lo<hi<=1 and len(raw)==5
            weights=list(map(int,raw))
            bound=upper_bound(constraints(worst,lo,hi),weights)
            assert bound<0
            largest=max(largest,bound);num+=1;edge=hi
        assert edge==1
        print('certified worst row',worst,'boxes',num,'largest upper',largest,flush=True)
if __name__=='__main__':
    if '--replay' not in sys.argv:generate()
    replay()
