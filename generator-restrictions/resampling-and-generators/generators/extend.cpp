// Given order-k bases, extend each by one unmarked vertex of minimum
// unmarked degree. The new vertex is last. One all-marked base is added.
// Repetitions in the output do not affect coverage. k=7 gives a cross-check.
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <algorithm>
using namespace std;
int main(int argc,char**argv){
 int k=argc>1?atoi(argv[1]):8;assert(k==7||k==8);
 int m,mask,idx=0; long long n=0;
 int p[28],r=0;
 for(int v=0;v<(1<<k);v++)if(__builtin_popcount(v)==2)p[r++]=v;
 while(scanf("%d%d",&m,&mask)==2){
  int adj[9]={};
  for(int s=mask;s;s&=s-1){
   int v=p[__builtin_ctz(s)];int a=__builtin_ctz(v),b=__builtin_ctz(v&(v-1));adj[a]|=1<<b;adj[b]|=1<<a;
  }
  for(int u=0;u<(1<<k);u++){
   int d=__builtin_popcount(u);bool ok=true;
   for(int j=m;j<k;j++)if(__builtin_popcount(adj[j])+((u>>j)&1)<d){ok=false;break;}
   if(!ok)continue;
   // A transposition which preserves the old graph and its marks can be
   // used to make the neighbor indicator lexicographically maximal.
   for(int a=0;a<k&&ok;a++)if(!((u>>a)&1))for(int b=a+1;b<k;b++){
     if((u>>b&1)&&(a<m)==(b<m)&&!((adj[a]^adj[b])&~((1<<a)|(1<<b)))){ok=false;break;}
   }
   if(ok){printf("%d %llu\n",m,(unsigned long long)mask|((unsigned long long)u<<r));++n;}
  }++idx;
 }
 printf("%d 0\n",k+1);fprintf(stderr,"original=%d extended=%lld\n",idx,n+1);
}
