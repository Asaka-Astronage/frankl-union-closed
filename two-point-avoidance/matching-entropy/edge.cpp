// Fixed-point proof. The double bisection merely proposes a tangent point.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <iostream>
#include <vector>
using namespace std;
using I=long long;
using Wide=__int128;
constexpr I S=1000000000000LL,P=390600000000LL,W=S-P,phiUp=1618033990000LL;
constexpr int N=1000000,K=36;
I down(I x,I y,I z=S){assert(x>=0&&y>=0&&z>0);return (Wide)x*y/z;}
I up(I x,I y,I z=S){assert(x>=0&&y>=0&&z>0);return ((Wide)x*y+z-1)/z;}
struct Interval{I l,h;};
// Integer logs of i/N.  0 <= z=(x-1)/(x+1) <= 1/3 after reduction.
Interval logRatio(I i){
 int k=0;
 while(i<N){i*=2;k--;}
 I l=down(i-N,S,i+N),h=up(i-N,S,i+N);
 I u=l,v=h,a=0,b=0;
 for(int j=1;j<=29;j+=2){
   a+=2*u/j;b+=(2*v+j-1)/j;
   u=down(down(u,l),l);v=up(up(v,h),h);
 }
 return {a+693147180560LL*k,b+1+693147180559LL*k};
}
vector<Interval> logs(2*N+1),F(N+1),G(N+1);
void init(int i){
 if(F[i].l)return;
 auto lg=[](int t){if(!logs[t].h)logs[t]=logRatio(t);return logs[t];};
 auto a=lg(i),b=lg(N-i),c=lg(N+i);
 F[i]={-a.h+down(-b.h,N-i,i),-a.l+up(-b.l,N-i,i)};
 I d=I(i)*i,v=I(N)*N-d;
 G[i]={-2*a.h+down(-b.h-c.h,v,d),-2*a.l+up(-b.l-c.l,v,d)};
}
I n,e,c,lamb,mu,charge;
I reference(I t){
 double lo=0,hi=double(n)/P,y=double(t)/S;
 for(int j=0;j<14;j++){
   double mid=(lo+hi)/2,r=mid,q=y,d=0;
   for(int i=1;i<=K;i++){
     d+=max(0.,r-q)*((2*i+1)*r-q)/(i*(i+1));
     r*=mid;q*=y;
   }
   if(d>double(mu)/S)hi=mid;else lo=mid;
 }
 return min(n,max(0LL,I(hi*P)));
}
// R(r,t)=r sum_{i<=K} ((r/P)^i-t^i)_+^2 / (i(i+1)).
// Lower R(n,t) and the minimum of R(r,t)+mu*(n-r) over 0<=r<=n.
I evaluate(I r,I t,bool tangent){
 I L=down(r,S,P),H=up(r,S,P),a=L,b=H,h=t,m=t;
 I value=0,dl=0,dh=0;
 for(int i=1;i<=K;i++){
   I u=max(0LL,a-h),v=max(0LL,b-m),d=i*(i+1);
   value+=down(u,u)/d;
   if(tangent){
     dl+=down(u,u+2*i*a)/d;
     dh+=(up(v,v+2*i*b)+d-1)/d;
   }
   a=down(a,L);b=up(b,H);m=down(m,t);h=up(h,t);
 }
 I z=down(r,value);
 if(!tangent)return z;
 return z+min(down(mu,n)-up(r,dh),down(n-r,dl));
}
long long leaves;
void cover(int i,int j){
 init(i);init(j);
 I t=I(j)*(S/N),s=I(i)*(S/N);
 I base=down(W,G[j].l)-up(up(phiUp,W)+e,F[i].h);
 I second=base+evaluate(n,t,false)-up(c,S-s);
 I first=base+down(c,S-t)-up(charge,S-s);
 if(second>=0 && (first>=0 || first+evaluate(reference(t),t,true)>=0)){leaves++;return;}
 if(i+1>=j){
   cerr<<"failed at "<<i<<" "<<j<<" second "<<second<<" first "<<first+evaluate(reference(t),t,true)<<endl;exit(1);
 }
 int k=(i+j)/2;cover(i,k);cover(k,j);
}
int main(){
 for(int j=0;j<39;j++){
  if(!(cin>>n>>e>>c>>lamb))return 2;
  e*=S/1000000;c*=S/10000;lamb*=S/1000;
  mu=down(lamb,S,S-n);
  I A=down(2*n,n,P)-c;
  charge=up(lamb,lamb,4*A);
  assert(A>0&&charge<S/20&&e<=S*26/1000&&c<S/30&&n<P);
  leaves=0;
  cover(1000,N-1000);
  cout<<"stage "<<j<<" n "<<n<<" leaves "<<leaves<<endl;
 }
}
