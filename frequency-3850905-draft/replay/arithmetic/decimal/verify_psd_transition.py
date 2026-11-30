"""Certify a positive-semidefinite bit transition and a signed entropy kernel.

Matrices u, v, w are stored by coordinate: each row is one feature on all
grid nodes. The result is the exact effective kernel for independent nodes.
"""
from fractions import Fraction
from pathlib import Path
from functools import lru_cache
import json,sys,math
from replay_dual import h,D

@lru_cache(maxsize=None)
def entropy_lower(n,d):
    return h(n,d).lo

def verify_witness(grid,unit,data,required_history_cap=None,residual=None):
    assert type(unit)is int and unit>0 and all(type(a)is int for a in grid)
    assert grid==sorted(set(grid)) and grid[0]==0 and grid[-1]==unit
    n=len(grid);us=data.get('u_scale',unit);fs=data.get('feature_scale',unit)
    assert type(us)is int and us>0 and type(fs)is int and fs>0
    rn,rd=data['rho'];assert type(rn)is int and type(rd)is int and 0<=rn<=rd and rd>0
    cn,cd=data.get('current_cap',data['rho'])
    assert type(cn)is int and type(cd)is int and 0<=cn<=cd and cd>0
    if required_history_cap is not None:
        # The caller supplies an independently verified upper bound for every
        # earlier coordinate of this same coupling, since its fiber restart.
        assert Fraction(*required_history_cap)<=Fraction(rn,rd)
    u=data['u'];v=data.get('v',[]);w=data.get('w',[]);c=data['c']
    assert len(c)==n and all(type(a)is int for a in c)
    for bank in (u,v,w):
        assert all(len(row)==n and all(type(t)is int for t in row) for row in bank)
    def weights(name,bank):
        weight=data.get(name+'_weights',[1]*len(bank))
        div=data.get(name+'_weight_scale',1)
        assert len(weight)==len(bank) and all(type(a)is int and a>=0 for a in weight)
        assert type(div)is int and div>0
        return weight,div
    wu,du=weights('u',u);wv,dv=weights('v',v);ww,dw=weights('w',w)
    feature_common=math.lcm(dv,dw)
    xx=unit*unit;uu=us*us*du
    for i,a in enumerate(grid):
        assert cd*sum(a0*row[i]**2 for a0,row in zip(wu,u))*xx<=cn*a*(unit-a)*uu,('node rho',i)
    rawden=2*fs*fs*feature_common;effden=rd*rawden;prodden=xx*uu
    margins=[];effective=[]
    for i,a in enumerate(grid):
        for j in range(i,n):
            b=grid[j];z=sum(a0*row[i]*row[j] for a0,row in zip(wu,u))*xx
            n11=a*b*uu+z
            table=(n11,a*(unit-b)*uu-z,(unit-a)*b*uu-z,(unit-a)*(unit-b)*uu+z)
            assert min(table)>=0 and sum(table)==prodden,('transition',i,j)
            minus=(feature_common//dv)*sum(a0*(row[i]-row[j])**2 for a0,row in zip(wv,v))
            plus=(feature_common//dw)*sum(a0*(row[i]-row[j])**2 for a0,row in zip(ww,w))
            base=2*fs*(c[i]+c[j])*feature_common-minus
            gap=entropy_lower(n11,prodden)*rawden-(base+plus)*D
            if residual is not None:
                dd,rr=residual;assert type(dd)is int and dd>0
                gap=gap*dd-rr[len(effective)]*D*rawden
            assert gap>=0,('entropy',i,j,gap)
            margins.append(gap)
            effective.append(rd*base+(rd-rn)*plus)
    return effden,effective,Fraction(min(margins),D*rawden*(residual[0] if residual else 1))
