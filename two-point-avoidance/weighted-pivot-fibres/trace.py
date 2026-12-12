from itertools import combinations
def enumerate_traces():
 for mask in range(16384):
  f=[0]+[i for i in range(1,15) if mask>>(i-1)&1]+[15]
  if all(i|j in f for i,j in combinations(f,2)):yield f
if __name__=='__main__':
 from fractions import Fraction as F
 T=list(enumerate_traces());print(len(T))
 for i in [1,2,3,4]:
  print(i,min((F(sum((x&((1<<i)-1)).bit_count() for x in f),i*len(f)),f) for f in T if not any(1<<j in f for j in range(i,4))))
