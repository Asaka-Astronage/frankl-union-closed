import upperfit as u
import numpy as np
from scipy.optimize import differential_evolution
for p,t3 in [(.38895,8.3),(.389,8.6),(.38905,8.6),(.38910,8.6)]:
 u.make(p)
 u.bill=np.array([17,t3,4.57964])-1+2*u.m*u.aa/u.g
 for k in [1,2]:
  rv=differential_evolution(lambda x:-u.dual(sorted(x))[0],[(.35,.75)]*k,seed=3,maxiter=18,popsize=6)
  print('p',p,'T3',t3)
  u.dual(sorted(rv.x),True)
