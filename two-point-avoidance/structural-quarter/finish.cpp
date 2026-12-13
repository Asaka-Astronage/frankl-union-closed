// Branch and bound for seven labels, threshold max S / N <= 1/65, every partner count.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using B=__uint128_t;
using I=long long;
B bit(int a){return B(1)<<a;}
int pop(B a){return __builtin_popcountll(a)+__builtin_popcountll(a>>64);}
int low(B a){return (uint64_t)a?__builtin_ctzll(a):64+__builtin_ctzll(a>>64);}
B up[128],down[128],proper,rankset[8];
int J[128],ord[128];
I calls[128],passed[128],pivots[128],eq[128],noFair,bad,bases,attempt[128];
B add(B f,int v){
 B p=f;
 for(int c=v;c;c&=c-1){
  int k=c&-c;
  p=(p&up[k])|((p&~up[k])<<k);
 }
 return f|p;
}
void check(int n,B T,int support,B piv){
 // Adding u can generate no new row not containing u.
 for(B f=piv&up[127^support];f;f&=f-1){
  int u=low(f);
  B F=add(T,u);
  int a=pop(F&up[u]),N=pop(F);
  ++pivots[n];
  int s=-500;bool fair=false;
  for(int i=n-1;i>=0;i--){
   int v=J[i];int b=pop(F&up[v]);
   if(b<a){s=1000;break;}
   int c=pop(F&up[v|u]);
   s=max(s,N-4*c+2*(a-b));
   if(65*s>N)break;
   fair|=2*b==N&&2*c==a;
  }
  if(65*s<=N){
   if(s>0)assert(65*s==N);
   eq[n]+=s==0;bad+=s<0;noFair+=s==0&&!fair;
   {
    cout<<"record "<<n<<" "<<s<<" "<<N<<" "<<fair<<" u "<<u<<" J";
    for(int i=0;i<n;i++)cout<<" "<<J[i];
    cout<<endl;
   }
  }
 }
}
// All current rows have weight >=1. For two nonpositive partner scores,
// weight outside BOTH filters cannot exceed weight in their intersection.
// The intersection contains <=2^(7-|v union w|) rows of weight at most 3.
void search(int n,B T,int support,B piv,int start){
 calls[n]++;
 if(n>=1)check(n,T,support,piv);
 int N=pop(T);
 if(N>48)return;
 for(int idx=start;idx<126;idx++){
  if(N>3*(128>>__builtin_popcount(ord[idx])))break;
  int g=ord[idx];if(T&bit(g))continue;
  attempt[n+1]++;
  B cand=piv&~down[g];if(!cand)continue;
  B outside=T&~up[g];
  int cap=128>>__builtin_popcount(g);
  if(pop(outside)>2*cap)continue;
  bool ok=true;
  for(int i=n-1;i>=0;i--){
   int v=J[i],z=v|g;
   int count=pop(outside&~up[v]),maxBoth=128>>__builtin_popcount(z);
   if(count>3*maxBoth){ok=false;break;}
   if(count>2*maxBoth)cand&=down[z];
  }
  if(!ok||!cand)continue;
  B F=add(T,g);
  if(pop(F)>3*cap)continue;
  // Check previous pairs again on the enlarged closure.
  for(int i=n-1;i>=0&&ok;i--){
   int v=J[i];B miss=F&~up[v];
   for(int j=i-1;j>=0;j--){
    int w=J[j],z=v|w;
    int count=pop(miss&~up[w]),maxBoth=128>>__builtin_popcount(z);
    if(count>3*maxBoth){ok=false;break;}
    if(count>2*maxBoth)cand&=down[z];
   }
  }
  if(!ok||!cand)continue;
  passed[n+1]++;
  J[n]=g;search(n+1,F,support|g,cand,idx+1);
 }
}
int main(int argc,char **argv){
 int shard=argc>1?atoi(argv[1]):0,parts=argc>2?atoi(argv[2]):1;
 proper=~(bit(0)|bit(127));
 int k=0;vector<int>pair;int num[128]={};
 for(int r=1;r<=7;r++)for(int i=1;i<128;i++)if(__builtin_popcount(i)==r){
  ord[k++]=i;rankset[r]|=bit(i);
  if(r==2){num[i]=pair.size();pair.push_back(i);}
  for(int j=0;j<=127;j++)if((i&j)==i){up[i]|=bit(j);down[j]|=bit(i);}
 }
 up[0]=~B(0);
 // Initial segment = singletons and pairs. Canonical singletons,
 // then one pair set per orbit under their setwise stabilizer.
 I index=0;
 for(int m=0;m<=7;m++){
  int marks=(1<<m)-1;
  B T=1,cand=proper;
  for(int i=0;i<m;i++){J[i]=1<<i;T=add(T,J[i]);cand&=~down[J[i]];}
  int forbid=0;
  for(int j=0;j<21;j++)if((pair[j]&marks)==pair[j])forbid|=1<<j;
  vector<array<int,21>> acts;
  int p[7]={0,1,2,3,4,5,6};
  do{
   bool valid=true;
   for(int i=0;i<m;i++)if(p[i]>=m)valid=false;
   if(!valid)continue;
   array<int,21> a{};
   for(int j=0;j<21;j++){
    int t=pair[j];int g=(1<<p[low(t)])|(1<<p[low(t&(t-1))]);
    a[j]=1<<num[g];
   }
   acts.push_back(a);
  }while(next_permutation(p,p+7));
  vector<bool> seen(1<<21);
  for(int mask=0;mask<(1<<21);mask++){
   if((mask&forbid)||seen[mask])continue;
   for(auto &a:acts){
    int y=0;for(int x=mask;x;x&=x-1)y|=a[__builtin_ctz(x)];
    seen[y]=true;
   }
   if(index++%parts!=shard)continue;
   int n=m,sup=marks;B F=T,U=cand;
   for(int x=mask;x;x&=x-1){
    int g=pair[__builtin_ctz(x)];J[n++]=g;F=add(F,g);sup|=g;U&=~down[g];
   }
   ++bases;search(n,F,sup,U,28);
  }
  cout<<"marks "<<m<<" bases "<<bases<<endl;
 }
 for(int i=0;i<128;i++)if(calls[i]||attempt[i])
  cout<<"depth "<<i<<" calls "<<calls[i]<<" attempts "<<attempt[i]<<" passed "<<passed[i]<<" pivotTrials "<<pivots[i]<<" equal "<<eq[i]<<endl;
 cout<<"bases "<<bases<<" unfair "<<noFair<<" violations "<<bad<<endl;
}
