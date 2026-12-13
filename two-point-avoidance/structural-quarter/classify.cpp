// Replay with physical unions only. Canonicalize pointed, minimal representations
// by column signatures, sorting their irreducible rows and breaking all ties.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <map>
#include <string>
using namespace std;
int pc(int x){return __builtin_popcount(x);}
using V=vector<int>;
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 string line;
 map<V,long long> hist;
 long long cnt[2]={},resets=0,boolean=0,toggle=0,each=0;
 int n,s,N,fair,u;
 while(cin>>line){
  if(line!="record"){getline(cin,line);continue;}
  cin>>n>>s>>N>>fair>>line>>u>>line;
  assert(n<=8&&(s==0||(s==1&&N==65)));
  int cuts[10]={u};
  for(int i=1;i<=n;i++)cin>>cuts[i];
  int all=(2<<n)-1;
  V R={0},gen;
  bool has[512]={true};int common=all;
  for(int j=1;j<128;j*=2){
   int r=0;
   for(int i=0;i<=n;i++)if(cuts[i]&j)r|=1<<i;
   assert(r);gen.push_back(r);common&=r;
   int t=R.size();
   for(int k=0;k<t;k++){
    int h=r|R[k];if(!has[h]){R.push_back(h);has[h]=true;}
   }
  }
  assert(common==0&&has[all]&&int(R.size())==N);
  sort(gen.begin(),gen.end());gen.erase(unique(gen.begin(),gen.end()),gen.end());
  V J;
  for(int t:gen){
   int a=0;for(int z:gen)if(z!=t&&(z&t)==z)a|=z;
   if(a!=t)J.push_back(t);
  }
  int a=0,b=0,d[10]={},l[10]={};
  for(int r:R){
   if(r&1)b++;else a++;
   for(int t=r;t;t&=t-1){
    int i=__builtin_ctz(t);d[i]++;l[i]+=!(r&1);
   }
  }
  int best=-999,F=0;
  V ids;
  array<int,4> sig[10];
  for(int i=1;i<=n;i++){
   ids.push_back(i);
   int m=0,w=0,abs=0;
   for(int r:J)if((r>>i)&1){m++;w+=pc(r);}
   sig[i]={d[i],l[i],m,w};
   for(int r:R)if(!((r>>i)&1))abs|=r;
   int c=all;
   for(int r:R)if((r&abs)==abs&&r!=abs)c&=r;
   assert(has[c]); // unique upper cover
   assert(d[i]<=b);
   int q=2*(d[i]+2*l[i])-3*a-b;
   assert(q+3==N-1-4*(a-l[i]-1)-2*(b-d[i]));
   best=max(best,q);
   if(2*l[i]==a&&2*d[i]==N)F|=1<<i;
  }
  assert(best==s&&!!F==fair);
  if(!s){
   bool reset=true,tog=true,ok=true,hasfair=true;int k=0,used=0;
   for(int t:J)if(!(t&1)){
    ok&=!(used&t);used|=t;k++;hasfair&=!!(F&t);
    for(int r:R){reset&=has[r&~t];tog&=has[r^t];}
   }
   boolean+=ok&&a==(1<<k);resets+=reset;toggle+=tog;each+=hasfair;
   if(!reset||!ok||!hasfair)cerr<<"extra property failed u="<<u<<'\n';
  }
  ++cnt[s];
  sort(ids.begin(),ids.end(),[&](int i,int j){return sig[i]!=sig[j]?sig[i]<sig[j]:i<j;});
  V mask(1+J.size()),bestkey;
  mask[0]=(s<<8)|n;
  auto permute=[&](auto &&self,int j)->void{
   if(j<n){
    int k=j+1;while(k<n&&sig[ids[k]]==sig[ids[j]])k++;
    do{self(self,k);}while(next_permutation(ids.begin()+j,ids.begin()+k));
    return;
   }
   int p[10]={1};
   for(int i=0;i<n;i++)p[ids[i]]=2<<i;
   int z=0;
   for(int r:J){
    int q=0;for(int t=r;t;t&=t-1)q|=p[__builtin_ctz(t)];
    mask[++z]=q;
   }
   sort(mask.begin()+1,mask.end());
   if(bestkey.empty()||mask<bestkey)bestkey=mask;
  };
  permute(permute,0);
  hist[bestkey]++;
 }
 cerr<<"record counts "<<cnt[0]<<" "<<cnt[1]<<" boolean "<<boolean<<" reset "<<resets<<" xor "<<toggle<<" each_fair "<<each<<endl;
 int types[2]={};
 for(auto& entry:hist){
  auto& k=entry.first;int s=k[0]>>8;
  types[s]++;
  cout<<'['<<s<<','<<1+(k[0]&255)<<','<<entry.second<<",[";
  for(unsigned j=1;j<k.size();j++)cout<<(j>1?",":"")<<k[j];
  cout<<"]]\n";
 }
 cerr<<"canonical types "<<types[0]<<" "<<types[1]<<endl;
}
