#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <string>
using namespace std;
int sizeOf(int x){return __builtin_popcount(x);}
long long bin(int n,int k){
    long long v=1;
    for(int i=1;i<=k;i++)v=v*(n-i+1)/i;
    return v;
}
int main(){
    int n,m,gap,rows,tests=0;
    string id;
    cout<<"Design, n, N, e, gap with bottom, gap without bottom\n";
    while(cin>>id>>n>>m>>gap>>rows){
        tests++;
        int V=1<<n;
        vector<int> core(V),g(m),miss(V),incoming(V);
        vector<long long> link(n+1),actual(n+1);
        for(int &a:g){
            cin>>a;assert(cin&&a>0&&a<V);
            for(int x=a;x<V;x=(x+1)|a)core[x]|=a;
        }
        for(int i=0;i<n;i++){
            int unused=n-1;
            vector<long long> poly(n+1);poly[1]=1;
            auto multiply=[&](int b,int last){
                vector<long long> next(n+1);
                for(int j=1;j<=n;j++)for(int k=0;k<=last&&j+k<=n;k++)
                    next[j+k]+=poly[j]*bin(b,k);
                poly=next;
            };
            for(int a:g)if(a>>i&1){
                int b=sizeOf(a)-1;
                multiply(b,b-1);unused-=b;
            }
            assert(unused>=0);multiply(unused,unused);
            for(int s=1;s<=n;s++)link[s]+=poly[s];
        }
        int N=0,e=0;
        for(int x=0;x<V;x++){
            int t=sizeOf(x^core[x]);
            actual[sizeOf(x)]+=t;e+=t==1;
            if(t)continue;
            N++;
            for(int b=1;b<V;b*=2)if(core[x|b]!=(x|b))miss[x]|=b;
        }
        assert(link==actual);
        for(int x=0;x<V;x++)if(x==core[x]){
            int singles=0;
            for(int y=0;y<m;y++){
                int t=g[y]&~x;
                if(!t||sizeOf(t)>3)continue;
                if(sizeOf(t)==1){if(singles&t)continue;singles|=t;}
                bool minimal=true;
                for(int h=(t-1)&t;h;h=(h-1)&t)if(core[x|h]!=x)minimal=false;
                if(!minimal)continue;
                int z=x|t;
                assert(core[z]==z&&!(incoming[z]&t));
                incoming[z]|=t;
                assert((miss[z]&~miss[x])==0);
                if(sizeOf(t)>1)assert((miss[x]&t)==t);
            }
        }
        for(int bottom=0;bottom<=1;bottom++){
            int b=0;
            for(int x=1-bottom;x<V;x++)if(core[x]==x)b+=sizeOf(miss[x]);
            assert(b==e-(bottom?0:n));
            assert(4*(b-N+1-bottom)<=V);
        }
        int slack=V/4+N-e;
        if(rows)assert(N==rows&&slack==gap);
        cout<<id<<" "<<n<<" "<<N<<" "<<e<<" "<<slack<<" "<<slack+n-1<<"\n";
    }
    assert(tests==14);
}
