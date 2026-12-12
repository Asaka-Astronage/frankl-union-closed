from directed import *
p=I('.38890');s=1-p;T=I('8.59');theta=I('.523');r=1-theta
a=I('.125');g=2*s-1;A=h(a)/I(2).log();B=T-1+2*s*a/g;L=T*g
rho=I('.016');hinge=I('.5');eps=I('.0000025');feature=I('.103')

if not __debug__:
 raise RuntimeError('Verifier requires Python assertions')
assert getcontext().prec==50
assert p.l==p.u==D('.38890') and T.l==T.u==D('8.59') and theta.l==theta.u==D('.523')
assert a.l==a.u==D('.125') and feature.l==feature.u==D('.103')
