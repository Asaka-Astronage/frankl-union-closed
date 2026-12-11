"""Reproduce the finite witness census, certified optima and coupling anatomy."""
import csv
import json
import math
from fractions import Fraction as F
from pathlib import Path

import numpy as np
from scipy.optimize import brentq
from scipy.special import entr,softmax

from solve_coupling import Transport

HERE=Path(__file__).resolve().parent
DATA=HERE/'certificates'
DATA.mkdir(exist_ok=True)

def sizes(w):
    return np.array([x.bit_count() for x in w])

def maximum(w,p):
    return max(sum(v for a,v in zip(w,p) if a>>j&1) for j in range(max(w).bit_length()))

def closure(gens):
    w={0}
    for g in gens: w|={a|g for a in w}
    return sorted(w)

def size_law(w,cap):
    if w==list(range(2**max(w).bit_length())):
        r=F(str(cap))
        return [r**a.bit_count()*(1-r)**(max(w).bit_length()-a.bit_count()) for a in w]
    k=sizes(w)
    beta=brentq(lambda b:maximum(w,softmax(-b*k))-cap,-2,20,xtol=1e-15)
    return softmax(-beta*k)

def lift():
    full=(1<<96)-1
    idx=0
    w=[]
    for a,m in enumerate([41,21,21,17]):
        w.append(full<<2|a)
        for _ in range(m-1):
            w.append((full^(1<<idx))<<2|a)
            idx+=1
    return w

def worst_rows():
    out={}
    for name in ['families','all4']:
        with (HERE.parent/'hybrid_k_attack'/f'{name}.csv').open() as fp:
            for row in csv.DictReader(fp):
                if row['mode']!='public' or row['protocol']!='full': continue
                for metric in ['Kunit','Xunit','Kmask','Xmask']:
                    key=(row['d'],row['law'],metric)
                    val=float(row[metric])
                    if key not in out or val<out[key][0]:
                        out[key]=(val,int(row['family']),int(row['V']),name)
    return out

def cases():
    w=lift()
    k=sizes([a&3 for a in w])
    for cap in [.38,.4,.45,.48]:
        theta=0 if cap==.38 else brentq(lambda h:softmax(h*k)@k/2-cap,0,3)
        yield f'lift_{cap}',w,softmax(theta*k),cap==.38
        p=softmax(theta*k)
        yield f'projection_{cap}',list(range(4)),[41,21,21,17] if cap==.38 else [sum(x for a,x in zip(w,p) if a&3==i) for i in range(4)],cap==.38
    # Full cardinality tilt and a descending hole-to-intact perturbation at fixed retained means.
    for cap in [.4,.45,.48]:
        sk=sizes(w)-96
        h=brentq(lambda t:softmax(t*sk)@k/2-cap,0,4)
        yield f'lift_fullsize_{cap}',w,softmax(h*sk),False
        hole=np.array([(a>>2).bit_count()<96 for a in w])
        h=brentq(lambda t:softmax(t*k+np.log(2)*hole)@k/2-cap,0,4)
        yield f'lift_hole_favored_{cap}',w,softmax(h*k+np.log(2)*hole),False
    for cap in [.385,.4,.45,.49]:
        r=F(str(cap))
        yield f'twins_{cap}',[0,3],[1-r,r],False
        yield f'twins8plus1_{cap}',[0,255,256,511],np.outer([1-r,r],[1-r,r]).ravel(),False
        w=[0,255,511]
        yield f'livechain_{cap}',w,[1-r,r/4,3*r/4],False
        yield f'chainratio_{cap}',[0,1,3],[1-r,r/4,3*r/4],False
    yield 'chain_source',[0,1,3],[.64,.09,.27],False
    for m in [.61089196495,.610895,.6,.55,.51]:
        pair=[]
        for rate in [.68446366804,.85]:
            omit=F(str(m))
            b=omit/F(str(rate))
            p=[omit,b-omit,1-b]
            pair.append(p)
            yield f'zero_{rate}_{m}',[0,1,3],p,False
        yield f'zero_product_{m}',[a|(b<<2) for a in [0,1,3] for b in [0,1,3]],np.outer(*pair).ravel(),False
    omit=F('.610895')
    rows=[]
    for rate in [F('.6845'),F('.8499')]:
        b=omit/rate
        row=[omit,b-omit,1-b]
        rows.append(row)
        yield f'certificate_row_{float(rate)}',[0,1,3],row,False
    yield 'certificate_rows_product',[a|(b<<2) for a in [0,1,3] for b in [0,1,3]],np.outer(*rows).ravel(),False
    yield 'late_chain_source',[0,255,511],[.7,.075,.225],False
    for cap in [.385,.4,.45,.49,.39621]:
        tau=F(1,500)
        b=(F(str(cap))-tau)/(1-tau)
        w=[]; p=[]
        for x in range(8):
            for z in range(4):
                bits=[x>>i&1 for i in range(3)]+[z>>j&1 for j in range(2)]
                bits += [(x>>i&1)|(z>>j&1) for i in range(3) for j in range(2)]
                w.append(sum(v<<i for i,v in enumerate(bits)))
                p.append(b**x.bit_count()*(1-b)**(3-x.bit_count())*tau**z.bit_count()*(1-tau)**(2-z.bit_count()))
        yield f'tag3x2_{cap}',w,p,False
    for d,code in [(4,36352),(4,57523)]:
        w=[x for x in range(2**d) if code>>x&1]
        yield f'source_{code}',w,[1]*len(w),True
        yield f'source_weighted_{code}',w,[1+(7*x+3)%11 for x in w],False
        if 0 in w:
            for cap in [.4,.45]: yield f'source_{code}_{cap}',w,size_law(w,cap),False
    for cap in [.4,.45]:
        rates=list(map(F, ['.07','.19','.33',str(cap)]))
        w=list(range(16))
        yield f'cube4_heterogeneous_{cap}',w,[math.prod(r if x>>i&1 else 1-r for i,r in enumerate(rates)) for x in w],False
    worst=worst_rows()
    (HERE/'selected_witnesses.json').write_text(json.dumps({'/'.join(key):v for key,v in worst.items()},indent=2))
    for d,law,code in sorted({(int(k[0]),k[1],v[1]) for k,v in worst.items()}):
        w=[x for x in range(2**d) if code>>x&1]
        yield f'archive_{d}_{code}_{law}',w,[1 if law=='uniform' else 1+(7*x+3)%11 for x in w],law=='uniform'
        if law=='uniform' and 0 in w:
            for cap in [.4,.45]: yield f'archive_{d}_{code}_{cap}',w,size_law(w,cap),False
    for name,w in [('cycle5',closure([3,6,12,24,17])),('cycle6',closure([3,6,12,24,48,33])),
                   ('cube4',list(range(16))),('M3',[0,3,5,6,7]),('family235',[0,1,3,5,6,7])]:
        yield name+'_uniform',w,[1]*len(w),True
        for cap in [.385,.4,.45,.48,.49,.499]:
            yield f'{name}_{cap}',w,size_law(w,cap),False
        if name=='cycle5':
            for e in [.8,.01,.001,.0001,-.15]:
                yield f'cycle5_beta_{e}',w,softmax(-e*sizes(w)),e<0

def analyze(w,p,join,matrix):
    q=np.bincount(join.ravel(),weights=matrix.ravel(),minlength=len(w))
    i,j=np.where(matrix>0)
    k=join[i,j]
    dist=sizes(w)[k]-sizes(w)[i]
    other=sizes(w)[k]-sizes(w)[j]
    mass=matrix[i,j]
    cover=np.array([a!=b and not any((a|c)==c and (b|c)==b and c not in (a,b) for c in w)
                    for a,b in zip([w[v] for v in i],[w[v] for v in k])])
    return dict(gain=float(entr(q).sum()-entr(p).sum()),diag=float(np.trace(matrix)),
                off_one_from_either=float(mass[(i!=j)&((dist==1)|(other==1))].sum()),
                off_multi_from_both=float(mass[(dist>1)&(other>1)].sum()),
                from_X_equal=float(mass[dist==0].sum()),from_X_one=float(mass[dist==1].sum()),
                from_X_many=float(mass[dist>=2].sum()),from_X_poset_cover=float(mass[cover].sum()),
                progress=float(mass@dist),edges_gt_1e_12=int((matrix>1e-12).sum()))

def swap(w,p):
    """Best one-pair comparable exchange, with exact optimal one-dimensional step."""
    best=0.
    choice=None
    for i,a in enumerate(w):
        for j,b in enumerate(w):
            if a|b!=b or p[i]<=p[j]: continue
            t=min(p[j],(p[i]-p[j])/2)
            gain=entr([p[i]-t,p[j]+t]).sum()-entr([p[i],p[j]]).sum()
            if gain>best: best=gain;choice=(a,b,t)
    return best,choice

def run():
    rows=[]
    for name,w,weights,derange in cases():
        for nd in ([False,True] if derange else [False]):
            label=name+('_deranged' if nd else '')
            t=Transport(w,weights,nd)
            path=DATA/(label+'.json')
            result=json.loads(path.read_text()) if path.exists() else {}
            if (result.get('words')!=t.words or result.get('p')!=list(map(str,t.exact))
                    or 'reference_r' not in result or (not nd and 'slope_P' not in result)):
                result=t.solve()
                if not nd: result.update(t.slope())
                path.write_text(json.dumps(result,separators=(',',':'))+'\n')
            assert float(result['gap_upper'])<1e-10 and float(result.get('D_gap_upper',0))<1e-9
            matrix=np.zeros(t.join.shape)
            for i,j,v in result['P']:matrix[i,j]=float(F(v))
            opt=analyze(w,t.p,t.join,matrix)
            iid=analyze(w,t.p,t.join,np.outer(t.p,t.p))
            gain,choice=swap(w,t.p)
            row=dict(name=label,N=len(w),pmax=maximum(w,t.p),**opt,iid_gain=iid['gain'],
                     iid_progress=iid['progress'],swap_gain=gain,swap_pair=str(choice),
                     D_plus=result.get('D_plus'),D_gap=result.get('D_gap_upper'),gap=result['gap_upper'])
            rows.append(row)
            print(label,opt['gain'],result['gap_upper'],flush=True)
    with (HERE/'results.csv').open('w') as fp:
        writer=csv.DictWriter(fp,fieldnames=rows[0]);writer.writeheader();writer.writerows(rows)
if __name__=='__main__': run()
