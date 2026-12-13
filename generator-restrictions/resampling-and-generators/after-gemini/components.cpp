// Note 47. C++20 enumeration. Only exact integer comparisons.
// Input includes Python-certified floors of 2^(32 + e/(2*l)).
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using namespace std;
using U=uint32_t;
using Wide=uint64_t;
void require(bool ok){if(!ok)abort();}
Wide root2[33][129]={};
struct Scan {
    int m,n;
    U generators[5]={},contains[32]={};
    Wide total=0, irr=0, linked=0, dense=0, first=0, pairct=0, doubled=0, left=0;
    bool direct;
    Scan(int g,bool alt): m(g),n(1<<g),direct(alt){
        for(int s=1;s<n;s++){
            for(int i=0;i<m;++i)if(s>>i&1)generators[i]|=1u<<(s-1);
            for(int p=0;p<n;++p)if((p&s)==s)contains[s]|=1u<<p;
        }
    }
    void test(U masks, Wide orbit){
        total+=orbit;
        U S[5]={};
        for(int i=0;i<m;++i)S[i]=generators[i]&masks;
        for(int i=0;i<m;++i){
            U diff=S[i];
            for(int j=0;j<m;++j)if(i!=j && !(S[j]&~S[i]))diff&=~S[j];
            if(!diff)return;
        }
        irr+=orbit;
        U seen=S[0];
        for(int t=1;t<m;++t)for(int i=0;i<m;++i)if(S[i]&seen)seen|=S[i];
        if(seen!=masks)return;
        linked+=orbit;
        int l=0,q[32]={};
        if(direct){
            // Form the actual distinct rows, including the empty union.
            U a[32]={};
            for(int i=1;i<n;++i)a[i]=a[i&(i-1)]|S[countr_zero(U(i))];
            sort(a,a+n);
            l=int(unique(a,a+n)-a);
            for(U v=masks;v;v&=v-1){
                const int x=countr_zero(v);
                for(int j=0;j<l;++j)q[x]+=!(a[j]>>x&1);
            }
        }else{
            // Each canonical unused set is a union of point masks.
            U canonical=0;
            for(int x=0;x<n;++x){
                int u=0;
                for(U v=masks;v;v&=v-1){
                    const int s=countr_zero(v)+1;
                    if((x&s)==s)u|=s;
                }
                if(u==x)canonical|=1u<<x;
            }
            l=popcount(canonical);
            for(U v=masks;v;v&=v-1){
                const int x=countr_zero(v);
                q[x]=popcount(canonical&contains[x+1]);
            }
        }
        require(1<l && l<=n);
        if(2*l>=n)dense+=orbit;
        auto low=[&](U s){
            int k=l;
            for(U x=s;x;x&=x-1)k=min(k,q[countr_zero(x)]);
            require(k>0);
            return k;
        };
        int best[5]={},pw[6]={1},prod[32]={1},degree[32]={};
        for(int i=0;i<m;++i){pw[i+1]=pw[i]*l;best[i]=low(S[i]);}
        for(int j=1;j<n;j++){
            prod[j]=prod[j&(j-1)]*best[countr_zero(U(j))];
            int d=0;
            for(U v=masks;v;v&=v-1)d=max(d,popcount(U(j)&(1u+countr_zero(v))));
            degree[j]=d;
            if(prod[j]<=pw[popcount(U(j))-d]){first+=orbit;return;}
        }
        bool extra=false;
        for(int i=0;i<m;++i)for(int j=i+1;j<m;++j){
            if(!(S[i]&S[j]))continue;
            const int v=low(S[i]&S[j]),e=2*l-low(S[i]&~S[j])-low(S[j]&~S[i]);
            const int a=(1<<i)|(1<<j),rem=(n-1)^a;
            for(int r=rem;;r=(r-1)&rem){
                const int k=popcount(U(r));
                // One pair and one copy of each single chosen in r.
                const int power=k+2-degree[r|a];
                if((Wide(v)*v*prod[r]<<32)<=Wide(pw[power])*root2[l][2*e]){
                    pairct+=orbit;return;
                }
                // One pair and two copies of each disjoint single in r.
                if(!extra && r && degree[r]==1 && degree[r|a]==2){
                    bool free=true;
                    for(int t=0;t<m;++t)if((r>>t&1)&&(S[t]&(S[i]|S[j])))free=false;
                    if(free && (Wide(v)*prod[r]<<32)<=Wide(pw[k])*root2[l][e])extra=true;
                }
                if(!r)break;
            }
        }
        if(extra){doubled+=orbit;return;}
        left+=orbit;
        cout<<"ROW "<<m<<" "<<masks<<" "<<l<<" "<<orbit<<"\n";
    }
    void report(){
        require(total==(Wide(1)<<(n-2)) && linked==first+pairct+doubled+left);
        cout<<"COUNT "<<m<<" "<<total<<" "<<irr<<" "<<linked<<" "<<dense
            <<" "<<first<<" "<<pairct<<" "<<doubled<<" "<<left<<"\n";
    }
};
int main(int argc,char** argv){
    ios::sync_with_stdio(false);cin.tie(nullptr);
    for(int l=1;l<=32;++l)for(int e=0;e<=4*l;++e)require(bool(cin>>root2[l][e]));
    for(int m=2;m<=5;++m){
        Scan a(m,argc>1); int count;require(bool(cin>>count));
        for(int j=0;j<count;j++){
            U heavy,light,weight;
            require(bool(cin>>heavy>>light>>weight));
            require(!(heavy&light) && weight>0 && (heavy|light)<(1u<<((1<<m)-2)));
            for(U t=light;;t=(t-1)&light){
                a.test(heavy|t,weight);
                if(!t)break;
            }
        }
        a.report();
    }
    cin>>ws;require(cin.eof());
}
