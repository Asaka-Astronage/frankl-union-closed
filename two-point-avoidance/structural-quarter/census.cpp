// Bit masks for subsets of 7 labels. At most 128 dual rows.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <cassert>
#include <string>
#include <numeric>
using namespace std;
using Bits=__uint128_t;
using I=long long;
int pc(int x){return __builtin_popcount(x);}
int countbits(Bits x){return __builtin_popcountll(x)+__builtin_popcountll(x>>64);}
Bits bit(int i){return Bits(1)<<i;}
int first(Bits b){return (uint64_t)b ? __builtin_ctzll(b) : 64+__builtin_ctzll(b>>64);}
Bits up[128],sub[128],below[128];
int row[128],sz[128],ord[128];
int gens[128],num;
struct Stats{
 I nodes=0,sys=0,piv=0,eq=0,bad=0,unfair=0,strict=0,near=0,high=0,highEq=0;
 int opt=999,N=1,ho=999,hN=1;
 string best,bHigh;
 void show(int g){
 cout<<g<<" nodes "<<nodes<<" eligible "<<sys<<" pivots "<<piv<<" equality "<<eq<<" unfair "<<unfair<<" violations "<<bad<<" near "<<near<<" high "<<high<<" highEq "<<highEq<<" strictMin "<<opt<<"/"<<N<<" "<<best<<" highMin "<<ho<<"/"<<hN<<" "<<bHigh<<endl;
 }
} statis[128];
string repr(int n,int u){
 string a="u="+to_string(u)+" g=";
 for(int j=0;j<n;j++)a+=to_string(gens[j])+",";
 return a;
}
void score(int n,Bits T,int highmask){
 auto &st=statis[n]; st.sys++;
 int least=129,N=countbits(T),r=0;
 for(Bits b=T&~bit(0);b;b&=b-1){
  int i=first(b);row[r++]=i;sz[i]=countbits(T&up[i]);
 }
 for(int j=0;j<n;++j) least=min(least,sz[gens[j]]);
 for(int z=0;z<r-1;++z){
  int u=row[z],a=sz[u]; if(a>least)continue;
  ++st.piv;bool high=(highmask&~u)==0;
  st.high+=high;
  int s=-500;bool fair=false;
  int stop=max((st.opt*N)/st.N,high?(st.ho*N)/st.hN:0);stop=max(stop,(2*N)/25);
  for(int j=0;j<n;++j){
   int v=gens[j];if(v==u)continue;
   int b=sz[v],c=sz[v|u];
   s=max(s,N+2*(a-b)-4*c);
   fair|=2*b==N&&2*c==a;
   if(s>stop)break;
  }
  if(s<0 || (!s&&!fair)){
   st.bad+=(s<0);st.unfair+=(s==0);
   cerr<<"ALERT "<<s<<" "<<N<<" "<<repr(n,u)<<endl;exit(2);
  }
  if(!s){st.eq++;st.highEq+=high;continue;}
  st.strict++;st.near+=25*s<=2*N;
  if(s*st.N<st.opt*N){st.N=N;st.opt=s;st.best=repr(n,u);}
  if(high&&s*st.hN<st.ho*N){st.hN=N;st.ho=s;st.bHigh=repr(n,u);}
 }
}
int hm(int n){
 int once=0,twice=0,thrice=0;
 for(int j=0;j<n;j++){int g=gens[j];thrice|=twice&g;twice|=once&g;once|=g;}
 return 127^thrice;
}
Bits extend(Bits t,int g){
 Bits b=t;
 // only unions with rows that do not already contain g
 for(Bits x=t&~up[g];x;x&=x-1)b|=bit(first(x)|g);
 return b;
}
int lim,shard=0,parts=1,idx=0;
vector<array<unsigned char,128>> perms;
vector<int> ids;
void rec(int n,Bits T,int total,int last,const vector<int>&stab){
 if(n==3 && idx++%parts!=shard)return;
 if(total==127){score(n,T,hm(n));}
 if(n==lim)return;
 Bits seen=T;
 for(int j=last+1;j<127;j++){
  int g=ord[j]; if(seen&bit(g))continue;
  // Orbit of the next choice under permutations fixing every previous choice.
  if(n+1==lim && (total|g)!=127) continue;
  gens[n]=g;
  if(stab.size()>1){
   vector<int> fix;
   for(int i:stab){int v=perms[i][g];seen|=bit(v);if(v==g)fix.push_back(i);}
   statis[n+1].nodes++;
   rec(n+1,extend(T,g),total|g,j,fix);
  }else{
   statis[n+1].nodes++;
   rec(n+1,extend(T,g),total|g,j,stab);
  }
 }
}
// Uniform systems. The distinguished vertex 6 has minimum degree.
// The 20 or 15 triples (or complements) avoiding that vertex in the triple description
// are reduced under S6 first.
void uniform(int r){
 int flip=r==4?127:0;
 vector<int>p,q;int index[128]={};
 for(int i=0;i<128;++i)if(pc(i)==3){
  if(i&64)q.push_back(i);else{index[i]=p.size();p.push_back(i);}
 }
 vector<bool>seen(1<<20);
 for(int x=0;x<1<<20;x++){
  if(seen[x])continue;
  for(auto &perm:perms)if(perm[64]==64){
   int y=0;for(int a=x;a;a&=a-1)y|=1<<index[perm[p[__builtin_ctz(a)]]];seen[y]=true;
  }
  int base=0;Bits T=1;
  for(int a=x;a;a&=a-1){int g=gens[base++]=p[__builtin_ctz(a)]^flip;T=extend(T,g);}
  for(int y=0;y<1<<15;y++){
   int n=base;
   if(4*pc(y)>3*base)continue;
   for(int a=y;a;a&=a-1)gens[n++]=q[__builtin_ctz(a)]^flip;
   int d[7]={};
   for(int l=0;l<n;++l)for(int a=gens[l];a;a&=a-1)d[__builtin_ctz(a)]++;
   bool ok=true;
   for(int i=0;i<7;i++)if(!d[i]||(flip?d[i]>d[6]:d[i]<d[6]))ok=false;
   if(!ok)continue;
   Bits F=T;for(int l=base;l<n;++l) F=extend(F,gens[l]);
   statis[n].nodes++;
   score(n,F,hm(n));
  }
 }
}
// All subsets of given ranks, reducing the first six labels.
// In complement mode the 1- and 2-sets index the missing labels.
void small(int code){
 int flip=code>=5?127:0;
 vector<int>p,q;int index[128]={};vector<array<unsigned,21>>actions;
 for(int i=1;i<128;++i)if(pc(i)<=2){
  if((code==1||code==6)&&pc(i)!=1)continue;
  if((code==2||code==5)&&pc(i)!=2)continue;
  if(i&64)q.push_back(i);else{index[i]=p.size();p.push_back(i);}
 }
 for(auto &perm:perms)if(perm[64]==64){
  array<unsigned,21> a{};
  for(unsigned i=0;i<p.size();i++)a[i]=1<<index[perm[p[i]]];
  actions.push_back(a);
 }
 vector<bool> seen(1<<p.size());
 for(int x=0;x<1<<int(p.size());x++){
  if(seen[x])continue;
  for(auto& perm:actions){
   int z=0;for(int r=x;r;r&=r-1)z|=perm[__builtin_ctz(r)];seen[z]=true;
  }
  for(int y=0;y<1<<int(q.size());y++){
   int n=0;Bits T=1;int support=0;
   for(int d=1;d<=2;d++){
    for(int a=0;a<2;a++){
     for(int r=a?y:x;r;r&=r-1){
      int g=(a?q:p)[__builtin_ctz(r)];
      if(pc(g)!=(flip?3-d:d))continue;
      g^=flip; if(bit(g)&T)continue;
      gens[n++]=g;T=extend(T,g);support|=g;
     }
    }
   }
   if(support==127){statis[n].nodes++;score(n,T,hm(n));}
  }
 }
}
int main(int argc,char**argv){
 for(int i=0;i<128;i++){
  ord[i]=i;
  for(int j=0;j<128;j++)if((i&j)==i)up[i]|=bit(j);
 }
 stable_sort(ord,ord+128,[](int a,int b){return pc(a)<pc(b);});
 int p[7]={0,1,2,3,4,5,6};
 do{
  array<unsigned char,128> a{};
  for(int i=1;i<128;i++)a[i]=a[i&(i-1)]|(1<<p[__builtin_ctz(i)]);
  ids.push_back(perms.size());perms.push_back(a);
 }while(next_permutation(p,p+7));
 if(argc==5){shard=atoi(argv[3]);parts=atoi(argv[4]);}else if(argc!=3)return 1;
 lim=atoi(argv[2]);
 if(string(argv[1])=="uniform"&&(lim==3||lim==4))uniform(lim);
 else if(string(argv[1])=="uniform"||string(argv[1])=="small")small(lim);
 else rec(0,1,0,0,ids);
 for(int j=0;j<128;j++)if(statis[j].nodes)statis[j].show(j);
}
