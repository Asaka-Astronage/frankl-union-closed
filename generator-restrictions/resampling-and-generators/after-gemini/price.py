"""Replay the single-cut lower certificate at .388901. No writes in the source tree."""
import argparse
from decimal import Decimal as D
from pathlib import Path
from tempfile import TemporaryDirectory
import hashlib, subprocess, sys

SHA = {
    'params.py': '3d94c0c60e999ecccbbb5eefc161b3371fa275b0b1893c313458829efd89054b',
    'scalar.py': '5f21bb5e9eca8e98e878affdbf9489ab488688fff70c6d6b6b6c10be773786a1',
    'directed.py': '20aba2d4422f0ff5a66866505cd6c0264f20ccf449a4a0408d38818e43134580',
    'local.py': '8d2bec07c5af614a1b8271c97662392ad2c4f92b08228a41daf9fad52a4a630f',
    'kernel.py': '8f7a4118f20d706d2b1ee3a50a8df9b068da9831889df46c8583712678512ebb',
    'exterior.py': 'c67e19aa9a58ae93814ba5d4dff6a14dcc14e11434452d1fc85f5a939c61a67f',
    'grid.json': '0bd7d93d3eb959a4686b68ad60cf663313dc22ff8ea26a5ae3c7c6f62b088d12',
    'tree00.json': 'f42b3b82630980adc84de456691c53251e78cdb29e1a8275ed10a989cfac6733',
    'tree01.json': '56089309f33290baa30cb44ba69c249d678a286993c44025d2956f01b8b45d10',
    'tree10.json': 'f10605ecb343d0032c3ad6b7ff8de3d824af464eff9691e95477b69df1cfb7a0',
    'tree11.json': '3684d04e346dc9c0351120d3e62147fd04be323d152a6e33f3d235b7cc8cca93',
    'ext0.json': '3c16ec02f7f6b97543eac31a4419d9c5c22ef58ce4a820aedff8b2cccc378d7e',
    'ext1.json': 'b2418f8b096a696aaffa11f86b39ddeb3d4db768313923b52e904a3ed8713a24',
}
SOURCE = Path(__file__).resolve().parents[3] / "entropy-and-boundary" / "frequency-38890"
EDITS = {
    'params.py': [('.38890', '.388901', 2), ('.0000025', '.00000211', 1)],
    'local.py': [
        ('  fe=mu.pop(0)', '  u+=I(".000001")\n  fe=mu.pop(0)', 1),
        ('-.000276', '-.000267', 1), ('.000356', '.000334', 1),
        ('.0000254', '.000019', 1)],
    'scalar.py': [('.0000254', '.000019', 1)],
    'exterior.py': [
        ('data=list(map(decode,data))',
         "if tag=='g':w=w*L/I('1.908698')\n  data=list(map(decode,data))", 1)]
}

def prepare(src, tmp):
    for name, sha in SHA.items():
        raw = (src/name).read_bytes()
        if hashlib.sha256(raw).hexdigest() != sha:
            raise ValueError("source changed: "+name)
        s = raw.decode()
        for old, new, num in EDITS.get(name, []):
            if s.count(old) != num:
                raise ValueError((name, old))
            s = s.replace(old, new)
        (tmp/name).write_bytes(s.encode())

def main():
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', nargs='?', default=SOURCE, type=Path)
    args = parser.parse_args()
    theta, p = D('.523'), D('.388901')
    L = (1-2*p)*D('8.59')
    value = -theta*D('.000267')+(1-theta)*D('.000334')
    assert L == D('1.90868082') and value == D('.000019677')
    with TemporaryDirectory() as name:
        tmp = Path(name)
        prepare(args.source, tmp)
        print('verified source SHA-256',len(SHA),'files; single cut',theta,
              'cap',p,'L',L,'weighted floor',value,flush=True)
        for f in ('scalar.py','exterior.py','kernel.py','local.py'):
            print('running',f,flush=True)
            subprocess.run([sys.executable,'-E','-s','-B','-u', f],
                           cwd=tmp, check=True)
        print('PASS single-cut scalar, exterior, kernel and local checks; no analytic claims tested')
if __name__ == '__main__':
    main()
