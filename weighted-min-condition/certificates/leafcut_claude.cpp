// Claude's independent leaf checker for cover6 (does not use verify6.cpp's add/compare/passes).
// Each leaf: min over F (sets of nonempty subsets of [6]) with A in F, F comparable with P,
// implications b=>c from the comparison path, and F union-closed, of sum_{s in F} c(s) >= 0.
// Method: min-cost closure by max-flow (Dinic) + branching on union violations.
// Also re-checks pivot validity, orbit distinctness, and anchor orbit coverage.
#include <vector>
#include <queue>
#include <set>
#include <array>
#include <string>
#include <iostream>
#include <algorithm>
#include <stdexcept>
#include <cstdio>
using namespace std;
typedef long long ll; const ll INF=(ll)4e15;
struct Dinic{ struct E{int to; ll c; int rev;}; vector<vector<E>> g; vector<int> lv,it; int n;
 Dinic(int n):g(n),lv(n),it(n),n(n){}
 void add(int a,int b,ll c){ g[a].push_back({b,c,(int)g[b].size()}); g[b].push_back({a,0,(int)g[a].size()-1}); }
 bool bfs(int s,int t){ fill(lv.begin(),lv.end(),-1); queue<int> q; lv[s]=0; q.push(s);
   while(!q.empty()){int v=q.front();q.pop(); for(auto&e:g[v]) if(e.c>0&&lv[e.to]<0){lv[e.to]=lv[v]+1;q.push(e.to);} } return lv[t]>=0; }
 ll dfs(int v,int t,ll f){ if(v==t) return f; for(int&i=it[v];i<(int)g[v].size();i++){auto&e=g[v][i];
   if(e.c>0&&lv[e.to]==lv[v]+1){ ll d=dfs(e.to,t,min(f,e.c)); if(d>0){e.c-=d; g[e.to][e.rev].c+=d; return d;} } } return 0; }
 ll flow(int s,int t){ ll r=0; while(bfs(s,t)){ fill(it.begin(),it.end(),0); ll f; while((f=dfs(s,t,INF))>0) r+=f; } return r; }
};
typedef unsigned long long U;
int P_; // pivot family as bitmask over sets 1..63 stored in U
U Pm; int Aset;
vector<pair<int,int>> imps; // b => c
ll cost[64];
long long flows=0, leafnodes=0;
// returns min cost (exact) or detects negative; we only need: is min >= 0 ?
bool leaf_ok(U forcedIn, U forcedOut){
  leafnodes++;
  if(forcedIn & forcedOut) return true; // infeasible branch
  // nodes: 0..63 sets (0 unused), 64 = X (P all in), 65 source, 66 sink
  Dinic d(67); int S=65,T=66;
  ll posSum=0; // profit = -cost
  for(int s=1;s<64;s++){
    ll p=-cost[s];
    if(forcedIn>>s&1) d.add(S,s,INF);
    if(forcedOut>>s&1) d.add(s,T,INF);
    if(p>0){ d.add(S,s,p); posSum+=p; } else if(p<0) d.add(s,T,-p);
    d.add(s,Aset,INF); // every member forces A (A is in every layer); A also forced in below
    if(!(Pm>>s&1)) d.add(s,64,INF);
  }
  for(int p=1;p<64;p++) if(Pm>>p&1) d.add(64,p,INF);
  d.add(S,Aset,INF);
  for(auto&e:imps) d.add(e.first,e.second,INF);
  { U FI=forcedIn|(1ULL<<Aset); for(int f=1;f<64;f++) if(FI>>f&1) for(int s=1;s<64;s++) if((s|f)!=s) d.add(s,s|f,INF); }
  flows++;
  ll cut=d.flow(S,T);
  if(cut>=INF/2) return true; // forced in and out conflict => no feasible F
  ll best=posSum-cut; // max profit = -min cost
  if(best<=0) return true; // min cost >= 0
  // optimal closure = nodes reachable from S in residual
  vector<int> vis(67,0); queue<int> q; q.push(S); vis[S]=1;
  while(!q.empty()){int v=q.front();q.pop(); for(auto&e:d.g[v]) if(e.c>0&&!vis[e.to]){vis[e.to]=1;q.push(e.to);} }
  U F=0; for(int s=1;s<64;s++) if(vis[s]) F|=1ULL<<s;
  for(int s=1;s<64;s++) if(F>>s&1) for(int t=s+1;t<64;t++) if(F>>t&1){ int u=s|t; if(!(F>>u&1)){
    // disjoint 3-way split: s out | s in,t out | s,t,s|t in
    return leaf_ok(forcedIn,forcedOut|(1ULL<<s)) && leaf_ok(forcedIn|(1ULL<<s),forcedOut|(1ULL<<t)) &&
           leaf_ok(forcedIn|(1ULL<<s)|(1ULL<<t)|(1ULL<<u),forcedOut); } }
  return false; // union-closed F with negative cost: certificate leaf fails
}
long long leaves=0, nodes=0;
void tree(){
  nodes++; string tag; if(!(cin>>tag)) throw runtime_error("trunc");
  if(tag=="s"){ int b,c; cin>>b>>c; imps.push_back({b,c}); tree(); imps.back()={c,b}; tree(); imps.pop_back(); return; }
  if(tag!="y") throw runtime_error("bad tag "+tag);
  ll y[6],tot=0; for(int i=0;i<6;i++){cin>>y[i]; if(y[i]<0) throw runtime_error("neg y"); tot+=y[i];}
  if(tot<=0) throw runtime_error("zero y");
  for(int s=1;s<64;s++){ cost[s]=-tot; for(int i=0;i<6;i++) if(s>>i&1) cost[s]+=2*y[i]; }
  U nonP=0; for(int t=1;t<64;t++) if(!(Pm>>t&1)) nonP|=1ULL<<t;
  if(!leaf_ok(0,nonP)) throw runtime_error("leaf FAILS (F in P)");
  if(!leaf_ok(Pm,0)) throw runtime_error("leaf FAILS (P in F)");
  leaves++; if(leaves<=5||leaves%5000==0){ fprintf(stderr,"leaves %lld leafcut_nodes %lld\n",leaves,leafnodes); }
}
int main(){
  vector<array<int,64>> perms; array<int,6> p={0,1,2,3,4,5};
  do{ array<int,64> m{}; for(int s=1;s<64;s++) for(int i=0;i<6;i++) if(s>>i&1) m[s]|=1<<p[i]; perms.push_back(m);}while(next_permutation(p.begin(),p.end()));
  auto perm=[&](U f,const array<int,64>&m){U g=0; for(int s=1;s<64;s++) if(f>>s&1) g|=1ULL<<m[s]; return g;};
  set<U> keys; long long covered=0, anchorsTree=0, anchorsSmall=0; string tag; int pending_unread=0;
  // read stream: p id raw, then 'a h' + tree for each tree-anchor
  vector<int> expectAnchors; size_t ai=0;
  while(cin>>tag){
    if(tag=="p"){
      if(ai!=expectAnchors.size()) throw runtime_error("missing anchors");
      long long id; U raw; cin>>id>>raw; if(!(raw&1)) throw runtime_error("sentinel"); Pm=raw^1;
      // union-closed & uniform negative
      long long u=0; for(int s=1;s<64;s++) if(Pm>>s&1){ u+=2*__builtin_popcount(s)-6; for(int t=1;t<64;t++) if((Pm>>t&1) && !(Pm>>(s|t)&1)) throw runtime_error("pivot not closed"); }
      if(u>=0) throw runtime_error("pivot not negative");
      U key=Pm; vector<int> stab; for(size_t j=0;j<perms.size();j++){U g=perm(Pm,perms[j]); key=min(key,g); if(g==Pm) stab.push_back(j);}
      if(!keys.insert(key).second) throw runtime_error("dup orbit");
      covered+=720/stab.size();
      // anchor orbit representatives (my own choice: smallest mask of each stab-orbit among members of size>=3)
      expectAnchors.clear(); ai=0; U seen=0;
      for(int a=1;a<64;a++) if((Pm>>a&1) && !(seen>>a&1)){ for(int j:stab) seen|=1ULL<<perms[j][a];
        if(__builtin_popcount(a)<=2) anchorsSmall++; else expectAnchors.push_back(a); }
    } else if(tag=="a"){
      int h; cin>>h; if(ai>=expectAnchors.size()||expectAnchors[ai]!=h) throw runtime_error("anchor mismatch");
      ai++; Aset=h; anchorsTree++; tree();
    } else throw runtime_error("unexpected "+tag);
  }
  if(ai!=expectAnchors.size()) throw runtime_error("missing anchors at end");
  printf("OK pivots=%zu covered_labeled=%lld tree_anchors=%lld small_anchors=%lld nodes=%lld leaves=%lld leafcut_nodes=%lld flows=%lld\n",
    keys.size(),covered,anchorsTree,anchorsSmall,nodes,leaves,leafnodes,flows);
}
