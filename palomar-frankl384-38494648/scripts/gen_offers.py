from math import gcd
from gen_affine import R,X,module,table,values
import json
def gen():
    w=json.loads((R/'.work/tail.json').read_text());m=json.loads((R/'.work/candidate_ids.json').read_text())
    mapout={}
    for i in range(0,len(w['arts']),16):
        body=[]; deps={'Offer'};name=f'CompactData.Offers{i//16:03}'
        for idx,(k,c,groups) in enumerate(w['arts'][i:i+16],i):
            mapout[idx]=name;deps.add(m[str(k)]);base=values(k)
            spec=[]
            for h,(start,alt,l,r) in enumerate(groups):
                deps.add(m[str(alt)]);end=groups[h+1][0] if h+1<len(groups) else 140
                y=values(alt)
                yl=y[l]-base[l];yr=y[r]-base[r];den=X[r]-X[l]
                slope=yr-yl;inter=yl*den-slope*X[l]
                fac=gcd(gcd(abs(inter),abs(slope)),den)
                spec.append(f'⟨{end},cand{alt},{slope//fac},{inter//fac},{den//fac}⟩')
            body += [f'private def bonus{idx} : Frankl.Packed.Table := '+table(c),
                     f'private def faces{idx} : List Face := ['+','.join(spec)+']',
                     f'def offer{idx} : Offer := Offer.withFaces cand{k} bonus{idx} (by decide +kernel) faces{idx} (by decide +kernel)']
        module(name,sorted(deps),body)
    (R/'.work/offer_ids.json').write_text(json.dumps(mapout))
if __name__=='__main__': gen()
