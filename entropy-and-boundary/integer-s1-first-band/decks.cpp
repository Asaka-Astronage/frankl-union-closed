#include <algorithm>
#include <array>
#include <set>
#include <iostream>
#include <vector>
using namespace std;
using A=array<unsigned char,44>;
int colors[1024],links[512][512],weights[512][512];
int pc(int v){return __builtin_popcount(v);}
void init(){
 int count=0;int p[5]={0,1,2,3,4};
 for(int i=0;i<1024;i++)if(!colors[i]){
    do{
       int g=0,t=0;
       for(int j=0;j<5;j++)for(int k=0;k<j;k++,t++)if(i>>t&1){
         int a=max(p[j],p[k]),b=min(p[j],p[k]);
         g|=1<<(a*(a-1)/2+b);
       }
       colors[g]=count+1;
    }while(next_permutation(p,p+5));
    count++;
 }
 if(count!=34)abort();
 for(int x=0;x<512;x++)if(pc(x)==5){
   int t=0;
   for(int j=0;j<9;j++)if(x>>j&1)
     for(int k=0;k<j;k++)if(x>>k&1)weights[x][(1<<j)|(1<<k)]=1<<t++;
 }
}
int code(int x,int *nei){
 int mask=0,v=x,p=0;
 while(v){
   int j=__builtin_ctz(v);v^=1<<j;
   int u=nei[j]&x&((1<<j)-1);
   for(;u;u&=u-1)mask|=weights[x][(1<<j)|(u&-u)];
 }
 return colors[mask]-1;
}
set<array<unsigned short,46>> tri;
void triples(){
 vector<int> t;int nb[6][9]={},b[64]={};
 for(int i=0;i<64;i++)if(pc(i)==3)t.push_back(i);
 for(int j=0;j<(1<<20);j++){
   if(j){
     int x=t[__builtin_ctz(j)];
     for(int i=0;i<6;i++)if(x>>i&1)for(int z=x^(1<<i);z;z&=z-1)nb[i][__builtin_ctz(z)]^=x^(1<<i)^(z&-z);
   }
   array<unsigned short,46>a{};
   for(int i=0;i<6;i++)a[10+code(63^(1<<i),nb[i])]++;
   for(int x=0;x<64;x++){
     if(pc(x)<3)continue;
     int s=0;
     for(int v=x;v;v&=v-1){
       int i=__builtin_ctz(v);
       for(int z=x;z;z&=z-1)if(nb[i][__builtin_ctz(z)]&x){s++;break;}
     }
     if(s){int k=pc(x)-3;a[k*(k+1)/2+k+3-s]++;}
   }
   int g=j^(j>>1);
   for(int v=g;v;v&=v-1)for(int z=v&(v-1);z;z&=z-1){
      int u=pc(t[__builtin_ctz(v)]&t[__builtin_ctz(z)]);
      if(u<2)a[44+u]++;
   }
   tri.insert(a);
 }
 for(auto a:tri){for(auto v:a)cout<<v<<" ";cout<<"\n";}
}
int deg[9],nei[9],req[9];
set<array<unsigned short,42>> typ;
long long seen;
void go(int v){
 if(v==9){
    array<unsigned short,42>a{};int valid[512]={1};
    for(int i=1;i<512;i++)if(valid[i&(i-1)]&&!(i&nei[__builtin_ctz(i)])){
       valid[i]=1;if(i&(i-1))a[pc(i)-2]++;
    }
    for(int i=0;i<512;i++)if(pc(i)==5)a[8+code(i,nei)]++;typ.insert(a);seen++;return;
 }
 int cand[9],cnt=0;
 int s=req[v]-pc(nei[v]);
 if(s<0||s>8-v)return;
 for(int i=v+1;i<9;i++){
    int k=req[i]-pc(nei[i]);
    if(k<0||k>8-v)return;
    if(k)cand[cnt++]=i;
 }
 if(cnt<s)return;
 auto pick=[&](auto&& self,int p,int k)->void{
   if(!k){go(v+1);return;}
   for(int i=p;i<=cnt-k;i++){
     int x=cand[i];
     if(i>p&&req[cand[i-1]]==req[x]&&nei[cand[i-1]]==nei[x])continue;
     nei[x]|=1<<v;nei[v]|=1<<x;self(self,i+1,k-1);nei[x]^=1<<v;nei[v]^=1<<x;
   }
 };
 pick(pick,0,s);
}
void degrees(int i,int d,int sum){
 if(i==9){if(!(sum%2))go(0);return;}
 for(int k=0;k<=d;k++){req[i]=k;degrees(i+1,k,sum+k);}
}
int main(int argc,char**argv){
 init();
 if(argc==1){triples();return 0;}
 degrees(0,8,0);cerr<<seen<<" "<<typ.size()<<endl;
 for(auto a:typ)cout.write((char*)a.data(),84);
}
