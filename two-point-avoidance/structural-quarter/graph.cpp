// Independent exhaustive test on simple graphs with optional marked vertices.
// A row is any vertex set with no isolated unmarked vertices.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using U=__uint128_t;
int pc(int a){return __builtin_popcount(a);}
int cnt(U a){return __builtin_popcountll(a)+__builtin_popcountll(a>>64);}
int low(int a){return a&-a;}
int id(int a){return __builtin_ctz(a);}
int main(){
 for(int n=2;n<=7;n++){
  const int all=(1<<n)-1;
  vector<int> pool;
  for(int i=1;i<=all;i++)if(pc(i)==2)pool.push_back(i);
  U up[128]={};
  for(int s=0;s<=all;s++)for(int r=0;r<=all;r++)if((r&s)==s)up[s]|=U(1)<<r;
  long long systems=0,tests=0,eq=0,large=0,local=0,hard=0,none=0;
  for(int m=0;m<(1<<pool.size());m++){
   int adj[8]={},active=0,cols[32],len=0;
   for(int l=m;l;l&=l-1){
    int e=pool[id(l)];active|=e;cols[len++]=e;
    for(int a=e;a;a&=a-1)adj[id(a)]|=e^low(a);
   }
   int unsupported[128]={};
   for(int r=1;r<=all;++r)for(int l=r;l;l&=l-1)if(!(adj[id(l)]&r))unsupported[r]|=low(l);
   for(int marks=0;marks<=(n==7?0:all);marks++){
    if((marks|active)!=all)continue;
    int d[8],k=len;
    for(int l=marks;l;l&=l-1)cols[k++]=low(l);
    if(n==2&&m)continue;
    for(int i=0;i<n;i++)d[i]=pc(adj[i])+((marks>>i)&1);
    U T=0;
    for(int r=0;r<=all;r++)if(!(unsupported[r]&~marks))T|=U(1)<<r;
    int N=cnt(T),h[128]={},mn=N;
    for(int j=0;j<k;j++){
     int f=cols[j];h[f]=cnt(T&up[f]);mn=min(mn,h[f]);
    }
    ++systems;
    for(int j=0;j<k;j++){
     int u=cols[j],a=h[u];if(a!=mn)continue;
     ++tests;
     bool big=true;
     for(int z=all^u;z;z&=z-1)big&=d[id(z)]>=3;
     large+=big;
     bool fair=false;
     int best=-999,s=99;
     for(int l=0;l<k;l++)if(l!=j){
      int f=cols[l],b=h[f],c=cnt(T&up[f|u]);
      int score=N-4*c-2*(b-a);
      best=max(best,score);
      if((f&marks)!=f||pc(f)==1)fair|=2*b==N&&2*c==a;
      assert(N-1-4*(c-1)-2*(b-a)==score+3);
      if(big&&l<len&&!(f&u)){
       int i=id(f),t=id(f^low(f));
       s=min(s,max(d[i],d[t]));
       // Integer product certificate A+B >= 1 with endpoint leaf bounds.
       long long num[2]={1,1},den[2]={1,1};
       for(int side=0;side<2;side++){
        int left=adj[side?i:t]&~f;
        for(int w=left;w;w&=w-1){
         if(low(w)&marks)continue;
         int p=id(w);
         int pow=1<<(d[p]-1+!!(low(w)&u));
         num[side]*=pow;den[side]*=1+pow;
        }
       }
       if((__int128)num[0]*den[1]+(__int128)num[1]*den[0]>=(__int128)den[0]*den[1]){
        ++local;assert(score>0);
       }
      }
     }
     assert(best>=0);if(!best){++eq;assert(fair);}
     if(big){
      assert(best>0);
      if(s==99)++none;
      else if(s>3)++hard;
     }
    }
   }
  }
  cout<<n<<" systems "<<systems<<" pivots "<<tests<<" eq "<<eq<<" large "<<large<<" product "<<local<<" bottleneck_gt3 "<<hard<<" noOutsideEdge "<<none<<endl;
 }
}
