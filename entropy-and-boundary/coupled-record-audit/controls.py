"""Stress the two-control log-volume test. Finite grids illustrate a separate proof."""
from math import log, sqrt
from itertools import product
def drift(a,b,c,d,j):
    def u(x):return x-x**j if j else x
    return u(a)*log(a/d)+(u(a+b)-u(a))*(log(b/d) if b else 0)+(u(a+c)-u(a))*(log(c/d) if c else 0)
r=1-1/sqrt(3)
for name,cap,neg in [('all',.4,False),('negative',r,True),('all',r,False)]:
    best=(10,);n=0
    for i in range(1,int(100*cap)+1):
        for k in range(1,i+1):
            for z in range(1,k+1):
                if neg and z*100>i*k:continue
                d=z/100;a=(100-i-k+z)/100;b=(i-z)/100;c=(k-z)/100
                for j in [2,3,4,5,10,20,0]:
                    v=drift(a,b,c,d,j)
                    best=min(best,(v,(a,b,c,d),j))
                    n+=1
    print(name,cap,n,'minimum drift and cell, j=0 means infinity',best)
    if neg or cap==.4:assert best[0]>0
for cells in [(.31,.29,.29,.11),(.49,.09,.09,.33),(.48,.12,.12,.28)]:
    print(cells,[drift(*cells,j) for j in [2,3,4,8,16,0]])
