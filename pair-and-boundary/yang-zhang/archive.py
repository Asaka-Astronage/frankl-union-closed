"""Decode the R3 conditional witness and evaluate identifiable YZ terms."""
import csv, gzip,json
from fractions import Fraction
from pathlib import Path
from math import fsum
from scalar import *
from balance import push,lookup,local_ce,cond,union
model=Path(__file__).with_name('cap-equal-s005.json.gz')
data=json.loads(gzip.decompress(model.read_bytes()))
m=1-float(data['p'])
def evaluate(one):
    xs,ps=zip(*one)
    mean,e,psi,q=features(xs,ps)
    u=fsum(p*z*h(x*y) for x,p in one for y,z in one)
    # These are the two exact terms H(U_j,i | fine predecessor pair) in a
    # resampling experiment where the conditioning prefix determines both rates
    # up to interchange (otherwise extra information is required).
    fine=[fsum(p*z*h(x*y+2**-j*(x+y-2*x*y)) for x,p in one for y,z in one) for j in (2,3)]
    piece='exterior' if e<=.295 else 'outer' if q<=.629 else 'lower' if q<=.8 else 'adjacent' if q<=.844 else 'other'
    value=score(mean,q,one,one) if piece=='lower' else None
    # Use two explicit choices of copied cut, on a nested-prefix encoding
    # which reveals the unordered pair of one-arm forecasts in its count.
    K=sum(px*py*kernel(x*y,x+y-2*x*y) for x,px in one for y,py in one)
    core=-(B+L)*d0+L*(mix(mean,mean*mean)-mix(s,s*s))-f(s)-2*A*mean*(1-mean)*ln2-beta*e+M*u+K
    copied=sum(p*h(x*x) for x,p in one)-k*sum(p*(x-mean)**2 for x,p in one)
    return mean,e,psi,q,u,*fine,core+L*u,core+L*copied,piece,value

if __name__=='__main__':
    from collections import defaultdict
    results=defaultdict(list)
    high=data['phases'];sc=data['value_scale'];ts=data['time_scale']
    with open('archive_phases.csv','w',newline='') as file:
        writer=csv.writer(file);writer.writerow(('phase','duration','n_atoms','mean','entropy','feature','fit','iid_u','fine_pool_h2','fine_pool_h3','Delta_empty_cut','Delta_copied_prefix','range','B18_S'))
        for i,(na,nb,dur) in enumerate(high):
            a,b=na/sc,nb/sc
            one=[(x,p) for x,p in [(0,1-a),((m-b)/(a-b),a-b),(1,b)] if p>0]
            vals=evaluate(one)
            writer.writerow((i,dur/ts,len(one),*vals))
            results[(len(one),vals[-2])].append((i,dur/ts,vals))
    for key,rows in results.items():
        print(key,'count',len(rows),'duration',sum(z[1] for z in rows),'fit range',min(z[2][3] for z in rows),max(z[2][3] for z in rows))
        if rows[0][2][-1] is not None:
            print('minimum (S,index)',min((z[2][-1],z[0]) for z in rows))
    for i in (0,len(high)-1):
        for rows in results.values():
            for j,w,vals in rows:
                if j==i:print('phase',i,vals)
    live=float(data['middle_live'])
    middle=[(0,1-m/live),(live,m/live)]
    a=float(Fraction(data['ambiguous']))
    print('middle',evaluate(middle))
    print('low',evaluate([(0,1-m-a/2),(.5,a),(1,m-a/2)]))
    # Exhibit two completions of exactly the same middle Q-law giving
    # different independent receiving terms. First coordinate is the prefix.
    for live_prefix in (0,1):
        prob=m/live
        law={(live_prefix,0):m,(live_prefix,1):prob-m,(1-live_prefix,1):1-prob}
        pair={(x,y):p*z for x,p in law.items() for y,z in law.items()}
        ref=lookup(law,lambda x:x[1],lambda x:x[0])
        R=local_ce(pair,lambda pair:union(*pair)[1],lambda pair:union(*pair)[0],ref)-cond(pair,lambda pair:union(*pair)[1],lambda pair:pair[0][0]+pair[1][0])
        print('same middle law live prefix',live_prefix,'R_i',R)

    from balance import check
    for label,one in [('middle',middle),('three-atom high',[(0,1-high[-1][0]/sc),((m-high[-1][1]/sc)/((high[-1][0]-high[-1][1])/sc),(high[-1][0]-high[-1][1])/sc),(1,high[-1][1]/sc)])]:
        one=sorted(one,reverse=True)
        prefixes=[(0,0),(1,0),(1,1)][:len(one)]
        law={pre+(val,):wt*prob for (rate,wt),pre in zip(one,prefixes) for val,prob in ((0,rate),(1,1-rate)) if wt*prob>0}
        residuals=check(law,3)
        print('archive-marginal completion',label,'residuals',residuals)
        assert max(map(abs,residuals))<2e-12
