"""Reconcile independent cover results, replay transcripts, and the untouched release manifest."""
import hashlib,json,re
from decimal import Decimal
from pathlib import Path

root=Path('upstream')
manifest=json.loads((root/'anc/checksums.json').read_text())
assert len(manifest)==77
assert all(hashlib.sha256((root/n).read_bytes()).hexdigest()==d for n,d in manifest.items())
print('release manifest',len(manifest),'matches')
logs=Path('logs')
compact={int(p.stem.split('-')[-1]):p.read_text() for p in logs.glob('compact-final-*.log')}
assert set(compact)=={0,8,16,*range(24,32)}
rows=[re.search(r'closed leaves (\d+) .*floor ([\d.E+-]+)',v).groups() for v in compact.values()]
n=sum(int(count) for count,_ in rows)
floor=min(Decimal(v) for _,v in rows)
assert n==93947 and floor>Decimal('.00000289473072691317')
print('32 tiles compact leaves',n,'minimum positive bound',floor)
early=[line.split() for line in (logs/'early-decimal.log').read_text().splitlines()]
assert [r[:3] for r in early]==[['.61120','.8524','7699'],['.8524','.91324','395']]
assert Decimal(early[0][3])>Decimal('.00000000652287020030')
assert Decimal(early[1][3])>Decimal('.000558092251246540')
pays=re.findall(r'site >= ([\d.]+)',(logs/'planes.log').read_text())
assert len(pays)==2 and all(Decimal(v)>bound for v,bound in zip(pays,[Decimal('.00000405936227306036'),Decimal('.00001237516153322187')]))
for name in ['exterior','early','outer','lower','upper','last']:
    assert (logs/(name+'.diff')).read_bytes()==b''
    assert (logs/(name+'.log')).read_bytes()==(root/'anc/transcripts'/(name+'.log')).read_bytes()
print('early and plane floors reconciled; six exact original transcript comparisons')
for f in Path('.').glob('*.py'):compile(f.read_bytes(),str(f),'exec')
print('audit Python sources parse')
