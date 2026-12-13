// Exploratory oracle, never linked to the verifier.
#include <thread>
#include <algorithm>
#include <atomic>
#include <vector>
#include <cmath>
using namespace std;
struct Cell{double z[4],c,r,f,theta;};
struct Norm{
 double A,B,Z[4],b[4],D;
 Norm(Cell x, Cell y,double k,double delta,bool sw){
   if(sw){swap(y.z[1],y.z[2]); y.theta=-y.theta;}
   double u=x.r*y.r, f=exp(x.f*y.f)*(1+x.theta*y.theta);
   bool rank=(x.r<0||y.r<0);
   auto mixed=[&](Cell a,Cell c){
    return (a.z[1]+a.z[2])*c.z[3]*(rank?1+a.c*c.r:1-u+u*max(0.,a.c-c.c)/max(1e-100,a.c*(1-c.c)));
   };
   A=x.z[0]*y.z[0]; B=f*(x.z[3]*y.z[3]*(rank?1+x.r*y.r:1-u+u/(1-min(x.c,y.c)))+mixed(x,y)+mixed(y,x));
   for(int i=0;i<4;i++){
    Z[i]=x.z[1+i/2]*y.z[1+i%2]*f*(rank?1+x.c*y.c:1-u+u/max(1e-100,max(x.c,y.c)));
    b[i]=(1+(i==0||i==3?delta:-delta))/(4*k);
   }
   D=k;
 }
 double iterate(double t,int n){
   double p[4]={t,t,t,t},v=0,w;
   for(int j=0;j<n;j++){
    double a=A, c=1,m=B,o[4];
    for(int i=0;i<4;i++){
     double x=pow(max(1.e-28,p[i]),b[i]),y=pow(max(1.e-28,1-p[i]),b[i]);
     a*=x;c*=y;o[i]=Z[i]*x/y;m+=o[i];
    }
    w=a+c*m;
    if(j>=2 && w<=v+1e-14) break;
    for(int i=0;i<4;i++)p[i]=(a+c*o[i])/w;
    v=w;
   }
   return w;
 }
 double solve(int rounds){
   double v=max(A,iterate(.32,rounds));
   if(rounds>=30) v=max(v,iterate(1e-14,rounds));
   if(rounds>=45) v=max(v,iterate(.79,rounds));
   return 2*D*log(v);
 }
};
extern "C" void calc(int n,Cell* p,double k,double d,int rounds,int diags,double *values, double* lower){
 atomic<int> next{0};vector<thread> pool;
 for(int u=0;u<14;u++)pool.emplace_back([&]{
  while(1){int i=next++;if(i>=n)return;
    for(int j=diags?i:0;j<=i;j++){
     double v=Norm(p[i],p[j],k,d,0).solve(rounds);
     if(d) v=max(v,Norm(p[i],p[j],k,d,1).solve(rounds));
     if(rounds<45 && !diags && v>lower[i]+lower[j]-.002){
       v=max(v,Norm(p[i],p[j],k,d,0).solve(80));
       if(d) v=max(v,Norm(p[i],p[j],k,d,1).solve(80));
     }
     if(diags)values[i]=v;else values[i*n+j]=values[j*n+i]=v;
    }
  }
 });
 for(auto&t:pool)t.join();
}
