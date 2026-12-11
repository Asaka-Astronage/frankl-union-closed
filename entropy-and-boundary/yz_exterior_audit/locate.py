"""Locate original weakest cells without editing distributed sources. Save coordinates as dyadic integers."""
import inspect, json, os, runpy, sys
from pathlib import Path
base=Path('replay_run').resolve()
output=Path('logs').resolve()
sys.path.insert(0,str(base/'computation'))
sys.path.insert(0,str(base))
import replay
name=sys.argv[1]
os.chdir(base)
def instrument(mod,function,old,new):
    code=inspect.getsource(getattr(mod,function))
    assert old in code
    exec(code.replace(old,new),mod.__dict__)
def keep(key,score,**values):
    path=output/(key+'.json')
    if key not in keep.cache or keep.cache[key]>score:
        keep.cache[key]=score
        path.write_text(json.dumps(dict(score=score,**{k:[v.lo,v.hi] if hasattr(v,'lo') else v for k,v in values.items()}),indent=2))
keep.cache={}
if name=='early':
    import sub54_038865_decoder_early as e, sub57_038870_feature_exterior_certificate as b
    for mod,fn,var in [(e,'check','minimum'),(b,'verify_early','least')]:
        mod.keep=keep
        instrument(mod,fn,f'{var} = min({var},bound.lo)' if fn=='verify_early' else 'minimum = min(minimum, bound.lo)',
                   f"keep('weak-{fn}',bound.lo,q=q,m=m); {var}=min({var},bound.lo)")
    cases=[1]
elif name=='lower':
    import sub49_weighted_score_038880 as w
    w.keep=keep
    instrument(w,'certify_compact','least = min(least,ans.lo)',"keep('weak-compact',ans.lo,x=x,q=q); least=min(least,ans.lo)")
    w.certify_compact(16,24)
    sys.exit()
else:
    import max2_38820_product_cells as cells
    from sub45_halfcut_certificate import point,Interval, ONE
    from collections import defaultdict
    log=(base/'transcripts/outer.log').read_text()
    cases=list(range(5,11))
    original_init=cells.SafeBare.__init__
    def initialize(self,*args):
        original_init(self,*args)
        self.tail_cutoff=ONE//512
    cells.SafeBare.__init__=initialize
    oldrun=cells.SafeBare.run
    def run(self):
        if abs(self.qlo/ONE-left)>1e-12 and abs(self.qlo/ONE-left_tail)>1e-12:return
        keep_here=self.qlo/ONE
        orig,tail=self.compact,self.tail
        def check(x,y):
            val=orig(x,y)
            if val>0 and abs(keep_here-left)<1e-12:
                keep('weak-outer'+str(case),val,x=x,y=y,q=Interval(self.qlo,self.qhi),**params)
            return val
        def check_tail(y):
            val=tail(y)
            if val>0 and abs(keep_here-left_tail)<1e-12:
                keep('weak-tail'+str(case),val,y=y,q=Interval(self.qlo,self.qhi),**params)
            return val
        params={k:getattr(self,k) for k in ('k','tau','tau_minus','independent','gamma','factor','reciprocal','mass','base')}
        self.compact,self.tail=check,check_tail
        oldrun(self)
    cells.SafeBare.run=run
for case in cases:
    if name=='outer':
        chunk=log.split(f'[outer:{case}]')[1].split('[outer:')[0]
        values=defaultdict(list)
        for line in chunk.splitlines():
            if line.startswith('shifted hinge bare interval'): ql=float(line.split()[-2])
            if 'fixed dual' in line:values[line.split()[0]].append((float(line.split()[-1]),ql))
        left=min(values['compact'])[1]
        left_tail=min(values['tail'])[1]
    file,*args=replay.groups[name][case-1]
    sys.argv=[file,*args]
    runpy.run_path(str(base/'computation'/file),run_name='__main__')
