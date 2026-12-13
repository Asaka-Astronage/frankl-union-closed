// Checks of actual joint projections. No transcendental arithmetic here.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
void require(bool b) { if (!b) abort(); }

using Profile = array<int,10>;
set<Profile> laws;
void families(int g) {
    // One point per chosen mask. 7 means ABC. There are six optional
    // singleton/pair masks inside ABC, and all outside-only masks are optional.
    int n=1<<g, m=(1<<(g-3))-1;
    long long graphs=0,dense=0,sole=0,tests=0;
    for(int e=0;e<(1<<6);++e)
    for(int a=1;a<=m;++a) for(int b=1;b<=m;++b) for(int c=1;c<=m;++c)
    for(int t=0;t<(1<<m);++t){
        vector<int> masks={7};
        for(int i=1;i<=6;++i) if(e>>(i-1)&1) masks.push_back(i);
        int neigh[3]={a,b,c};
        for(int i=0;i<3;++i)
            for(int j=3;j<g;++j) if(neigh[i]>>(j-3)&1)
                masks.push_back((1<<i)|(1<<j));
        for(int i=1;i<=m;++i) if(t>>(i-1)&1) masks.push_back(i<<3);
        unsigned rows[6]={};
        int adj[6]={};
        for(int l=0;l<(int)masks.size();++l)
            for(int i=0;i<g;++i) if(masks[l]>>i&1) {
                rows[i]|=1u<<l;
                adj[i]|=masks[l];
            }
        bool ok=true;
        int seen=1;
        for(int i=0;i<g;++i) {
            for(int j=0;j<g;++j) if(i!=j && !(rows[i]&~rows[j])) ok=false;
            for(int j=0;j<g;++j) if(seen>>j&1) seen|=adj[j];
        }
        if(!ok || seen!=n-1)continue;
        ++graphs;
        // Enumerate actual unions. Unused bits for a canonical rep are
        // precisely the generators not contained in the union.
        unsigned uni[64]={};
        for(unsigned x=1;x<unsigned(n);++x)uni[x]=uni[x&(x-1)]|rows[countr_zero(x)];
        sort(uni,uni+n);
        int l=unique(uni,uni+n)-uni;
        if(2*l<n)continue;
        ++dense;
        int freq[64]={},v[8]={};
        for(int k=0;k<l;++k){
            int x=0;
            for(int i=0;i<g;++i)if(rows[i]&~uni[k])x|=1<<i;
            require(++freq[x]==1);
            ++v[x&7];
        }
        // Count absent incidences for each possible contact and test
        // even the least favourable sum over nonconstant selections.
        int p[3][3]={};
        for(int i=0;i<3;++i)for(int j=3;j<g;++j)if(neigh[i]>>(j-3)&1){
            int count=0;
            for(int x=0;x<n;++x) if((x>>i&1)&&(x>>j&1))count+=freq[x];
            p[i][j-3]=l-2*count;
            require(p[i][j-3]>=0);
        }
        bool one=(a==b && a==c && has_single_bit(unsigned(a)));
        if(one){
            ++sole;
            int i=countr_zero(unsigned(a));
            int v0=0,v1=0;
            for(int x=7;x<n;x+=8)if(x>>(3+i)&1)v1+=freq[x];else v0+=freq[x];
            require(v0<=v1 && 2*v0+7*v1<=l);
            for(int j=0;j<3;++j)require(p[j][i]==l-8*v1);
        }
        int best=100000;
        for(int i=0;i<g-3;++i)if(a>>i&1)
        for(int j=0;j<g-3;++j)if(b>>j&1)
        for(int k=0;k<g-3;++k)if(c>>k&1){
            if(i==j && j==k && !one)continue;
            ++tests;
            best=min(best,p[0][i]+p[1][j]+p[2][k]);
        }
        require(best<100000);
        Profile s={l,best};
        for(int i=0;i<8;++i)s[i+2]=l-4*v[i];
        sort(s.begin()+2,s.begin()+9); // retain the 111 cell separately
        laws.insert(s);
    }
    require(graphs && dense && tests);
    cout<<"g="<<g<<" connected antichains="<<graphs<<" dense="<<dense
        <<" sole="<<sole<<" contact choices="<<tests<<'\n';
}
int main(int argc,char** argv){
    require(argc==2);
    for(int g=4;g<=6;++g)families(g);
    ofstream out(argv[1]);
    for(const auto& p:laws){
        for(auto x:p)out<<x<<" ";
        out<<"\n";
    }
    out.close(); require(out.good());
    cout<<"reduced projected laws="<<laws.size()<<'\n';
}
