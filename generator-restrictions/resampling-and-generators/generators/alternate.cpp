// Given every marked base on k vertices, add the last MARKED vertex
// of maximum marked degree. In the unmarked case choose any vertex
// of maximum degree. Keep repeats, apart from transpositions of old twins.
#include <cstdio>
#include <cstdlib>
#include <bit>
#include <algorithm>
#include <cassert>
using namespace std;
using U=unsigned long long;
int main(int argc,char**argv){
  int k=argc>1?atoi(argv[1]):8;assert(k==7||k==8);
  int m;unsigned mask;
  int counts[10]={},read=0;
  auto edge=[](int i,int j){ assert(i<j);return 1ULL<<(j*(j-1)/2+i); };
  while(scanf("%d%u",&m,&mask)==2){
    ++read;
    int adj[9]={};
    for(int b=1;b<k;b++)for(int a=0;a<b;a++)if(mask&edge(a,b)){
      adj[a]|=1<<b;adj[b]|=1<<a;
    }
    for(int marked=0;marked<=1;marked++){
      if(!marked&&m)continue;
      int index=marked?m:k;
      auto shift=[&](int a){return a+(a>=index);};
      U old=0;
      for(int b=1;b<k;b++)for(int a=0;a<b;a++)
        if(mask&edge(a,b))old|=edge(shift(a),shift(b));
      for(int neighbors=0;neighbors<(1<<k);neighbors+=1<<m){
        int degree=popcount(unsigned(neighbors));
        bool ok=true;
        for(int a=0;a<(marked?m:k);a++)
          if(popcount(unsigned(adj[a]))+((neighbors>>a)&1)>degree){ok=false;break;}
        if(!ok)continue;
        for(int b=m;b<k;b++)if(neighbors>>b&1)for(int a=m;a<b;a++)
          if(!(neighbors>>a&1)&&!((adj[a]^adj[b])&~((1<<a)|(1<<b))))ok=false;
        if(!ok)continue;
        U out=old;
        for(int i=m;i<k;i++)if(neighbors>>i&1)
          out|=edge(min(index,shift(i)),max(index,shift(i)));
        printf("%d %llu\n",m+marked,out);++counts[m+marked];
      }
    }
  }
  int sum=0;
  for(int m=0;m<=k+1;m++){sum+=counts[m];fprintf(stderr,"marks=%d bases=%d\n",m,counts[m]);}
  fprintf(stderr,"original=%d extended=%d\n",read,sum);
}
