// Generate one graph per orbit of the singleton and pair cuts.
// Specializes the singleton/pair normalization used in phase 13 to k=7,8.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <cassert>
using namespace std;
int main(int argc,char**argv){
 int k=argc>1?atoi(argv[1]):8;assert(k>=3&&k<=8);
 int V=1<<k, pairs[28],id[256]={},r=0;
 for(int i=1;i<V;i++)if(__builtin_popcount(i)==2){pairs[r]=i;id[i]=r++;}
 vector<bool> seen(1<<r);
 int total=0;
 for(int m=0;m<=k;m++){
   int mark=(1<<m)-1,ban=0;
   for(int i=0;i<r;i++)if((pairs[i]&mark)==pairs[i])ban|=1<<i;
   vector<array<int,28>> acts;
   int p[8]={0,1,2,3,4,5,6,7};
   do{
     bool keep=true;
     for(int i=0;i<m;i++)if(p[i]>=m)keep=false;
     if(!keep)continue;
     array<int,28> act{};
     for(int i=0;i<r;i++){
       int z=pairs[i];int v=(1<<p[__builtin_ctz(z)])|(1<<p[__builtin_ctz(z&(z-1))]);
       act[i]=1<<id[v];
     }
     acts.push_back(act);
   }while(next_permutation(p,p+k));
   fill(seen.begin(),seen.end(),false);
   int n=0;
   for(int mask=0;mask<(1<<r);mask++){
     if(mask&ban){mask|=(mask&ban)-1;continue;}
     if(seen[mask])continue;
     for(auto &act:acts){
       int image=0;
       for(int z=mask;z;z&=z-1)image|=act[__builtin_ctz(z)];
       seen[image]=true;
     }
     printf("%d %d\n",m,mask);n++;
   }
   total+=n;fflush(stdout);fprintf(stderr,"marks %d bases %d total %d\n",m,n,total);
 }
}
