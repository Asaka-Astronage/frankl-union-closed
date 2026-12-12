// Zero or one distinguished pair on six points. Keep every distinct profile.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int pc(int x){return __builtin_popcount(x);}
using A=array<unsigned char,23>;
bool seen[1<<20];
vector<int> xs[7];int ind[64];
int remap[720][20];
set<A> profiles;
void run(int pair){
    fill(seen,seen+(1<<20),false);
    int p[]={0,1,2,3,4,5},num=0;
    do{
        if(pair&&(p[0]>1||p[1]>1))continue;
        for(int j=0;j<20;j++){
            int y=0;
            for(int z=xs[3][j];z;z&=z-1)y|=1<<p[__builtin_ctz(z)];
            remap[num][j]=1<<ind[y];
        }
        num++;
    }while(next_permutation(p,p+6));
    assert(num==(pair?48:720));
    int prefixes=0;
    for(int m=0;m<1<<20;m++)if(!seen[m]){
        prefixes++;
        for(int i=0;i<num;i++){
            int k=0;
            for(int z=m;z;z&=z-1)k|=remap[i][__builtin_ctz(z)];
            seen[k]=true;
        }
        vector<int> ts;
        A base{};base[0]=pair;
        int g[64]={};
        if(pair)for(int y=3;y<64;y+=4)g[y]=3;
        for(int j=0;j<20;j++){
            int x=xs[3][j];
            if(m>>j&1){
                for(int y:ts)base[15+pc(y&x)]++;
                ts.push_back(x);base[1]++;if(pair)base[18+pc(x&3)]++;
                for(int y=0;y<64;y++)if((y&x)==x)g[y]|=x;
            }else if(g[x])base[2]++;
        }
        vector<int> opt;
        for(int x:xs[4])if(g[x]!=x)opt.push_back(x);
        for(int j=0;j<1<<opt.size();j++){
            int a[64];copy(g,g+64,a);
            for(int z=j;z;z&=z-1){
                int x=opt[__builtin_ctz(z)];
                a[x]=x;a[63]|=x;
                for(int h=63^x;h;h&=h-1)a[x|(h&-h)]|=x;
            }
            A v=base;
            for(int x:ts){
                int c=0;
                for(int h=63^x;h;h&=h-1){int y=x|(h&-h);c+=a[y]!=y;}
                if(c>=2)v[19+c]++;
            }
            for(int x:xs[4])if(a[x])v[3+pc(x^a[x])]++;
            int fi[6],nf=0;
            for(int x:xs[5])if(a[x]!=x)fi[nf++]=x;else v[6]++;
            for(int k=0;k<1<<nf;k++){
                A w=v;int top=a[63];
                for(int t=0;t<nf;t++){
                    int x=fi[t];
                    if(k>>t&1){w[6]++;top|=x;}else if(a[x])w[6+pc(x^a[x])]++;
                }
                if(top!=63){A z=w;if(top)z[10+pc(63^top)]++;profiles.insert(z);}
                w[10]++;profiles.insert(w);
            }
        }
    }
    cerr<<"Pairs "<<pair<<" prefixes "<<prefixes<<" profiles "<<profiles.size()<<"\n";
    for(auto v:profiles){for(int j:v)cout<<j<<" ";cout<<"\n";}
}

int main(){
    for(int x=0;x<64;x++){
        ind[x]=xs[pc(x)].size();
        xs[pc(x)].push_back(x);
    }
    run(0);
    profiles.clear();
    run(1);
}
