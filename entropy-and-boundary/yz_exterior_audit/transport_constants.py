"""Endpoint and coefficient signs in the universal early moment comparison."""
from fractions import Fraction as F
from dint import I,h
from scalar_checks import s,a0,hist,A
q=F('.853')
for n in (3,4):
    margin=F(n,n+1)*(1-q**n)-F('.48')*F(n-2,n)
    assert margin>0
    print('moment series order',n-1,'exact excess',margin)
assert 1-q**5>F('.48')
print('all higher orders, rational reserve',1-q**5-F('.48'))
for name,slack in [('entropy endpoint',I('.30')-h(I('.088906'))),('early seam',s*a0(I('.8524'))-I('.30')),('trace floor',I('.295')-h(I('.08676'))),('stop roof',I('.295')-h(I('.91324')))]:
    assert slack.lo>0
    print(name,slack)
print('positive history price',hist,'orientation',A)
