"""Independent replay of exported primal and dual witnesses without any optimizer."""
from pathlib import Path
from fractions import Fraction as F
from decimal import Decimal as D,localcontext
import csv
import json

def dec(x):
    return D(x.numerator)/D(x.denominator)

def law(plan,w,p,nd):
    n=len(w)
    index={a:i for i,a in enumerate(w)}
    rows=[F(0)]*n
    cols=[F(0)]*n
    out=[F(0)]*n
    for i,j,v in plan:
        v=F(v)
        assert v>0 and (not nd or i!=j)
        rows[i]+=v; cols[j]+=v; out[index[w[i]|w[j]]]+=v
    assert rows==cols==p
    return out

def run():
    with localcontext() as ctx:
        ctx.prec=95
        table=list(csv.DictReader(open('results.csv')))
        max_h=max_d=D(0)
        for rec in table:
            name=rec['name']
            file=Path('certificates')/(name+'.json')
            data=json.loads(file.read_text())
            w=data['words'];p=list(map(F,data['p']))
            nd=name.endswith('_deranged')
            q=law(data['P'],w,p,nd)
            ref={int(k):F(v) for k,v in data['reference_r'].items()}
            assert sum(ref.values())==1 and min(ref.values())>0
            psi={w[k]:-dec(v).ln() for k,v in ref.items()}
            alpha=list(map(D,data['alpha'])); beta=list(map(D,data['beta']))
            for i,a in enumerate(w):
                for j,b in enumerate(w):
                    if nd and (i==j or max(p)==F(1,2) and max(p[i],p[j])<F(1,2)):continue
                    assert alpha[i]+beta[j]>=psi[a|b]
            upper=sum(dec(v)*(a+b) for v,a,b in zip(p,alpha,beta))
            entropy=-sum(dec(v)*dec(v).ln() for v in q if v)
            gap=upper-entropy
            assert 0<=gap<=D(rec['gap'])<D('1e-10')
            max_h=max(max_h,D(rec['gap']))
            if nd:continue
            qp=law(data['slope_P'],w,p,False)
            prices=dict(zip(w,[dec(x).ln() for x in p]))
            u=list(map(D,data['slope_potential']))
            assert all(u[i]+u[j]<=prices[a|b] for i,a in enumerate(w) for j,b in enumerate(w))
            slope_gap=sum(dec(z)*prices[a]-2*dec(x)*v for z,a,x,v in zip(qp,w,p,u))
            assert 0<=slope_gap<=D(rec['D_gap'])<D('1e-9')
            max_d=max(max_d,D(rec['D_gap']))
        print('finite certificates',len(table),'max entropy gap upper',max_h,'max slope gap upper',max_d)
if __name__=='__main__':run()
