"""Factor the dual columns, with lower integer approximations for weighted common terms."""
from gen_affine import R,L,D,X,U,values,module,table
from collections import defaultdict
from fractions import Fraction as F
import re,json
Z=10**18; N=141; den=2*Z
def data():
    text=(L/'CertData/Geometry.lean').read_text(); pat=re.search(r'def points : Array Point := #(\[.*\])',text)[1]
    pts=[tuple(map(int,m.split(','))) for m in re.findall('⟨([^⟩]+)⟩',pat)]
    assert [p[0] for p in pts]==X
    prod=[list(map(int,m.split(','))) for m in re.findall(r'def pr\d+ : Array ℕ := #\[([^\]]+)\]',(L/'CertData/Products.lean').read_text())]
    weights=defaultdict(list)
    for t,w in D['leq']+D['eq']:
        t=[t] if isinstance(t,str) else t
        weights[t[0]].append((t[1:],w))
    return pts,prod,weights
pts,prod,ws=data()
low=[p[1] for p in pts]; high=[p[2] for p in pts]; up=[p[3] for p in pts]
P=D['meshProfiles']['profiles']; T=10**11; ur=ws['meshUcurve'][0][1]; sr=ws['mesh'][0][1]
ew=ws['entropy'][0][1]; bw=ws['blend'][0][1]
def half_penalty(i,j):
    xp=X[min(i+1,140)]; ym=X[max(j-1,0)]
    q=F(ym*(U-xp),U**2-xp*ym) if U**2!=xp*ym else F(0)
    return max(F(0),F(1,2)-q)
def finite(k,i,j):
    wire=D['finiteGlobal'][k][1]
    return F((wire['c'][i]+wire['c'][j])*2*U-sum((v[i]-v[j])**2 for v in wire['v']),2*U**2)
def core():
    penalties=[[half_penalty(i,j) for j in range(N)] for i in range(N)]
    out=[]
    for c in range(4):
        spec=D['spectralPlans']['plans'][17][32*c]; mat=[[0]*N for _ in X]
        for i in range(N):
            for j in range(i,N):
                cv=F(prod[i][j-i],Z)-F((high[i]-low[i])+(high[j]-low[j]),2*Z)
                cv-=penalties[i][j]*F(P[7][32*c][i]**2,T*T)+penalties[j][i]*F(P[7][32*c][j]**2,T*T)
                sp=F((spec['c'][i]+spec['c'][j])*2*U-sum((v[i]-v[j])**2 for v in spec['v']),2*U*U)
                sp+=F(47*sum((v[i]-v[j])**2 for v in spec['w']),200*U*U)
                x=ur*cv+sr*sp
                if c==3:x+=sum(w*finite(k,i,j) for (k,),w in ws['finiteG'])
                mat[i][j]=mat[j][i]=x//1
        out.append(mat)
    return out
def columns(mat):
    wdata=json.loads((R/'.work/tail.json').read_text())
    acc=[[0]*N for _ in range(97)];bud={j:w for (j,k),w in ws['affineBudget']}
    prices=[sum(w for j,w in bud.items() if j<=b) for b in range(97)]
    for j,b,k,art,w in wdata['rows']:
        arr=values(k)
        for i in range(N):acc[b][i]+=w*arr[i]
        if j:
            corr=wdata['arts'][art][1]
            for i in range(N):acc[j-1][i]+=w*corr[i]
    eqs=[[0]*3 for _ in range(97)]
    for (b,t),v in ws['same']:eqs[b][t]-=v;eqs[0][t]+=v
    for (b,),v in ws['same2']:eqs[b][2]-=v;eqs[0][2]+=v
    sq=[[0]*3 for _ in range(97)]
    for (b,k),v in ws['square']:sq[b][k]=v
    loc=[[[0]*N for _ in range(4)] for b in range(97)]
    for (b,i,t),v in ws['row']:loc[b][t][i]=v
    node=[];floors=[]; features=D['squares']
    for b in range(97):
        # Weighted one-node terms are rounded down once per stage, in units of one unscaled dual coefficient.
        t=prices[b]
        norm=sr+ew
        h9=P[9][b];h10=P[10][b]
        v=[(norm*F(low[i],Z) - sr*(F(high[i],Z)+F(h9[i]**2,T*T)) -
            t*(F(high[i],Z)+F(h10[i]**2,T*T)) + F(acc[b][i],10**10))//1 for i in range(N)]
        node.append(v)
        f0=[(61505352-x)*10**10 for x in X];f1=[(x-U)*10**10 for x in X]
        f2=[(38 if b<96 else 9)*10**16-y for y in up]
        f3=[y-((693148*10**12) if b<96 else 38*10**16) for y in low]
        fields=[f0,f1,f2,f3]; e0,e1,e2=eqs[b];sg=sq[b];rw=loc[b];c=b//32
        best=None
        for i in range(N):
            for j in range(i,N):
                amount=den*(mat[c][i][j]+e0)+Z*(v[i]+v[j])+e1*(X[i]+X[j])*10**10+200*e2*X[i]*X[j]
                amount-=2*10**8*sum(sg[k]*features[k][i]*features[k][j] for k in range(3))
                amount+=sum(rw[k][i]*fields[k][j]+rw[k][j]*fields[k][i] for k in range(4))
                if best is None or amount<best:best=amount
        floors.append(best//den)
    return dict(acc=acc,prices=prices,eqs=eqs,sq=sq,loc=loc,node=node,floors=floors)
def main():
    m=core(); a=columns(m)
    for key,obj in [('common',m),('columns',a)]:
        (R/'.work'/f'{key}.json').write_text(json.dumps(obj,separators=(',',':')))
    print('core matrices',len(m),'high floors',sum(a['floors'][:96]),'mid',a['floors'][96],'rhs',ur+sr+ew)
if __name__=='__main__':main()
