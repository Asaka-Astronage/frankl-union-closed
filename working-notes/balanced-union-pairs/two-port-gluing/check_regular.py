"""Two-variable feasibility for a bag with equally frequent terminals below 1/2."""
from collections import Counter
from itertools import combinations
from check_tables import census, rows, degree


def feasible(inequalities):
    # Eliminate t from a*t+b*s >= c (optionally strict), then s.
    def eliminate(ineq):
        low,high,flat=[],[],[]
        for co,c,strict in ineq:
            v,*rem=co
            if v==0:
                flat.append((rem,c,strict))
            elif v>0:
                low.append((v,rem,c,strict))
            else:
                high.append((v,rem,c,strict))
        for u,x,c,s in low:
            for v,y,d,t in high:
                flat.append(([-v*i+u*j for i,j in zip(x,y)],-v*c+u*d,s or t))
        return flat
    return all(c<0 if strict else c<=0 for _,c,strict in eliminate(eliminate(inequalities)))


def run(n):
    st=Counter()
    example=None
    for mask,weight,_ in census(n):
        if not mask>>(2**n-1): continue
        f=rows(mask)
        for i,j in combinations(range(n),2):
            cells=tuple(tuple(x for x in f if (x>>i&1)+2*(x>>j&1)==s) for s in range(4))
            d,a,b,h=map(len,cells)
            if min(d,a,b,h)==0 or d<=h: continue
            # Weights of 00,10,01,11 proportional to t+s,1,1,t.
            # Data frequency <= common terminal frequency.
            ineq=[([1,0],0,True),([0,1],0,True)]
            for k in range(n):
                if k in (i,j): continue
                du,au,bu,hu=[degree(c,1<<k) for c in cells]
                mult=d*a*b*h
                coeff_t=mult-du*a*b*h-hu*d*a*b
                coeff_s=-du*a*b*h
                rhs=au*d*b*h+bu*d*a*h-mult
                ineq.append(([coeff_t,coeff_s],rhs,False))
            st['d>h tested']+=weight
            if feasible(ineq):
                st['feasible']+=weight
                if example is None: example=(f,i,j)
    print('regular',n,dict(st),'example',example,flush=True)


if __name__=='__main__':
    for n in range(2,6):
        run(n)
