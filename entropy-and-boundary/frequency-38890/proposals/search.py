from approx import *
import approx as u
import json,time
def config(p=.38881,T=9.3,w2=0,w4=0,t=.518,n=350):
 setup(p,T,w2,w4,t)
 g.hinge=.5;g.rho=.016
 u.prep(n,[.57,.605,.68,.78])
 u.projection([(.72,.942),(.5,1),(.18,.88)])
def init(early,debug=0):
 u.makecost(early,debug,coefs={.57:[.955,.91,.90],.605:[.955,.92,.9],.68:[.98,.95,.94],.78:[1,1,1]})
