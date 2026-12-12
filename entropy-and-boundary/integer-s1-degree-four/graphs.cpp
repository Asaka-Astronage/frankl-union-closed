#include <bitset>
#include <algorithm>
#include <iostream>
#include <vector>
using namespace std;
int pc(int x){return __builtin_popcount(x);}
int d[10],nb[10],p;
long long done[31];
constexpr int lo=13;
using W=unsigned long long;
W bad[10][1024][16];
void init(){
 for(int i=0;i<10;i++)for(int a=0;a<1024;a++)for(int y=0;y<1024;y++)if((y>>i&1)&&!(y&a))bad[i][a][y/64]|=1ULL<<(y%64);
}
int calls;
long long sumCalls[31];
using Set=bitset<1024>;
bool search(Set F, Set Q){
 ++calls;
 int n=F.count();if(n>=256)return true;
 int must[256],k=0,core[1024]={};
 for(int x=0;x<1024;x++)if(F[x])must[k++]=core[x]=x;
 for(int b=1;b<1024;b*=2)for(int x=0;x<1024;x++)if(x&b)core[x]|=core[x^b];
 int charge[1024]={},s=0,possible[1024],m=0;
 for(int x=0;x<1024;x++)if(Q[x]){
  int c=0;
  for(int z=1023^x;z;z&=z-1)c+=!(core[x|(z&-z)]&(z&-z));
  charge[x]=c-2;
  int w=c-1-(pc(core[x]^x)==1);
  if(F[x])s+=w;
  else if(w>0){possible[m++]=x;s+=w;}
 }
 if(s<=256)return true;
 for(int i=0;i<10;i++){
  int cost=0;int b=1<<i;
  for(int j=0;j<k;j++){int x=must[j];if((x&b)&&F[x-b])cost+=min(0,charge[x]);}
  for(int j=0;j<m;j++){
    int x=possible[j];
    if((x&b)&&Q[x-b]&&charge[x]>0)cost+=charge[x];
  }
  for(int j=0;j<k;j++){int x=must[j];if((x&b)&&Q[x-b])cost+=max(0,charge[x]);}
  if(cost<=0)return true;
 }
 int w[1024]={};
 for(int x=0;x<1024;x++)if(Q[x]&&!F[x])w[x]=charge[x]+1-(pc(core[x]^x)==1);
 int best=-1,score=0;
 for(int j=m-1;j>=0;j--){
  int x=possible[j];
  int cnt=0;Set added;
  for(int l=0;l<k;l++){
   int y=x|must[l];
   if(!Q[y]){Q[x]=false;s-=w[x];w[x]=0;break;}
   if(!F[y]&&!added[y]){cnt++;added[y]=true;}
   if(w[y]<0){int q=min(w[x],-w[y]);w[x]-=q;w[y]+=q;s-=q;}
   if(!w[x])break;
  }
  if(s<=256)return true;
  if(w[x]){
   if(cnt+n>=256){Q[x]=false;s-=w[x];w[x]=0;if(s<=256)return true;}
   else if(w[x]*10+cnt>score){best=x;score=w[x]*10+cnt;}
  }
 }
 if(best==-1){cerr<<"unexpected "<<p<<" "<<n<<" "<<s<<endl;abort();}
 Set more=F;
 for(int j=0;j<k;j++)more[best|must[j]]=true;
 if((more&~Q).none()&&!search(more,Q))return false;
 Q[best]=false;
 return search(F,Q);
}
int cliques,exceptions;
void test(){
 done[p]++;
 int q=0;
 for(int j=0;j<16;j++){W z=0;for(int i=0;i<10;i++)z|=bad[i][nb[i]][j];q+=__builtin_popcountll(z);}
 if(q<=768)return;
 if(p==13&&d[6]==0&&d[5]==4){exceptions++;return;}
 // Test every candidate five-clique.
 for(int x=31;x<1024;x++)if(pc(x)==5){
   int z=x;
   while(z){
     int i=__builtin_ctz(z);
     if((nb[i]&x)!=(x^(1<<i)))break;
     z&=z-1;
   }
   if(!z){cliques++;return;}
 }
 Set mandatory,allowed;
 for(int x=0;x<1024;x++){
  bool row=true;
  for(int b=x;b;b&=b-1)if(!(nb[__builtin_ctz(b)]&x)){row=false;break;}
  if(row)mandatory.set(x);
  if(row||pc(x)>=3)allowed.set(x);
 }
 calls=0;
 if(!search(mandatory,allowed))abort();
 sumCalls[p]+=calls;
}
void step(int v){
 if(v==10){test();return;}
 int k=d[v]-pc(nb[v]),opts[10],len=0;
 if(k<0||k>9-v)return;
 for(int i=v+1;i<10;i++){
  int q=d[i]-pc(nb[i]);if(q<0||q>9-v)return;
  if(q)opts[len++]=i;
 }
 auto choose=[&](auto&&self,int a,int sz)->void{
   if(!sz){step(v+1);return;}
   for(int j=a;j<=len-sz;j++){
    int x=opts[j];
    if(a<j&&d[x]==d[opts[j-1]]&&nb[x]==nb[opts[j-1]])continue;
    nb[x]|=1<<v;nb[v]|=1<<x;self(self,j+1,sz-1);nb[x]^=1<<v;nb[v]^=1<<x;
   }
 };
 choose(choose,0,k);
}
void degrees(int i,int u,int s){
 if(s+(10-i)*u<2*lo)return;
 if(i==10){if(s%2)return;p=s/2;step(0);return;}
 for(d[i]=0;d[i]<=u;d[i]++)degrees(i+1,d[i],s+d[i]);
}
int main(){
 init();degrees(0,6,0);
 cout<<"Descending search (pairs, templates, search nodes)\n";
 for(int i=lo;i<=30;i++)cout<<i<<" "<<done[i]<<" "<<sumCalls[i]<<"\n";
 if(!cliques||!exceptions)abort();
}
