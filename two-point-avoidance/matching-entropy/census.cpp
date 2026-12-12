// Independent score computation on the archived delta-coded representatives.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <iostream>
#include <string>
#include <zlib.h>
using namespace std;
using U=uint64_t;
int pop(U v){return __builtin_popcountll(v);}
int main(int argc,char**argv){
 assert(argc==2);
 int expected[]={0,1,3,14,165,14480,108281182};
 long long total=0;
 cout<<"n representatives eligible max-pivots-both-conventions Dx_eq E_eq Q_eq E_lt_worst_Dx Q_lt_E (last four per family with bottom)\n";
 for(int n=1;n<=6;n++){
  string f=string(argv[1])+"/families"+to_string(n)+".bin.gz";
  auto fp=gzopen(f.c_str(),"rb");assert(fp);gzbuffer(fp,1<<20);
  U u[6]={},rows=0;
  for(int i=0;i<n;i++)for(int r=0;r<(1<<n);r++)if((r>>i)&1)u[i]|=U(1)<<r;
  unsigned char head[12],skip[192];int s;
  long long count=0,eligible=0,eval=0,eq=0,eqE=0,eqQ=0,dif=0,difQ=0;
  while((s=gzread(fp,head,12))==12){
   U change=0;
   for(int i=7;i>=0;i--)change=(change<<8)+head[i];
   rows^=change;assert((rows&1)==0);
   int d=3*(int(head[9])-1);assert(0<=d && d<=192 && gzread(fp,skip,d)==d);
   count++;
   int N=pop(rows)+1,deg[6],best[6],m=0;
   for(int i=0;i<n;i++){deg[i]=pop(rows&u[i]);m=max(m,deg[i]);best[i]=0;}
   assert(m==head[8]);if(m==N-1)continue;
   eligible++;
   int E=0,Q=0;
   for(int i=0;i<n;i++)for(int j=0;j<i;j++){
    int plain=4*(1+pop(rows&~(u[i]|u[j])));
    int loss=plain+2*abs(deg[i]-deg[j]);
    if(!E||loss<E)E=loss;
    if(!Q||plain<Q)Q=plain;
    if(!best[i]||loss<best[i])best[i]=loss;
    if(!best[j]||loss<best[j])best[j]=loss;
   }
   int worst=0;
   for(int i=0;i<n;i++)if(deg[i]==m){
    assert(best[i]>=E && best[i]<=N && best[i]>=4 && best[i]-4<N-1);
    worst=max(worst,best[i]);eval+=2;eq+=best[i]==N;
   }
   assert(Q>=4 && Q<=E && E<=worst);
   eqE+=E==N;eqQ+=Q==N;dif+=E<worst;difQ+=Q<E;
  }
  assert(s==0 && gzeof(fp) && gzclose(fp)==Z_OK);
  assert(count==expected[n]);total+=eval;
  cout<<n<<" "<<count<<" "<<eligible<<" "<<eval<<" "<<eq<<" "<<eqE<<" "<<eqQ<<" "<<dif<<" "<<difQ<<endl;
 }
 assert(total==276210650);
}
