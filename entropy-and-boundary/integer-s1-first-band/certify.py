"""Integer local inequalities for all pure triple systems on ten points."""
from math import comb
from pathlib import Path
import sys, json
import numpy as np
P=json.loads(Path('prices.json').read_text())
scale=P['scale']
def rank_bound():
    # Bound the coefficient left at each possible (core size, number of roots).
    def residual(r,t):
        s=r+t
        z=scale*((t==1)-(t==0))
        if r and s<=6:z-=comb(10-s,6-s)*P['sub'][comb(s-2,2)+t]
        if s>=3:z-=t*P['link'][s-3]
        for h,k,p in P['pairs']:
            assert 0<p<=scale and 0<=h<=8 and k>=1
            if r==h:z-=p*([-k*(k+1),2*k,-2][t] if t<=2 else 0)
            if r==h+1:z-=p*((9-h)*(t==0)-(t==1))
            if r==h+2 and not t:z+=p*(h+2)
        for h,k,p in P['down']:
            assert 0<p<=scale and k>0
            if r==h:z-=p*(k*(t==k)-(11-h-k)*(t==k-1))
        return z
    return [max(residual(s-t,t) for t in range(s+1) if s-t not in (1,2)) for s in range(11)]
def main(work):
    assert 0<scale<=10**6 and max(map(abs,P['sub']+P['price']+P['link']))<=10**6
    six=np.loadtxt(work/'six.dat',dtype='int64')
    nine=np.fromfile(work/'nine.bin',dtype=np.uint16).reshape(-1,42).astype('int64')
    assert len(six)==2119 and len(nine)==274416
    assert (six[:,10:44].sum(axis=1)==6).all() and (nine[:,8:].sum(axis=1)==126).all()
    m6=int(max(six[:,:10]@P['sub']-six[:,10:44]@P['price']))
    m9=int(max(nine[:,:8]@P['link']+nine[:,8:]@P['price']))
    res=rank_bound()
    bound=sum(comb(10,s)*v for s,v in enumerate(res))+210*m6+10*m9
    print('Residuals',res,'local maxima',m6,m9,'bound',bound,'/',scale,'floor',bound//scale,'bottom removed',bound//scale-9)
    assert bound < 254*scale
    (work/'expected').write_text(' '.join(map(str,P['sub']+P['link']+P['price']+[m6,m9]+res))+'\n')
if __name__=='__main__':main(Path(sys.argv[1]))
