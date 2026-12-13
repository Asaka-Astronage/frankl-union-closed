"""Direct physical-family checks of every case of equality 64/257."""
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
import sys

def check(t):
    if not t: raise ArithmeticError('structural test failed')
def union_power(gs):
    rows={0}
    for g in gs:rows|={r|g for r in rows}
    return rows
def free(gs):
    for i,g in enumerate(gs):
        others=0
        for j,x in enumerate(gs):
            if i!=j:others|=x
        if not(g&~others):return False
    return True
def check_lower(F):
    lo={r for r in F if r&1==0}
    atoms=[r for r in lo if r and all(v==r or (v&~r)!=0 for v in lo if v)]
    check(free(atoms) and union_power(atoms)==lo and len(lo)==1<<len(atoms))
    return len(lo)
def parse(line):
    u=int(line.split('pivot=')[1].split()[0])
    masks=[u]+list(map(int,line.split('partners')[1].split()))
    G=[sum(1<<j for j,v in enumerate(masks) if v>>i&1) for i in range(9)]
    F=union_power(G)
    check(len(F)==257 and min(G)>0)
    a=check_lower(F)
    deg=[sum(r>>j&1 for r in F) for j in range(len(masks))]
    check(deg[0]==max(deg)==257-a)
    loss=min(Q(2*sum((r&((1<<j)|1))==0 for r in F)+abs(d-deg[0]),514)
             for j,d in enumerate(deg) if j)
    check(loss==Q(64,257))
    choices=[i for i in range(9) if free(G[:i]+G[i+1:])]
    check(len(choices)>=1)
    i=choices[0]
    body=union_power(G[:i]+G[i+1:])
    check(len(body)==256 and body|{G[i]}==F and G[i] not in body)
    return a,len(choices)
def main():
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('boundary9.log')
    lines=path.read_text().splitlines()
    check(lines[-1]=='DONE k=9 mod=1 rem=0 range=[0,100000000)')
    data=dict(x.split('=') for x in lines[-2].split())
    check(int(data['processed'])==int(data['nodes'])==15478052)
    check(all(int(data[k])==0 for k in ['steps','attempts','violations','unfair','nonboolean']))
    rows=[parse(line) for line in lines if line.startswith('record')]
    check(len(rows)==int(data['tight'])==511)
    print('records',len(rows),'lower sizes',sorted(Counter(x for x,y in rows).items()))
    print('number of deletable generators per reduced representation',sorted(Counter(y for x,y in rows).items()))
    print('All checks passed.')
if __name__=='__main__':main()
