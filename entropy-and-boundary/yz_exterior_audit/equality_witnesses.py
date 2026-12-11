"""Find constant-law witnesses for all eligible finite identities and inequalities."""
import families as f
from itertools import permutations
from pathlib import Path
import json
actual=json.loads(Path('logs/families.json').read_text())['results']
examples={}
def collect(name,value,identity=False):
    key=('identity ' if identity else 'inequality ')+name
    if value != 0 and abs(value)>1e-14:raise AssertionError((key,value))
    examples.setdefault(key,f.case)
f.check=collect
for row in range(8):
    for v in range(8):
        for order in permutations(i for i in range(3) if not v>>i & 1):
            f.audit((row,),3,v,order)
for key,case in sorted(examples.items()):print(key,case)
print('rows with point-mass equality witnesses',len(examples),'of',len(actual))
print('rows left',sorted(actual.keys()-examples.keys()))
# These supported multirow examples attain selected equalities on nonempty panels.
for rows,n,V,order in [((1,3),2,2,(0,)),((0,1,7),3,3,(2,))]:
    chosen={}
    def log_case(name,value,identity=False):
        if not identity and name in ('8.4 with endpoint and gate upper witnesses','S15 first tier','B2 site payment tier 0','B2 single menu','S4 joint stock with primal endpoint'):
            assert abs(value)<1e-13
            chosen[name]=max(abs(value),chosen.get(name,0))
    f.check=log_case
    f.audit(rows,n,V,order)
    print('supported multirow check',list(rows),V,list(order),chosen)
from contextlib import redirect_stdout
from io import StringIO
from collections import defaultdict,Counter
distinct=defaultdict(set);panels=Counter()
def census(Fm,n,V,order):
    distinct[n].add(tuple(Fm));panels[n]+=1
f.audit=census
with redirect_stdout(StringIO()):f.main()
print('actually enumerated families and panels by bit size',{n:(len(rows),panels[n]) for n,rows in distinct.items()})
