"""Compare original-argument historical reruns, including their exact rational margins."""
from pathlib import Path
from fractions import Fraction
import hashlib,json,re
catalog=json.loads(Path('upstream/anc/data/index.json').read_text())['historical.log']
for key in ['residual-692027','erasure-sharp-6928','erasure-sharp-6922']:
    name='computation/max3-reprice-'+key+'.log'
    before=(Path('replay_run')/name).read_bytes()
    actual=Path('logs/rerun-'+key+'.log').read_bytes()
    assert before.partition(b'\n')[0]==b'[python] macOS: wall-clock time limit and low CPU priority only'
    assert before.partition(b'\n')[2]==actual
    assert hashlib.sha256(before).hexdigest()==catalog[name]['sha256']
    print(key,'fresh SHA-256',hashlib.sha256(actual).hexdigest(),'identical computational output bytes',len(actual))
    for line in actual.decode().splitlines():
        if line.startswith(('rational high and middle margins','positive rational margins')):
            high,middle=map(Fraction,line.split()[-2:]);assert high>0 and middle>0
            print('exact rational signs positive, decimal displays',float(high),float(middle))
