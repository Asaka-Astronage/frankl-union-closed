"""Check every saved census minimum and evolution witness with physical rows."""
from fractions import Fraction
from pathlib import Path
from collections import Counter
import re
from verify import closure,realize,irreducibles,check,bits,join

tested=0
def dual(g,u,n):
    T=closure(g)
    assert max(T)==2**n-1 and set(g)==irreducibles(T)
    F=realize(T,u)
    # Every singleton original label generates a physical row.
    G={sum(1<<i for i,c in enumerate([u]+sorted(set(g)-{u})) if c&t) for t in bits(max(T))}
    assert F==closure(G)
    return F,1
def verify(F,x,s,N,high):
    global tested
    if high:assert min(r.bit_count() for r in F if r and not r&x)>=3
    assert len(F)==N and check(F,x,Counter(),deep=len(F)<=150)==s
    tested+=1

def census(tag):
    total=Counter();by={};opt={};ext={}
    for f in sorted(Path('.').glob(tag+'.log')):
        for line in f.read_text().splitlines():
            head=line.split('strictMin')[0].split()
            k=int(head[0]);c=Counter({i:int(j) for i,j in zip(head[1::2],head[2::2])})
            if not tag.startswith('b9') or k>=3 or f.name=='b9_0.log':
                total.update(c);by.setdefault(k,Counter()).update(c)
            for typ,s,N,u,g in re.findall(r'(strictMin|highMin) (\d+)/(\d+) u=(\d+) g=([0-9,]+)',line):
                g=list(map(int,g.strip(',').split(',')))
                assert len(g)==k
                F,x=dual(g,int(u),7)
                verify(F,x,int(s),int(N),typ=='highMin')
                val=Fraction(int(s),int(N))
                if val<opt.get(typ,10):
                    opt[typ]=val;ext[typ]=(u,g)
    assert not total['violations'] and not total['unfair']
    print(tag,dict(total),opt,ext)
    if tag.startswith('b9'):
        for k,c in sorted(by.items()):print(' mandatory',k,dict(c))
for tag in ['b9_*','bounded7']+['uniform'+str(k) for k in range(1,7)]+['low','high']:census(tag)
for name in ['primal','dual']:
    cnt=[0]*6;dims=[];opt={}
    for f in sorted(Path('.').glob(name+'*.log')):
        for line in f.read_text().splitlines():
            tag,k,*v=line.split();k=int(k)
            if tag in ('P','T'):
                assert len(v)==6
                cnt=[a+int(b) for a,b in zip(cnt,v)];dims.append(k)
            else:
                s,N,u,*g=map(int,v)
                F,x=dual(g,u,k) if name=='dual' else (closure(g),1<<u)
                verify(F,x,s,N,tag=='high')
                if tag!='eq':opt[tag]=min(opt.get(tag,(10,)),(Fraction(s,N),k,u,g))
    assert sorted(dims)==list(range(7,13 if name=='dual' else 41))
    print(name,cnt,opt)
print('verified stored witnesses',tested)
