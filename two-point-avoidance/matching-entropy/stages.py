"""Exact selection of the stages, scalar-dual parameters and rotation budgets."""
from fractions import Fraction as F
from math import comb,ceil
p=F('.3906')
w=1-p
g=F('.577351')
B=F('.333334')
f=F('.54')
C=F('1.61803398')
def alpha(i):return F(7071-10*i,10000)
def beta(i):return g-alpha(i)*w
def threshold(i):return (B-beta(i))/alpha(i)
def need(i):return (alpha(i)+2*beta(i)-1)/alpha(i)
gap=1-C*w
cs=[94,94,94,95,95,96,97,98,99,101,102,104,106,108,111,113,116,119,123,126,130,134,138,143,148,153,159,165,171,178,185,192,200,208,217,227,236,247,222]
ls=[165,170,170,175,175,180,180,185,185,185,190,190,195,195,200,200,200,205,205,210,200,195,190,185,180,180,175,175,170,165,165,160,160,155,155,150,145,145,175]
def gain(i):
 return ceil(10**6*(gap+need(i+1)*(1-f)/f if i<38 else gap/f))+10
def check():
 assert g*g>B>F(1,3) and C*C<C+1 and need(0)<0
 print("incidence cap",p,"target",B,"entropy fraction",f,"deficit",gap)
 print("i 10000alpha   q ceiling (up 1e-8)   gain (1e-6)   c(1e-4)   lambda(1e-3)")
 mins=[1]*9
 for i in range(39):
  a,b=alpha(i),beta(i)
  e=F(gain(i),10**6)
  assert a>0 and b>0 and a+b<1 and e>gap
  if i<38:
   assert need(i+1)>0 and e-gap>need(i+1)*(1-f)/f and threshold(i)>threshold(i+1)
  else:assert e*f>gap
  assert 1-2*p<threshold(i)<w*w
  # D_2 >=0 for matching traces, use weaker universal constants for larger arities.
  for j in range(3,9):
   loss=0
   for l in range(3,j+1):
    k={3:F('2.14'),4:F('2.61'),5:F('3.05')}.get(l,0)
    loss+=comb(j,l)*a**l*b**(j-l)*(1-k*w**(l-1))
   margin=(a-(a+b)**j+b**j)*(1-f)-loss*f
   mins[j]=min(mins[j],margin)
   assert margin>0,(i,j,margin)
  assert a*(1-f)>(a+b)**9
  print(i,a*10000,ceil(10**8*threshold(i)),gain(i),cs[i],ls[i])
 print("minimum margins by j, floors in millionths",[int(m*10**6) for m in mins[3:]])
 print('tail minimum, floor in millionths',min(int((alpha(i)*(1-f)-(alpha(i)+beta(i))**9)*10**6) for i in range(39)))
 with open('edge.in','w') as out:
  for i in range(39):
   n=F(g-B,alpha(i))
   assert n==w-threshold(i)
   print(int(n*10**12),gain(i),cs[i],ls[i],file=out)
if __name__=='__main__':check()
