"""Locate all direct record edges which could transmit the six missing .38827 calculations."""
from pathlib import Path
import json,re
from functools import lru_cache
base=Path('upstream/anc/proof')
index=json.loads((base/'records.json').read_text())
records={k:v for f in base.glob('records-*.json') for k,v in json.loads(f.read_text()).items()}
labels={**index['supplementary_records'],**{f'B{i}':k for i,k in enumerate(index['appendix_records'],1)}}
names={v:k for k,v in labels.items()}
missing={k for k,f in records.items() if any(name in (f['statement']+f['proof']).replace(r'\_','_') for name in
  ('max3_bounded_upper_seed_038827.py','max3_paired_forecast_late_038827.py','max3_sharp_pooled_tangent_038827.py','max3_affine_upper_seed_038827.py','max3_pairwise_seed_038827.py','max3_disclosed_late_bounds_038827.py'))}
assert len(missing)==6
@lru_cache(None)
def hits(k):
    todo=[k];seen=set()
    while todo:
        p=todo.pop()
        if p not in seen:seen.add(p);todo.extend(records[p]['references'])
    return seen & missing
for label,k in labels.items():
    if not label.startswith('B'):continue
    direct=sorted(names.get(i,i) for i in records[k]['references'] if hits(i))
    print(label,'reached',len(hits(k)),'via',direct)
    assert len(hits(k))==(0 if label in ('B1','B2','B5','B6') else 6)
tex=Path('upstream/frankl-038880-paper.tex').read_text()
main=tex[:tex.index(r'\section{Details of the certified estimates}')].splitlines()
assert 'Proposition' in tex and r'\label{cond:bands}' in tex
assert len(re.findall(r'\\rec\{'+labels['S40']+r'\}',tex[tex.index(r'\label{app:last-band}'):tex.index(r'\hypertarget{rec:')]))==3
refs=set(re.findall(r'\\rec\{([0-9a-f]{16})\}', '\n'.join(main)))
assert not any(hits(k) for k in refs)
assert not any('sub54_38840_raw_audit.py' in (row['proof']+row['statement']).replace(r'\_','_') for row in records.values())
print('early main text distinct direct references',len(refs),'reaching the six',0,'direct mentions of raw collector',0)
for key in ('a56de07c532b5737','e475631a91a0e121'):
    print('direct contexts using',key)
    for parent,row in sorted(records.items()):
        if key not in row['references']:continue
        body=row['statement']+'\n'+row['proof']
        contexts=[re.sub(r'\s+',' ',body[max(0,i.start()-80):i.end()+120]) for i in re.finditer(key,body)]
        print(' ',parent,contexts)
