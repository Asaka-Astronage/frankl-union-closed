// Exact search for the prescribed-pivot quarter, by reversing the generator table.
// Build with clang++ -O3 -std=c++20 -DK=8. Run ./search mod residue < b8
// Variant -DPLAIN disables the extra symmetries and sharpened pair capacities.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <vector>
#include <array>
#ifndef K
#define K 8
#endif
constexpr int V=1<<K, P=V/2+1, maxrank=K*(K+1)/2;
using namespace std;
using U=unsigned long long;
using B=U __attribute__((ext_vector_type(V/64)));
static inline B bit(int t){B x{};x[t>>6]=1ULL<<(t&63);return x;}
static inline int sizeB(B x){int c=0;for(int i=0;i<V/64;i++)c+=__builtin_popcountll(x[i]);return c;}
static inline bool nz(B x){U c=0;for(int i=0;i<V/64;i++)c|=x[i];return c!=0;}
static inline int cnt(int i){return __builtin_popcount(i);}
static inline int low(int i){return __builtin_ctz(i);}
B up[V],downB[V],within[V][K+1],proper;
int cap[V], ord[V], pairs[36], J[V];
U nodes, trials, attempts, branches, equalN, strictN, bad, unfair, notBool, pruneN, nbases;
int depth; clock_t st;
static inline B augment(B f,int u){
 B g=f;
 while(u){
  int b=u&-u;u^=b;
  if(b<64){B keep=g&up[b];g=keep|((g^keep)<<b);}
  else {
   int h=b>>6;
   for(int i=0;i<V/64;i++)if(i&h){g[i]|=g[i^h];g[i^h]=0;}
  }
 }
 return f|g;
}
inline bool limit(B &cand,int z,int e){
 int m=cap[z]; if(e<=m)return true;
 if(e>3*m)return false;
#if defined(PLAIN) || defined(LOOSE)
 if(e>2*m)cand&=downB[z];
#else
 int bound=31-__builtin_clz(unsigned(2*m/(e-m)));
 cand&=within[z][min(K,bound)];
#endif
 return nz(cand);
}
bool boolean_lower(B A,int a){
 // Intervals on the dual side, ordered by inclusion.
 if(a&(a-1))return false;
 int minima=0,bottom=-1;
 for(int i=0;i<V;i++)if(nz(A&bit(i))){
    if(bottom<0)bottom=i;
    if(sizeB(A&downB[i])==2)minima++;
 }
 if(minima!=low(a))return false;
 B all=bit(bottom);
 for(int i=0;i<V;i++)if(nz(A&bit(i)) && sizeB(A&downB[i])==2)all=augment(all,i);
 return !nz(all^A);
}
void check(int n,B T,int sup,B cand){
 cand &= up[(V-1)^sup];
 for(int k=0;k<V/64;k++)for(U b=cand[k];b;b&=b-1){
   int u=k*64+__builtin_ctzll(b);++trials;
   B F=augment(T,u),A=F&up[u];
   int a=sizeB(A),N=sizeB(F),s=-4096;
   bool fair=false;
   for(int j=n-1;j>=0;j--){
     int v=J[j],b0=sizeB(F&up[v]);
     if(a>b0){s=4096;break;}
     int c=sizeB(A&up[v]);
     s=max(s,N+2*a-2*b0-4*c);
     if(P*s>N)break;
     fair|=(2*b0==N&&2*c==a);
   }
   if(P*s>N)continue;
#ifdef AUDIT
   // Rebuild the actual family directly from the chosen physical generators.
   // Only survivors are subject to this second counting path.
   assert(n+1<=63);
   U generated[V]={};int labels[V]={};
   for(int i=0;i<n;i++)labels[i]=J[i];
   labels[n]=u;
   for(int mask=1;mask<V;mask++){
      U y=0;for(int j=0;j<=n;j++)if(labels[j]&mask)y|=1ULL<<j;
      generated[mask]=y;
   }
   sort(generated,generated+V);
   int size=unique(generated,generated+V)-generated;assert(size==N);
   int da=0,maxscore=-10000;bool hit=false;
   for(int t=0;t<N;t++)da+=!(generated[t]>>n&1);
   assert(da==a&&a>1);
   for(int j=0;j<n;j++){
     int l=0,both=0;
     for(int t=0;t<N;t++)if(generated[t]>>j&1){
       if(generated[t]>>n&1)both++;else l++;
     }
     assert(l+both<=N-a);
     int loss4=4*(a-l)+2*abs((N-a)-l-both);
     maxscore=max(maxscore,N-loss4);
     if(2*l==a&&2*both==N-a)hit=true;
   }
   assert(maxscore==s&&hit==fair);
#endif
#ifdef BOUNDARY
   bool bo=boolean_lower(A,a);
#else
   bool bo=(s!=0||boolean_lower(A,a));
#endif
   if(s==0){equalN++;unfair+=!fair;notBool+=!bo;}
#ifdef BOUNDARY
   if(s>0){strictN++;notBool+=!bo;}
   bool show=(s==1);
#else
   if(s>0)strictN++;
   bool show=(s==1&&strictN<=3);
#endif
   if(s<0 || (s>0&&P*s<N))bad++;
   if(s<0 || (s>0&&P*s<N) || (s==0 && (!bo||!fair)) || show){
    if(bad+unfair+notBool<=50){
     printf("record score=%d N=%d a=%d fair=%d boolean=%d pivot=%d partners",s,N,a,fair,bo,u);
     for(int i=0;i<n;i++)printf(" %d",J[i]);puts("");fflush(stdout);
    }
   }
 }
}
struct Sym {U same;};
U splitmask[V],forbid[V];
void search(int n,B T,int sup,B cand,int start,U same){
 ++nodes;depth=max(depth,n);
#if K==9
 if((nodes&134217727)==0){fprintf(stderr,"nodes=%llu pivots=%llu attempts=%llu eq=%llu bad=%llu unfair=%llu nonBool=%llu cpu=%.2f\n",nodes,trials,attempts,equalN,bad,unfair,notBool,(clock()-st)/double(CLOCKS_PER_SEC));}
#endif
 if(n)check(n,T,sup,cand);
#ifdef BOUNDARY
 return;
#endif
 int l=sizeB(T);
 if(l>3*V/8)return;
 for(int t=start;t<V-2;t++){
   int g=ord[t];
   if(l>3*cap[g])break;
   if((same&forbid[g]) || (T[g>>6]>>(g&63)&1))continue;
   ++attempts;
   B allow=cand&~downB[g];if(!nz(allow))continue;
   B outside=T&~up[g];
   if(sizeB(outside)>2*cap[g])continue;
   bool ok=true;
   for(int j=n-1;j>=0;j--){
     int v=J[j],z=v|g;
     if(!limit(allow,z,sizeB(outside&~up[v]))){ok=false;break;}
   }
   if(!ok)continue;
   B F=augment(T,g);
   if(sizeB(F)>3*cap[g])continue;
   for(int i=n-1;i>0 && ok;i--){
     int v=J[i];B miss=F&~up[v];
     for(int j=i-1;j>=0;j--){
        int w=J[j];if(!limit(allow,v|w,sizeB(miss&~up[w]))){ok=false;break;}
     }
   }
   if(!ok)continue;
   ++branches;J[n]=g;
   search(n+1,F,sup|g,allow,t+1,same&~splitmask[g]);
 }
}
void report(int i){
 printf("base=%d processed=%llu nodes=%llu attempts=%llu steps=%llu pivots=%llu eq=%llu tight=%llu violations=%llu unfair=%llu nonboolean=%llu depth=%d cpu=%.2f\n",i,nbases,nodes,attempts,branches,trials,equalN,strictN,bad,unfair,notBool,depth,(clock()-st)/double(CLOCKS_PER_SEC));fflush(stdout);
}
int main(int argc,char **argv){
 static_assert(K==7||K==8||K==9);st=clock();
 int mod=argc>1?atoi(argv[1]):1,rem=argc>2?atoi(argv[2]):0;
 assert(mod>=1&&rem>=0&&rem<mod);
 int from=argc>3?atoi(argv[3]):0,to=argc>4?atoi(argv[4]):100000000;
 int n=0,r=0;
 for(int j=1;j<=K;j++)for(int i=1;i<V;i++)if(cnt(i)==j){
   ord[n++]=i;if(j==2)pairs[r++]=i;
 }
 for(int i=0;i<V;i++){
   cap[i]=V>>cnt(i);
   for(int j=0;j<V;j++){
     if((j&i)==i){up[i]|=bit(j);downB[j]|=bit(i);}
     for(int h=cnt(j&~i);h<=K;h++)within[i][h]|=bit(j);
   }
   int t=0;
   for(int a=0;a<K;a++)for(int b=a+1;b<K;b++,t++){
     int x=(i>>a)&1,y=(i>>b)&1;
     if(x!=y)splitmask[i]|=1ULL<<t;
     if(x<y)forbid[i]|=1ULL<<t;
   }
 }
 proper=~(bit(0)|bit(V-1));
 int m,idx=-1;U mask;clock_t last=0;
 while(scanf("%d%llu",&m,&mask)==2){
    ++idx;if(idx<from||idx>=to||idx%mod!=rem)continue;
    nbases++;
    int sup=0,n=0;B F=bit(0),cand=proper;U same=0;
    int adj[K]={};
    auto insert=[&](int v){J[n++]=v;sup|=v;F=augment(F,v);cand&=~downB[v];};
    for(int j=0;j<m;j++)insert(1<<j);
    for(U z=mask;z;z&=z-1){int v=pairs[__builtin_ctzll(z)];insert(v);adj[low(v)]|=v;adj[low(v&(v-1))]|=v;}
#ifndef PLAIN
    int t=0;
    for(int a=0;a<K;a++)for(int b=a+1;b<K;b++,t++){
      if((a<m)==(b<m)&&!((adj[a]^adj[b])&~((1<<a)|(1<<b))))same|=1ULL<<t;
    }
#endif
    search(n,F,sup,cand,maxrank,same);
    if(nbases<=2 || clock()-last>60*CLOCKS_PER_SEC){report(idx);last=clock();}
 }
 report(idx);printf("DONE k=%d mod=%d rem=%d range=[%d,%d)\n",K,mod,rem,from,to);
 return bad||unfair||notBool;
}
