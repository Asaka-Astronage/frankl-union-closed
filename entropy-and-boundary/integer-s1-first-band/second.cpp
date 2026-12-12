// Independent local optimizations. No orbit table or code from decks.cpp is used.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int small[10],indep[8],w[34],price[1024],adj[9],best6=-1000000000,best9=-1000000000;
long long visits[10];
int pop(int m){return __builtin_popcount(m);}
int pos(int i,int j){if(i<j)swap(i,j);return i*(i-1)/2+j;}
void prepare(){
    vector<int> reps;
    for(int g=0;g<1024;g++){
        int a[]={0,1,2,3,4},can=g;
        do{
            int x=0;
            for(int j=0;j<5;j++)for(int k=0;k<j;k++)
              if(g>>pos(a[j],a[k])&1)x|=1<<pos(j,k);
            can=min(can,x);
        }while(next_permutation(a,a+5));
        if(can==g)reps.push_back(g);
        price[g]=w[lower_bound(reps.begin(),reps.end(),can)-reps.begin()];
    }
    assert(reps.size()==34);
}
void systems(){
    vector<int> edges;
    for(int x=1;x<64;x++)if(pop(x)==3)edges.push_back(x);
    int code[20][6]={};
    for(int i=0;i<20;i++)for(int j=0;j<6;j++)if(edges[i]>>j&1){
        int v=edges[i]^(1<<j),p=__builtin_ctz(v),q=__builtin_ctz(v&(v-1));
        code[i][j]=1<<pos(p-(p>j),q-(q>j));
    }
    for(int b=0;b<1<<20;b++){
        int u[64]={},graph[6]={},val=0;
        for(int x=b;x;x&=x-1){
            int i=__builtin_ctz(x),e=edges[i];
            for(int j=0;j<6;j++)graph[j]|=code[i][j];
            for(int z=63^e;;z=(z-1)&~e){u[z|e]|=e;if(!z)break;}
        }
        for(int i:graph)val-=price[i];
        for(int i=0;i<64;i++)if(u[i]){
            int d=pop(i)-3;val+=small[d*(d+1)/2+pop(i^u[i])];
        }
        best6=max(best6,val);
    }
}
// Remove a minimum-degree point last in the ordering. In reverse, attach
// every possible neighbourhood which makes the new vertex a minimum.
int masks[512][9],valid[512];
void extend(int n,int value){
    visits[n]++;
    if(n==9){best9=max(best9,value);return;}
    int twins[9]={};
    for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(!((adj[i]^adj[j])&~((1<<i)|(1<<j))))twins[j]|=1<<i;
    int allowed[10]={};
    for(int d=0;d<=n;d++)for(int i=0;i<n;i++){
        int need=d-pop(adj[i]);
        if(need>1){allowed[d]=1<<n;break;}
        if(need==1)allowed[d]|=1<<i;
    }
    for(int s=0;s<(1<<n);s++){
        if(allowed[pop(s)]&~s)continue;
        bool pass=true;for(int z=s;z;z&=z-1)if(twins[__builtin_ctz(z)]&~s){pass=false;break;}
        if(!pass)continue;
        int val=value;
        for(int t=0;t<1<<n;t++){
            int x=t+(1<<n),d=pop(t);
            valid[x]=valid[t]&&!(s&t);
            if(d&&valid[x])val+=indep[d-1];
            if(d>=4){ // maintain 4-point codes, then add one vertex
                int g=masks[t][0];
                if(d==4){
                    int z=t;
                    for(int i=0;i<4;i++,z&=z-1)if(z&s&-(z))g|=1<<(6+i);
                    val+=price[g];
                }
            }
            if(d<=3){
                int g=masks[t][0],z=t;
                for(int i=0;i<d;i++,z&=z-1)if(z&s&-z)g|=1<<(d*(d-1)/2+i);
                masks[x][0]=g;
            }
        }
        adj[n]=s;
        for(int i=0;i<n;i++)if(s>>i&1)adj[i]|=1<<n;
        extend(n+1,val);
        for(int i=0;i<n;i++)adj[i]&=(1<<n)-1;
    }
}
int main(){
    for(int&v:small)cin>>v;
    for(int&v:indep)cin>>v;
    for(int&v:w)cin>>v;
    int a,b;cin>>a>>b;assert(cin);
    prepare();systems();valid[0]=1;extend(0,0);
    cout<<"Independent triple masks "<<(1<<20)<<" graph visits "<<visits[9]<<" maxima "<<best6<<" "<<best9<<endl;
    assert(a==best6&&b==best9);
}
