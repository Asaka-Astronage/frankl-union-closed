F=[0,9,52,60,61,77,105,109,125]
n=7
def s(A): return ''.join(chr(97+i) for i in range(n) if A>>i&1) or '∅'
assert all((a|b) in F for a in F for b in F)
U=0
for A in F: U|=A
pts=[i for i in range(n) if U>>i&1]
# twin classes
cls={}
for i in pts:
    key=tuple((A>>i)&1 for A in F); cls.setdefault(key,[]).append(i)
print("members",[s(A) for A in F]); print("twin classes",[ ''.join(chr(97+i) for i in c) for c in cls.values()])
for i in pts: print(s(1<<i), sum(1 for A in F if A>>i&1),"/",len(F))
for C in F:
    ups=[D for D in F if D!=C and D&C==C]
    mins=[D for D in ups if not any(E!=D and E&D==E for E in ups)]
    dC=sum(1 for A in F if A&C==A)
    print(s(C),"d=",dC,"covers",[ (s(D), sum(1 for A in F if A&D==A)) for D in mins])
