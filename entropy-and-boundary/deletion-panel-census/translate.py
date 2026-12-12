"""Closed grammar. The registered statement is a separate input. No arbitrary Lean text."""
from pathlib import Path
from decimal import Decimal as D,localcontext,ROUND_FLOOR,ROUND_CEILING
import re,json,sys
methods={'YZ':1,'ALT':2,'ZERO':3}
def parse(key,s):
 m=re.fullmatch(r'(頻度制限なし|最大頻度([0-9]{1,3}(?:[.][0-9]{1,4})?)%以下)の和閉族で、(指定の削除手順が選ぶ各|任意の)パネルの外部項は(非負|正)。',s)
 if not m or key not in methods: raise ValueError('要確認')
 cap=int(D(m[2])*10000) if m[2] else None
 if cap is not None and cap>1000000:raise ValueError('要確認')
 return methods[key],cap,m[3]!='任意の',m[4]=='正'
def term(t):
 k,c,a,b=t
 return f'⟨{k}, {"none" if c is None else "some "+str(c)}, {str(a).lower()}, {str(b).lower()}⟩'
def row(k,num,size,sel,l,h):
 with localcontext() as ctx:
  ctx.prec=100
  lo=int((D(l)*10**6).to_integral_value(rounding=ROUND_FLOOR))
  hi=int((D(h)*10**6).to_integral_value(rounding=ROUND_CEILING))
 return f'⟨{k},{num},{size},{str(sel).lower()},({lo}),({hi}),by decide,by decide⟩'
def main():
 entries=[]
 for a in json.loads(Path('panels.json').read_text()):
  if a[0]==143:entries.append(row(1,max(a[8]),5,a[3],a[6],a[7]))
 log=Path('adaptive.log').read_text().splitlines()
 assert 'max frequency 122/129' in log[-2] and 'rows 1290' in log[-1]
 for i,line in enumerate(log[-2:]):
  lo,hi=line.split('[')[-1].rstrip(']').split(',')
  entries.append(row(1+i,1220,1290,True,lo,hi))
 entries.append(row(3,1,2,True,0,0))
 code='import Scope\nopen Scope\nset_option maxRecDepth 10000\ndef tests : List Row := [\n'+',\n'.join(entries)+']\n'
 for i,s in enumerate(Path('cases.tsv').read_text().splitlines()):
  key,k,c,a,b,result,sentence=s.split('\t')
  gold=int(k),None if c=='-' else int(c),a=='1',b=='1'
  actual=parse(key,sentence)
  assert actual==gold
  assert result in ('openCase','refuted','noEvidence')
  code+=f'-- {sentence}\nexample : ({term(actual)} : Target) = {term(gold)} := by decide\nexample : assess {term(actual)} tests = .{result} := by decide\n'
  print(i+1,key,term(actual),result)
  if i==0:
   for j,mutant in enumerate([sentence.replace('38.88','39'),sentence.replace('最大頻度38.88%以下','頻度制限なし'),sentence.replace('指定の削除手順が選ぶ各','任意の'),sentence.replace('非負','正'),sentence]):
    bad=parse('ALT' if j==4 else key,mutant)
    code+=f'example : ({term(bad)} : Target) ≠ {term(gold)} := by decide\n'
   for bad in [sentence.replace('各','ある'),sentence.replace('以下','未満'),sentence.replace('最大頻度38.88%以下の',''),sentence.replace('指定の削除手順が選ぶ各','適切な')]:
    try:parse(key,bad)
    except ValueError:continue
    raise AssertionError(bad)
 Path('Replay.lean').write_text(code)
if __name__=='__main__':
 if len(sys.argv)==3:print(term(parse(*sys.argv[1:])))
 else:main()
