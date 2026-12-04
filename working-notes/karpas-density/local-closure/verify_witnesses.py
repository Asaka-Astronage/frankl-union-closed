from pathlib import Path
import json
for r in json.loads(Path(__file__).with_name("witnesses.json").read_text()):
    n, S = r["n"], set(r["G"])
    assert len(S)==len(r["G"]) and min(S)>=0 and max(S)<1<<n
    freqs = [sum(a>>i&1 for a in S) for i in range(n)]
    assert 2*max(freqs)<len(S)
    parents = [sum((a^(1<<i)) in S for i in range(n) if a>>i&1) for a in range(1<<n) if a not in S]
    assert max(parents)<=1
    shadow=sum(v>0 for v in parents)
    assert "P2" not in r["mode"] or shadow <= 1<<(n-1)
    print(n,r["mode"],len(S),freqs,shadow)
