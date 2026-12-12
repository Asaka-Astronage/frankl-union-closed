import exterior as e,extmake as g
import json
from decimal import Decimal as D
g.av=.125;g.ar=1.
for flag in [0,1]:
 g.feat=e.optional=flag
 o=g.setup(p=.38890,T=8.59,a=.125,cut=.33 if flag else .295,jret=3)
 def walk(tree,box):
  if tree[0]=='Z':
   tree[1]=walk(tree[1],box[:4]+[D(-2),D(2)])
  elif type(tree[0])==int:
   k,t,lo,hi=tree;t=D(t)
   for i,child in enumerate([lo,hi]):
    b=box.copy();b[2*k+1-i]=t
    tree[i+2]=walk(child,b)
  else:
   try:e.check(tree,box)
   except AssertionError:
    print('repair',box,flush=True)
    fl,fr,ql,qr,zl,zr=[None if x is None else float(x) for x in box]
    v,(res,ids)=g.solve(o,fl,fr,ql,qr,z0=zl,z1=zr,goal=.00012,iters=12,dbg=True)
    lm=-res.ineqlin.marginals
    n=8+2*(zl!=None)+flag
    floor=lambda x:int(max(0,x-1e-10)*1e12)
    digits=lambda x:round(x*1e12)
    tree=[[floor(x) for x in lm[:n]],[[key[0],*[digits(x) for x in key[1:]],floor(w)] for w,key in zip(lm[n:],ids) if w>1e-9]]
    try:e.check(tree,box)
    except AssertionError:
     k=max(range(3),key=lambda k:(box[2*k+1]-box[2*k])*[D('1.4'),D('.07'),D(1)][k] if box[2*k]!=None else D(0))
     assert box[2*k+1]-box[2*k]>D('.00001')
     tree=walk([k,str((box[2*k]+box[2*k+1])/2),tree,tree],box)
  return tree
 f='ext%d.json'%flag
 tree=walk(json.load(open(f)),[D(0),D(1),D(0),D(1),None,None])
 json.dump(tree,open(f,'w'))
 print('ok',flag)
