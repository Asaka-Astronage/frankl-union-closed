"""Read-only rational verification of the saved full optima, including archived inputs."""
import csv
import gzip
import json
from fractions import Fraction as F
from pathlib import Path

def verify(rows,w,p,edges,c):
    assert len(p)==len(rows)==len(set(rows)) and sum(p)==sum(w)==1 and min(p+w)>=0
    mapping=dict(zip(rows,p)); support=set(rows)
    score={a:sum((v for i,v in enumerate(w) if a>>i&1),F(0)) for a in rows}
    for a in rows:
        for b in rows:
            assert a|b in support
            if a|b==b:assert mapping[a]<=mapping[b]
    for a,b,q in edges:
        assert a!=b and a|b==b and F(q)>=0
        assert not any(k not in (a,b) and a|k==k and k|b==b for k in rows)
        score[a]+=F(q);score[b]-=F(q)
    assert min(score.values())>=c
    assert max(sum((v for a,v in mapping.items() if a>>i&1),F(0)) for i in range(len(w)))==c
    for a in rows:
        if mapping[a]:assert score[a]==c
    for a,b,q in edges:
        if F(q):assert mapping[a]==mapping[b]

def main():
    with gzip.open('flow_optima.jsonl.gz','rt') as src,open('flow_census.csv') as f:
        count=0
        for line,row in zip(src,csv.DictReader(f),strict=True):
            cert=json.loads(line);assert cert['id']==row['id'] and cert['c']==row['full']
            verify(cert['rows'],list(map(F,cert['w'])),list(map(F,cert['law'])),cert['edges'],F(cert['c']))
            count+=1
    old=json.loads(Path('../coupling_dual_anatomy/stationary_frequencies.json').read_text())
    for cert in old.values():
        rows=cert['words']
        edges=[(rows[i],rows[j],v) for i,j,v in cert['order_prices']]
        verify(rows,list(map(F,cert['weights'])),list(map(F,cert['p'])),edges,F(cert['frequency']))
    base=json.loads(Path('petersen_base_certificate.json').read_text())
    rows=base['rows']
    verify(rows,[F(1,15)]*15,[F(1,len(rows))]*len(rows),base['price'],F(base['c']))
    print('Independent exact row and cover verification',count,'new records,',len(old),'archived records, and the Petersen seed.')
if __name__=='__main__':main()
