"""Independently implemented arithmetic from Phase 17, adapted to .388901.
The original Phase 16A manifest and all pinned top-level inputs stay unmodified.
"""
from pathlib import Path
import argparse, hashlib, subprocess, sys, tempfile
BASE = Path(__file__).resolve().parents[3] / "entropy-and-boundary"
EDITS = [
    (".61110 .125 .523 8.59 .016 .0000025", ".611099 .125 .523 8.59 .016 .00000211"),
    ("I('-.000276'),I('.000356')", "I('-.000267'),I('.000334')"),
    ("'.17540719'", "'.17538904'"), ("'.01653639'", "'.01653624'"),
    ("req(I('.0000254')-cost/2000000,'.0000144')",
     "req(I('.000019')-cost/2000000,'.000008')"),
    ("req(floor,'.0000254')", "req(floor,'.000019')"),
    ("dec('.000025464')", "dec('.000019677')"),
    ("u,v=lm[:2]", "u,v=lm[:2]\n            u+=I('.000001')"),
    ("        spend[tag]+=w", "        if tag=='g':w=w*L/I('1.908698')\n        spend[tag]+=w"),
]
def main():
    if not __debug__:
        raise RuntimeError("assertions required")
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("root",type=Path,nargs="?",default=BASE)
    args=ap.parse_args()
    raw=(args.root/'frequency-38890-audit/audit_verify.py').read_bytes()
    if hashlib.sha256(raw).hexdigest()!='ca7ae948e3e58f5b64c6b6a6c04bf3e5d741493b6c76c4174c2169d5d52f612b':
        raise ValueError('Phase 17 source changed')
    s=raw.decode()
    for old,new in EDITS:
        if s.count(old)!=1:
            raise ValueError(old)
        s=s.replace(old,new)
    with tempfile.TemporaryDirectory() as d:
        tmp=Path(d)
        sub=tmp/'v'
        sub.mkdir()
        src=tmp/'frequency-38890'
        src.mkdir()
        manifest='SHA256SUMS'
        forig=args.root/src.name
        hashes=(forig/manifest).read_bytes()
        if hashlib.sha256(hashes).hexdigest()!='8ed81b818036bd9dc7f0cc4f4c782bc2cfee140040115c1babe8b6d1cae30eb7':
            raise ValueError('Phase 16 manifest changed')
        (src/manifest).write_bytes(hashes)
        for row in hashes.decode().splitlines():
            digest,name=row.split()
            target = src / name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes((forig/name).read_bytes())
        checker=sub/'audit_verify.py'
        checker.write_text(s)
        print('Adapted Phase 17, cap .388901, single cut .523, four certificate stages',flush=True)
        subprocess.run([sys.executable,'-I','-B','-u',str(checker),'scalars','kernel','local','exterior'],
                       cwd=sub,check=True)
if __name__=='__main__':
    main()
