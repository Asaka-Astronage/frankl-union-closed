"""Compressed primal/dual certificates for the actual rare-layer and rare-marker construction."""
import csv
from decimal import Decimal as D, localcontext, ROUND_CEILING

PI=D('3.141592653589793238462643383279502884197169399375105820974944592307816406')
ONE=D(1)
def h(x):
    return -x*x.ln()-(1-x)*(1-x).ln()

def ceil(x):
    return int(x.to_integral_value(rounding=ROUND_CEILING))

def parameters(c):
    g=(3-D(5).sqrt())/2
    b=(c+g)/2
    v=((1-b)+(2*b-b*b))/2
    e=min((c-b)/8,(h(b)-h(v))/(8*h(b)))
    tau=(c-b)/8
    d=((1-e)*h(b)-h(v))/16
    eta=d/(-b.ln()+D(2).ln())
    M=ceil(eta.ln()/(tau**2+(1-tau)**2).ln())
    n=1+ceil(max(-e.ln()/d,-eta.ln()/(2*(2*b-b*b-v)**2),-M*tau.ln()/d))
    return n,b,e,v,M,tau

def logfactorial(n):
    x=D(n)
    assert n>1000
    return (x+D('.5'))*x.ln()-x+(2*PI).ln()/2+1/(12*x)-1/(360*x**3)+1/(1260*x**5)-1/(1680*x**7)+1/(1188*x**9)

def upper_layer(n,k):
    ratio=D(n-k)/(k+1)
    assert ratio<1
    terms=term=ONE
    moment=D(0)
    for j in range(1,n-k+1):
        term*=D(n-k-j+1)/(k+j)
        terms+=term
        moment+=j*term
        if term*n/(1-ratio)<D('1e-51'): break
    lt=logfactorial(n)-logfactorial(k)-logfactorial(n-k)+terms.ln()
    return lt,(k+moment/terms)/n

def record(name,n,b,e,v,M,tau,target=None):
    k=ceil(n*v)
    logT,meanT=upper_layer(n,k)
    px=(1-e)*b+e*meanT
    if target: tau=(target-px)/(1-px)
    assert D('.25')<b<D('.5') and 0<=tau<D('.25')
    freq=1-(1-px)*(1-tau)
    if target: assert abs(freq-target)<D('1e-60')
    # Both mixture classification errors are bounded by exp(-scale).
    scale=2*n*(D(k)/n-D('.5'))**2
    assert scale>800
    ln2=D(2).ln()
    extra=n*ln2-(1-e).ln()
    log10gap=(extra.ln()-scale)/D(10).ln()
    # H(label|word) <= h(exp(-scale)) <= (scale+1)exp(-scale).
    assert (1+scale).ln()-scale < -700
    h_input=h(e)+(1-e)*n*h(b)+e*logT
    h_output=h(e)+(1-e)*n*ln2+e*logT
    if M:
        h_input+=M*h(tau)
        h_output+=M*h(2*tau)
    qx=(1-e)/2+e*meanT
    progress=n*(qx-px)+M*tau+n*M*((1-px)*(1-tau)-(1-qx)*(1-2*tau))
    return dict(name=name,n=n,k=k,M=M,b=b,e=e,tau=tau,pmax=freq,H_input=h_input,H_primal=h_output,
                surplus=h_output-h_input,progress=progress,log10_gap_upper=log10gap,
                diag_bulk_asym=e,diag_marker_factor=(1-2*tau)**M,
                log_layer_size=logT)

def run():
    with localcontext() as ctx:
        ctx.prec=70
        rows=[record('finite_bulk_30000',30000,D('.395'),D('.001'),D('.62'),0,D(0))]
        for c in map(D,['.385','.4','.45','.49']):
            args=parameters(c)
            rows.append(record('archive_cap_'+str(c),*args))
            rows.append(record('matched_max_'+str(c),*args,target=c))
        with open('rare_results.csv','w') as fp:
            out=csv.DictWriter(fp,fieldnames=rows[0]);out.writeheader();out.writerows(rows)
        for r in rows:
            print(r['name'],'n',r['n'],'M',r['M'],'max',format(r['pmax'],'.10f'),
                  'gain',format(r['surplus'],'.10f'),'log10(gap) <=',ceil(r['log10_gap_upper']))
if __name__=='__main__':run()
