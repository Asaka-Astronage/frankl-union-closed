from gen_affine import R,D,module
from collections import defaultdict
import json
def main():
    data=json.loads((R/'.work/tail.json').read_text());offer_ids=json.loads((R/'.work/offer_ids.json').read_text())
    candidates=json.loads((R/'.work/candidate_ids.json').read_text())
    cuts={t[1]:v for t,v in D['leq'] if t[0]=='affineBudget'}
    groups=defaultdict(lambda:defaultdict(list)); allimports=[]
    for j,b,k,art,w in data['rows']:
        cuts.setdefault(j,0)
        groups[j][b].append((k,art,w))
    for j,price in cuts.items():
        deps={'Book'}; lines=[f'private def orders{j} : ℕ → Bids']
        for b,xs in sorted(groups[j].items()):
            orders=[]
            for k,art,w in xs:
                if art<0:
                    deps.add(candidates[str(k)]);expr=f'(Offer.plain cand{k})'
                else:
                    deps.add(offer_ids[str(art)]);expr=f'offer{art}'
                orders.append(f'({w},{expr})')
            lines += [f'  | {b} => ['+','.join(orders)+']']
        lines+=['  | _ => []',f'def cut{j} : Cut := ⟨{j},{price},fun b => orders{j} b.val⟩']
        name=f'CompactData.Cut{j:02}';allimports.append(name);module(name,sorted(deps),lines)
    module('CompactData.AllCuts',allimports,['def book : Book := ['+','.join(f'cut{j}' for j in cuts)+']'])
if __name__=='__main__':main()
