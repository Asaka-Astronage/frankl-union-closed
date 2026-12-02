// Claude's independent leaf checker for cover7 (rank-root mode). Does not use verify7.cpp.
// Root line: p H L a R1..R6 (H,L sentinel = all sets). Rules I build myself:
//  every s => A; s => R_{|s|} (R_7=[7]); {i}=>{j} for j<i with identical membership in R1..R6.
// Tree: "s b c" -> branch1 adds b=>c, branch2 adds c=>b. Leaf "y y0..y6": need, for every
// union-closed F (empty set excluded) containing A obeying all implications, sum_{s in F} c(s)>=0,
// c(s)=2*sum_{i in s} y_i - sum y. Method: min-cost closure (Dinic) + 3-way branching on union violations.
#include <vector>
#include <queue>
#include <bitset>
#include <string>
#include <iostream>
#include <algorithm>
#include <stdexcept>
#include <cstdio>
#include <cstdlib>
using namespace std; typedef long long ll; const ll INF=(ll)4e15;
struct Dinic{ struct E{int to; ll c; int rev;}; vector<vector<E>> g; vector<int> lv,it;
 Dinic(int n):g(n),lv(n),it(n){}
 void add(int a,int b,ll c){ g[a].push_back({b,c,(int)g[b].size()}); g[b].push_back({a,0,(int)g[a].size()-1}); }
 bool bfs(int s,int t){ fill(lv.begin(),lv.end(),-1); queue<int> q; lv[s]=0; q.push(s);
   while(!q.empty()){int v=q.front();q.pop(); for(auto&e:g[v]) if(e.c>0&&lv[e.to]<0){lv[e.to]=lv[v]+1;q.push(e.to);} } return lv[t]>=0; }
 ll dfs(int v,int t,ll f){ if(v==t) return f; for(int&i=it[v];i<(int)g[v].size();i++){auto&e=g[v][i];
   if(e.c>0&&lv[e.to]==lv[v]+1){ ll d=dfs(e.to,t,min(f,e.c)); if(d>0){e.c-=d; g[e.to][e.rev].c+=d; return d;} } } return 0; }
 ll flow(int s,int t){ ll r=0; while(bfs(s,t)){ fill(it.begin(),it.end(),0); ll f; while((f=dfs(s,t,INF))>0) r+=f; } return r; }
};
typedef bitset<128> B;
int Aset; vector<pair<int,int>> imps; ll cost[128]; long long leafnodes=0, flows=0; int maxbranch=0;
B impB[128]; // direct implications (rebuilt per leaf from imps)
B closure(B F){
  // close under implications and pairwise unions (empty set never generated since all members nonempty)
  vector<int> work; for(int s=1;s<128;s++) if(F[s]) work.push_back(s);
  vector<int> mem=work;
  while(!work.empty()){ int x=work.back(); work.pop_back();
    B add=impB[x]; for(int y:mem) add[x|y]=1;
    for(int z=1;z<128;z++) if(add[z]&&!F[z]){F[z]=1; work.push_back(z); mem.push_back(z);} }
  return F;
}
bool leaf_ok(const B& in, const B& out, int depth){
  leafnodes++; maxbranch=max(maxbranch,depth);
  B M0=in; M0[Aset]=1; B M=closure(M0);
  if((M&out).any()) return true;
  ll base=0; for(int s=1;s<128;s++) if(M[s]) base+=cost[s];
  Dinic d(130); int S=128,T=129; ll posSum=0;
  vector<B> C(128);
  for(int s=1;s<128;s++){
    if(M[s]) continue;
    B m2=M; m2[s]=1; C[s]=closure(m2);
    if((C[s]&out).any()){ d.add(s,T,INF); continue; }
    ll p=-cost[s];
    if(p>0){d.add(S,s,p);posSum+=p;} else if(p<0) d.add(s,T,-p);
    for(int t=1;t<128;t++) if(C[s][t] && !M[t] && t!=s) d.add(s,t,INF);
  }
  flows++;
  ll cut=d.flow(S,T);
  ll best=posSum-cut; // max extra profit from non-forced sets
  if(base - best >= 0) return true;
  vector<int> vis(130,0); queue<int> q; q.push(S); vis[S]=1;
  while(!q.empty()){int v=q.front();q.pop(); for(auto&e:d.g[v]) if(e.c>0&&!vis[e.to]){vis[e.to]=1;q.push(e.to);} }
  B F=M; for(int s=1;s<128;s++) if(vis[s]) F[s]=1;
  int bx=-1; ll bp=-INF*2;
  for(int s=1;s<128;s++) if(F[s]) for(int t=s+1;t<128;t++) if(F[t] && !F[s|t]){
    int c[2]={s,t}; for(int x:c) if(!M[x] && -cost[x]>bp){bp=-cost[x]; bx=x;} }
  if(bx<0) return false; // union-closed, satisfies implications, negative total
  B o=out; o[bx]=1; B i=in; i[bx]=1;
  return leaf_ok(in,o,depth+1) && leaf_ok(i,out,depth+1);
}
istream* inp; long long leaves=0,nodes=0;
void tree(){
  nodes++; string tag; if(!(*inp>>tag)) throw runtime_error("trunc");
  if(tag=="s"){ int b,c; *inp>>b>>c; if(b<1||b>127||c<1||c>127||b==c) throw runtime_error("bad split");
    imps.push_back({b,c}); tree(); imps.back()={c,b}; tree(); imps.pop_back(); return; }
  if(tag!="y") throw runtime_error("bad tag "+tag);
  ll y[7],tot=0; for(int i=0;i<7;i++){*inp>>y[i]; if(y[i]<0) throw runtime_error("neg y"); tot+=y[i];}
  if(tot<=0) throw runtime_error("zero y");
  for(int s=1;s<128;s++){cost[s]=-tot; for(int i=0;i<7;i++) if(s>>i&1) cost[s]+=2*y[i];}
  for(int s=0;s<128;s++) impB[s].reset();
  for(auto&e:imps) impB[e.first][e.second]=1;
  for(int s=1;s<128;s++) impB[s][Aset]=1;
  if(!leaf_ok(B(),B(),0)) throw runtime_error("LEAF FAILS");
  leaves++;
}
// skip a subtree without checking
void skip(){ string tag; *inp>>tag; if(tag=="s"){int b,c;*inp>>b>>c; skip(); skip();} else if(tag=="y"){ll v; for(int i=0;i<7;i++)*inp>>v;} else throw runtime_error("skip bad"); }
int main(int argc,char**argv){
  int part=atoi(argv[1]), mod=atoi(argv[2]); inp=&cin;
  string tag; long long idx=0, roots=0;
  while(cin>>tag){
    if(tag!="p") throw runtime_error("expected p");
    unsigned long long H,L; int a; int R[8]; cin>>H>>L>>a; for(int j=1;j<=6;j++) cin>>R[j]; R[7]=127;
    if(H!=~0ULL||L!=~0ULL-1) throw runtime_error("sentinel");
    for(int j=1;j<=6;j++) if(__builtin_popcount(R[j])!=j||R[j]<1||R[j]>127) throw runtime_error("rank");
    int k=__builtin_popcount(a); if(k<3||k>6||R[k]!=a) throw runtime_error("anchor");
    bool mine=(idx++%mod)==part;
    if(!mine){ skip(); continue; }
    Aset=a; imps.clear();
    for(int s=1;s<128;s++){ int r=R[__builtin_popcount(s)]; if(r!=s) imps.push_back({s,r}); }
    for(int i=0;i<7;i++) for(int j=0;j<i;j++){ bool same=true; for(int t=1;t<=7;t++) if(((R[t]>>i)^(R[t]>>j))&1) same=false;
      if(same) imps.push_back({1<<i,1<<j}); }
    size_t base=imps.size();
    tree(); roots++;
    if(imps.size()!=base) throw runtime_error("imp stack");
    if(roots%500==0) fprintf(stderr,"part %d roots %lld leaves %lld lcnodes %lld\n",part,roots,leaves,leafnodes);
  }
  printf("OK part=%d roots=%lld nodes=%lld leaves=%lld leafcut_nodes=%lld flows=%lld maxbranch=%d\n",part,roots,nodes,leaves,leafnodes,flows,maxbranch);
}
