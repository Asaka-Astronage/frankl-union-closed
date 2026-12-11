"""Continuous one-rate test for three reported fits, with exact two-return receivers."""
from games import brentq,h as hf
from certify_records import I,Dec,h,ln,ln2
def calc(p,t,T,k,ord_,hyb,q):
    s=1-I(p);g=2*s-1;t=I(t);r=1-t;T=I(T);m=s
    hq=h(q);b=m/q;v=b*b;e=b*hq;u=v*h(q*q);bu=u-e;d=h(m*m)-h(m)
    x=2*m*q/(m+q)
    O=-2*e+2*m*(1-m)*ln2+u+v*(1-q*q)*h(2*q/(1+q))+(1-v)*h(x)
    pr=(1-v)*((1-x/4)*h((I('.5')-x/4)/(1-x/4))-3*x/4*h(I(1)/3)-(1-x)*ln2)
    def power(z,n):
        ans=I(1)
        for i in range(n):ans=ans*z
        return ans
    y=power(m,k);z=power(q,k)
    c0=h(t*m+r*y)-t*h(m)-r*h(y)+r*(power(b,k)*h(z)-e)
    c1=r*m*(1-power(q,k-1))*ln(q/(1-q))
    B=T+sum(I(w)*(2*s*(I(1)/2**j)/g-1) for j,w in ord_+hyb)
    un=B*(t*d+r*bu)+g*T*c0
    cp=B*bu+g*T*c1;lock=cp
    for family,ls in [('ord',ord_),('hyb',hyb)]:
        for j,w in ls:
            w=I(w);a=I(1)/2**j;A=h(a)/ln2
            F=v*h(q*q+2*a*q*(1-q))+(1-v)*h(a*x)-e-A*O+(pr if j==2 else 0)
            H=h(m*m+2*a*m*(1-m))-h(m)
            if family=='ord':
                un+=w*(t*H+r*F);cp+=w*F;lock+=w*F
            else:
                cm=m*(1-q)*ln(q/(1-q))
                un+=w*r*F;lock+=w*r*(1-A)*O;cp+=w*r*((1-A)*O+b*cm*(1-2*a))
    return un,cp,lock
def main():
    cfgs=[('.4','.921079','.683540',2,[(2,'.210781')],[(14,'.789219')]),
          ('.391','.649708','3.143370',3,[(3,1)],[]),
          ('.391','.757710','1.956912',12,[(2,'.497349'),(3,'.502651')],[])]
    for cfg in cfgs:
        p=cfg[0];m=1-float(p);qcap=brentq(lambda q:m*hf(q)/q-.295,m,.99)
        top=Dec(str(qcap+1e-9));lo=1-Dec(p)
        assert (I(lo)*h(I(top))/I(top)).hi<Dec('.295')
        stack=[(lo,top)];least=1;num=0
        while stack:
            a,b=stack.pop()
            if b-a>Dec('.003'):
                mid=(a+b)/2;stack.extend([(a,mid),(mid,b)]);continue
            net=min(j.lo for j in calc(*cfg,I(a,b)))
            if net>0:least=min(least,net);num+=1;continue
            assert b-a>Dec('1e-9'),(cfg,a,b,net)
            mid=(a+b)/2;stack.extend([(a,mid),(mid,b)])
        print('candidate p, common k',p,cfg[3],'full eligible q at m=s through',top,'boxes, certified lower on three rows',num,least,flush=True)
if __name__=='__main__':main()
