// Two independent search spaces. Arguments: P | T, first, last, restarts, steps.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <random>
#include <string>
#include <vector>
using namespace std;
using B=uint64_t;using V=vector<B>;
int pc(B a){return __builtin_popcountll(a);}
int fi(B a){return __builtin_ctzll(a);}
B bit(int i){return B(1)<<i;}
mt19937_64 gen;
int randn(int n){return gen()%n;}
bool dual;int k;B top;
struct Best{
 int s=9999,N=1,u=-1; V g;
 void test(int sc,int size,int piv,const V& v){
  if(sc*N<s*size){s=sc;N=size;u=piv;g=v;}
 }
 void print(const char* name){
  if(u<0)return;
  cout<<name<<" "<<k<<" "<<s<<" "<<N<<" "<<u;
  for(auto x:g)cout<<" "<<x;
  cout<<endl;
 }
} best,hard,eqbest;
long long total,pivs,eq,high,nears,fairless;
B keys[8192];int stamp[8192],epoch;
inline bool push(B a){
 int pos=(a*11400714819323198485ull)>>51;
 while(stamp[pos]==epoch){if(keys[pos]==a)return false;pos=(pos+1)&8191;}
 stamp[pos]=epoch;keys[pos]=a;return true;
}
B rows[2049];
int h[1<<13];
double assess(V& g,int mode){
 sort(g.begin(),g.end());g.erase(unique(g.begin(),g.end()),g.end());
 if(!g.empty()&&!g[0])g.erase(g.begin());
 if(g.empty()||g.size()>45)return 100;
 B all=0,common=top;
 for(auto r:g){all|=r;common&=r;}
 if(all!=top || (!dual&&common))return 100;
 ++epoch;int N=1;push(0);rows[0]=0;
 V mandatory;
 for(auto r:g){
  if(!push(r))continue;
  mandatory.push_back(r);
  int l=N;rows[N++]=r;
  if(N>2048)return 100;
  for(int z=1;z<l;z++){B t=rows[z]|r;if(push(t)){rows[N++]=t;if(N>2048)return 100;}}
 }
 if(dual&&mandatory.back()==top)return 100;
 ++total;double val=100;
 auto consider=[&](int u,int s,bool fair,bool large,int ties){
  ++pivs;high+=large;
  if(s<0||(!s&&!fair)){
   Best witness;witness.test(s,N,u,mandatory);witness.print("ALERT");exit(2);
  }
  if(!s){eq++;eqbest.test(s,N,u,mandatory);}
  else{best.test(s,N,u,mandatory);if(large)hard.test(s,N,u,mandatory);nears+=25*s<=2*N;}
  fairless+=!fair;
  // eqbestity with a fair witness is deliberately unattractive
  double t=double(s)/(mode==2?16:N);
  if(mode && !large)t+=.32;
  t+=fair?.38:0.;
  if(mode==2)t+=.001*ties;
  val=min(val,t);
 };
 if(dual){
  fill(h,h+(1<<k),0);
  for(int i=0;i<N;i++)h[rows[i]]=1;
  for(int b=1;b<=int(top);b*=2)
   for(int j=0;j<=int(top);j+=2*b)for(int l=j;l<j+b;l++)h[l]+=h[l+b];
  int least=N;B a=0,b=0,c=0;
  for(B v:mandatory){least=min(least,h[v]);c|=b&v;b|=a&v;a|=v;}
  for(int z=1;z<N;z++){
   int u=rows[z];if(u==int(top)||h[u]>least)continue;
   int s=-5*N,ties=0;bool fair=false;
   for(B v:mandatory)if(v!=B(u)){
    int q=N-4*h[u|v]+2*(h[u]-h[v]);
    if(q>s){s=q;ties=1;}else ties+=q==s;
    fair|=2*h[v]==N&&2*h[u|v]==h[u];
   }
   consider(u,s,fair,(u|c)==top,ties);
  }
 }else{
  int deg[64]={},mx=0;
  for(int j=1;j<N;j++)for(B r=rows[j];r;r&=r-1)++deg[fi(r)];
  for(int i=0;i<k;i++)mx=max(mx,deg[i]);
  for(int x=0;x<k;x++)if(deg[x]==mx){
   int L[64]={};bool large=true;
   for(int j=1;j<N;j++)if(!(rows[j]&bit(x))){
    large&=pc(rows[j])>=3;
    for(B r=rows[j];r;r&=r-1)++L[fi(r)];
   }
   int s=-5*N,ties=0;bool fair=false;
   for(int y=0;y<k;y++)if(x!=y){
    int q=4*L[y]+2*deg[y]-(3*N-2*mx);
    if(q>s){s=q;ties=1;}else ties+=q==s;
    fair|=2*deg[y]==N&&2*L[y]==N-mx;
   }
   consider(x,s,fair,large,ties);
  }
 }
 return val;
}
int main(int argc,char** argv){
 if(argc!=6)return 1;
 dual=string(argv[1])=="T";
 for(k=atoi(argv[2]);k<=atoi(argv[3]);k++){
  gen.seed(630121+k+100*dual);top=bit(k)-1;
  total=pivs=eq=high=nears=fairless=0;best=hard=eqbest=Best();
  for(int restart=0;restart<atoi(argv[4]);restart++){
   int mode=restart%3;
   V cur;
   if(dual){
    for(int i=0;i<k;i++)cur.push_back(bit(i));
    if(restart%4!=0)for(auto&g:cur)g|=bit(randn(k))|bit(randn(k));
    for(int j=0;j<randn(8);j++)cur.push_back(gen()&top);
   }else{
    int m=5+randn(7);
    if(restart%4==0){
     cur={14,1,33,37,17,51,25,65,67,69,73};
     for(int i=7;i<k;i++)cur[randn(cur.size())]|=bit(i);
    }else if(restart%4==1){
     cur={14,1}; for(int i=4;i<k;i++)cur.push_back((cur.back()|bit(i))&~14ull);
     if(k>12){cur={14,1};for(int i=4;i<k;i++)if(i%4==0)cur.push_back(cur.back()|bit(i));else cur.back()|=bit(i);}
    }else{
     cur.resize(m,0);
     for(int i=0;i<k;i++){
      int z=1+randn(5);while(z--)cur[randn(m)]|=bit(i);
     }
    }
   }
   double val=assess(cur,mode);
   for(int step=0; step<atoi(argv[5]);step++){
    V p=cur;if(p.size()<2)break;
    int i=randn(p.size()),j=randn(p.size()),op=randn(12);
    B q=bit(randn(k));
    if(op<4)p[i]^=q;
    else if(op==4)p[i]^=q|bit(randn(k));
    else if(op==5&&p.size()>3)p.erase(p.begin()+i);
    else if(op==6&&p.size()<36)p.push_back(p[i]^q);
    else if(op==7)p[i]|=p[j];
    else if(op==8)p[i]&=p[j];
    else if(op==9&&p.size()<36)p.push_back(gen()&top);
    else if(op==10){p[i]|=q;p[j]&=~q;}
    else{ B c=bit(randn(k));for(auto &r:p)if(r&q)r|=c;}
    double t=assess(p,mode);
    double temp=(mode==2?.17:.045)*(1.-double(step)/atoi(argv[5]))+.001;
    if(t<100 && (t<=val||generate_canonical<double,53>(gen)<exp((val-t)/temp))){val=t;cur.swap(p);}
   }
  }
  cout<<(dual?"T ":"P ")<<k<<" "<<total<<" "<<pivs<<" "<<eq<<" "<<high<<" "<<nears<<" "<<fairless<<endl;
  best.print("strict");hard.print("high");eqbest.print("eq");
 }
}
