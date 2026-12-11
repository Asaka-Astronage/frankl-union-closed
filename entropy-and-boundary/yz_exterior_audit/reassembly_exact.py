"""Symbolic coefficient checks for (8.4) and the maximal-first and dominated reassemblies."""
from fractions import Fraction as F
from exact_chains import Log
def v(name):return Log({name:F(1)})
def eq(name,x):
    assert not x,(name,x)
    print(name,'formal residual 0')
T=F('9.55');s=F('.61120');g=2*s-1;a=F('.12875');sig=a*(1-g)/g
L=T*g;B=T+(1-(1-a)*(1+g))/g
c=F('6.121807717454');w=F('.84950838');b=F('.97')
la,xi,i0,io,D,Q,E,J,Jp,Gam,kl,disp,refund=[v(k) for k in 'la xi i0 io D Q E J Jp Gam kl disp refund'.split()]
price=F(0)
for ar,mix in [(2,F('.03')),(3,F('.97'))]:
    h=F(1,2**ar)
    z=(ar-1)*la-Gam-Jp
    orientation=h*(D-z-2*Jp*F(1,ar)+J)
    cf=(1-h)*(E-z)+orientation+kl
    eq('arity %s grouped fibre'%ar,cf-((1-h)*E+h*D-(ar-1)*la+Gam+(1-2*h/ar)*Jp+h*J+kl))
    info=(ar-1)*la-Gam-(1-F(1,ar))*Jp
    eq('arity %s endpoint info and prefix'%ar,cf-2*h*info-((1-h)*E+h*D-(ar-1)*(1+2*h)*la+(1+2*h)*Gam+(1+2*h-4*h/ar)*Jp+h*J+kl))
    price+=mix*(ar-1)*(1+2*h)
assert price==F('2.47')
PD,JD,QR,DR,JPR,BD,GAP,UD,OM,CR,nuR,cnuR,SmarkR=[v(n) for n in 'PD JD QR DR JPR BD GAP UD OM CR nuR cnuR SmarkR'.split()]
DD=GAP-UD;QD=2*GAP+BD;CD=OM-GAP-UD
la=CR+CD-xi-i0
nuD=la-io-nuR
stR=(T+sig+a)*QR-(T+sig)*DR+JPR+b*SmarkR
stD=(T+sig+a)*QD-(T+sig)*DD+L*PD+a*JD
base=stD+stR+(B-price)*la+B*(xi+i0)-b*cnuR+disp+refund
br=stD+stR+w*(DD-QD)+w*(CR+BD+OM)+(B-w)*(xi+i0)+(B-price-b*c-w)*la+b*c*io+b*(c*(nuD+nuR)-cnuR)+disp+refund
eq('B.3 full allocation',base-br)
dom=L*PD+a*JD+(T+sig+a)*BD+(T+sig+2*a-w)*GAP+(T+sig-w)*UD+w*(CR+OM)+b*c*(i0+io+nuD)
rest=stR+(B-w)*xi+(B-w-b*c)*i0+(B-price-b*c-w)*la+b*(c*nuR-cnuR)+disp+refund
eq('B.4 full allocation',base-dom-rest)
print('net lambda coefficient',B-price-b*c,'after transfer',B-price-b*c-w)
