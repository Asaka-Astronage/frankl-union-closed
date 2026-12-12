// Second graph verification. Use growing target degrees and explicit
// bit planes of potentially uncovered vertices, including in graph slices.
#include <algorithm>
#include <bitset>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int pc(int v){return __builtin_popcount(v);}
int d[10],nb[10],p;
long long nodes[31],seen[31];
using Cube=bitset<1024>;
Cube present[10],isolated[10][1024],small;
void check(Cube yes,Cube no){
    nodes[p]++;
    int k=yes.count();
    if(k>=256)return;
    assert((yes&no).none());
    Cube plane[10];
    int misses[1024]={},members[256],m=0;
    for(int v=0;v<10;v++){
        Cube up=yes&present[v];
        for(int j=0;j<10;j++)if(v!=j)up|=(up&~present[j])<<(1<<j);
        plane[v]=present[v]&~up;
        for(int a=0;a<1024;a++)if(plane[v][a])misses[a]|=1<<v;
    }
    int net[1024]={},c[1024],limit=0;
    for(int a=0;a<1024;a++){
        if(yes[a])members[m++]=a;
        if(no[a])continue;
        int num=0;
        for(int b=1;b<1024;b*=2)if(!(a&b))num+=bool(misses[a+b]&b);
        c[a]=num;
        int adj=num-1-(pc(misses[a])==1);
        if(yes[a])limit+=adj;
        else {net[a]=adj;limit+=max(0,adj);}
    }
    if(limit<=256)return;
    for(int b=1;b<1024;b*=2){
        int excess=0;
        for(int x=b;x<1024;x++)if((x&b)&&!no[x]&&!no[x-b])
            if(c[x]>2||(yes[x]&&yes[x-b]))excess+=c[x]-2;
        if(excess<=0)return;
    }
    // Each y in the upward closure of x under forced joins is
    // mandatory in the inclusion branch. Cancel opposite prices.
    int pivot=-1,priority=0;
    for(int a=0;a<1024;a++)if(net[a]>0){
        Cube join;
        for(int j=m-1;j>=0;j--){
            int t=members[j]|a;
            join.set(t);
            if(net[t]<0){
                int qty=min(net[a],-net[t]);
                net[a]-=qty;net[t]+=qty;limit-=qty;
            }
        }
        if((join&no).any()||(yes|join).count()>=256){
            no.set(a);limit-=net[a];net[a]=0;
        }
        if(limit<=256)return;
        if(net[a]>0){
            int merit=net[a]*15+(join&~yes).count();
            if(merit>priority){priority=merit;pivot=a;}
        }
    }
    assert(pivot>0);
    Cube with=yes;
    for(int j=0;j<m;j++)with.set(pivot|members[j]);
    check(yes,no.set(pivot));
    no.reset(pivot);
    if((no&with).none())check(with,no);
}
int cliques=0,exceptions=0;
void test(){
    seen[p]++;
    Cube outside;
    for(int i=0;i<10;i++)outside|=isolated[i][nb[i]];
    if(outside.count()<=768)return;
    for(int i=0;i<10;i++)for(int z=nb[i];z;z=(z-1)&nb[i])if(pc(z)==4){
        int count=0;
        for(int a=z;a;a&=a-1)count+=pc(nb[__builtin_ctz(a)]&z);
        if(count==12){cliques++;return;}
    }
    if(p==13&&count(d,d+10,4)==4&&count(d,d+10,5)==2){exceptions++;return;}
    check(~outside,outside&small);
}
vector<int> buckets[11][11];
void nextrow(int v,int sum){
 if(v==10){if(sum>=26){p=sum/2;test();}return;}
 if(sum+6*(10-v)<26)return;
 int ln=9-v;
 // Degree nondecreasing, pick next required row from preselected targets
 int order[10]={};
 for(int i=v+1;i<10;i++)
  for(int j=v+1;j<i;j++)if(nb[i]==nb[j]&&d[i]==d[j])order[i]|=1<<j;
 for(int t:buckets[ln][d[v]-pc(nb[v])]){
  int M=t<<(v+1);bool pass=true;
  for(int j=v+1;j<10;j++){
   int need=d[j]-pc(nb[j])-((M>>j)&1);
   if(need<0||need>=ln||((M>>j&1)&&(order[j]&~M))){pass=false;break;}
  }
  if(!pass)continue;
  nb[v]|=M;
  for(int z=M;z;z&=z-1)nb[__builtin_ctz(z)]|=1<<v;
  nextrow(v+1,sum+d[v]);
  for(int z=M;z;z&=z-1)nb[__builtin_ctz(z)]^=1<<v;
  nb[v]^=M;
 }
}
void assignDegrees(int i,int sum){
 if(i==10){if(!(sum&1)&&sum>=26)nextrow(0,0);return;}
 if(sum+6*(10-i)<26)return;
 for(d[i]=i?d[i-1]:0;d[i]<=6;d[i]++)assignDegrees(i+1,sum+d[i]);
}
int main(){
    for(int n=0;n<=9;n++)for(int m=0;m<1<<n;m++)buckets[n][pc(m)].push_back(m);
    for(int x=0;x<1024;x++){
        if(pc(x)<=2)small.set(x);
        for(int j=0;j<10;j++)if(x>>j&1)present[j].set(x);
    }
    for(int j=0;j<10;j++){
        isolated[j][0]=present[j];
        for(int x=1;x<1024;x++)isolated[j][x]=isolated[j][x&(x-1)]&~present[__builtin_ctz(x)];
    }
    assignDegrees(0,0);
    assert(cliques>0&&exceptions>0);
    cout<<"Ascending search (pairs, templates, search nodes)\n";
    for(int i=13;i<=30;i++)cout<<i<<" "<<seen[i]<<" "<<nodes[i]<<"\n";
}
