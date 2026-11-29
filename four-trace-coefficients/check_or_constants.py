"""Rational checks in the contraction and 64-point criterion."""
from fractions import Fraction as F


def d(x):
    return F(str(x))


def exp_bounds(x, order=60):
    term = total = F(1)
    for j in range(1,order+1):
        term *= x/j
        total += term
    ratio = x/(order+2)
    assert ratio < 1
    return total,total+term*x/(order+1)/(1-ratio)


def main():
    for h in range(2,5):
        assert h*h*d(.52)**(2*h-2)*2**h/(4*(1-F(1,2**h))) <= 2
    assert F(25,16)*2*d(.52)**2 < 1
    assert 3*d(.52)**2 < d(.99)
    assert exp_bounds(d(.32))[0]*d(.7296) > 1
    assert exp_bounds(d(.69))[1]<2<exp_bounds(d(.6932))[0]
    assert d(.32)/d(.69)+d(.52)<d(.99)

    t=60
    eps=F(1,62)
    def delta_bound(e):
        return 4*(1+e)/(1-4*e/t)
    def kappa_bound(e):
        return delta_bound(e)/(1-e)
    assert delta_bound(eps)<d(4.07) and kappa_bound(eps)<d(4.14)
    assert 1+(2+d(4.14))/t<d(1.104)
    assert d(1.104)*eps<d(.04)
    pair_upper=(1+eps)*d(4.07)/t+eps
    assert pair_upper<d(.086)
    assert 1-d(.086)-d(4.14)*d(.2)-4*d(1.104)**2*eps>0

    eps=d(.00037)
    assert exp_bounds(d(.2)*t)[0]*eps > t
    assert delta_bound(eps)<d(4.002) and kappa_bound(eps)<d(4.004)
    dlog = d(4.004)*d(.3466)*(1+F(5,t))
    assert dlog<d(1.505)
    assert 4*(dlog+4*d(1.104)**2*eps-1)<d(2.1)
    assert (1+eps)*d(4.002)/t+eps < d(.068)
    mi=d(1.034)*eps
    pair=d(2.1)*eps
    a=d(.24)
    single_error=mi+a*(mi**2+pair+mi**2)+a*(mi+pair*mi)
    pair_error=pair+a*(2*mi+2*mi*pair)+a*pair**2
    assert max(single_error,pair_error)<d(.0011)
    assert 2*mi+pair<=d(4.2)*eps
    assert a*(3+2*mi+pair)<1
    assert F(1,4)-a+(F(1,2)-a)*d(.12)>d(.04)
    assert 13*d(.0011)<d(.04)
    assert (1-d(.242)**2)/2>d(.47)
    assert 1-4*d(.621)**3>0
    assert 2*d(.47)-2*d(.068)-2*d(4.2)**2*eps>0
    centering=1+d(1.034)*(2*d(1.034)+d(2.1))
    assert centering<d(5.4)
    def loss(e, delta):
        return (1+e+1/a)*delta/t+d(5.4)*e
    assert loss(eps,d(4.002))<d(.35)
    assert d(1.5)-d(.35)/4-d(4.004)*d(.3)-6*d(1.104)**2*eps>0

    eps=d(.000001)
    assert exp_bounds(d(.3)*t)[0]*eps>t
    assert delta_bound(eps)<d(4.00001) and kappa_bound(eps)<d(4.00002)
    zero=(1+(2*d(1.034)+d(.068))*eps)/4+d(4.00002)*eps/t
    assert zero<d(.250002)
    assert exp_bounds(d(1.385))[1]*d(.250002)<1
    assert 5*d(.3466)-d(1.385)>0
    cost=d(4.00002)*(d(.3466)+(5*d(.3466)-d(1.385))/t)
    margin=d(1.5)-loss(eps,d(4.00001))/4-cost-6*d(1.104)**2*eps
    assert margin > d(.004)
    print("verified contraction and n >= 64; final normalized margin >", d(.004))


if __name__ == "__main__":
    main()
