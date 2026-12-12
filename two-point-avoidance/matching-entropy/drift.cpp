#include <algorithm>
#include <array>
#include <iostream>
#include <cassert>
#include <cstdlib>
#include <numeric>
#include <cstdint>
using namespace std;
using ll=long long;
constexpr int N=32768,L=10000000,J=32;
int lg[N+1],lo[J+1][N+1],hi[J+1][N+1];
using V=array<int,8>;
ll delta[40],tot,fast,sharp,passed[40];
int cap,neg;
struct Box{
 V a,b;
 bool tighten(){
 for(int k=0;k<3;k++){
  a[1]=max({a[1],a[2],a[4]});a[2]=max(a[2],a[4]);b[4]=min({b[4],b[2],b[1]});b[2]=min(b[2],b[1]);
  int l=0,h=0;
  for(int i=0;i<8;i++){l+=a[i];h+=b[i];}
  if(l>N||h<N)return false;
  for(int i=0;i<8;i++){
    a[i]=max(a[i],N-h+b[i]);b[i]=min(b[i],N-l+a[i]);
  }
  for(int u:{1,2,4}){
   int i=7^u,v=u==1?2:1,w=i^v;
   int low=a[u]+a[u|v]+a[u|w]+a[7];
   for(int t:{u,u|v,u|w,7})b[t]=min(b[t],cap-low+a[t]);
   int high=b[0]+b[v]+b[w]+b[i];
   for(int t:{0,v,w,i})a[t]=max(a[t],N-cap-high+b[t]);
   if(neg==1||neg==2){
    if(neg==2){
      b[0]=min(b[0],N/3+1-a[u]);b[u]=min(b[u],N/3+1-a[0]);
    }
    int lim=neg==2 ? 2*cap-2*N/3+1 :cap*min({cap,N-a[0]-a[u]-a[v]-a[u|v],N-a[0]-a[u]-a[w]-a[u|w]})/N+1;
    b[i]=min(b[i],lim-a[7]);b[7]=min(b[7],lim-a[i]);
   }
  }
  for(int i=0;i<8;i++)if(a[i]>b[i])return false;
 }
 return accumulate(a.begin(),a.end(),0)<=N && accumulate(b.begin(),b.end(),0)>=N;
 }
 // compare to D_infty, using the singleton outputs
 bool cmp(int j){
  if(!a[7])return false;
  int m=0;for(int i=1;i<7;i++)m=max(m,b[i]);
  if((neg==1||neg==2) && j>=6 && b[0]<=a[7] && m<=2*a[7] &&
     2*max({b[3],b[5],b[6]})<=a[7] && 4*(b[0]+max({b[1],b[2],b[4]}))<=3*(N-cap))return true;
  if(m>=a[7])return false;
  if(b[0]<=a[7])return true;
  // ((1+x)^j-1) >= j*x
  ll c=0;
  for(int i:{1,2,4})if(a[i])c+=ll(a[i])*(lg[a[7]]-lg[b[i]]-1);
  return c*j>=ll(b[0])*(lg[b[0]]-lg[a[7]]+1);
 }
 bool test(int j,int end){
  V l{},h{};
  l[0]=end>J?0:lo[end][a[0]];h[0]=hi[j][b[0]];
  for(int v:{1,2,4}){
   int i=7^v,u=v==1?2:1,w=i^u;
   int x=min(b[0]+b[v],N-a[u]-a[w]-a[3]-a[5]-a[6]-a[7]);
   int y=max(a[0]+a[v],N-b[u]-b[w]-b[3]-b[5]-b[6]-b[7]);
   h[v]=j<end || b[0]+b[v]>N?hi[j][x]:min(hi[j][x],hi[j][min(N,b[0]+b[v])]-lo[j][b[0]]);
   l[v]=end>J?0:j<end?max(0,lo[end][y]-h[0]):max({0,lo[end][y]-h[0],lo[end][a[0]+a[v]]-hi[end][a[0]]});
  }
  for(int v:{1,2,4}){
   int i=7^v,u=v==1?2:1,w=i^u;
   int x=min(b[0]+b[u]+b[w]+b[i],N-a[v]-a[v|u]-a[v|w]-a[7]);
   int y=max({N-cap,a[0]+a[u]+a[w]+a[i],N-b[v]-b[v|u]-b[v|w]-b[7]});
   h[i]=hi[j][x]-l[0]-l[u]-l[w];
   l[i]=end>J?0:max(0,lo[end][y]-h[0]-h[u]-h[w]);
  }
  int sl=0,sh=0;
  for(int i=0;i<7;i++){sl+=l[i];sh+=h[i];}
  l[7]=max(0,N-sh);h[7]=N-sl;
  // lower input with common tangent adjustment, upper output greedy
  int idx[8];int k=0; ll s=0;
  for(int i=0;i<8;i++){
    int m=max(1,(a[i]+b[i])/2);
    s+=ll(m)*(lg[m]-lg[N]-1);
    int z=k++;while(z&&b[idx[z-1]]<b[i]){idx[z]=idx[z-1];z--;}idx[z]=i;
  }
  // minimize linear part on box with sum constraint
  ll z=0;int n=N;
  for(int i=0;i<8;i++){
   int m=max(1,(a[i]+b[i])/2);
   z+=ll(lg[m]-lg[N]-1+L)*(a[i]-m)-(a[i]<m?2*(m-a[i]):0);
   n-=a[i];
  }
  int ii2[8];copy(idx,idx+8,ii2);sort(ii2,ii2+8,[&](int u,int v){return a[u]+b[u]>a[v]+b[v];}); for(int ii=7;ii>=0;ii--){
   int i=ii2[ii],d=min(n,b[i]-a[i]);n-=d;
   z+=ll(d)*(lg[max(1,(a[i]+b[i])/2)]-lg[N]-1+L);
  }
  s+=z;
  if(neg==3){
   ll margin=s+4LL*L*N;
   if(margin>0)s+=margin*delta[j]/100000;
  }
  int rest=N;
  for(int i=0;i<8;i++)rest-=l[i];
  for(int i:idx){
    int r=min(rest,h[i]-l[i]); rest-=r;
    s-=ll(l[i]+r)*(lg[max(1,b[i])]-lg[N]+1);
  }
  return s>0;
 }
};
void search(Box B,int j,int end,int depth=0){
 ++tot;
 if(!B.tighten())return;
 if(B.a[0]*10>=9*N){fast++;return;}
 if(neg!=3 && B.cmp(j)){sharp++;return;}
 if(B.test(j,end)){passed[j]++;return;}
 int u=0;for(int i=1;i<8;i++)if(B.b[i]-B.a[i]>B.b[u]-B.a[u])u=i;
 if(end>j && j<J && (depth>13 || B.b[u]-B.a[u]<N/20)){
   int mid=min(J-1,(end+j)/2);search(B,j,mid,depth);search(B,mid+1,end,depth);return;
 }
 if(B.b[u]-B.a[u]<2){
   cerr<<"FAIL "<<j<<" "<<end<<" :";for(int i=0;i<8;i++)cerr<<" ["<<B.a[i]<<","<<B.b[i]<<"]";cerr<<endl;exit(1);
 }
 int m=(B.a[u]+B.b[u])/2;Box C=B;B.b[u]=m;C.a[u]=m;
 search(B,j,end,depth+1);search(C,j,end,depth+1);
}
int main(){
 for(int i=1;i<=N;i++)if(!(cin>>lg[i]))return 2;
 for(int i=0;i<=N;i++){
  lo[1][i]=hi[1][i]=i;
  for(int j=2;j<=J;j++){lo[j][i]=lo[j-1][i]*i/N;hi[j][i]=(hi[j-1][i]*i+N-1)/N;}
 }
 for(int j=2;j<=J;j++)if(!(cin>>delta[j]))return 2;
 for(neg=0;neg<=3;neg++){
 cap=neg==1?14267:neg==2?13996:neg==3?13600:11046;
 tot=fast=sharp=0;
 fill(passed,passed+40,0);
 Box B{};B.b.fill(cap);B.b[0]=N;
 search(B,2,J+1);
 cout<<"type "<<neg<<" cap "<<cap<<"/"<<N<<" visited ";
 cout<<tot<<" fast "<<fast<<" sharp "<<sharp<<" tangent "<<accumulate(passed,passed+40,0LL)<<endl;
 }
}
