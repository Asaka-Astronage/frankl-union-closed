"""Rational parameter and binomial checks for (12), (16), (17), (18), (19), (25)."""
from fractions import Fraction as F
from math import comb


def ceil(x):
    return -(-x.numerator//x.denominator)


def evenup(x):
    return 2*ceil(x/2)


def choose(E0,E,sigma,a,skeleton=0):
    rho=1/E
    tr=(1-sigma)*rho
    om=sigma*rho
    low=max(F(1,2),1-1/E0,skeleton*rho)
    high=min(1-rho,1-tr-a*rho)
    assert low<high
    beta=(low+high)/2
    cost=(beta+low)/2
    urate=1+(beta-F(1,2))/4
    vp=beta+tr+(beta-tr)/8
    alpha=min(F(1,8),(beta-om)/(8*urate),(beta-tr)/(4*beta))
    epsilon=min(alpha/8,(beta-tr)/(32*vp))
    for k in range(8,64):
        P0=2**k
        u=ceil(urate*P0)
        v=evenup(beta*P0)
        v1=evenup(vp*P0)
        tau=tr*P0
        omega=om*P0
        Q0=cost*P0
        tests={
            'width':P0<u,
            'half window':1+F(u,2)<v,
            'old product':Q0<v,
            'mandatory holes':skeleton*rho*P0<v,
            'horizontal mass':v+tau<P0,
            'vertical capacity':v+tau<v1<2*u,
            'thin corner':tau+1+(alpha+epsilon)*v<v,
            'wide corner':1+(1-alpha+epsilon)*v<v,
            'neutral corner':1+(F(1,2)+epsilon)*v1<v,
            'leakage':v+tau+a*rho*P0<P0
        }
        if sigma:
            bits=(2*u+1).bit_length()
            tests.update({
                'new high rows':omega+2+4*u*(alpha+epsilon)<v,
                'binomial initial terms':omega>3*bits,
                'integer binomial overhead':ceil(omega)+3+2*bits+tau+v<P0,
                'threshold below centre':ceil(omega)+1 < u//2,
            })
        if all(tests.values()):
            return P0,u,v,v1,high-low
    raise AssertionError(tests)


def table():
    examples=[
        (F(3),F(3001,1000),F(99,100),F(99,100)),
        (F(3),F(31,10),F(0),F(3,100)),
        (F(2750002,10**6),F(3),F(0),F(908,10000)),
        (F(3),F(4501,1000),F(1,2),F(1)),
        (F(4),F(12001,1000),F(0),F(2)),
        (F(3),F(300001,100000),F(999,1000),F(999,1000)),
    ]
    for case in examples:
        p,u,v,w,margin=choose(*case)
        print('E0 E sigma a | P0 u v vprime | rational beta interval width',*(str(x) for x in case),'|',p,u,v,w,'|',margin)
    assert F(12,11)*F(2750002,10**6)-3==F(3,1375000)
    print('exact excess above cubic at a=1/11:',F(12,11)*F(2750002,10**6)-3)


def binomial_check():
    samples=0
    for u in (60,100,200,340,512,820):
        for omega in (u//25,u//10,u//4,2*u//5):
            limit=1<<(omega+1)
            q=1
            while comb(2*u,q)-2*comb(u,q)<limit:
                q+=1
            assert q<=u//2
            partial=sum(comb(2*u,i) for i in range(q+1))
            assert partial<=1<<(omega+3+2*(2*u+1).bit_length())
            samples+=1
    print('integer minimal q and partial binomial sums:',samples)


def separated_core():
    P=10**6
    u=F(101,100)*P
    v=F(17,25)*P
    tau=F(1,10000)*P
    vp=v+2*tau
    a=F(1,8)
    e=F(1,500)
    Q=F(669,1000)*P
    terms=[Q,1+u/2,1+(1-a+e)*v,1+(F(1,2)+e)*vp,1+(a+e)*v]
    assert max(terms)+3*tau<v
    assert v+tau<vp<2*u and v+tau<P
    print('separating two upper sets, spare exponent beyond 3*tau:',v-max(terms)-3*tau)


if __name__=='__main__':
    table()
    binomial_check()
    separated_core()


def core_tail(E0, a, g, E, k=None):
    rho=1/E
    low=max(1-1/E0+g*rho,(1+2*g)*rho)
    high=1-(1+a)*rho
    if k is not None:
        high=min(high,k*rho)
    assert low<high, (low, high)
    beta=(low+high)/2
    alpha_low=g*rho/beta
    alpha_high=min(F(1,2),1-(1+g)*rho/beta)
    assert alpha_low<alpha_high
    alpha=(alpha_low+alpha_high)/2
    eps=min(alpha-alpha_low,alpha_high-alpha)/8
    u_rate=(1+2*(beta-g*rho))/2
    neutral_low=beta+rho
    neutral_high=2*(beta-g*rho)
    vp=(neutral_low+neutral_high)/2
    eps=min(eps,(neutral_high-vp)/(8*vp))
    cost=((1-1/E0)+(beta-g*rho))/2
    for power in range(8,100):
        P0=2**power
        v=evenup(beta*P0)
        u=ceil(u_rate*P0)
        if u%2==0:u+=1
        w=evenup(vp*P0)
        tau=rho*P0
        Q0=cost*P0
        exponents=[tau,Q0,1+F(u,2),tau+1+(alpha+eps)*v,
                   1+(1-alpha+eps)*v,1+(F(1,2)+eps)*w]
        q0=max(exponents)
        upper=v-g*tau
        lam=(q0+upper)/2
        if (P0<u and v+(1+a)*tau<P0 and v+tau<w<2*u and
            q0<lam<upper and tau<lam and (k is None or v<k*tau)):
            d=max(4,ceil(lam/(lam-tau))+1)
            assert tau+lam/d<lam
            assert (1-1/E0)*P0<Q0<v-g*tau
            return P0,u,v,w,alpha,d
    raise AssertionError('integer search exhausted')


if __name__=='__main__':
    near=F(2750002,10**6)
    profiles=[(near,F(0),F(1,12),F(2981,1000),2),
              (F(3),F(0),F(1),F(6001,1000),6),
              (F(4),F(1),F(1,5),F(9),7),
              (near,F(0),F(100),F(278),278),
              (F(3),F(2),F(3,2),F(14),12),
              (F(3),F(0),F(1,3),F(4001,1000),4)]
    for case in profiles:
        p,u,v,w,alpha,d=core_tail(*case)
        print('tail E0,a,gamma,E,radius:',*(str(x) for x in case),
              '| integer P0,u,v,vprime',p,u,v,w,'| alpha,d',alpha,d)
    assert 3/(1+F(1,11))==F(11,4)
    print('radius two and tail 1/11 force Gamma <= 11/4, below 2.750002')
    for E0,E,s,a in [(near,F(3001,1000),2,F(0)),(near,F(5501,1000),4,F(1,2)),
                     (F(4),F(6001,1000),2,F(1,2)),(near,F(11001,1000),9,F(1))]:
        p,u,v,w,margin=choose(E0,E,F(0),a,s)
        assert s*p/E<v<p-(1+a)*p/E
        print('all holes through',s,'E0,E,a:',E0,E,a,'| beta margin',margin)
