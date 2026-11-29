"""Count a one-peel witness with exact integers."""
from math import comb
from itertools import product

# r W-groups of v points, r B-groups of b points. C is INSIDE the first W-group.
r,v,k,b,e,g,s,m,z,M=3,331,10,208,4,6,14,5,16,41080

def binoms(n,j):return sum(comb(n,i) for i in range(j+1))

def census():
    P=binoms(v,k)-1
    A=binoms(b,e)
    local_min=comb(v,k)*comb(b,e)
    missing=binoms(v-1,k-1)
    allowed_b=binoms(b-1,e)
    Q=1+g*M
    dense=1+r*P
    L=r*P*A+(A+1)**r
    S=2**(g*s)+g*M*2**(m*s)
    H=S+Q*dense
    lowmins=1+r*local_min
    highmins=g*(M+1).bit_count()
    total=L+H
    after=total-lowmins-highmins
    base=L-missing*A+(dense-missing)*Q
    extra=(2**(g*s)+m*M*2**(m*s))//2
    w_removed=lowmins-comb(v-1,k-1)*comb(b,e)
    df_b=allowed_b*(P+(A+1)**(r-1))+H
    df_w=base+extra-w_removed
    df_out=base-w_removed
    assert g*s<=v and r*v-k>g*s and 2**(z-1)<=M<2**z
    assert M>0 and 0<m<g and 0<e<b and 0<k<v
    assert 2*df_b<total and 2*H<total
    assert 2*df_w<after and 2*df_out<after
    return dict(points=r*(v+b)+g*z,L=L,H=H,F=total,removed_L=lowmins,removed_H=highmins,D=after,
                whole_B=df_b,whole_Z_upper=H,peeled_C=df_w,peeled_W_out=df_out,
                margin_B=total-2*df_b,margin_W=after-2*df_w)
if __name__=='__main__':
    for key,value in census().items():print(key,value)
